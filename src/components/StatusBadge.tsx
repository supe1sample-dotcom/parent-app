import React from 'react';
import {
  Bus,
  CheckCircle2,
  Home,
  Navigation,
  PauseCircle,
  XCircle,
} from 'lucide-react';
import { BusRunningStatus, StudentAttendanceStatus } from '../types/parentApp';

export function StudentStatusBadge({
  status,
  compact = false,
}: {
  status: StudentAttendanceStatus;
  compact?: boolean;
}) {
  const styles = {
    Picked: {
      bg: 'bg-[#ECFDF5] dark:bg-[#123225]',
      text: 'text-[#16A34A] dark:text-[#4ADE80]',
      border: 'border-[#BBF7D0] dark:border-[#1F533C]',
      Icon: CheckCircle2,
    },
    Dropped: {
      bg: 'bg-[#EFF6FF] dark:bg-[#142D44]',
      text: 'text-[#2878A5] dark:text-[#60B4E8]',
      border: 'border-[#BFDBFE] dark:border-[#234D73]',
      Icon: Home,
    },
    Absent: {
      bg: 'bg-[#FEF2F2] dark:bg-[#381A1D]',
      text: 'text-[#DC2626] dark:text-[#F87171]',
      border: 'border-[#FECACA] dark:border-[#63292F]',
      Icon: XCircle,
    },
  }[status];

  const Icon = styles.Icon;

  return (
    <span
      className={`inline-flex items-center gap-1.5 rounded-[10px] border font-semibold whitespace-nowrap shrink-0 ${styles.bg} ${styles.text} ${styles.border} ${
        compact ? 'px-2 py-1 text-[11.5px]' : 'px-2.5 py-1.5 text-xs'
      }`}
    >
      <Icon className={compact ? 'w-3.5 h-3.5' : 'w-4 h-4'} />
      <span>{status}</span>
    </span>
  );
}

export function BusStatusBadge({
  status,
  isApproaching = false,
  compact = false,
}: {
  status: BusRunningStatus;
  isApproaching?: boolean;
  compact?: boolean;
}) {
  if (status === 'Bus Not Running') {
    return (
      <span
        className={`inline-flex items-center gap-1.5 rounded-[10px] border border-[#E2E8F0] dark:border-[#24394E] bg-[#F0F4F8] dark:bg-[#1A2D42] text-[#718096] dark:text-[#94A3B8] font-semibold whitespace-nowrap shrink-0 ${
          compact ? 'px-2 py-1 text-[11.5px]' : 'px-2.5 py-1.5 text-xs'
        }`}
      >
        <PauseCircle className={compact ? 'w-3.5 h-3.5' : 'w-4 h-4'} />
        <span>Bus Not Running</span>
      </span>
    );
  }

  if (isApproaching) {
    return (
      <span
        className={`inline-flex items-center gap-1.5 rounded-[10px] border border-[#FDE68A] dark:border-[#5C421A] bg-[#FFFBEB] dark:bg-[#332611] text-[#D97706] dark:text-[#FBBF24] font-semibold whitespace-nowrap shrink-0 ${
          compact ? 'px-2 py-1 text-[11.5px]' : 'px-2.5 py-1.5 text-xs'
        }`}
      >
        <Navigation className={compact ? 'w-3.5 h-3.5' : 'w-4 h-4'} />
        <span>Approaching</span>
      </span>
    );
  }

  return (
    <span
      className={`inline-flex items-center gap-1.5 rounded-[10px] border border-[#BBF7D0] dark:border-[#1F533C] bg-[#ECFDF5] dark:bg-[#123225] text-[#16A34A] dark:text-[#4ADE80] font-semibold whitespace-nowrap shrink-0 ${
        compact ? 'px-2 py-1 text-[11.5px]' : 'px-2.5 py-1.5 text-xs'
      }`}
    >
      <Bus className={compact ? 'w-3.5 h-3.5' : 'w-4 h-4'} />
      <span>Bus Running</span>
    </span>
  );
}
