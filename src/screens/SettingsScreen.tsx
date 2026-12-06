import React, { useState } from 'react';
import {
  Bell,
  ChevronRight,
  FileText,
  HelpCircle,
  Info,
  LogOut,
  Moon,
  Shield,
  Sun,
} from 'lucide-react';
import { ParentProfile } from '../types/parentApp';
import { LoadingStateView } from '../components/AppStateViews';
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

export function SettingsScreen({
  profile,
  isDarkMode,
  isLoading,
  onToggleDarkMode,
  onOpenNotificationSettings,
  onShowToast,
}: {
  profile: ParentProfile;
  isDarkMode: boolean;
  isLoading: boolean;
  onToggleDarkMode: () => void;
  onOpenNotificationSettings: () => void;
  onShowToast: (msg: string) => void;
}) {
  const [infoDialog, setInfoDialog] = useState<{
    title: string;
    body: string;
  } | null>(null);
  const [logoutOpen, setLogoutOpen] = useState(false);

  return (
    <div className="flex flex-col h-full bg-[#F4F7FA] dark:bg-[#0B1520] relative">
      <header className="bg-[#173B57] dark:bg-[#132E47] text-white rounded-b-[24px] px-4 pt-4 pb-5 shrink-0">
        <h1 className="text-[20px] font-bold tracking-tight">Settings</h1>
        <p className="text-[13px] text-[#C5D5E4] mt-0.5">
          Account details &amp; app preferences
        </p>
      </header>

      <SoothingScrollArea className="px-4 pt-4 pb-7 space-y-5">
        {isLoading ? (
          <LoadingStateView message="Loading settings..." />
        ) : (
          <>
            {/* Profile Card */}
            <div className="bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] p-4 shadow-[0_4px_12px_rgba(23,59,87,0.05)] dark:shadow-none flex items-center gap-3.5">
              <div className="w-14 h-14 rounded-full bg-[#EAF0F5] dark:bg-[#1A334A] text-[#173B57] dark:text-[#E2ECF5] font-bold text-lg flex items-center justify-center shrink-0">
                {profile.initials}
              </div>
              <div className="flex-1 min-w-0">
                <div className="text-base font-bold text-[#263746] dark:text-[#F1F5F9] truncate">
                  {profile.name}
                </div>
                <div className="text-xs text-[#718096] dark:text-[#94A3B8] truncate">
                  {profile.email}
                </div>
                <div className="text-xs text-[#718096] dark:text-[#94A3B8] tabular-nums truncate mt-0.5">
                  {profile.phone}
                </div>
              </div>
            </div>

            {/* Preferences: Small Dark Mode Toggle + Notifications Tab */}
            <div>
              <h2 className="text-[17px] font-bold text-[#173B57] dark:text-[#E2ECF5] mb-2.5">
                Preferences
              </h2>
              <div className="bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] divide-y divide-[#EDF2F7] dark:divide-[#1E3246] overflow-hidden">
                <button
                  type="button"
                  role="switch"
                  aria-checked={isDarkMode}
                  onClick={onToggleDarkMode}
                  className="w-full min-h-[56px] px-4 py-3 flex items-center gap-3.5 text-left hover:bg-[#F8FAFC] dark:hover:bg-[#1A2D42]/60 transition-colors cursor-pointer"
                >
                  <div className="w-9 h-9 rounded-[10px] bg-[#EAF0F5] dark:bg-[#1A334A] text-[#173B57] dark:text-[#E2ECF5] flex items-center justify-center shrink-0">
                    {isDarkMode ? (
                      <Moon className="w-5 h-5" />
                    ) : (
                      <Sun className="w-5 h-5" />
                    )}
                  </div>
                  <div className="flex-1 min-w-0">
                    <div className="text-[14.5px] font-semibold text-[#263746] dark:text-[#F1F5F9]">
                      Dark Mode
                    </div>
                    <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                      {isDarkMode ? 'Dark theme enabled' : 'Light theme enabled'}
                    </div>
                  </div>
                  <AnimatedSwitch checked={isDarkMode} />
                </button>

                <button
                  type="button"
                  onClick={onOpenNotificationSettings}
                  className="w-full min-h-[56px] px-4 py-3 flex items-center gap-3.5 text-left hover:bg-[#F8FAFC] dark:hover:bg-[#1A2D42]/60 transition-colors cursor-pointer"
                >
                  <div className="w-9 h-9 rounded-[10px] bg-[#E8F3FA] dark:bg-[#16324A] text-[#2878A5] dark:text-[#5EB0DE] flex items-center justify-center shrink-0">
                    <Bell className="w-5 h-5" />
                  </div>
                  <div className="flex-1 min-w-0">
                    <div className="text-[14.5px] font-semibold text-[#263746] dark:text-[#F1F5F9]">
                      Notifications
                    </div>
                    <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                      Per-child alerts &amp; arrival timing
                    </div>
                  </div>
                  <ChevronRight className="w-5 h-5 text-[#718096] dark:text-[#94A3B8] shrink-0" />
                </button>
              </div>
            </div>

            {/* More Options (Manage Children removed) */}
            <div>
              <h2 className="text-[17px] font-bold text-[#173B57] dark:text-[#E2ECF5] mb-2.5">
                More Options
              </h2>
              <div className="bg-white dark:bg-[#132232] rounded-[18px] border border-[#E2E8F0] dark:border-[#24394E] divide-y divide-[#EDF2F7] dark:divide-[#1E3246] overflow-hidden">
                {[
                  {
                    label: 'Help & Support',
                    Icon: HelpCircle,
                    onClick: () =>
                      setInfoDialog({
                        title: 'Help & Support',
                        body: 'Need help with a route or stop assignment? Contact your school transport coordinator or reach support at transport-help@example.com.',
                      }),
                  },
                  {
                    label: 'About Application',
                    Icon: Info,
                    onClick: () =>
                      setInfoDialog({
                        title: 'SafeRide Parent',
                        body: 'School Bus Tracking System — Parent App (Phase 1 Interactive UI Prototype).\n\nAPI integration and live GPS tracking will connect in Phase 2.',
                      }),
                  },
                  {
                    label: 'Privacy Policy',
                    Icon: Shield,
                    onClick: () =>
                      setInfoDialog({
                        title: 'Privacy Policy',
                        body: 'Student route, stop, and attendance data are strictly accessible to authorized parents and school transport staff.',
                      }),
                  },
                  {
                    label: 'Terms and Conditions',
                    Icon: FileText,
                    onClick: () =>
                      setInfoDialog({
                        title: 'Terms and Conditions',
                        body: 'Estimated arrival times depend on traffic and route conditions. Please arrive at your assigned bus stop 5 minutes before scheduled pickup.',
                      }),
                  },
                ].map(({ label, Icon, onClick }) => (
                  <button
                    key={label}
                    type="button"
                    onClick={onClick}
                    className="w-full min-h-[54px] px-4 py-3 flex items-center gap-3.5 text-left hover:bg-[#F8FAFC] dark:hover:bg-[#1A2D42]/60 transition-colors cursor-pointer"
                  >
                    <Icon className="w-5 h-5 text-[#173B57] dark:text-[#E2ECF5] shrink-0" />
                    <span className="flex-1 text-[14.5px] font-semibold text-[#263746] dark:text-[#F1F5F9]">
                      {label}
                    </span>
                    <ChevronRight className="w-5 h-5 text-[#718096] dark:text-[#94A3B8] shrink-0" />
                  </button>
                ))}

                <button
                  type="button"
                  onClick={() => setLogoutOpen(true)}
                  className="w-full min-h-[54px] px-4 py-3 flex items-center gap-3.5 text-left hover:bg-[#FEF2F2]/60 dark:hover:bg-[#381A1D]/60 transition-colors cursor-pointer"
                >
                  <LogOut className="w-5 h-5 text-[#DC2626] dark:text-[#F87171] shrink-0" />
                  <span className="flex-1 text-[14.5px] font-semibold text-[#DC2626] dark:text-[#F87171]">
                    Logout
                  </span>
                  <ChevronRight className="w-5 h-5 text-[#718096] dark:text-[#94A3B8] shrink-0" />
                </button>
              </div>
            </div>
          </>
        )}
      </SoothingScrollArea>

      {/* Info Modal */}
      {infoDialog && (
        <div className="absolute inset-0 z-50 bg-black/50 flex items-center justify-center p-4">
          <div className="w-full max-w-[340px] bg-white dark:bg-[#132232] rounded-[20px] border border-[#E2E8F0] dark:border-[#24394E] p-5 shadow-xl animate-page-enter">
            <h3 className="text-lg font-bold text-[#173B57] dark:text-[#F1F5F9] mb-2">
              {infoDialog.title}
            </h3>
            <p className="text-sm text-[#263746] dark:text-[#CBD5E1] whitespace-pre-line leading-relaxed">
              {infoDialog.body}
            </p>
            <div className="mt-4 flex justify-end">
              <button
                type="button"
                onClick={() => setInfoDialog(null)}
                className="min-h-[44px] px-5 rounded-xl bg-[#173B57] dark:bg-[#3A92C2] text-white text-sm font-semibold cursor-pointer"
              >
                Close
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Logout Confirmation Modal */}
      {logoutOpen && (
        <div className="absolute inset-0 z-50 bg-black/50 flex items-center justify-center p-4">
          <div className="w-full max-w-[340px] bg-white dark:bg-[#132232] rounded-[20px] border border-[#E2E8F0] dark:border-[#24394E] p-5 shadow-xl animate-page-enter">
            <h3 className="text-lg font-bold text-[#173B57] dark:text-[#F1F5F9] mb-2">
              Confirm Logout
            </h3>
            <p className="text-sm text-[#263746] dark:text-[#CBD5E1] leading-relaxed">
              Are you sure you want to log out of SafeRide Parent? You can sign
              back in anytime when Phase 2 authentication is connected.
            </p>
            <div className="mt-5 flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setLogoutOpen(false)}
                className="min-h-[44px] px-4 rounded-xl text-sm font-semibold text-[#2878A5] dark:text-[#5EB0DE] hover:bg-[#F0F4F8] dark:hover:bg-[#1A2D42] cursor-pointer"
              >
                Cancel
              </button>
              <button
                type="button"
                onClick={() => {
                  setLogoutOpen(false);
                  onShowToast('Signed out (Phase 1 demo mode)');
                }}
                className="min-h-[44px] px-5 rounded-xl bg-[#DC2626] text-white text-sm font-semibold hover:bg-[#B91C1C] cursor-pointer"
              >
                Logout
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
