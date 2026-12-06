import React from 'react';
import {
  CloudOff,
  Compass,
  LocateOff,
  MapPinOff,
  NotebookPen,
  Users,
  BellOff,
} from 'lucide-react';

export function LoadingStateView({
  message = "Loading your children's buses...",
}: {
  message?: string;
}) {
  return (
    <div className="p-5 flex flex-col items-center justify-center animate-pulse">
      <div className="w-9 h-9 rounded-full border-[3px] border-[#2878A5]/25 border-t-[#2878A5] dark:border-[#3A92C2]/30 dark:border-t-[#5EB0DE] animate-spin mb-3" />
      <p className="text-[13px] text-[#718096] dark:text-[#94A3B8] mb-6">
        {message}
      </p>
      <div className="w-full space-y-3.5">
        <div className="h-24 w-full rounded-[18px] bg-white dark:bg-[#132232] border border-[#E2E8F0] dark:border-[#24394E]" />
        <div className="h-24 w-full rounded-[18px] bg-white dark:bg-[#132232] border border-[#E2E8F0] dark:border-[#24394E]" />
      </div>
    </div>
  );
}

export function AppStateCard({
  variant,
  studentName,
  message,
  onAction,
}: {
  variant:
    | 'noChildren'
    | 'noAttendance'
    | 'noNotifications'
    | 'noSelectedStop'
    | 'mapUnavailable'
    | 'trackingUnavailable'
    | 'apiFailure';
  studentName?: string;
  message?: string;
  onAction?: () => void;
}) {
  const config = {
    noChildren: {
      Icon: Users,
      title: 'No children linked',
      desc: 'Your account does not have any students linked to a school bus route yet. Contact your school transport office for assistance.',
      iconBg: 'bg-[#E8F3FA] dark:bg-[#16324A]',
      iconText: 'text-[#2878A5] dark:text-[#5EB0DE]',
      actionLabel: onAction ? 'Refresh' : undefined,
    },
    noAttendance: {
      Icon: NotebookPen,
      title: 'No attendance records',
      desc: studentName
        ? `No pickup or drop attendance entries have been recorded for ${studentName} yet.`
        : 'No attendance logs are available for the selected student yet.',
      iconBg: 'bg-[#E8F3FA] dark:bg-[#16324A]',
      iconText: 'text-[#2878A5] dark:text-[#5EB0DE]',
      actionLabel: undefined,
    },
    noNotifications: {
      Icon: BellOff,
      title: 'No notifications yet',
      desc: "You will receive real-time alerts here when your child's bus starts, approaches your stop, or records attendance.",
      iconBg: 'bg-[#E8F3FA] dark:bg-[#16324A]',
      iconText: 'text-[#2878A5] dark:text-[#5EB0DE]',
      actionLabel: undefined,
    },
    noSelectedStop: {
      Icon: MapPinOff,
      title: 'No selected stop',
      desc: 'Choose a pickup or drop-off stop to view route distance and estimated arrival times.',
      iconBg: 'bg-[#FFFBEB] dark:bg-[#332611]',
      iconText: 'text-[#D97706] dark:text-[#FBBF24]',
      actionLabel: onAction ? 'Select Stop' : undefined,
    },
    mapUnavailable: {
      Icon: Compass,
      title: 'Map unavailable',
      desc: 'The tracking map preview could not be rendered right now. You can still view ETA and student status below.',
      iconBg: 'bg-[#FFFBEB] dark:bg-[#332611]',
      iconText: 'text-[#D97706] dark:text-[#FBBF24]',
      actionLabel: onAction ? 'Reload Map' : undefined,
    },
    trackingUnavailable: {
      Icon: LocateOff,
      title: 'Tracking unavailable',
      desc: 'Live location updates are temporarily unavailable for this bus. Please check back shortly or contact the transport desk.',
      iconBg: 'bg-[#FFFBEB] dark:bg-[#332611]',
      iconText: 'text-[#D97706] dark:text-[#FBBF24]',
      actionLabel: undefined,
    },
    apiFailure: {
      Icon: CloudOff,
      title: 'Connection error',
      desc:
        message ??
        'Could not connect to the school bus service. Please check your internet connection and try again.',
      iconBg: 'bg-[#FEF2F2] dark:bg-[#381A1D]',
      iconText: 'text-[#DC2626] dark:text-[#F87171]',
      actionLabel: onAction ? 'Try Again' : undefined,
    },
  }[variant];

  const Icon = config.Icon;

  return (
    <div className="w-full bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] px-6 py-7 text-center flex flex-col items-center">
      <div
        className={`w-14 h-14 rounded-full flex items-center justify-center mb-4 ${config.iconBg} ${config.iconText}`}
      >
        <Icon className="w-7 h-7" />
      </div>
      <h3 className="text-base font-bold text-[#173B57] dark:text-[#F1F5F9] mb-2">
        {config.title}
      </h3>
      <p className="text-[13px] text-[#718096] dark:text-[#94A3B8] leading-relaxed max-w-[300px]">
        {config.desc}
      </p>
      {config.actionLabel && onAction && (
        <button
          type="button"
          onClick={onAction}
          className="mt-5 min-h-[48px] px-5 py-2.5 rounded-[14px] bg-[#173B57] dark:bg-[#3A92C2] text-white text-sm font-semibold hover:bg-[#215176] dark:hover:bg-[#2E7FA9] active:scale-[0.98] transition-all cursor-pointer"
        >
          {config.actionLabel}
        </button>
      )}
    </div>
  );
}
