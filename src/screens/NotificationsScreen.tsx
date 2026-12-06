import React, { useRef } from 'react';
import {
  ArrowLeft,
  Bus,
  CheckCircle2,
  Home,
  Navigation,
  XCircle,
} from 'lucide-react';
import { AppNotification, NotificationCategory } from '../types/parentApp';
import { AppStateCard } from '../components/AppStateViews';
import { SoothingScrollArea } from '../components/SoothingScrollArea';

export function NotificationsScreen({
  notifications,
  unreadCount,
  onBack,
  onToggleRead,
  onMarkSeenIdsRead,
  onMarkAllRead,
}: {
  notifications: AppNotification[];
  unreadCount: number;
  onBack: () => void;
  onToggleRead: (id: string) => void;
  onMarkSeenIdsRead: (ids: string[]) => void;
  onMarkAllRead: () => void;
}) {
  const manuallyKeptUnreadRef = useRef<Set<string>>(new Set());

  const handleBack = () => {
    const idsToMarkRead = notifications
      .filter((n) => !n.isRead && !manuallyKeptUnreadRef.current.has(n.id))
      .map((n) => n.id);
    if (idsToMarkRead.length > 0) {
      onMarkSeenIdsRead(idsToMarkRead);
    }
    onBack();
  };

  const getCategoryMeta = (category: NotificationCategory) => {
    switch (category) {
      case 'busStarted':
        return {
          Icon: Bus,
          text: 'text-[#2878A5] dark:text-[#5EB0DE]',
          bg: 'bg-[#E8F3FA] dark:bg-[#16324A]',
        };
      case 'busNearStop':
        return {
          Icon: Navigation,
          text: 'text-[#D97706] dark:text-[#FBBF24]',
          bg: 'bg-[#FFFBEB] dark:bg-[#332611]',
        };
      case 'studentPicked':
        return {
          Icon: CheckCircle2,
          text: 'text-[#16A34A] dark:text-[#4ADE80]',
          bg: 'bg-[#ECFDF5] dark:bg-[#123225]',
        };
      case 'studentDropped':
        return {
          Icon: Home,
          text: 'text-[#2878A5] dark:text-[#60B4E8]',
          bg: 'bg-[#EFF6FF] dark:bg-[#142D44]',
        };
      case 'studentAbsent':
        return {
          Icon: XCircle,
          text: 'text-[#DC2626] dark:text-[#F87171]',
          bg: 'bg-[#FEF2F2] dark:bg-[#381A1D]',
        };
    }
  };

  return (
    <div className="flex flex-col h-full bg-[#F4F7FA] dark:bg-[#0B1520]">
      <header className="bg-[#173B57] dark:bg-[#132E47] text-white px-2 py-2.5 flex items-center gap-2 shrink-0">
        <button
          type="button"
          onClick={handleBack}
          aria-label="Back"
          className="w-12 h-12 rounded-xl flex items-center justify-center hover:bg-[#215176] dark:hover:bg-[#1E4466] active:scale-[0.94] cursor-pointer shrink-0"
        >
          <ArrowLeft className="w-5 h-5" />
        </button>
        <h1 className="flex-1 text-[17px] font-bold">Notifications</h1>
        {unreadCount > 0 && (
          <button
            type="button"
            onClick={() => {
              manuallyKeptUnreadRef.current.clear();
              onMarkAllRead();
            }}
            className="min-h-[44px] px-3 text-xs font-semibold text-white hover:bg-[#215176] dark:hover:bg-[#1E4466] active:scale-[0.96] rounded-xl cursor-pointer"
          >
            Mark all read
          </button>
        )}
      </header>

      <SoothingScrollArea className="px-4 pt-4 pb-6 space-y-3">
        {notifications.length === 0 ? (
          <AppStateCard variant="noNotifications" />
        ) : (
          notifications.map((item) => {
            const { Icon, text, bg } = getCategoryMeta(item.category);
            const isUnread = !item.isRead;
            return (
              <button
                key={item.id}
                type="button"
                onClick={() => {
                  if (item.isRead) {
                    manuallyKeptUnreadRef.current.add(item.id);
                  } else {
                    manuallyKeptUnreadRef.current.delete(item.id);
                  }
                  onToggleRead(item.id);
                }}
                className={`w-full text-left rounded-[18px] border p-3.5 flex items-start gap-3 active:scale-[0.985] cursor-pointer ${
                  isUnread
                    ? 'bg-[#E8F3FA]/55 dark:bg-[#16324A]/65 border-[#2878A5]/35 dark:border-[#3A92C2]/50'
                    : 'bg-white dark:bg-[#132232] border-[#E2E8F0] dark:border-[#24394E]'
                }`}
              >
                <div
                  className={`w-11 h-11 rounded-[12px] flex items-center justify-center shrink-0 ${bg} ${text}`}
                >
                  <Icon className="w-5 h-5" />
                </div>
                <div className="flex-1 min-w-0">
                  <div className="flex items-start justify-between gap-2">
                    <div className="text-[14.5px] font-bold text-[#173B57] dark:text-[#F1F5F9]">
                      {item.title}
                    </div>
                    {isUnread && (
                      <span className="mt-1.5 w-2.5 h-2.5 rounded-full bg-[#2878A5] dark:bg-[#5EB0DE] shrink-0" />
                    )}
                  </div>
                  <p className="text-[13px] text-[#718096] dark:text-[#94A3B8] mt-1 leading-snug">
                    {item.description}
                  </p>
                  <p className="text-xs text-[#718096] dark:text-[#94A3B8] mt-1.5">
                    {item.timeAgo}
                  </p>
                </div>
              </button>
            );
          })
        )}
      </SoothingScrollArea>
    </div>
  );
}
