import React, { useState } from 'react';
import {
  ArrowLeft,
  Clock,
  Edit3,
  MapPin,
  MapPinOff,
  Phone,
  RefreshCw,
  X,
} from 'lucide-react';
import { BusStop, ChildStudent } from '../types/parentApp';
import { DemoTrackingMap } from '../components/DemoTrackingMap';
import { BusStatusBadge, StudentStatusBadge } from '../components/StatusBadge';
import { AppStateCard } from '../components/AppStateViews';
import { SoothingScrollArea } from '../components/SoothingScrollArea';

export function BusDetailsScreen({
  child,
  stops,
  isMapAvailable,
  isRefreshingEta,
  onBack,
  onOpenStopSelection,
  onRefreshEta,
  onReloadMap,
  onShowToast,
}: {
  child: ChildStudent;
  stops: BusStop[];
  isMapAvailable: boolean;
  isRefreshingEta: boolean;
  onBack: () => void;
  onOpenStopSelection: () => void;
  onRefreshEta: () => void;
  onReloadMap: () => void;
  onShowToast: (msg: string) => void;
}) {
  const [fullScreenMapOpen, setFullScreenMapOpen] = useState(false);
  const [callTarget, setCallTarget] = useState<{
    role: 'Driver' | 'Conductor';
    name: string;
    phone: string;
  } | null>(null);

  const selectedStop = stops.find((s) => s.id === child.selectedStopId);
  const isRunning = child.busStatus === 'Bus Running';
  const isApproaching =
    isRunning && child.etaMinutes !== null && child.etaMinutes <= 5;

  const etaDisplay =
    isRunning && child.etaMinutes !== null
      ? `${String(child.etaMinutes).padStart(2, '0')} ${
          child.etaMinutes === 1 ? 'minute' : 'minutes'
        }`
      : 'Not Running';

  const statusSubtitle =
    child.studentStatus === 'Picked'
      ? `Boarded bus safely${child.statusTime ? ` at ${child.statusTime}` : ''}`
      : child.studentStatus === 'Dropped'
      ? `Dropped off safely${child.statusTime ? ` at ${child.statusTime}` : ''}`
      : `Student marked absent for today's ${child.tripType} trip`;

  return (
    <div className="flex flex-col h-full bg-[#F4F7FA] dark:bg-[#0B1520] relative">
      {/* App Bar: Student name + Bus number only */}
      <header className="bg-[#173B57] dark:bg-[#132E47] text-white px-2 py-2.5 flex items-center gap-2 shrink-0">
        <button
          type="button"
          onClick={onBack}
          aria-label="Back to Home"
          className="w-12 h-12 rounded-xl flex items-center justify-center hover:bg-[#215176] dark:hover:bg-[#1E4466] active:scale-95 transition-all cursor-pointer shrink-0"
        >
          <ArrowLeft className="w-5 h-5" />
        </button>
        <div className="flex-1 min-w-0">
          <h1 className="text-[16.5px] font-bold truncate">{child.name}</h1>
          <p className="text-xs text-[#C5D5E4] truncate">{child.busNumber}</p>
        </div>
      </header>

      {/* Scrollable Body */}
      <SoothingScrollArea className="px-4 pt-4 pb-7 space-y-4">
        {/* Selected Stop Container */}
        <button
          type="button"
          onClick={onOpenStopSelection}
          className="w-full text-left bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] px-3.5 py-3 shadow-[0_4px_12px_rgba(23,59,87,0.05)] dark:shadow-none hover:border-[#2878A5]/50 dark:hover:border-[#3A92C2]/60 active:scale-[0.985] transition-all cursor-pointer flex items-center gap-3"
        >
          <div
            className={`w-11 h-11 rounded-[12px] flex items-center justify-center shrink-0 ${
              selectedStop
                ? 'bg-[#E8F3FA] dark:bg-[#16324A] text-[#2878A5] dark:text-[#5EB0DE]'
                : 'bg-[#FFFBEB] dark:bg-[#332611] text-[#D97706] dark:text-[#FBBF24]'
            }`}
          >
            {selectedStop ? (
              <MapPin className="w-5 h-5" />
            ) : (
              <MapPinOff className="w-5 h-5" />
            )}
          </div>
          <div className="flex-1 min-w-0">
            <div className="text-[15px] font-bold text-[#173B57] dark:text-[#F1F5F9] truncate">
              {selectedStop
                ? `Selected Stop: ${selectedStop.name}`
                : 'No selected stop'}
            </div>
            <div className="text-xs text-[#718096] dark:text-[#94A3B8] truncate">
              {selectedStop
                ? selectedStop.landmark
                : 'Tap to choose your pickup or drop stop'}
            </div>
          </div>
          <div className="w-10 h-10 rounded-[10px] bg-[#EAF0F5] dark:bg-[#1A334A] text-[#173B57] dark:text-[#E2ECF5] flex items-center justify-center shrink-0">
            <Edit3 className="w-4 h-4" />
          </div>
        </button>

        {/* Map Panel (opens full screen when clicked) */}
        {!isMapAvailable ? (
          <AppStateCard variant="mapUnavailable" onAction={onReloadMap} />
        ) : !child.isTrackingAvailable ? (
          <AppStateCard variant="trackingUnavailable" />
        ) : (
          <DemoTrackingMap
            busNumber={child.busNumber}
            busStatus={child.busStatus}
            stops={stops}
            selectedStopId={child.selectedStopId}
            onMapClick={() => setFullScreenMapOpen(true)}
          />
        )}

        {/* ETA Section */}
        <div className="bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] p-4 shadow-[0_4px_12px_rgba(23,59,87,0.05)] dark:shadow-none flex items-center gap-3.5">
          <div className="w-12 h-12 rounded-[14px] bg-[#E8F3FA] dark:bg-[#16324A] text-[#2878A5] dark:text-[#5EB0DE] flex items-center justify-center shrink-0">
            <Clock className="w-6 h-6" />
          </div>
          <div className="flex-1 min-w-0">
            <div className="text-[13px] font-semibold text-[#718096] dark:text-[#94A3B8]">
              Estimated Arrival
            </div>
            {isRefreshingEta ? (
              <div className="flex items-center gap-2 py-1 text-sm font-semibold text-[#2878A5] dark:text-[#5EB0DE]">
                <span className="w-4 h-4 rounded-full border-2 border-[#2878A5]/30 border-t-[#2878A5] animate-spin" />
                <span>Updating demo ETA...</span>
              </div>
            ) : (
              <div
                className={`text-[22px] font-bold tabular-nums leading-tight ${
                  isApproaching
                    ? 'text-[#D97706] dark:text-[#FBBF24]'
                    : 'text-[#173B57] dark:text-[#F1F5F9]'
                }`}
              >
                {etaDisplay}
              </div>
            )}
            <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
              {isRunning
                ? 'Simulated demo ETA · Not live GPS'
                : 'ETA resumes when bus starts trip'}
            </div>
          </div>
          <button
            type="button"
            onClick={onRefreshEta}
            disabled={isRefreshingEta}
            aria-label="Refresh estimated arrival time"
            className="w-12 h-12 rounded-[14px] bg-[#EAF0F5] dark:bg-[#1A334A] text-[#173B57] dark:text-[#E2ECF5] flex items-center justify-center hover:bg-[#DCE6EF] dark:hover:bg-[#22425E] active:scale-95 transition-all cursor-pointer shrink-0 disabled:opacity-60"
          >
            <RefreshCw
              className={`w-5 h-5 ${isRefreshingEta ? 'animate-spin' : ''}`}
            />
          </button>
        </div>

        {/* Trip Status Card (includes Driver & Conductor with small calling buttons) */}
        <div className="bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] p-4">
          <div className="flex items-center justify-between gap-2">
            <h2 className="text-base font-bold text-[#173B57] dark:text-[#E2ECF5]">
              Trip Status
            </h2>
            <BusStatusBadge
              status={child.busStatus}
              isApproaching={isApproaching}
            />
          </div>
          <div className="my-3 h-px bg-[#EDF2F7] dark:bg-[#1E3246]" />
          <div className="grid grid-cols-2 gap-3.5">
            <div>
              <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                Bus Number
              </div>
              <div className="text-[13px] font-semibold text-[#263746] dark:text-[#F1F5F9] tabular-nums mt-0.5">
                {child.busNumber}
              </div>
            </div>
            <div>
              <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                Vehicle
              </div>
              <div className="text-[13px] font-semibold text-[#263746] dark:text-[#F1F5F9] tabular-nums mt-0.5 truncate">
                {child.vehicleNumber}
              </div>
            </div>
          </div>

          <div className="my-3 h-px bg-[#EDF2F7] dark:bg-[#1E3246]" />

          <div className="space-y-2.5">
            <div>
              <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                Driver
              </div>
              <div className="mt-0.5 flex items-center gap-2">
                <span className="text-[14px] font-semibold text-[#263746] dark:text-[#F1F5F9] truncate">
                  {child.driverName}
                </span>
                <button
                  type="button"
                  onClick={() =>
                    setCallTarget({
                      role: 'Driver',
                      name: child.driverName,
                      phone: child.driverPhone,
                    })
                  }
                  aria-label={`Call Driver ${child.driverName}`}
                  title={`Call ${child.driverName}`}
                  className="w-8 h-8 rounded-[10px] bg-[#E8F3FA] dark:bg-[#16324A] border border-[#2878A5]/30 dark:border-[#3A92C2]/40 text-[#2878A5] dark:text-[#5EB0DE] flex items-center justify-center hover:bg-[#D5EAF7] dark:hover:bg-[#1E4466] active:scale-95 transition-all cursor-pointer shrink-0"
                >
                  <Phone className="w-3.5 h-3.5" />
                </button>
              </div>
            </div>

            <div>
              <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                Conductor
              </div>
              <div className="mt-0.5 flex items-center gap-2">
                <span className="text-[14px] font-semibold text-[#263746] dark:text-[#F1F5F9] truncate">
                  {child.conductorName}
                </span>
                <button
                  type="button"
                  onClick={() =>
                    setCallTarget({
                      role: 'Conductor',
                      name: child.conductorName,
                      phone: child.conductorPhone,
                    })
                  }
                  aria-label={`Call Conductor ${child.conductorName}`}
                  title={`Call ${child.conductorName}`}
                  className="w-8 h-8 rounded-[10px] bg-[#E8F3FA] dark:bg-[#16324A] border border-[#2878A5]/30 dark:border-[#3A92C2]/40 text-[#2878A5] dark:text-[#5EB0DE] flex items-center justify-center hover:bg-[#D5EAF7] dark:hover:bg-[#1E4466] active:scale-95 transition-all cursor-pointer shrink-0"
                >
                  <Phone className="w-3.5 h-3.5" />
                </button>
              </div>
            </div>
          </div>
        </div>

        {/* Student Status Card */}
        <div className="bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] p-4 flex items-center justify-between gap-3">
          <div className="min-w-0">
            <h2 className="text-base font-bold text-[#173B57] dark:text-[#E2ECF5]">
              Student Status
            </h2>
            <p className="text-[13px] text-[#718096] dark:text-[#94A3B8] mt-1">
              {statusSubtitle}
            </p>
          </div>
          <StudentStatusBadge status={child.studentStatus} />
        </div>
      </SoothingScrollArea>

      {/* Call Confirmation Modal */}
      {callTarget && (
        <div className="absolute inset-0 z-50 bg-black/50 flex items-center justify-center p-4">
          <div className="w-full max-w-[340px] bg-white dark:bg-[#132232] rounded-[20px] border border-[#E2E8F0] dark:border-[#24394E] p-5 shadow-xl animate-page-enter">
            <div className="flex items-center gap-3 mb-3">
              <div className="w-10 h-10 rounded-[12px] bg-[#E8F3FA] dark:bg-[#16324A] text-[#2878A5] dark:text-[#5EB0DE] flex items-center justify-center shrink-0">
                <Phone className="w-5 h-5" />
              </div>
              <h3 className="text-[17px] font-bold text-[#173B57] dark:text-[#F1F5F9]">
                Call {callTarget.role}
              </h3>
            </div>
            <div className="text-[15px] font-bold text-[#263746] dark:text-[#F1F5F9]">
              {callTarget.name}
            </div>
            <div className="text-sm font-semibold text-[#2878A5] dark:text-[#5EB0DE] tabular-nums mt-0.5">
              {callTarget.phone}
            </div>
            <p className="text-xs text-[#718096] dark:text-[#94A3B8] mt-2.5 leading-relaxed">
              Demo call preview — direct phone dialing connects when Phase 2
              transport APIs are enabled.
            </p>
            <div className="mt-5 flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setCallTarget(null)}
                className="min-h-[44px] px-4 rounded-xl text-sm font-semibold text-[#2878A5] dark:text-[#5EB0DE] hover:bg-[#F0F4F8] dark:hover:bg-[#1A2D42] cursor-pointer"
              >
                Cancel
              </button>
              <button
                type="button"
                onClick={() => {
                  const target = callTarget;
                  setCallTarget(null);
                  onShowToast(
                    `Calling ${target.name} (${target.phone}) — Demo mode`
                  );
                }}
                className="min-h-[44px] px-4 rounded-xl bg-[#173B57] dark:bg-[#3A92C2] text-white text-sm font-semibold hover:bg-[#215176] dark:hover:bg-[#2E7FA9] inline-flex items-center gap-1.5 cursor-pointer"
              >
                <Phone className="w-4 h-4" />
                <span>Call (Demo)</span>
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Full-Screen Map Overlay when map is clicked */}
      {fullScreenMapOpen && isMapAvailable && child.isTrackingAvailable && (
        <div className="absolute inset-0 z-40 bg-[#F4F7FA] dark:bg-[#0B1520] flex flex-col animate-page-enter">
          <header className="bg-[#173B57] dark:bg-[#132E47] text-white px-2 py-2.5 flex items-center gap-2 shrink-0">
            <button
              type="button"
              onClick={() => setFullScreenMapOpen(false)}
              aria-label="Exit full-screen map"
              className="w-12 h-12 rounded-xl flex items-center justify-center hover:bg-[#215176] dark:hover:bg-[#1E4466] active:scale-95 transition-all cursor-pointer shrink-0"
            >
              <X className="w-5 h-5" />
            </button>
            <div className="flex-1 min-w-0">
              <h2 className="text-[16px] font-bold truncate">
                {child.name} · {child.busNumber}
              </h2>
              <p className="text-xs text-[#C5D5E4] truncate">
                {selectedStop
                  ? `Stop: ${selectedStop.name}`
                  : 'No stop selected'}
              </p>
            </div>
          </header>
          <div className="flex-1 p-3 min-h-0">
            <DemoTrackingMap
              busNumber={child.busNumber}
              busStatus={child.busStatus}
              stops={stops}
              selectedStopId={child.selectedStopId}
              className="h-full"
            />
          </div>
        </div>
      )}
    </div>
  );
}
