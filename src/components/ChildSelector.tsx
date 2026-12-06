import React from 'react';
import { ChevronDown } from 'lucide-react';
import { ChildStudent } from '../types/parentApp';

export function ChildSelector({
  childrenList,
  selectedChildId,
  onChange,
  label = 'Select Student',
}: {
  childrenList: ChildStudent[];
  selectedChildId: string | null;
  onChange: (childId: string) => void;
  label?: string;
}) {
  if (childrenList.length === 0) return null;

  const selected =
    childrenList.find((c) => c.id === selectedChildId) ?? childrenList[0];

  return (
    <div className="relative bg-white dark:bg-[#132232] rounded-[14px] border border-[#E2E8F0] dark:border-[#24394E] shadow-[0_3px_10px_rgba(23,59,87,0.06)] dark:shadow-none">
      <div className="flex items-center gap-3 px-3.5 py-2.5 pointer-events-none">
        <div className="w-9 h-9 rounded-full bg-[#EAF0F5] dark:bg-[#1A334A] text-[#173B57] dark:text-[#E2ECF5] font-bold text-xs flex items-center justify-center shrink-0">
          {selected.avatarInitials}
        </div>
        <div className="flex-1 min-w-0">
          <div className="text-[14.5px] font-bold text-[#263746] dark:text-[#F1F5F9] truncate">
            {selected.name}
          </div>
          <div className="text-xs text-[#718096] dark:text-[#94A3B8] truncate">
            {selected.busNumber} · {selected.gradeSection}
          </div>
        </div>
        <ChevronDown className="w-5 h-5 text-[#173B57] dark:text-[#E2ECF5] shrink-0" />
      </div>
      <select
        aria-label={label}
        value={selected.id}
        onChange={(e) => onChange(e.target.value)}
        className="absolute inset-0 w-full h-full opacity-0 cursor-pointer bg-white dark:bg-[#132232] text-[#263746] dark:text-[#F1F5F9]"
      >
        {childrenList.map((child) => (
          <option key={child.id} value={child.id}>
            {child.name} ({child.busNumber})
          </option>
        ))}
      </select>
    </div>
  );
}
