import React from 'react';
import {
  ArrowLeft,
  CheckCircle2,
  Home,
  Navigation,
  PlayCircle,
  UserX,
} from 'lucide-react';
import {
  ChildNotificationPreferences,
  ChildStudent,
  NEAR_STOP_INTERVAL_OPTIONS,
} from '../types/parentApp';
import { ChildSelector } from '../components/ChildSelector';
import { AppStateCard, LoadingStateView } from '../components/AppStateViews';
import { SoothingScrollArea } from '../components/SoothingScrollArea';

function AnimatedSwitch({ checked }: { checked: boolean }) {
  return (
    <span
      className={`w-[50px] h-[30px] p-[3px] rounded-full transition-colors duration-200 flex items-center shrink-0 ${
        checked
          ? 'bg-[#173B57] dark:bg-[#3A92C2]'
          : 'bg-[#E2E8F0] dark:bg-[#24394E]'
      }`}
    >
      <span
        className={`w-6 h-6 rounded-full bg-white shadow-sm transition-transform duration-200 ${
          checked ? 'translate-x-[20px]' : 'translate-x-0'
        }`}
      />
    </span>
  );
}

export function NotificationSettingsScreen({
  childrenList,
  selectedChildId,
  preferences,
  isLoading,
  onBack,
  onSelectChild,
  onUpdatePreferences,
}: {
  childrenList: ChildStudent[];
  selectedChildId: string | null;
  preferences: ChildNotificationPreferences | null;
  isLoading: boolean;
  onBack: () => void;
  onSelectChild: (childId: string) => void;
  onUpdatePreferences: (prefs: ChildNotificationPreferences) => void;
}) {
  const toggleRows: Array<{
    key: keyof Omit<
      ChildNotificationPreferences,
      'childId' | 'nearStopMinutes'
    >;
    title: string;
    subtitle: string;
    Icon: React.ComponentType<{ className?: string }>;
  }> = [
    {
      key: 'busStarted',
      title: 'Bus Started',
      subtitle: 'Alert when the morning or afternoon trip begins',
      Icon: PlayCircle,
    },
    {
      key: 'busNearStop',
      title: 'Bus Near Stop',
      subtitle: `Notify when bus is ${
        preferences?.nearStopMinutes ?? 10
      } minutes away`,
      Icon: Navigation,
    },
    {
      key: 'studentPicked',
      title: 'Student Picked',
      subtitle: 'Notify when child boards the school bus',
      Icon: CheckCircle2,
    },
    {
      key: 'studentDropped',
      title: 'Student Dropped',
      subtitle: 'Notify when child is dropped at stop or school',
      Icon: Home,
    },
    {
      key: 'studentAbsent',
      title: 'Student Absent',
      subtitle: 'Alert if child is marked absent for a trip',
      Icon: UserX,
    },
  ];

  return (
    <div className="flex flex-col h-full bg-[#F4F7FA] dark:bg-[#0B1520]">
      <header className="bg-[#173B57] dark:bg-[#132E47] text-white px-2 py-2.5 flex items-center gap-2 shrink-0">
        <button
          type="button"
          onClick={onBack}
          aria-label="Back to Settings"
          className="w-12 h-12 rounded-xl flex items-center justify-center hover:bg-[#215176] dark:hover:bg-[#1E4466] active:scale-95 transition-all cursor-pointer shrink-0"
        >
          <ArrowLeft className="w-5 h-5" />
        </button>
        <div className="flex-1 min-w-0">
          <h1 className="text-[17px] font-bold truncate">
            Notification Settings
          </h1>
        </div>
      </header>

      <SoothingScrollArea className="px-4 pt-4 pb-7 space-y-4">
        {isLoading ? (
          <LoadingStateView message="Loading notification rules..." />
        ) : childrenList.length === 0 ? (
          <AppStateCard variant="noChildren" />
        ) : (
          <div className="space-y-3.5">
            <ChildSelector
              label="Select student for notification preferences"
              childrenList={childrenList}
              selectedChildId={selectedChildId}
              onChange={onSelectChild}
            />
            {preferences && (
              <div className="bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] divide-y divide-[#EDF2F7] dark:divide-[#1E3246] overflow-hidden">
                {toggleRows.map(({ key, title, subtitle, Icon }) => {
                  const checked = preferences[key];
                  return (
                    <div key={key}>
                      <button
                        type="button"
                        role="switch"
                        aria-checked={checked}
                        onClick={() =>
                          onUpdatePreferences({
                            ...preferences,
                            [key]: !checked,
                          })
                        }
                        className="w-full min-h-[56px] px-4 py-3 flex items-center gap-3 text-left hover:bg-[#F8FAFC] dark:hover:bg-[#1A2D42]/60 transition-colors cursor-pointer"
                      >
                        <div className="w-9 h-9 rounded-[10px] bg-[#EAF0F5] dark:bg-[#1A334A] text-[#173B57] dark:text-[#E2ECF5] flex items-center justify-center shrink-0">
                          <Icon className="w-5 h-5" />
                        </div>
                        <div className="flex-1 min-w-0">
                          <div className="text-[14.5px] font-semibold text-[#263746] dark:text-[#F1F5F9]">
                            {title}
                          </div>
                          <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                            {subtitle}
                          </div>
                        </div>
                        <AnimatedSwitch checked={checked} />
                      </button>

                      {key === 'busNearStop' && checked && (
                        <div className="bg-[#F0F4F8] dark:bg-[#1A2D42] px-4 pt-2.5 pb-3.5 border-t border-[#EDF2F7] dark:border-[#24394E]">
                          <div className="text-xs font-semibold text-[#173B57] dark:text-[#E2ECF5] mb-2">
                            Alert me when bus is within:
                          </div>
                          <div className="flex flex-wrap gap-2">
                            {NEAR_STOP_INTERVAL_OPTIONS.map((mins) => {
                              const active = preferences.nearStopMinutes === mins;
                              return (
                                <button
                                  key={mins}
                                  type="button"
                                  onClick={() =>
                                    onUpdatePreferences({
                                      ...preferences,
                                      nearStopMinutes: mins,
                                    })
                                  }
                                  className={`px-3 py-1.5 min-h-[36px] rounded-[10px] text-xs font-semibold border transition-colors cursor-pointer ${
                                    active
                                      ? 'bg-[#2878A5] dark:bg-[#3A92C2] text-white border-[#2878A5] dark:border-[#3A92C2]'
                                      : 'bg-white dark:bg-[#132232] text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E] hover:border-[#2878A5]/50'
                                  }`}
                                >
                                  {mins} min
                                </button>
                              );
                            })}
                          </div>
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            )}
          </div>
        )}
      </SoothingScrollArea>
    </div>
  );
}
