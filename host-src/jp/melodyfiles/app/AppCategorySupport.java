package jp.melodyfiles.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Handler;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.TextView;

import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.io.File;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * アプリカテゴリの検索・絞り込みと、行全体の長押し判定。
 *
 * MainActivity の既存画面（検索行、modeLabel、appsListView、AppAdapter）を
 * そのまま使い、ファイル検索の履歴や条件とは分けて扱う。
 */
public final class AppCategorySupport {

    private static final String PREF_SHOW_SYSTEM = "app_show_system";
    private static final String PREF_SORT = "app_sort_mode";
    private static final String[] SORT_LABELS = {
            "名前▲", "名前▼",
            "パッケージ名▲", "パッケージ名▼",
            "更新日▲", "更新日▼",
            "インストール日▲", "インストール日▼",
            "サイズ▲", "サイズ▼"
    };
    private static final Map<String, String> LABEL_CACHE = new HashMap<String, String>();
    private static final Map<String, AppMeta> META_CACHE = new HashMap<String, AppMeta>();
    private static boolean metadataPreloadStarted = false;

    private AppCategorySupport() {
    }

    public static void beginAppSearch(Activity activity) {
        if (activity == null) return;
        try {
            setBooleanField(activity, "appSearchActive", true);
            EditText searchBox = (EditText) getField(activity, "searchBox");
            if (searchBox != null && searchBox.getText() != null
                    && searchBox.getText().length() > 0) {
                searchBox.setText("");
            }
            View breadcrumb = (View) getField(activity, "breadcrumb");
            if (breadcrumb != null && breadcrumb.getParent() instanceof View) {
                ((View) breadcrumb.getParent()).setVisibility(View.GONE);
            }
            View breadcrumbLine = (View) getField(activity, "breadcrumbLine");
            if (breadcrumbLine != null) breadcrumbLine.setVisibility(View.GONE);
            cancelSearchDebounce(activity);
            hideSearchHistory(activity);
        } catch (Throwable ignored) {
        }
    }

    public static void finishExitAppSearch(Activity activity) {
        if (activity == null) return;
        try {
            boolean wasActive = getBooleanField(activity, "appSearchActive", false);
            if (!wasActive) return;
            cancelSearchDebounce(activity);
            setBooleanField(activity, "appSearchActive", false);
            TextView clear = (TextView) getField(activity, "appSearchClearBtn");
            if (clear != null) clear.setVisibility(View.GONE);
            hideSearchHistory(activity);
            applyAppFilter(activity);
            call(activity, "updateSearchIconVisibility", new Class<?>[0], new Object[0]);
        } catch (Throwable ignored) {
        }
    }

    public static void hideSearchHistory(Activity activity) {
        if (activity == null) return;
        try {
            View hist = (View) getField(activity, "searchHistBox");
            if (hist != null) hist.setVisibility(View.GONE);
            call(activity, "setSearchAlpha", new Class<?>[]{float.class},
                    new Object[]{Float.valueOf(1f)});
        } catch (Throwable ignored) {
        }
    }

