import React, { useMemo } from 'react';
import { Calendar, CheckCircle2, ChevronDown, Home, XCircle } from 'lucide-react';
import {
  AttendanceMonthOption,
  AttendanceRecord,
  ChildStudent,
} from '../types/parentApp';
import { ChildSelector } from '../components/ChildSelector';
import { AppStateCard, LoadingStateView } from '../components/AppStateViews';
import { SoothingScrollArea } from '../components/SoothingScrollArea';

interface DailyGroup {
  dateLabel: string;
  pickupRecord?: AttendanceRecord;
  dropRecord?: AttendanceRecord;
}

export function AttendanceScreen({
  childrenList,
  selectedChildId,
  months,
  selectedMonthKey,
  records,
  isLoading,
  onSelectChild,
  onSelectMonth,
}: {
  childrenList: ChildStudent[];
  selectedChildId: string | null;
  months: AttendanceMonthOption[];
  selectedMonthKey: string;
  records: AttendanceRecord[];
  isLoading: boolean;
  onSelectChild: (childId: string) => void;
  onSelectMonth: (monthKey: string) => void;
}) {
  const selectedChild =
    childrenList.find((c) => c.id === selectedChildId) ?? childrenList[0];

  const selectedMonth =
    months.find((m) => m.key === selectedMonthKey) ?? months[0];

  const grouped = useMemo<DailyGroup[]>(() => {
    const byDate = new Map<string, DailyGroup>();
    for (const rec of records) {
      const existing = byDate.get(rec.dateLabel) ?? {
        dateLabel: rec.dateLabel,
      };
      if (rec.tripType === 'Pickup') {
        existing.pickupRecord = rec;
      } else {
        existing.dropRecord = rec;
      }
      byDate.set(rec.dateLabel, existing);
    }
    return Array.from(byDate.values());
  }, [records]);

  return (
    <div className="flex flex-col h-full bg-[#F4F7FA] dark:bg-[#0B1520]">
      <header className="bg-[#173B57] dark:bg-[#132E47] text-white rounded-b-[24px] px-4 pt-4 pb-5 shrink-0">
        <h1 className="text-[20px] font-bold tracking-tight">
          Attendance History
        </h1>
        <p className="text-[13px] text-[#C5D5E4] mt-0.5">
          Daily pickup and drop logs by student
        </p>
      </header>

      <SoothingScrollArea className="px-4 pt-4 pb-6">
        {isLoading ? (
          <LoadingStateView message="Loading attendance..." />
        ) : childrenList.length === 0 ? (
          <AppStateCard variant="noChildren" />
        ) : (
          <>
            <ChildSelector
              label="Select student for attendance"
              childrenList={childrenList}
              selectedChildId={selectedChildId}
              onChange={onSelectChild}
            />

            {/* Small compact month selector box below student selection */}
            <div className="mt-3 flex items-center justify-between gap-3">
              <span className="text-xs font-semibold text-[#718096] dark:text-[#94A3B8]">
                {grouped.length} school days
              </span>

              <div className="relative inline-flex items-center bg-white dark:bg-[#132232] rounded-[12px] border border-[#E2E8F0] dark:border-[#24394E] shadow-[0_2px_8px_rgba(23,59,87,0.05)] dark:shadow-none min-h-[44px] px-3 gap-2">
                <Calendar className="w-4 h-4 text-[#2878A5] dark:text-[#5EB0DE] shrink-0 pointer-events-none" />
                <span className="text-[13px] font-semibold text-[#173B57] dark:text-[#E2ECF5] whitespace-nowrap pointer-events-none">
                  {selectedMonth?.label ?? 'Select Month'}
                </span>
                <ChevronDown className="w-4 h-4 text-[#718096] dark:text-[#94A3B8] shrink-0 pointer-events-none" />
                <select
                  aria-label="Select attendance month"
                  value={selectedMonth?.key ?? selectedMonthKey}
                  onChange={(e) => onSelectMonth(e.target.value)}
                  className="absolute inset-0 w-full h-full opacity-0 cursor-pointer bg-white dark:bg-[#132232] text-[#263746] dark:text-[#F1F5F9]"
                >
                  {months.map((m) => (
                    <option key={m.key} value={m.key}>
                      {m.label}
                    </option>
                  ))}
                </select>
              </div>
            </div>

            {grouped.length === 0 ? (
              <div className="mt-4">
                <AppStateCard
                  variant="noAttendance"
                  studentName={selectedChild?.name}
                />
              </div>
            ) : (
              <div className="mt-4 bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] shadow-[0_4px_12px_rgba(23,59,87,0.05)] dark:shadow-none overflow-hidden">
                {/* Table Header */}
                <div className="bg-[#F0F4F8] dark:bg-[#1A2D42] px-4 py-3 grid grid-cols-10 items-center border-b border-[#E2E8F0] dark:border-[#24394E] text-xs font-bold text-[#173B57] dark:text-[#E2ECF5]">
                  <div className="col-span-3">Date</div>
                  <div className="col-span-7">Status &amp; Time</div>
                </div>

                <div className="divide-y divide-[#EDF2F7] dark:divide-[#1E3246]">
                  {grouped.map((group) => {
                    const pickup = group.pickupRecord;
                    const drop = group.dropRecord;
                    return (
                      <div
                        key={group.dateLabel}
                        className="px-4 py-3.5 grid grid-cols-10 items-center gap-2"
                      >
                        <div className="col-span-3 text-[13.5px] font-bold text-[#263746] dark:text-[#F1F5F9] tabular-nums">
                          {group.dateLabel}
                        </div>

                        <div className="col-span-7 flex flex-wrap items-start gap-4">
                          {pickup && (
                            <div className="flex flex-col items-center">
                              <span
                                className={`inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-[10px] text-xs font-semibold ${
                                  pickup.status === 'Absent'
                                    ? 'bg-[#FEF2F2] dark:bg-[#381A1D] text-[#DC2626] dark:text-[#F87171]'
                                    : 'bg-[#ECFDF5] dark:bg-[#123225] text-[#16A34A] dark:text-[#4ADE80]'
                                }`}
                              >
                                {pickup.status === 'Absent' ? (
                                  <XCircle className="w-4 h-4" />
                                ) : (
                                  <CheckCircle2 className="w-4 h-4" />
                                )}
                                <span>
                                  {pickup.status === 'Absent'
                                    ? 'Absent'
                                    : 'Picked'}
                                </span>
                              </span>
                              <span
                                className={`mt-1 text-[11.5px] tabular-nums font-medium ${
                                  pickup.timeLabel === '--'
                                    ? 'text-[#718096] dark:text-[#94A3B8]'
                                    : 'text-[#263746] dark:text-[#F1F5F9]'
                                }`}
                              >
                                {pickup.timeLabel}
                              </span>
                            </div>
                          )}

                          {drop ? (
                            <div className="flex flex-col items-center">
                              <span
                                className={`inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-[10px] text-xs font-semibold ${
                                  drop.status === 'Absent'
                                    ? 'bg-[#FEF2F2] dark:bg-[#381A1D] text-[#DC2626] dark:text-[#F87171]'
                                    : 'bg-[#EFF6FF] dark:bg-[#142D44] text-[#2878A5] dark:text-[#60B4E8]'
                                }`}
                              >
                                {drop.status === 'Absent' ? (
                                  <XCircle className="w-4 h-4" />
                                ) : (
                                  <Home className="w-4 h-4" />
                                )}
                                <span>
                                  {drop.status === 'Absent'
                                    ? 'Absent'
                                    : 'Dropped'}
                                </span>
                              </span>
                              <span
                                className={`mt-1 text-[11.5px] tabular-nums font-medium ${
                                  drop.timeLabel === '--'
                                    ? 'text-[#718096] dark:text-[#94A3B8]'
                                    : 'text-[#263746] dark:text-[#F1F5F9]'
                                }`}
                              >
                                {drop.timeLabel}
                              </span>
                            </div>
                          ) : pickup && pickup.status === 'Picked' ? (
                            <div className="flex flex-col items-center">
                              <span className="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-[10px] text-xs font-semibold bg-[#F0F4F8] dark:bg-[#1A2D42] text-[#718096] dark:text-[#94A3B8]">
                                <Home className="w-4 h-4" />
                                <span>Drop</span>
                              </span>
                              <span className="mt-1 text-[11.5px] tabular-nums font-medium text-[#718096] dark:text-[#94A3B8]">
                                --
                              </span>
                            </div>
                          ) : null}
                        </div>
                      </div>
                    );
                  })}
                </div>
              </div>
            )}
          </>
        )}
      </SoothingScrollArea>
    </div>
  );
}
