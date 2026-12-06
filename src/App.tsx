import React, { useEffect, useMemo, useState } from 'react';
import {
  ClipboardCheck,
  Home,
  RotateCcw,
  Settings,
  Smartphone,
} from 'lucide-react';
import {
  ATTENDANCE_MONTHS,
  INITIAL_ATTENDANCE,
  INITIAL_CHILDREN,
  INITIAL_NOTIFICATIONS,
  INITIAL_PARENT,
  INITIAL_PREFERENCES,
  NEARBY_STOPS,
} from './data/dummyData';
import {
  ActiveRoute,
  AppNotification,
  ChildNotificationPreferences,
  ChildStudent,
  MainTab,
  ParentProfile,
} from './types/parentApp';
import { HomeScreen } from './screens/HomeScreen';
import { BusDetailsScreen } from './screens/BusDetailsScreen';
import { StopSelectionScreen } from './screens/StopSelectionScreen';
import { AttendanceScreen } from './screens/AttendanceScreen';
import { SettingsScreen } from './screens/SettingsScreen';
import { NotificationsScreen } from './screens/NotificationsScreen';
import { NotificationSettingsScreen } from './screens/NotificationSettingsScreen';

export default function App() {
  const [activeTab, setActiveTab] = useState<MainTab>('home');
  const [routeStack, setRouteStack] = useState<ActiveRoute[]>([
    { name: 'shell' },
  ]);
  const [isDarkMode, setIsDarkMode] = useState(false);

  const [parent, setParent] = useState<ParentProfile>(INITIAL_PARENT);
  const [childrenList, setChildrenList] =
    useState<ChildStudent[]>(INITIAL_CHILDREN);
  const [notifications, setNotifications] = useState<AppNotification[]>(
    INITIAL_NOTIFICATIONS
  );
  const [preferencesByChild, setPreferencesByChild] = useState<
    Record<string, ChildNotificationPreferences>
  >(INITIAL_PREFERENCES);

  // Independent child selection pointers preserved across screens
  const [activeDetailChildId, setActiveDetailChildId] = useState<string>(
    INITIAL_CHILDREN[0].id
  );
  const [attendanceChildId, setAttendanceChildId] = useState<string>(
    INITIAL_CHILDREN[0].id
  );
  const [attendanceMonthKey, setAttendanceMonthKey] = useState<string>(
    ATTENDANCE_MONTHS[0].key
  );
  const [settingsChildId, setSettingsChildId] = useState<string>(
    INITIAL_CHILDREN[0].id
  );

  // Edge / simulation state flags
  const [isLoading, setIsLoading] = useState(false);
  const [isRefreshingEta, setIsRefreshingEta] = useState(false);
  const [isMapAvailable, setIsMapAvailable] = useState(true);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [toast, setToast] = useState<string | null>(null);
  const [etaRefreshCount, setEtaRefreshCount] = useState(0);

  useEffect(() => {
    document.documentElement.classList.toggle('dark', isDarkMode);
  }, [isDarkMode]);

  const currentRoute = routeStack[routeStack.length - 1];

  const showToast = (msg: string) => {
    setToast(msg);
    window.setTimeout(() => {
      setToast((prev) => (prev === msg ? null : prev));
    }, 2400);
  };

  const pushRoute = (next: ActiveRoute) => {
    setRouteStack((prev) => [...prev, next]);
  };

  const popRoute = () => {
    setRouteStack((prev) => (prev.length > 1 ? prev.slice(0, -1) : prev));
  };

  const unreadCount = useMemo(
    () => notifications.filter((n) => !n.isRead).length,
    [notifications]
  );

  const handleRefreshEta = (childId: string) => {
    if (isRefreshingEta) return;
    setIsRefreshingEta(true);
    window.setTimeout(() => {
      const nextCount = etaRefreshCount + 1;
      setEtaRefreshCount(nextCount);
      setChildrenList((prev) =>
        prev.map((c) => {
          if (c.id !== childId) return c;
          if (c.busStatus !== 'Bus Running' || c.selectedStopId === null) {
            return { ...c, etaMinutes: null };
          }
          const base = c.etaMinutes ?? 8;
          const nextEta = Math.max(
            2,
            Math.min(18, base + (nextCount % 2 === 0 ? 1 : -1))
          );
          return { ...c, etaMinutes: nextEta };
        })
      );
      setIsRefreshingEta(false);
    }, 650);
  };

  const handleSaveStopForChild = (childId: string, stopId: string) => {
    setChildrenList((prev) =>
      prev.map((c) => (c.id === childId ? { ...c, selectedStopId: stopId } : c))
    );
    const stopName =
      NEARBY_STOPS.find((s) => s.id === stopId)?.name ?? 'Selected stop';
    showToast(`Updated stop to ${stopName}`);
    popRoute();
  };

  const resetDemo = () => {
    setChildrenList(INITIAL_CHILDREN);
    setParent(INITIAL_PARENT);
    setNotifications(INITIAL_NOTIFICATIONS);
    setPreferencesByChild(INITIAL_PREFERENCES);
    setActiveDetailChildId(INITIAL_CHILDREN[0].id);
    setAttendanceChildId(INITIAL_CHILDREN[0].id);
    setAttendanceMonthKey(ATTENDANCE_MONTHS[0].key);
    setSettingsChildId(INITIAL_CHILDREN[0].id);
    setIsDarkMode(false);
    setIsLoading(false);
    setIsMapAvailable(true);
    setErrorMessage(null);
    setActiveTab('home');
    setRouteStack([{ name: 'shell' }]);
    showToast('Demo state reset');
  };

  const renderMobileContent = () => {
    if (currentRoute.name === 'busDetails') {
      const targetChild =
        childrenList.find((c) => c.id === currentRoute.childId) ??
        childrenList[0];
      if (!targetChild) return null;
      return (
        <div
          key={`bus-${targetChild.id}`}
          className="h-full animate-page-enter"
        >
          <BusDetailsScreen
            child={targetChild}
            stops={NEARBY_STOPS}
            isMapAvailable={isMapAvailable}
            isRefreshingEta={isRefreshingEta}
            onBack={popRoute}
            onOpenStopSelection={() =>
              pushRoute({ name: 'stopSelection', childId: targetChild.id })
            }
            onRefreshEta={() => handleRefreshEta(targetChild.id)}
            onReloadMap={() => setIsMapAvailable(true)}
            onShowToast={showToast}
          />
        </div>
      );
    }

    if (currentRoute.name === 'stopSelection') {
      const targetChild =
        childrenList.find((c) => c.id === currentRoute.childId) ??
        childrenList[0];
      if (!targetChild) return null;
      return (
        <div
          key={`stop-${targetChild.id}`}
          className="h-full animate-page-enter"
        >
          <StopSelectionScreen
            child={targetChild}
            stops={NEARBY_STOPS}
            onBack={popRoute}
            onSaveStop={(stopId) =>
              handleSaveStopForChild(targetChild.id, stopId)
            }
          />
        </div>
      );
    }

    if (currentRoute.name === 'notifications') {
      return (
        <div key="notifications" className="h-full animate-page-enter">
          <NotificationsScreen
            notifications={notifications}
            unreadCount={unreadCount}
            onBack={popRoute}
            onToggleRead={(id) =>
              setNotifications((prev) =>
                prev.map((n) => (n.id === id ? { ...n, isRead: !n.isRead } : n))
              )
            }
            onMarkSeenIdsRead={(ids) =>
              setNotifications((prev) =>
                prev.map((n) =>
                  ids.includes(n.id) ? { ...n, isRead: true } : n
                )
              )
            }
            onMarkAllRead={() =>
              setNotifications((prev) =>
                prev.map((n) => ({ ...n, isRead: true }))
              )
            }
          />
        </div>
      );
    }

    if (currentRoute.name === 'notificationSettings') {
      return (
        <div key="notification-settings" className="h-full animate-page-enter">
          <NotificationSettingsScreen
            childrenList={childrenList}
            selectedChildId={settingsChildId}
            preferences={preferencesByChild[settingsChildId] ?? null}
            isLoading={isLoading}
            onBack={popRoute}
            onSelectChild={setSettingsChildId}
            onUpdatePreferences={(updated) =>
              setPreferencesByChild((prev) => ({
                ...prev,
                [updated.childId]: updated,
              }))
            }
          />
        </div>
      );
    }

    return (
      <div className="flex flex-col h-full">
        <div className="flex-1 min-h-0 overflow-hidden">
          {activeTab === 'home' && (
            <div key="tab-home" className="h-full animate-tab-enter">
              <HomeScreen
                parent={parent}
                childrenList={childrenList}
                unreadCount={unreadCount}
                isLoading={isLoading}
                errorMessage={errorMessage}
                onRetry={() => {
                  setErrorMessage(null);
                  setIsLoading(false);
                  if (childrenList.length === 0) {
                    setChildrenList(INITIAL_CHILDREN);
                  }
                }}
                onOpenProfile={() => setActiveTab('settings')}
                onOpenNotifications={() => pushRoute({ name: 'notifications' })}
                onOpenChildDetails={(childId) => {
                  setActiveDetailChildId(childId);
                  pushRoute({ name: 'busDetails', childId });
                }}
              />
            </div>
          )}

          {activeTab === 'attendance' && (
            <div key="tab-attendance" className="h-full animate-tab-enter">
              <AttendanceScreen
                childrenList={childrenList}
                selectedChildId={attendanceChildId}
                months={ATTENDANCE_MONTHS}
                selectedMonthKey={attendanceMonthKey}
                records={INITIAL_ATTENDANCE.filter(
                  (r) =>
                    r.childId === attendanceChildId &&
                    r.monthKey === attendanceMonthKey
                )}
                isLoading={isLoading}
                onSelectChild={setAttendanceChildId}
                onSelectMonth={setAttendanceMonthKey}
              />
            </div>
          )}

          {activeTab === 'settings' && (
            <div key="tab-settings" className="h-full animate-tab-enter">
              <SettingsScreen
                profile={parent}
                isDarkMode={isDarkMode}
                isLoading={isLoading}
                onToggleDarkMode={() => setIsDarkMode((v) => !v)}
                onOpenNotificationSettings={() =>
                  pushRoute({ name: 'notificationSettings' })
                }
                onShowToast={showToast}
              />
            </div>
          )}
        </div>

        {/* Bottom Navigation Bar */}
        <nav
          aria-label="Primary navigation"
          className="bg-white dark:bg-[#132232] border-t border-[#E2E8F0] dark:border-[#24394E] shadow-[0_-3px_14px_rgba(23,59,87,0.06)] dark:shadow-none h-[66px] grid grid-cols-3 shrink-0"
        >
          {(
            [
              { id: 'home', label: 'Home', Icon: Home },
              { id: 'attendance', label: 'Attendance', Icon: ClipboardCheck },
              { id: 'settings', label: 'Settings', Icon: Settings },
            ] as const
          ).map(({ id, label, Icon }) => {
            const isSelected = activeTab === id;
            return (
              <button
                key={id}
                type="button"
                onClick={() => setActiveTab(id)}
                className="flex flex-col items-center justify-center gap-0.5 cursor-pointer min-h-[48px]"
              >
                <span
                  className={`px-4 py-1 rounded-[14px] transition-all duration-200 ${
                    isSelected
                      ? 'bg-[#EAF0F5] dark:bg-[#16324A] text-[#173B57] dark:text-[#5EB0DE] scale-105'
                      : 'text-[#718096] dark:text-[#94A3B8]'
                  }`}
                >
                  <Icon className="w-[22px] h-[22px]" />
                </span>
                <span
                  className={`text-[11.5px] transition-colors ${
                    isSelected
                      ? 'font-bold text-[#173B57] dark:text-[#5EB0DE]'
                      : 'font-medium text-[#718096] dark:text-[#94A3B8]'
                  }`}
                >
                  {label}
                </span>
              </button>
            );
          })}
        </nav>
      </div>
    );
  };

  return (
    <div className="min-h-screen bg-[#EEF2F6] dark:bg-[#070E17] lg:py-6 lg:px-6 flex items-center justify-center transition-colors duration-200">
      <div className="w-full max-w-5xl grid grid-cols-1 lg:grid-cols-[412px_1fr] gap-8 items-start">
        {/* Interactive Android Mobile Preview */}
        <div className="w-full h-screen lg:h-[780px] lg:w-[412px] mx-auto bg-[#F4F7FA] dark:bg-[#0B1520] lg:rounded-[34px] lg:border-[8px] lg:border-[#173B57] dark:lg:border-[#1E3A56] lg:shadow-[0_24px_60px_rgba(23,59,87,0.18)] dark:lg:shadow-[0_24px_60px_rgba(0,0,0,0.5)] overflow-hidden relative flex flex-col">
          {renderMobileContent()}

          {toast && (
            <div className="absolute bottom-20 left-4 right-4 z-50 bg-[#173B57] dark:bg-[#1A2D42] border border-transparent dark:border-[#24394E] text-white dark:text-[#F1F5F9] text-[13px] font-medium px-4 py-3 rounded-[12px] shadow-lg text-center">
              {toast}
            </div>
          )}
        </div>

        {/* Desktop Prototype Inspector Panel */}
        <aside className="hidden lg:flex flex-col gap-5 bg-white dark:bg-[#132232] rounded-[22px] border border-[#E2E8F0] dark:border-[#24394E] p-6 shadow-[0_8px_24px_rgba(23,59,87,0.06)] dark:shadow-none">
          <div className="flex items-start justify-between gap-4">
            <div>
              <div className="inline-flex items-center gap-2 text-xs font-semibold text-[#2878A5] dark:text-[#5EB0DE] mb-1">
                <Smartphone className="w-4 h-4" />
                <span>Interactive Mobile Preview · Phase 1</span>
              </div>
              <h2 className="text-xl font-bold text-[#173B57] dark:text-[#F1F5F9]">
                SafeRide Parent App
              </h2>
              <p className="text-sm text-[#718096] dark:text-[#94A3B8] mt-1">
                Live interactive prototype mirroring the complete Flutter
                project generated in{' '}
                <code className="text-[#173B57] dark:text-[#5EB0DE] font-semibold">
                  lib/
                </code>
                .
              </p>
            </div>
            <button
              type="button"
              onClick={resetDemo}
              className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl border border-[#E2E8F0] dark:border-[#24394E] text-xs font-semibold text-[#173B57] dark:text-[#F1F5F9] hover:bg-[#F4F7FA] dark:hover:bg-[#1A2D42] cursor-pointer shrink-0"
            >
              <RotateCcw className="w-3.5 h-3.5" />
              Reset Demo
            </button>
          </div>

          <div className="h-px bg-[#EDF2F7] dark:bg-[#1E3246]" />

          {/* Live Preserved State Readout */}
          <div>
            <h3 className="text-sm font-bold text-[#173B57] dark:text-[#E2ECF5] mb-2.5">
              Preserved State &amp; Child Isolation
            </h3>
            <div className="space-y-2 text-[13px]">
              {childrenList.map((c) => {
                const stop = NEARBY_STOPS.find(
                  (s) => s.id === c.selectedStopId
                );
                return (
                  <div
                    key={c.id}
                    className="flex items-center justify-between px-3.5 py-2.5 rounded-xl bg-[#F4F7FA] dark:bg-[#1A2D42] border border-[#E2E8F0] dark:border-[#24394E]"
                  >
                    <div>
                      <span className="font-bold text-[#263746] dark:text-[#F1F5F9]">
                        {c.name}
                      </span>
                      <span className="text-[#718096] dark:text-[#94A3B8]">
                        {' '}
                        · {c.busNumber}
                      </span>
                    </div>
                    <div className="text-xs font-semibold text-[#2878A5] dark:text-[#5EB0DE]">
                      Stop: {stop?.name ?? 'None'}
                    </div>
                  </div>
                );
              })}
              {childrenList.length === 0 && (
                <div className="text-xs text-[#718096] dark:text-[#94A3B8]">
                  No children currently linked.
                </div>
              )}
            </div>
          </div>

          {/* Edge State Triggers */}
          <div>
            <h3 className="text-sm font-bold text-[#173B57] dark:text-[#E2ECF5] mb-2.5">
              Test Edge &amp; Error States
            </h3>
            <div className="flex flex-wrap gap-2">
              <button
                type="button"
                onClick={() => setIsLoading((v) => !v)}
                className={`px-3 py-2 rounded-xl text-xs font-semibold border cursor-pointer transition-colors ${
                  isLoading
                    ? 'bg-[#173B57] dark:bg-[#3A92C2] text-white border-[#173B57] dark:border-[#3A92C2]'
                    : 'bg-[#F4F7FA] dark:bg-[#1A2D42] text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E]'
                }`}
              >
                {isLoading ? 'Stop Loading' : 'Simulate Loading'}
              </button>
              <button
                type="button"
                onClick={() => setIsMapAvailable((v) => !v)}
                className={`px-3 py-2 rounded-xl text-xs font-semibold border cursor-pointer transition-colors ${
                  !isMapAvailable
                    ? 'bg-[#D97706] text-white border-[#D97706]'
                    : 'bg-[#F4F7FA] dark:bg-[#1A2D42] text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E]'
                }`}
              >
                {isMapAvailable ? 'Map Unavailable' : 'Restore Map'}
              </button>
              <button
                type="button"
                onClick={() =>
                  setChildrenList((prev) =>
                    prev.map((c) =>
                      c.id === activeDetailChildId
                        ? { ...c, isTrackingAvailable: !c.isTrackingAvailable }
                        : c
                    )
                  )
                }
                className="px-3 py-2 rounded-xl text-xs font-semibold border bg-[#F4F7FA] dark:bg-[#1A2D42] text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E] hover:border-[#2878A5] cursor-pointer"
              >
                Toggle Tracking Unavailable
              </button>
              <button
                type="button"
                onClick={() =>
                  setErrorMessage((prev) =>
                    prev
                      ? null
                      : 'Unable to load bus tracking data. Please check your connection and try again.'
                  )
                }
                className={`px-3 py-2 rounded-xl text-xs font-semibold border cursor-pointer transition-colors ${
                  errorMessage
                    ? 'bg-[#DC2626] text-white border-[#DC2626]'
                    : 'bg-[#F4F7FA] dark:bg-[#1A2D42] text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E]'
                }`}
              >
                {errorMessage ? 'Clear API Error' : 'Simulate API Error'}
              </button>
              <button
                type="button"
                onClick={() =>
                  setChildrenList((prev) =>
                    prev.length === 0 ? INITIAL_CHILDREN : []
                  )
                }
                className="px-3 py-2 rounded-xl text-xs font-semibold border bg-[#F4F7FA] dark:bg-[#1A2D42] text-[#263746] dark:text-[#F1F5F9] border-[#E2E8F0] dark:border-[#24394E] hover:border-[#2878A5] cursor-pointer"
              >
                {childrenList.length === 0
                  ? 'Restore Children'
                  : 'Empty Children State'}
              </button>
            </div>
          </div>
        </aside>
      </div>
    </div>
  );
}