    @SuppressWarnings("unchecked")
    public static void applyAppFilter(Activity activity) {
        if (activity == null) return;
        try {
            List<ApplicationInfo> all = (List<ApplicationInfo>) getField(activity, "appInfos");
            List<ApplicationInfo> shown =
                    (List<ApplicationInfo>) getField(activity, "appShownInfos");
            if (all == null || shown == null) return;

            boolean showSystem = prefs(activity).getBoolean(PREF_SHOW_SYSTEM, true);
            setBooleanField(activity, "appShowSystem", showSystem);

            boolean active = getBooleanField(activity, "appSearchActive", false);
            String query = "";
            if (active) {
                EditText searchBox = (EditText) getField(activity, "searchBox");
                if (searchBox != null && searchBox.getText() != null) {
                    query = searchBox.getText().toString().trim().toLowerCase(Locale.ROOT);
                }
            }

            PackageManager pm = activity.getPackageManager();
            ensureMetadataPreload(activity, all);
            shown.clear();
            for (ApplicationInfo info : all) {
                if (info == null) continue;
                boolean system = (info.flags & ApplicationInfo.FLAG_SYSTEM) != 0
                        || (info.flags & ApplicationInfo.FLAG_UPDATED_SYSTEM_APP) != 0;
                if (!showSystem && system) continue;
                if (query.length() > 0) {
                    String pkg = info.packageName == null ? "" : info.packageName;
                    String label = labelOf(info, pm);
                    if (!label.toLowerCase(Locale.ROOT).contains(query)
                            && !pkg.toLowerCase(Locale.ROOT).contains(query)) {
                        continue;
                    }
                }
                shown.add(info);
            }
            sortShown(activity, shown, sortMode(activity), pm);

            BaseAdapter adapter = (BaseAdapter) getField(activity, "appAdapter");
            if (adapter != null) adapter.notifyDataSetChanged();

            TextView clear = (TextView) getField(activity, "appSearchClearBtn");
            if (clear != null) {
                clear.setVisibility(active && query.length() > 0 ? View.VISIBLE : View.GONE);
            }

            int viewMode = getIntField(activity, "viewMode", -1);
            if (viewMode != 2) return;
            TextView modeLabel = (TextView) getField(activity, "modeLabel");
            if (modeLabel == null) return;
            modeLabel.setVisibility(View.VISIBLE);
            if (all.isEmpty()) {
                modeLabel.setText("読み込み中…");
            } else if (shown.isEmpty()) {
                modeLabel.setText("0件・該当するアプリがありません");
            } else {
                modeLabel.setText(shown.size()
                        + "件・タップでシステム設定、長押しでAPK吸い出し");
            }
        } catch (Throwable ignored) {
        }
    }

