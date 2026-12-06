import React, { useEffect, useMemo, useState } from 'react';
import {
  Bus,
  LocateFixed,
  MapPin,
  Maximize2,
  Minus,
  PauseCircle,
  Plus,
  Route,
} from 'lucide-react';
import { BusRunningStatus, BusStop } from '../types/parentApp';

function interpolateRoutePoint(progress: number, stop: BusStop | undefined) {
  const tx = (stop?.mapX ?? 0.72) * 100;
  const ty = (stop?.mapY ?? 0.34) * 100;

  const points = [
    { x: 14, y: 80 },
    { x: 32, y: 56 },
    { x: 50, y: 48 },
    { x: tx, y: ty },
  ];

  const scaled = Math.max(0, Math.min(0.999, progress)) * (points.length - 1);
  const idx = Math.floor(scaled);
  const t = scaled - idx;
  const p0 = points[idx];
  const p1 = points[Math.min(idx + 1, points.length - 1)];

  return {
    x: p0.x + (p1.x - p0.x) * t,
    y: p0.y + (p1.y - p0.y) * t,
  };
}

export function DemoTrackingMap({
  busNumber,
  busStatus,
  stops,
  selectedStopId,
  interactiveStopSelection = false,
  onStopSelected,
  onMapClick,
  className = 'h-[268px]',
}: {
  busNumber: string;
  busStatus: BusRunningStatus;
  stops: BusStop[];
  selectedStopId: string | null;
  interactiveStopSelection?: boolean;
  onStopSelected?: (stop: BusStop) => void;
  onMapClick?: () => void;
  className?: string;
}) {
  const isRunning = busStatus === 'Bus Running';
  const [progress, setProgress] = useState(isRunning ? 0.35 : 0.14);
  const [zoom, setZoom] = useState(1);

  useEffect(() => {
    if (!isRunning) {
      setProgress(0.14);
      return;
    }
    let rafId: number;
    let last = performance.now();
    const tick = (now: number) => {
      const dt = (now - last) / 1000;
      last = now;
      setProgress((prev) => (prev + dt * 0.09) % 1);
      rafId = requestAnimationFrame(tick);
    };
    rafId = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(rafId);
  }, [isRunning]);

  const selectedStop = useMemo(
    () => stops.find((s) => s.id === selectedStopId),
    [stops, selectedStopId]
  );

  const busPos = useMemo(
    () => interpolateRoutePoint(progress, selectedStop),
    [progress, selectedStop]
  );

  const routePathD = useMemo(() => {
    const tx = (selectedStop?.mapX ?? 0.72) * 100;
    const ty = (selectedStop?.mapY ?? 0.34) * 100;
    return `M 14 80 L 32 56 L 50 48 L ${tx} ${ty}`;
  }, [selectedStop]);

  return (
    <div
      onClick={onMapClick}
      role={onMapClick ? 'button' : undefined}
      tabIndex={onMapClick ? 0 : undefined}
      onKeyDown={
        onMapClick
          ? (e) => {
              if (e.key === 'Enter' || e.key === ' ') {
                e.preventDefault();
                onMapClick();
              }
            }
          : undefined
      }
      aria-label={onMapClick ? 'Open full-screen tracking map' : undefined}
      className={`relative w-full bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] shadow-[0_4px_14px_rgba(23,59,87,0.07)] dark:shadow-none overflow-hidden select-none ${
        onMapClick ? 'cursor-pointer' : ''
      } ${className}`}
    >
      {/* Zoomable Map Canvas */}
      <div
        className="w-full h-full transition-transform duration-200 ease-out origin-center relative bg-[#F8FAFC] dark:bg-[#0F1C2B]"
        style={{ transform: `scale(${zoom})` }}
      >
        <svg
          viewBox="0 0 100 100"
          preserveAspectRatio="none"
          className="w-full h-full block"
          aria-hidden="true"
        >
          <rect
            x="6"
            y="12"
            width="22"
            height="18"
            rx="3"
            className="fill-[#EAF0F6] dark:fill-[#16273A]"
          />
          <rect
            x="56"
            y="16"
            width="26"
            height="24"
            rx="4"
            className="fill-[#E3F2EA] dark:fill-[#132D2B]"
          />
          <rect
            x="40"
            y="62"
            width="24"
            height="22"
            rx="4"
            className="fill-[#E3F2EA] dark:fill-[#132D2B]"
          />

          <g
            className="stroke-[#D9E2EC] dark:stroke-[#22364C]"
            strokeWidth="4.2"
            strokeLinecap="round"
            fill="none"
          >
            <line x1="0" y1="30" x2="100" y2="30" />
            <line x1="0" y1="56" x2="100" y2="56" />
            <line x1="0" y1="78" x2="100" y2="78" />
            <line x1="30" y1="0" x2="30" y2="100" />
            <line x1="50" y1="0" x2="50" y2="100" />
            <line x1="74" y1="0" x2="74" y2="100" />
          </g>

          <g
            className="stroke-[#FFFFFF] dark:stroke-[#2D455E]"
            strokeWidth="3.1"
            strokeLinecap="round"
            fill="none"
          >
            <line x1="0" y1="30" x2="100" y2="30" />
            <line x1="0" y1="56" x2="100" y2="56" />
            <line x1="0" y1="78" x2="100" y2="78" />
            <line x1="30" y1="0" x2="30" y2="100" />
            <line x1="50" y1="0" x2="50" y2="100" />
            <line x1="74" y1="0" x2="74" y2="100" />
          </g>

          {!interactiveStopSelection && (
            <>
              <path
                d={routePathD}
                className="stroke-[#2878A5]/20 dark:stroke-[#4FAEE3]/25"
                strokeWidth="3.2"
                strokeLinecap="round"
                strokeLinejoin="round"
                fill="none"
              />
              <path
                d={routePathD}
                className="stroke-[#2878A5] dark:stroke-[#4FAEE3]"
                strokeWidth="1.3"
                strokeDasharray="2.5 2"
                strokeLinecap="round"
                strokeLinejoin="round"
                fill="none"
              />
            </>
          )}
        </svg>

        {/* Stop Markers */}
        {stops.map((stop) => {
          const isSelected = stop.id === selectedStopId;
          if (!interactiveStopSelection && !isSelected) {
            return (
              <div
                key={stop.id}
                style={{ left: `${stop.mapX * 100}%`, top: `${stop.mapY * 100}%` }}
                className="absolute -translate-x-1/2 -translate-y-1/2 w-2.5 h-2.5 rounded-full bg-[#718096]/45 dark:bg-[#94A3B8]/45 border-[1.5px] border-white dark:border-[#132232]"
              />
            );
          }

          return (
            <button
              key={stop.id}
              type="button"
              onClick={
                interactiveStopSelection
                  ? (e) => {
                      e.stopPropagation();
                      onStopSelected?.(stop);
                    }
                  : undefined
              }
              aria-label={`${stop.name} bus stop`}
              style={{ left: `${stop.mapX * 100}%`, top: `${stop.mapY * 100}%` }}
              className={`absolute -translate-x-1/2 -translate-y-1/2 min-w-[48px] min-h-[48px] flex flex-col items-center justify-center group ${
                interactiveStopSelection ? 'cursor-pointer' : 'cursor-default'
              }`}
            >
              <span
                className={`flex items-center justify-center rounded-full border-2 transition-transform duration-200 shadow-md ${
                  isSelected
                    ? 'w-9 h-9 bg-[#2878A5] dark:bg-[#3A92C2] border-white dark:border-[#132232] text-white scale-110'
                    : 'w-7 h-7 bg-white dark:bg-[#132232] border-[#2878A5] dark:border-[#3A92C2] text-[#2878A5] dark:text-[#5EB0DE] group-hover:scale-105'
                }`}
              >
                <MapPin className={isSelected ? 'w-4 h-4' : 'w-3.5 h-3.5'} />
              </span>
              <span
                className={`mt-1 px-1.5 py-0.5 rounded-[6px] text-[10px] font-bold whitespace-nowrap border shadow-xs ${
                  isSelected
                    ? 'bg-[#173B57] dark:bg-[#1E4466] text-white border-[#173B57] dark:border-[#3A92C2]'
                    : 'bg-white/95 dark:bg-[#132232]/95 text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E]'
                }`}
              >
                {stop.name}
              </span>
            </button>
          );
        })}

        {/* Animated / Stationary Bus Marker */}
        {!interactiveStopSelection && (
          <div
            style={{ left: `${busPos.x}%`, top: `${busPos.y}%` }}
            className="absolute -translate-x-1/2 -translate-y-1/2 flex flex-col items-center pointer-events-none"
          >
            <div
              className={`w-9 h-9 rounded-full border-[2.5px] border-white dark:border-[#132232] flex items-center justify-center shadow-md text-white ${
                isRunning
                  ? 'bg-[#2878A5] dark:bg-[#3A92C2]'
                  : 'bg-[#718096] dark:bg-[#64748B]'
              }`}
            >
              <Bus className="w-4 h-4" />
            </div>
            <span className="mt-0.5 px-1.5 py-0.5 rounded-[6px] bg-[#173B57] dark:bg-[#1E4466] text-white text-[9.5px] font-bold tracking-tight whitespace-nowrap">
              {busNumber}
            </span>
          </div>
        )}
      </div>

      {/* Demo Tracking Label */}
      <div className="absolute top-3 left-3 inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-[10px] bg-white/95 dark:bg-[#132232]/95 border border-[#E2E8F0] dark:border-[#24394E] shadow-xs pointer-events-none">
        {isRunning ? (
          <Route className="w-3.5 h-3.5 text-[#2878A5] dark:text-[#5EB0DE]" />
        ) : (
          <PauseCircle className="w-3.5 h-3.5 text-[#718096] dark:text-[#94A3B8]" />
        )}
        <span className="text-xs font-semibold text-[#173B57] dark:text-[#E2ECF5]">
          Demo Tracking
        </span>
      </div>

      {/* Fullscreen Expand Button */}
      {onMapClick && (
        <button
          type="button"
          aria-label="Open full-screen map"
          onClick={(e) => {
            e.stopPropagation();
            onMapClick();
          }}
          className="absolute top-3 right-3 w-11 h-11 rounded-[12px] bg-white/95 dark:bg-[#132232]/95 border border-[#E2E8F0] dark:border-[#24394E] shadow-sm flex items-center justify-center text-[#173B57] dark:text-[#E2ECF5] hover:bg-[#F4F7FA] dark:hover:bg-[#1A2D42] active:scale-95 transition-all cursor-pointer"
        >
          <Maximize2 className="w-4 h-4" />
        </button>
      )}

      {/* Zoom & Recenter Controls (>= 48px touch targets) */}
      <div
        className="absolute right-3 bottom-3 flex flex-col gap-1.5"
        onClick={(e) => e.stopPropagation()}
      >
        <button
          type="button"
          aria-label="Zoom in map"
          onClick={() => setZoom((z) => Math.min(2.1, +(z + 0.25).toFixed(2)))}
          className="w-12 h-12 rounded-[12px] bg-white/95 dark:bg-[#132232]/95 border border-[#E2E8F0] dark:border-[#24394E] shadow-sm flex items-center justify-center text-[#173B57] dark:text-[#E2ECF5] hover:bg-[#F4F7FA] dark:hover:bg-[#1A2D42] active:scale-95 transition-all cursor-pointer"
        >
          <Plus className="w-5 h-5" />
        </button>
        <button
          type="button"
          aria-label="Zoom out map"
          onClick={() => setZoom((z) => Math.max(1, +(z - 0.25).toFixed(2)))}
          className="w-12 h-12 rounded-[12px] bg-white/95 dark:bg-[#132232]/95 border border-[#E2E8F0] dark:border-[#24394E] shadow-sm flex items-center justify-center text-[#173B57] dark:text-[#E2ECF5] hover:bg-[#F4F7FA] dark:hover:bg-[#1A2D42] active:scale-95 transition-all cursor-pointer"
        >
          <Minus className="w-5 h-5" />
        </button>
        <button
          type="button"
          aria-label="Recenter map"
          onClick={() => setZoom(1)}
          className="w-12 h-12 rounded-[12px] bg-white/95 dark:bg-[#132232]/95 border border-[#E2E8F0] dark:border-[#24394E] shadow-sm flex items-center justify-center text-[#173B57] dark:text-[#E2ECF5] hover:bg-[#F4F7FA] dark:hover:bg-[#1A2D42] active:scale-95 transition-all cursor-pointer"
        >
          <LocateFixed className="w-5 h-5" />
        </button>
      </div>
    </div>
  );
}
