import React, { useEffect, useRef } from 'react';

/// Smooth, inertial scroll container with time-stepped exponential damping,
/// mouse/pointer swipe-with-momentum (for desktop mobile-frame previews),
/// and soft top/bottom rubber-band overscroll cushion matching Flutter's
/// BouncingScrollPhysics.
export function SoothingScrollArea({
  children,
  className = '',
}: {
  children: React.ReactNode;
  className?: string;
}) {
  const containerRef = useRef<HTMLDivElement>(null);
  const contentRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const el = containerRef.current;
    const content = contentRef.current;
    if (!el || !content) return;

    let currentScroll = el.scrollTop;
    let targetScroll = el.scrollTop;
    let overscroll = 0;
    let rafId: number | null = null;
    let lastTime = performance.now();

    // Pointer-drag state for mouse swipe scrolling
    let isPointerDown = false;
    let didDrag = false;
    let startY = 0;
    let lastY = 0;
    let lastMoveTime = 0;
    let dragVelocity = 0;

    const step = (now: number) => {
      const dt = Math.min(0.05, (now - lastTime) / 1000);
      lastTime = now;

      const maxScroll = Math.max(0, el.scrollHeight - el.clientHeight);
      targetScroll = Math.max(0, Math.min(maxScroll, targetScroll));

      // Frame-rate independent smooth exponential interpolation
      const lerpAlpha = 1 - Math.exp(-8.5 * dt);
      currentScroll += (targetScroll - currentScroll) * lerpAlpha;
      el.scrollTop = currentScroll;

      // Soft spring-back for boundary overscroll cushion
      if (!isPointerDown && Math.abs(overscroll) > 0.1) {
        overscroll *= Math.exp(-10 * dt);
        content.style.transform = `translate3d(0, ${overscroll.toFixed(2)}px, 0)`;
      } else if (!isPointerDown && overscroll !== 0) {
        overscroll = 0;
        content.style.transform = '';
      }

      const settledScroll = Math.abs(targetScroll - currentScroll) < 0.35;
      const settledOverscroll = isPointerDown || Math.abs(overscroll) < 0.15;

      if (!isPointerDown && settledScroll && settledOverscroll) {
        currentScroll = targetScroll;
        el.scrollTop = currentScroll;
        overscroll = 0;
        content.style.transform = '';
        rafId = null;
        return;
      }

      rafId = requestAnimationFrame(step);
    };

    const startLoop = () => {
      if (rafId === null) {
        lastTime = performance.now();
        rafId = requestAnimationFrame(step);
      }
    };

    const applyDelta = (delta: number) => {
      const maxScroll = Math.max(0, el.scrollHeight - el.clientHeight);
      const nextTarget = targetScroll + delta;

      if (nextTarget < 0) {
        overscroll = Math.min(32, overscroll + (-nextTarget) * 0.22);
        targetScroll = 0;
      } else if (nextTarget > maxScroll) {
        overscroll = Math.max(-32, overscroll - (nextTarget - maxScroll) * 0.22);
        targetScroll = maxScroll;
      } else {
        targetScroll = nextTarget;
      }
    };

    const onWheel = (e: WheelEvent) => {
      if (Math.abs(e.deltaX) > Math.abs(e.deltaY)) return;

      const maxScroll = Math.max(0, el.scrollHeight - el.clientHeight);
      if (maxScroll <= 0) return;

      e.preventDefault();

      let delta = e.deltaY;
      if (e.deltaMode === 1) delta *= 28;
      if (e.deltaMode === 2) delta *= el.clientHeight;

      if (rafId === null) {
        currentScroll = el.scrollTop;
        targetScroll = el.scrollTop;
      }

      applyDelta(delta);
      startLoop();
    };

    const onPointerDown = (e: PointerEvent) => {
      // Only handle primary mouse drag here; touch uses native momentum
      if (e.pointerType !== 'mouse' || e.button !== 0) return;
      const target = e.target as HTMLElement | null;
      if (target && ['INPUT', 'SELECT', 'TEXTAREA'].includes(target.tagName)) {
        return;
      }
      isPointerDown = true;
      didDrag = false;
      startY = e.clientY;
      lastY = e.clientY;
      lastMoveTime = performance.now();
      dragVelocity = 0;
      currentScroll = el.scrollTop;
      targetScroll = el.scrollTop;
    };

    const onPointerMove = (e: PointerEvent) => {
      if (!isPointerDown || e.pointerType !== 'mouse') return;
      const dy = lastY - e.clientY;
      const totalDy = Math.abs(e.clientY - startY);
      if (totalDy > 6) {
        didDrag = true;
      }
      if (!didDrag) return;

      const now = performance.now();
      const dt = Math.max(8, now - lastMoveTime);
      dragVelocity = (dy / dt) * 16; // px per frame equivalent
      lastMoveTime = now;
      lastY = e.clientY;

      applyDelta(dy);
      currentScroll = targetScroll;
      el.scrollTop = currentScroll;
      content.style.transform =
        overscroll !== 0 ? `translate3d(0, ${overscroll.toFixed(2)}px, 0)` : '';
    };

    const onPointerUp = (e: PointerEvent) => {
      if (!isPointerDown || e.pointerType !== 'mouse') return;
      isPointerDown = false;
      if (didDrag) {
        // Apply gentle release momentum glide
        applyDelta(dragVelocity * 11);
        startLoop();
      }
    };

    const onClickCapture = (e: MouseEvent) => {
      if (didDrag) {
        e.preventDefault();
        e.stopPropagation();
        didDrag = false;
      }
    };

    const onNativeScroll = () => {
      if (rafId === null && !isPointerDown) {
        currentScroll = el.scrollTop;
        targetScroll = el.scrollTop;
      }
    };

    el.addEventListener('wheel', onWheel, { passive: false });
    el.addEventListener('pointerdown', onPointerDown);
    window.addEventListener('pointermove', onPointerMove);
    window.addEventListener('pointerup', onPointerUp);
    el.addEventListener('click', onClickCapture, true);
    el.addEventListener('scroll', onNativeScroll, { passive: true });

    return () => {
      el.removeEventListener('wheel', onWheel);
      el.removeEventListener('pointerdown', onPointerDown);
      window.removeEventListener('pointermove', onPointerMove);
      window.removeEventListener('pointerup', onPointerUp);
      el.removeEventListener('click', onClickCapture, true);
      el.removeEventListener('scroll', onNativeScroll);
      if (rafId !== null) cancelAnimationFrame(rafId);
    };
  }, []);

  return (
    <div
      ref={containerRef}
      className="flex-1 overflow-y-auto overscroll-contain"
    >
      <div ref={contentRef} className={`will-change-transform ${className}`}>
        {children}
      </div>
    </div>
  );
}