    public static void ensureClearButton(final Activity activity) {
        if (activity == null) return;
        try {
            EditText existingBox = (EditText) getField(activity, "searchBox");
            LinearLayout inner = null;
            if (existingBox != null && existingBox.getParent() instanceof LinearLayout) {
                inner = (LinearLayout) existingBox.getParent();
            } else {
                LinearLayout searchRow = (LinearLayout) getField(activity, "searchRow");
                if (searchRow == null || searchRow.getChildCount() == 0) return;
                View first = searchRow.getChildAt(0);
                if (!(first instanceof LinearLayout)) return;
                inner = (LinearLayout) first;
                if (existingBox != null && existingBox.getParent() != inner) return;
            }

            TextView clear = (TextView) getField(activity, "appSearchClearBtn");
            if (clear != null && clear.getParent() == inner) {
                boolean active = getBooleanField(activity, "appSearchActive", false);
                EditText searchBox = (EditText) getField(activity, "searchBox");
                boolean hasText = searchBox != null && searchBox.getText() != null
                        && searchBox.getText().length() > 0;
                clear.setVisibility(active && hasText ? View.VISIBLE : View.GONE);
                return;
            }
            if (clear != null && clear.getParent() instanceof ViewGroup) {
                ((ViewGroup) clear.getParent()).removeView(clear);
            }

            Object created = call(activity, "abIconBtn", new Class<?>[]{String.class},
                    new Object[]{"ic_sel_close"});
            if (created instanceof TextView) {
                clear = (TextView) created;
            } else {
                clear = new TextView(activity);
                clear.setText("×");
                clear.setTextSize(20f);
                clear.setGravity(Gravity.CENTER);
            }
            clear.setContentDescription("検索文字を消す");
            clear.setClickable(true);
            clear.setPadding(dp(activity, 8), 0, 0, 0);
            clear.setGravity(Gravity.CENTER);
            clear.setMinimumWidth(dp(activity, 40));
            clear.setMinimumHeight(dp(activity, 40));
            call(activity, "searchBtnGlow", new Class<?>[]{View.class}, new Object[]{clear});
            View.OnTouchListener guard = guardListener(activity);
            if (guard != null) clear.setOnTouchListener(guard);
            clear.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View view) {
                    try {
                        EditText searchBox = (EditText) getField(activity, "searchBox");
                        if (searchBox != null) {
                            searchBox.setText("");
                            searchBox.requestFocus();
                        }
                        applyAppFilter(activity);
                    } catch (Throwable ignored) {
                    }
                }
            });

            int insertAt = Math.max(0, inner.getChildCount() - 1);
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                    dp(activity, 40), ViewGroup.LayoutParams.WRAP_CONTENT);
            inner.addView(clear, insertAt, params);
            setField(activity, "appSearchClearBtn", clear);

            boolean active = getBooleanField(activity, "appSearchActive", false);
            EditText searchBox = (EditText) getField(activity, "searchBox");
            boolean hasText = searchBox != null && searchBox.getText() != null
                    && searchBox.getText().length() > 0;
            clear.setVisibility(active && hasText ? View.VISIBLE : View.GONE);
        } catch (Throwable ignored) {
        }
    }

    public static void showAppFilterDialog(Activity activity) {
        if (activity == null) return;
        try {
            dismissAppFilterDialog(activity);
            boolean showSystem = prefs(activity).getBoolean(PREF_SHOW_SYSTEM, true);
            setBooleanField(activity, "appShowSystem", showSystem);
            int sortMode = sortMode(activity);

            LinearLayout root = new LinearLayout(activity);
            root.setOrientation(LinearLayout.VERTICAL);

            TextView row = dialogRow(activity,
                    "システムアプリ: " + (showSystem ? "表示する" : "表示しない") + "  ›");
            row.setOnClickListener(new DialogClick(activity, DialogClick.CHOICE, false));
            root.addView(row);

            TextView sortRow = dialogRow(activity,
                    "並び替え: " + SORT_LABELS[sortMode] + "  ›");
            sortRow.setOnClickListener(
                    new DialogClick(activity, DialogClick.SORT_CHOICE, false));
            root.addView(sortRow);

            root.addView(divider(activity));

            LinearLayout bar = new LinearLayout(activity);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            TextView reset = dialogRow(activity, "リセット");
            reset.setOnClickListener(new DialogClick(activity, DialogClick.RESET, false));
            bar.addView(reset);
            View spacer = new View(activity);
            bar.addView(spacer, new LinearLayout.LayoutParams(
                    0, 1, 1f));
            TextView close = dialogRow(activity, "閉じる");
            close.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
            close.setOnClickListener(new DialogClick(activity, DialogClick.CLOSE, false));
            bar.addView(close);
            root.addView(bar, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));

            showDialog(activity, "アプリの絞り込み", root);
        } catch (Throwable ignored) {
        }
    }

    private static void showSystemChoiceDialog(Activity activity) {
        try {
            dismissAppFilterDialog(activity);
            boolean showSystem = prefs(activity).getBoolean(PREF_SHOW_SYSTEM, true);

            LinearLayout root = new LinearLayout(activity);
            root.setOrientation(LinearLayout.VERTICAL);
            root.addView(choiceRow(activity, "表示する", showSystem, true));
            root.addView(choiceRow(activity, "表示しない", !showSystem, false));
            root.addView(divider(activity));

            LinearLayout bar = new LinearLayout(activity);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            View spacer = new View(activity);
            bar.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
            TextView back = dialogRow(activity, "戻る");
            back.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
            back.setOnClickListener(new DialogClick(activity, DialogClick.BACK, false));
            bar.addView(back);
            root.addView(bar, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));

            showDialog(activity, "システムアプリ", root);
        } catch (Throwable ignored) {
        }
    }

    private static void showSortChoiceDialog(Activity activity) {
        try {
            dismissAppFilterDialog(activity);
            int sortMode = sortMode(activity);

            LinearLayout root = new LinearLayout(activity);
            root.setOrientation(LinearLayout.VERTICAL);
            for (int i = 0; i < SORT_LABELS.length; i++) {
                root.addView(sortChoiceRow(activity, SORT_LABELS[i], i == sortMode, i));
            }
            root.addView(divider(activity));

            LinearLayout bar = new LinearLayout(activity);
            bar.setOrientation(LinearLayout.HORIZONTAL);
            View spacer = new View(activity);
            bar.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
            TextView back = dialogRow(activity, "戻る");
            back.setGravity(Gravity.CENTER_VERTICAL | Gravity.END);
            back.setOnClickListener(new DialogClick(activity, DialogClick.BACK, false));
            bar.addView(back);
            root.addView(bar, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));

            showDialog(activity, "並び替え", root);
        } catch (Throwable ignored) {
        }
    }

    private static int sortMode(Activity activity) {
        int mode = prefs(activity).getInt(PREF_SORT, 0);
        return mode >= 0 && mode < SORT_LABELS.length ? mode : 0;
    }

    private static void sortShown(final Activity activity,
                                  List<ApplicationInfo> shown,
                                  final int sortMode,
                                  final PackageManager pm) {
        Collections.sort(shown, new Comparator<ApplicationInfo>() {
            @Override public int compare(ApplicationInfo a, ApplicationInfo b) {
                int primary;
                if (sortMode <= 1) {
                    primary = compareName(a, b, pm);
                } else if (sortMode <= 3) {
                    primary = packageName(a).compareToIgnoreCase(packageName(b));
                } else if (sortMode <= 5) {
                    primary = Long.compare(metaOf(activity, a, pm).lastUpdateTime,
                            metaOf(activity, b, pm).lastUpdateTime);
                } else if (sortMode <= 7) {
                    primary = Long.compare(metaOf(activity, a, pm).firstInstallTime,
                            metaOf(activity, b, pm).firstInstallTime);
                } else {
                    primary = Long.compare(metaOf(activity, a, pm).size,
                            metaOf(activity, b, pm).size);
                }
                if (primary != 0) {
                    int sign = primary < 0 ? -1 : 1;
                    return (sortMode & 1) != 0 ? -sign : sign;
                }
                int byName = compareName(a, b, pm);
                if (byName != 0) return byName;
                return packageName(a).compareToIgnoreCase(packageName(b));
            }
        });
    }

    private static int compareName(ApplicationInfo a, ApplicationInfo b,
                                   PackageManager pm) {
        return MainActivity.nameCompare(labelOf(a, pm), labelOf(b, pm));
    }

    private static String packageName(ApplicationInfo info) {
        return info == null || info.packageName == null ? "" : info.packageName;
    }

    private static void ensureMetadataPreload(final Activity activity,
                                              List<ApplicationInfo> all) {
        if (all == null || all.isEmpty()) return;
        synchronized (META_CACHE) {
            if (metadataPreloadStarted) return;
            metadataPreloadStarted = true;
        }
        final List<ApplicationInfo> copy = new ArrayList<ApplicationInfo>(all);
        Thread thread = new Thread(new Runnable() {
            @Override public void run() {
                PackageManager pm = activity.getPackageManager();
                for (ApplicationInfo info : copy) {
                    if (info == null) continue;
                    labelOf(info, pm);
                    metaOf(activity, info, pm);
                }
            }
        });
        thread.setDaemon(true);
        thread.start();
    }

    private static AppMeta metaOf(Activity activity, ApplicationInfo info,
                                  PackageManager pm) {
        String pkg = packageName(info);
        synchronized (META_CACHE) {
            AppMeta cached = META_CACHE.get(pkg);
            if (cached != null) return cached;
        }
        AppMeta meta = new AppMeta();
        try {
            PackageInfo packageInfo = pm.getPackageInfo(pkg, 0);
            if (packageInfo != null) {
                meta.firstInstallTime = packageInfo.firstInstallTime;
                meta.lastUpdateTime = packageInfo.lastUpdateTime;
            }
        } catch (Throwable ignored) {
        }
        meta.size = fileLength(info == null ? null : info.sourceDir);
        if (info != null && info.splitSourceDirs != null) {
            for (String split : info.splitSourceDirs) {
                meta.size += fileLength(split);
            }
        }
        synchronized (META_CACHE) {
            AppMeta cached = META_CACHE.get(pkg);
            if (cached != null) return cached;
            META_CACHE.put(pkg, meta);
        }
        return meta;
    }

    private static long fileLength(String path) {
        if (path == null || path.length() == 0) return 0L;
        try {
            File file = new File(path);
            return file.isFile() ? Math.max(0L, file.length()) : 0L;
        } catch (Throwable ignored) {
            return 0L;
        }
    }

    private static final class AppMeta {
        long firstInstallTime;
        long lastUpdateTime;
        long size;
    }

    private static TextView choiceRow(Activity activity, String text,
                                      boolean checked, boolean value) {
        TextView row = dialogRow(activity, text);
        try {
            boolean dark = isDark(activity);
            RadioMarkDrawable mark = new RadioMarkDrawable(
                    0xFF009688,
                    dark ? 0xFFBDBDBD : 0xFF757575,
                    dp(activity, 24), dp(activity, 24));
            mark.setStateDriven(false);
            mark.setChecked(checked);
            row.setCompoundDrawablesWithIntrinsicBounds(mark, null, null, null);
            row.setCompoundDrawablePadding(dp(activity, 12));
        } catch (Throwable ignored) {
        }
        row.setOnClickListener(new DialogClick(activity, DialogClick.SET, value));
        return row;
    }

    private static TextView sortChoiceRow(Activity activity, String text,
                                          boolean checked, int value) {
        TextView row = dialogRow(activity, text);
        try {
            boolean dark = isDark(activity);
            RadioMarkDrawable mark = new RadioMarkDrawable(
                    0xFF009688,
                    dark ? 0xFFBDBDBD : 0xFF757575,
                    dp(activity, 24), dp(activity, 24));
            mark.setStateDriven(false);
            mark.setChecked(checked);
            row.setCompoundDrawablesWithIntrinsicBounds(mark, null, null, null);
            row.setCompoundDrawablePadding(dp(activity, 12));
        } catch (Throwable ignored) {
        }
        row.setOnClickListener(new DialogClick(
                activity, DialogClick.SET_SORT, false, value));
        return row;
    }

    private static TextView dialogRow(Activity activity, String text) {
        TextView row = null;
        try {
            int color = isDark(activity) ? 0xFFEEEEEE : 0xFF212121;
            Object created = call(activity, "label",
                    new Class<?>[]{String.class, float.class, int.class},
                    new Object[]{text, Float.valueOf(15f), Integer.valueOf(color)});
            if (created instanceof TextView) row = (TextView) created;
        } catch (Throwable ignored) {
        }
        if (row == null) {
            row = new TextView(activity);
            row.setText(text);
            row.setTextSize(15f);
            row.setTextColor(isDark(activity) ? 0xFFEEEEEE : 0xFF212121);
        }
        row.setPadding(dp(activity, 16), dp(activity, 12),
                dp(activity, 16), dp(activity, 12));
        row.setClickable(true);
        try {
            call(activity, "materialRipple", new Class<?>[]{View.class, int.class},
                    new Object[]{row, Integer.valueOf(8)});
        } catch (Throwable ignored) {
        }
        View.OnTouchListener guard = guardListener(activity);
        if (guard != null) row.setOnTouchListener(guard);
        return row;
    }

    private static View divider(Activity activity) {
        View divider = new View(activity);
        divider.setBackgroundColor(isDark(activity) ? 0xFF4D4D4D : 0xFFE0E0E0);
        divider.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 1)));
        return divider;
    }

    private static void showDialog(Activity activity, String title, View root) {
        ScrollView scroll = new ScrollView(activity);
        scroll.addView(root);
        AlertDialog dialog = new AlertDialog.Builder(activity)
                .setTitle(title)
                .setView(scroll)
                .show();
        try {
            setField(activity, "appFilterDialog", dialog);
        } catch (Throwable ignored) {
        }
        dialog.setCanceledOnTouchOutside(true);
        try {
            call(activity, "applyDialogShape", new Class<?>[]{AlertDialog.class},
                    new Object[]{dialog});
        } catch (Throwable ignored) {
        }
        try {
            call(activity, "applyDarkListMenu", new Class<?>[]{AlertDialog.class},
                    new Object[]{dialog});
        } catch (Throwable ignored) {
        }
    }

    private static void dismissAppFilterDialog(Activity activity) {
        try {
            AlertDialog dialog = (AlertDialog) getField(activity, "appFilterDialog");
            if (dialog != null && dialog.isShowing()) dialog.dismiss();
            setField(activity, "appFilterDialog", null);
        } catch (Throwable ignored) {
        }
    }

    private static final class DialogClick implements View.OnClickListener {
        static final int CHOICE = 1;
        static final int RESET = 2;
        static final int CLOSE = 3;
        static final int BACK = 4;
        static final int SET = 5;
        static final int SORT_CHOICE = 6;
        static final int SET_SORT = 7;

        private final Activity activity;
        private final int action;
        private final boolean value;
        private final int intValue;

        DialogClick(Activity activity, int action, boolean value) {
            this(activity, action, value, 0);
        }

        DialogClick(Activity activity, int action, boolean value, int intValue) {
            this.activity = activity;
            this.action = action;
            this.value = value;
            this.intValue = intValue;
        }

        @Override public void onClick(View view) {
            try {
                if (action == CHOICE) {
                    showSystemChoiceDialog(activity);
                } else if (action == SORT_CHOICE) {
                    showSortChoiceDialog(activity);
                } else if (action == RESET) {
                    prefs(activity).edit()
                            .putBoolean(PREF_SHOW_SYSTEM, true)
                            .putInt(PREF_SORT, 0)
                            .apply();
                    applyAppFilter(activity);
                    showAppFilterDialog(activity);
                } else if (action == CLOSE) {
                    dismissAppFilterDialog(activity);
                } else if (action == BACK) {
                    showAppFilterDialog(activity);
                } else if (action == SET) {
                    prefs(activity).edit().putBoolean(PREF_SHOW_SYSTEM, value).apply();
                    applyAppFilter(activity);
                    showAppFilterDialog(activity);
                } else if (action == SET_SORT) {
                    int mode = intValue >= 0 && intValue < SORT_LABELS.length
                            ? intValue : 0;
                    prefs(activity).edit().putInt(PREF_SORT, mode).apply();
                    applyAppFilter(activity);
                    showAppFilterDialog(activity);
                }
            } catch (Throwable ignored) {
            }
        }
    }

    public static void prepareAppRow(View row) {
        if (row == null) return;
        try {
            row.setClickable(false);
            row.setLongClickable(false);
            row.setFocusable(false);
            if (row instanceof ViewGroup) {
                ViewGroup group = (ViewGroup) row;
                group.setDescendantFocusability(ViewGroup.FOCUS_BLOCK_DESCENDANTS);
                disableChildren(group);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void disableChildren(ViewGroup group) {
        for (int i = 0; i < group.getChildCount(); i++) {
            View child = group.getChildAt(i);
            child.setClickable(false);
            child.setLongClickable(false);
            child.setFocusable(false);
            if (child instanceof ViewGroup) disableChildren((ViewGroup) child);
        }
    }

    public static void installAppLongPress(Activity activity) {
        if (activity == null) return;
        try {
            ListView list = (ListView) getField(activity, "appsListView");
            if (list == null) return;
            setBooleanField(activity, "appLongPressInstalled", true);
            list.setOnItemLongClickListener(null);
            list.setLongClickable(false);
            list.setScrollBarStyle(View.SCROLLBARS_OUTSIDE_OVERLAY);
            list.setVerticalScrollbarPosition(View.SCROLLBAR_POSITION_RIGHT);
            AppLongPressListener listener = new AppLongPressListener(activity, list);
            list.setOnTouchListener(listener);
            list.setOnScrollListener(listener);
        } catch (Throwable ignored) {
        }
    }

    private static final class AppLongPressListener
            implements View.OnTouchListener, AbsListView.OnScrollListener {
        private final Activity activity;
        private final ListView list;
        private final Handler handler = new Handler();
        private float downX;
        private float downY;
        private int position = -1;
        private boolean fired = false;

        private final Runnable longPress = new Runnable() {
            @Override public void run() {
                try {
                    if (position < 0 || fired) return;
                    if (getBooleanField(activity, "listGuardMoved", false)) return;
                    fired = true;
                    list.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
                    list.cancelPendingInputEvents();
                    list.setPressed(false);
                    View row = list.getChildAt(position - list.getFirstVisiblePosition());
                    if (row != null) row.setPressed(false);
                    call(activity, "extractAppApk", new Class<?>[]{int.class},
                            new Object[]{Integer.valueOf(position)});
                    setBooleanField(activity, "listGuardMoved", true);
                } catch (Throwable ignored) {
                }
            }
        };

        AppLongPressListener(Activity activity, ListView list) {
            this.activity = activity;
            this.list = list;
        }

        @Override public boolean onTouch(View view, MotionEvent event) {
            boolean consumed = false;
            try {
                Object result = call(activity, "onTouch",
                        new Class<?>[]{View.class, MotionEvent.class},
                        new Object[]{view, event});
                consumed = result instanceof Boolean
                        && ((Boolean) result).booleanValue();
            } catch (Throwable ignored) {
            }

            int action = event.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) {
                cancel();
                fired = false;
                downX = event.getX();
                downY = event.getY();
                position = list.pointToPosition(
                        Math.round(event.getX()), Math.round(event.getY()));
                if (!consumed && position >= 0) {
                    handler.postDelayed(longPress,
                            ViewConfiguration.getLongPressTimeout());
                }
            } else if (action == MotionEvent.ACTION_MOVE) {
                float limit = dp(activity, 4);
                if (Math.abs(event.getX() - downX) > limit
                        || Math.abs(event.getY() - downY) > limit) {
                    cancel();
                }
            } else if (action == MotionEvent.ACTION_UP
                    || action == MotionEvent.ACTION_CANCEL) {
                cancel();
                if (fired) {
                    try {
                        setBooleanField(activity, "listGuardMoved", true);
                    } catch (Throwable ignored) {
                    }
                }
            } else if (action == MotionEvent.ACTION_POINTER_DOWN) {
                cancel();
            }
            if (consumed) cancel();
            return consumed;
        }

        @Override public void onScrollStateChanged(AbsListView view, int scrollState) {
            if (scrollState != AbsListView.OnScrollListener.SCROLL_STATE_IDLE) {
                cancel();
            }
        }

        @Override public void onScroll(AbsListView view, int firstVisibleItem,
                                       int visibleItemCount, int totalItemCount) {
        }

        private void cancel() {
            handler.removeCallbacks(longPress);
        }
    }

    private static String labelOf(ApplicationInfo info, PackageManager pm) {
        String pkg = info.packageName == null ? "" : info.packageName;
        synchronized (LABEL_CACHE) {
            String cached = LABEL_CACHE.get(pkg);
            if (cached != null) return cached;
        }
        String label = pkg;
        try {
            CharSequence loaded = info.loadLabel(pm);
            if (loaded != null) label = loaded.toString();
        } catch (Throwable ignored) {
        }
        synchronized (LABEL_CACHE) {
            LABEL_CACHE.put(pkg, label);
        }
        return label;
    }

    private static SharedPreferences prefs(Activity activity) {
        try {
            Object prefs = getField(activity, "prefs");
            if (prefs instanceof SharedPreferences) return (SharedPreferences) prefs;
        } catch (Throwable ignored) {
        }
        return activity.getSharedPreferences("melody", 0);
    }

    private static void cancelSearchDebounce(Activity activity) {
        try {
            Handler handler = (Handler) getField(activity, "handler");
            Runnable debounce = (Runnable) getField(activity, "searchDebounce");
            if (handler != null && debounce != null) handler.removeCallbacks(debounce);
        } catch (Throwable ignored) {
        }
    }

    private static View.OnTouchListener guardListener(Activity activity) {
        try {
            Class<?> cls = Class.forName(
                    "jp.melodyfiles.app.MainActivity$DrawerListener");
            Constructor<?> ctor = cls.getConstructor(activity.getClass(), int.class, int.class);
            Object listener = ctor.newInstance(activity, Integer.valueOf(-3),
                    Integer.valueOf(0));
            if (listener instanceof View.OnTouchListener) {
                return (View.OnTouchListener) listener;
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    private static boolean isDark(Activity activity) {
        try {
            Object result = call(activity, "isDarkUi", new Class<?>[0], new Object[0]);
            if (result instanceof Boolean) return ((Boolean) result).booleanValue();
        } catch (Throwable ignored) {
        }
        return getBooleanField(activity, "darkMode", false);
    }

    private static int dp(Activity activity, int value) {
        try {
            Object result = call(activity, "dp", new Class<?>[]{int.class},
                    new Object[]{Integer.valueOf(value)});
            if (result instanceof Integer) return ((Integer) result).intValue();
        } catch (Throwable ignored) {
        }
        float density = activity.getResources().getDisplayMetrics().density;
        return Math.round(value * density);
    }

    private static Object getField(Object target, String name) throws Exception {
        Field field = findField(target.getClass(), name);
        field.setAccessible(true);
        return field.get(target);
    }

    private static void setField(Object target, String name, Object value) throws Exception {
        Field field = findField(target.getClass(), name);
        field.setAccessible(true);
        field.set(target, value);
    }

    private static boolean getBooleanField(Object target, String name, boolean fallback) {
        try {
            Field field = findField(target.getClass(), name);
            field.setAccessible(true);
            return field.getBoolean(target);
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    private static void setBooleanField(Object target, String name, boolean value)
            throws Exception {
        Field field = findField(target.getClass(), name);
        field.setAccessible(true);
        field.setBoolean(target, value);
    }

    private static int getIntField(Object target, String name, int fallback) {
        try {
            Field field = findField(target.getClass(), name);
            field.setAccessible(true);
            return field.getInt(target);
        } catch (Throwable ignored) {
            return fallback;
        }
    }

    private static Field findField(Class<?> cls, String name) throws NoSuchFieldException {
        while (cls != null) {
            try {
                return cls.getDeclaredField(name);
            } catch (NoSuchFieldException e) {
                cls = cls.getSuperclass();
            }
        }
        throw new NoSuchFieldException(name);
    }

    private static Object call(Object target, String name, Class<?>[] types, Object[] args)
            throws Exception {
        Method method = findMethod(target.getClass(), name, types);
        method.setAccessible(true);
        return method.invoke(target, args);
    }

    private static Method findMethod(Class<?> cls, String name, Class<?>[] types)
            throws NoSuchMethodException {
        while (cls != null) {
            try {
                return cls.getDeclaredMethod(name, types);
            } catch (NoSuchMethodException e) {
                cls = cls.getSuperclass();
            }
        }
        throw new NoSuchMethodException(name);
    }
}
