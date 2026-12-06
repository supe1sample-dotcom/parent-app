import React from 'react';
import { Bell, ChevronRight, Moon, Sun } from 'lucide-react';
import { ChildStudent, ParentProfile } from '../types/parentApp';
import { BusStatusBadge, StudentStatusBadge } from '../components/StatusBadge';
import { AppStateCard, LoadingStateView } from '../components/AppStateViews';
import { SoothingScrollArea } from '../components/SoothingScrollArea';

function getGreeting(): string {
  const hour = new Date().getHours();
  if (hour < 12) return 'Good Morning';
  if (hour < 17) return 'Good Afternoon';
  return 'Good Evening';
}

export function HomeScreen({
  parent,
  childrenList,
  unreadCount,
  isLoading,
  errorMessage,
  onRetry,
  onOpenProfile,
  onOpenNotifications,
  onOpenChildDetails,
}: {
  parent: ParentProfile;
  childrenList: ChildStudent[];
  unreadCount: number;
  isLoading: boolean;
  errorMessage: string | null;
  onRetry: () => void;
  onOpenProfile: () => void;
  onOpenNotifications: () => void;
  onOpenChildDetails: (childId: string) => void;
}) {
  return (
    <div className="flex flex-col h-full bg-[#F4F7FA] dark:bg-[#0B1520]">
      {/* Deep Navy Header */}
      <header className="bg-[#173B57] dark:bg-[#132E47] text-white rounded-b-[24px] px-4 pt-4 pb-5 shrink-0">
        <div className="flex items-center gap-3">
          <button
            type="button"
            onClick={onOpenProfile}
            aria-label="Open parent profile settings"
            className="w-12 h-12 rounded-full bg-[#215176] dark:bg-[#1E4466] border border-[#C5D5E4]/40 flex items-center justify-center font-bold text-base shrink-0 hover:bg-[#28608B] active:scale-95 transition-all cursor-pointer"
          >
            {parent.initials}
          </button>
          <div className="flex-1 min-w-0">
            <p className="text-[13px] font-medium text-[#C5D5E4] truncate">
              {getGreeting()}
            </p>
            <h1 className="text-[20px] font-bold text-white tracking-tight truncate">
              {parent.name}
            </h1>
          </div>
          <button
            type="button"
            onClick={onOpenNotifications}
            aria-label={
              unreadCount > 0
                ? `Notifications, ${unreadCount} unread`
                : 'Notifications'
            }
            className="relative w-12 h-12 rounded-[14px] bg-[#215176] dark:bg-[#1E4466] flex items-center justify-center hover:bg-[#28608B] active:scale-95 transition-all cursor-pointer shrink-0"
          >
            <Bell className="w-5 h-5 text-white" />
            {unreadCount > 0 && (
              <span className="absolute top-1.5 right-1.5 min-w-[17px] h-[17px] px-1 rounded-full bg-[#D97706] border-[1.5px] border-[#173B57] dark:border-[#132E47] text-[10px] font-bold text-white flex items-center justify-center tabular-nums">
                {unreadCount}
              </span>
            )}
          </button>
        </div>
      </header>

      {/* Body */}
      <SoothingScrollArea className="px-4 pt-4 pb-6">
        {isLoading ? (
          <LoadingStateView />
        ) : errorMessage ? (
          <AppStateCard
            variant="apiFailure"
            message={errorMessage}
            onAction={onRetry}
          />
        ) : childrenList.length === 0 ? (
          <AppStateCard variant="noChildren" onAction={onRetry} />
        ) : (
          <>
            <div className="flex items-center justify-between mb-3">
              <h2 className="text-[18px] font-bold text-[#173B57] dark:text-[#E2ECF5]">
                My Children ({childrenList.length})
              </h2>
              <span className="text-xs font-medium text-[#718096] dark:text-[#94A3B8]">
                Tap card for live map
              </span>
            </div>

            <div className="space-y-3.5">
              {childrenList.map((child) => {
                const isApproaching =
                  child.busStatus === 'Bus Running' &&
                  child.etaMinutes !== null &&
                  child.etaMinutes <= 5;
                const etaCompact =
                  child.busStatus === 'Bus Running' && child.etaMinutes !== null
                    ? `${String(child.etaMinutes).padStart(2, '0')} min`
                    : '--';

                return (
                  <button
                    key={child.id}
                    type="button"
                    onClick={() => onOpenChildDetails(child.id)}
                    className="w-full text-left bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] p-4 shadow-[0_6px_16px_rgba(23,59,87,0.06)] dark:shadow-none hover:border-[#2878A5]/50 dark:hover:border-[#3A92C2]/60 active:scale-[0.985] transition-all cursor-pointer block"
                  >
                    {/* Top row */}
                    <div className="flex items-start gap-3">
                      <div className="w-11 h-11 rounded-full bg-[#EAF0F5] dark:bg-[#1A334A] text-[#173B57] dark:text-[#E2ECF5] font-bold text-[15px] flex items-center justify-center shrink-0">
                        {child.avatarInitials}
                      </div>
                      <div className="flex-1 min-w-0">
                        <div className="text-base font-bold text-[#263746] dark:text-[#F1F5F9] truncate">
                          {child.name}
                        </div>
                        <div className="text-[13px] font-medium text-[#718096] dark:text-[#94A3B8] tabular-nums truncate">
                          {child.busNumber} · {child.vehicleNumber}
                        </div>
                      </div>
                      <StudentStatusBadge status={child.studentStatus} compact />
                    </div>

                    <div className="my-3.5 h-px bg-[#EDF2F7] dark:bg-[#1E3246]" />

                    {/* Bottom row: Blue Pickup/Drop tag + Bus Status + ETA + Chevron */}
                    <div className="flex items-center justify-between gap-2">
                      <div className="flex flex-wrap items-center gap-2">
                        <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-[10px] bg-[#2878A5] dark:bg-[#3A92C2] text-white text-[11.5px] font-semibold">
                          {child.tripType === 'Pickup' ? (
                            <Sun className="w-3.5 h-3.5" />
                          ) : (
                            <Moon className="w-3.5 h-3.5" />
                          )}
                          <span>{child.tripType}</span>
                        </span>
                        <BusStatusBadge
                          status={child.busStatus}
                          isApproaching={isApproaching}
                          compact
                        />
                      </div>
                      <div className="flex items-center gap-2 shrink-0">
                        <div className="text-right">
                          <div className="text-[11px] font-medium text-[#718096] dark:text-[#94A3B8]">
                            ETA
                          </div>
                          <div
                            className={`text-base font-bold tabular-nums ${
                              isApproaching
                                ? 'text-[#D97706] dark:text-[#FBBF24]'
                                : 'text-[#173B57] dark:text-[#F1F5F9]'
                            }`}
                          >
                            {etaCompact}
                          </div>
                        </div>
                        <ChevronRight className="w-5 h-5 text-[#718096] dark:text-[#94A3B8]" />
                      </div>
                    </div>
                  </button>
                );
              })}
            </div>
          </>
        )}
      </SoothingScrollArea>
    </div>
  );
}
