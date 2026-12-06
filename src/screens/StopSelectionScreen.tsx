import React, { useState } from 'react';
import { ArrowLeft, Hand, MapPin } from 'lucide-react';
import { BusStop, ChildStudent } from '../types/parentApp';
import { DemoTrackingMap } from '../components/DemoTrackingMap';

export function StopSelectionScreen({
  child,
  stops,
  onBack,
  onSaveStop,
}: {
  child: ChildStudent;
  stops: BusStop[];
  onBack: () => void;
  onSaveStop: (stopId: string) => void;
}) {
  const [pendingStopId, setPendingStopId] = useState<string | null>(null);

  const currentAssigned = stops.find((s) => s.id === child.selectedStopId);
  const pendingStop = stops.find((s) => s.id === pendingStopId);

  return (
    <div className="flex flex-col h-full bg-[#F4F7FA] dark:bg-[#0B1520]">
      {/* App Bar */}
      <header className="bg-[#173B57] dark:bg-[#132E47] text-white px-2 pt-2.5 pb-3 shrink-0">
        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={onBack}
            aria-label="Back"
            className="w-12 h-12 rounded-xl flex items-center justify-center hover:bg-[#215176] dark:hover:bg-[#1E4466] active:scale-95 transition-all cursor-pointer shrink-0"
          >
            <ArrowLeft className="w-5 h-5" />
          </button>
          <div className="min-w-0">
            <h1 className="text-[17px] font-bold truncate">Select Your Stop</h1>
            <p className="text-xs text-[#C5D5E4] truncate">
              For {child.name} · Current: {currentAssigned?.name ?? 'None'}
            </p>
          </div>
        </div>
      </header>

      {/* Full-Screen Map */}
      <div className="flex-1 p-3 min-h-0">
        <DemoTrackingMap
          busNumber={child.busNumber}
          busStatus="Bus Not Running"
          stops={stops}
          selectedStopId={pendingStopId}
          interactiveStopSelection
          onStopSelected={(stop) => setPendingStopId(stop.id)}
          className="h-full"
        />
      </div>

      {/* Bottom Selection Panel */}
      <div className="bg-white dark:bg-[#132232] rounded-t-[24px] border-t border-[#E2E8F0] dark:border-[#24394E] shadow-[0_-4px_16px_rgba(23,59,87,0.08)] dark:shadow-none px-4 pt-3.5 pb-4 shrink-0">
        <div className="text-xs font-semibold text-[#718096] dark:text-[#94A3B8] mb-2">
          Nearby Stops ({stops.length})
        </div>

        <div className="flex items-center gap-2 overflow-x-auto pb-2">
          {stops.map((stop) => {
            const isSelected = stop.id === pendingStopId;
            return (
              <button
                key={stop.id}
                type="button"
                onClick={() => setPendingStopId(stop.id)}
                className={`px-3 py-2 min-h-[40px] rounded-xl text-[13px] font-semibold border whitespace-nowrap shrink-0 transition-all cursor-pointer ${
                  isSelected
                    ? 'bg-[#2878A5] dark:bg-[#3A92C2] text-white border-[#2878A5] dark:border-[#3A92C2]'
                    : 'bg-[#F0F4F8] dark:bg-[#1A2D42] text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E] hover:border-[#2878A5]/50'
                }`}
              >
                {stop.name}
              </button>
            );
          })}
        </div>

        <div className="mt-2 px-3.5 py-3 rounded-[14px] bg-[#F0F4F8] dark:bg-[#1A2D42] flex items-center gap-2.5">
          {pendingStop ? (
            <MapPin className="w-5 h-5 text-[#2878A5] dark:text-[#5EB0DE] shrink-0" />
          ) : (
            <Hand className="w-5 h-5 text-[#718096] dark:text-[#94A3B8] shrink-0" />
          )}
          <div className="min-w-0 flex-1">
            <div
              className={`text-[15px] font-bold truncate ${
                pendingStop
                  ? 'text-[#173B57] dark:text-[#F1F5F9]'
                  : 'text-[#718096] dark:text-[#94A3B8]'
              }`}
            >
              {pendingStop ? pendingStop.name : 'Tap a stop marker on the map'}
            </div>
            {pendingStop && (
              <div className="text-xs text-[#718096] dark:text-[#94A3B8] truncate">
                {pendingStop.landmark} · {pendingStop.distanceLabel}
              </div>
            )}
          </div>
        </div>

        <button
          type="button"
          disabled={!pendingStopId}
          onClick={() => pendingStopId && onSaveStop(pendingStopId)}
          className="mt-3.5 w-full min-h-[50px] rounded-[14px] bg-[#173B57] dark:bg-[#3A92C2] text-white text-[15px] font-semibold hover:bg-[#215176] dark:hover:bg-[#2E7FA9] active:scale-[0.985] transition-all cursor-pointer disabled:bg-[#E2E8F0] dark:disabled:bg-[#24394E] disabled:text-[#718096] dark:disabled:text-[#64748B] disabled:cursor-not-allowed"
        >
          Save Stop
        </button>
      </div>
    </div>
  );
}
