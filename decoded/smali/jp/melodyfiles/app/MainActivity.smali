.class public Ljp/melodyfiles/app/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/melodyfiles/app/MainActivity$FileAdapter;,
        Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;,
        Ljp/melodyfiles/app/MainActivity$AppAdapter;
    }
.end annotation


# static fields
# Polish build version label, shown as the 「バージョン」 row in the Settings
# screen. Standing rule: every polish build updates this single definition to
# its own version label (the v<N> used in the APK file name) as part of the
# build. See PLAN.md.
.field private static final POLISH_VERSION:Ljava/lang/String; = "v115.1"

.field private static final CAT_GENERIC:I = 0x3

.field private static final CAT_LARGEST:I = 0x2

.field private static final CAT_NONE:I = 0x0

.field private static final CAT_RECENT:I = 0x1

.field private static final COL_AMBER:I = -0x4d00

.field private static final COL_AMBER_DIM:I = -0x265bbf

.field private static final COL_BG:I = -0x1000000

.field private static final COL_BTN:I = -0xe4e4e5

.field private static final COL_LINE_D:I = -0xd9d9da

.field private static final COL_L_ACCENT:I = -0xff7685

.field private static final COL_L_BG:I = -0x80807

.field private static final COL_L_CARD:I = -0x1

.field private static final COL_L_FIELD:I = -0xf0f0e

.field private static final COL_L_LINE:I = -0x1f1f20

.field private static final COL_L_SUB:I = -0x8a8a8b

.field private static final COL_L_TEXT:I = -0xdededf

.field private static final COL_PANEL:I = -0xefeff0

.field private static final COL_SUB:I = -0x555556

.field private static final COL_TEXT:I = -0xd0d0e

.field private static final DOC_EXTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final IMAGE_EXTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final KIND_CATEGORY:I = 0x1

.field private static final KIND_DIR:I = 0x0

.field private static final KIND_PLAYLIST:I = 0x2

.field private static final REPEAT_ALL:I = 0x1

.field private static final REPEAT_OFF:I = 0x0

.field private static final REPEAT_ONE:I = 0x2

.field private static final SORT_DATE:I = 0x1

.field private static final SORT_NAME:I = 0x0

.field private static final SORT_SIZE:I = 0x2

.field private static final TEXT_EXTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final VIDEO_EXTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final VIEW_APPS:I = 0x2

.field private static final VIEW_BROWSE:I = 0x1

.field private static final VIEW_HOME:I


# instance fields
.field private adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

.field private final allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private appAdapter:Ljp/melodyfiles/app/MainActivity$AppAdapter;

.field private final appInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private appsListView:Landroid/widget/ListView;

.field private final artCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final artLoading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private infoIndex:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/io/File;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final audioInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljp/melodyfiles/app/AudioInfo;",
            ">;"
        }
    .end annotation
.end field

.field private bassBoost:Landroid/media/audiofx/BassBoost;

.field private bookmarkListBox:Landroid/widget/LinearLayout;

.field private listDialog:Landroid/app/AlertDialog;

.field private breadcrumb:Landroid/widget/TextView;

.field private breadcrumbLine:Landroid/view/View;

.field private abTitle:Landroid/widget/TextView;

.field private abBar:Landroid/widget/LinearLayout;

.field private abSelAllBtn:Landroid/widget/TextView;

.field private abSelRangeBtn:Landroid/widget/TextView;

.field private rangeAnchor:I

.field private rangeMode:Z

.field private browseKind:I

.field private scrollLocKey:Ljava/lang/String;

.field private pendingNavAnim:I

.field private suppressNavAnim:Z

.field private pendingReveal:Ljava/io/File;

.field private revealNavigated:Z

.field private browsePanel:Landroid/widget/LinearLayout;

.field private browseRoot:Landroid/widget/LinearLayout;

.field private categoryTitle:Ljava/lang/String;

.field private audioGroupDir:Ljava/io/File;

.field private audioArtistDir:Ljava/io/File;

.field private bcFirstLabel:Ljava/lang/String;

.field private categoryType:I

.field private final chromeBars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final chromeBtns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/Button;",
            ">;"
        }
    .end annotation
.end field

.field private clipboardCut:Z

.field private final clipboardFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private currentDir:Ljava/io/File;

.field private homeEntryDir:Ljava/io/File;

.field private currentInfo:Ljp/melodyfiles/app/AudioInfo;

.field private currentLyrics:Ljp/melodyfiles/app/Lyrics;

.field private currentPlaylist:Ljava/lang/String;

.field private dapArt:Landroid/widget/ImageView;

.field private dapArtFile:Ljava/io/File;

.field private dapClosing:Z

.field private dapCloseGen:I

.field private dapSwipeActive:Z

.field private dapSwipeBaseY:F

.field private dapSwipeDownX:F

.field private dapSwipeDownY:F

.field private dapSwipeDragging:Z

.field private dapArtist:Landroid/widget/TextView;

.field private dapKeepOn:Landroid/widget/CheckBox;

.field private dapLyric:Landroid/widget/TextView;

.field private dapPanel:Landroid/widget/FrameLayout;

.field private dapPortrait:Z

.field private dapPlaceholder:Landroid/widget/TextView;

.field private dapPlayButton:Landroid/widget/Button;

.field private dapRepeatButton:Landroid/widget/Button;

.field private dapSeek:Landroid/widget/SeekBar;

.field private dapShuffleButton:Landroid/widget/Button;

.field private dapSignal:Landroid/widget/TextView;

.field private dapSpec:Landroid/widget/TextView;

.field private dapTime:Landroid/widget/TextView;

.field private dapTitle:Landroid/widget/TextView;

.field private final displayItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private equalizer:Landroid/media/audiofx/Equalizer;

.field private ftpServer:Ljp/melodyfiles/app/FtpServer;

.field private ftpStatusLabel:Landroid/widget/TextView;

.field private gridMode:Z

.field private darkMode:Z

.field private rootFrame:Landroid/widget/FrameLayout;

.field private materialMode:Z

.field public static matDesign:Z

.field private gridToggleButton:Landroid/widget/Button;

.field private groupButton:Landroid/widget/Button;

.field private groupMode:I

.field private final handler:Landroid/os/Handler;

.field private checkRow:Landroid/widget/LinearLayout;

.field private hiddenCheck:Landroid/widget/CheckBox;

.field private homePanel:Landroid/widget/LinearLayout;

.field private homeStatsDone:Z

.field private homeStatsLoading:Z

.field private imageGrid:Landroid/widget/GridView;

.field private imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

.field private imagePanel:Landroid/widget/FrameLayout;

.field private lastLyricIndex:I

.field private lastSignalUpdate:J

.field private listView:Landroid/widget/ListView;

.field private lyricLabel:Landroid/widget/TextView;

.field private lyricsForFile:Ljava/io/File;

.field private modeButton:Landroid/widget/Button;

.field private modeLabel:Landroid/widget/TextView;

.field private musicMode:Z

.field private scanBudget:I

.field private nowPlaying:Landroid/widget/TextView;

.field private nowSpec:Landroid/widget/TextView;

.field private pasteBar:Landroid/widget/LinearLayout;

.field private pasteLabel:Landroid/widget/TextView;

.field private pasteRunning:Z

.field private pasteCancel:Z

.field private pasteDialog:Landroid/app/AlertDialog;

.field private pdTitle:Landroid/widget/TextView;

.field private pdPct:Landroid/widget/TextView;

.field private pdSrc:Landroid/widget/TextView;

.field private pdDst:Landroid/widget/TextView;

.field private pdBytes:Landroid/widget/TextView;

.field private pdSpeed:Landroid/widget/TextView;

.field private pdBar:Landroid/widget/ProgressBar;

.field private pdItems:Landroid/widget/TextView;

.field private pdElapsed:Landroid/widget/TextView;

.field private pdTotalBytes:J

.field private pdDoneBytes:J

.field private pdTotalItems:I

.field private pdDoneItems:I

.field private pdStartTime:J

.field private pdLastPost:J

.field private pdCut:Z

.field private pdCurSrc:Ljava/lang/String;

.field private pdCurDst:Ljava/lang/String;

.field private permBar:Landroid/widget/LinearLayout;

.field private playButton:Landroid/widget/Button;

.field private player:Landroid/media/MediaPlayer;

.field private playerArt:Landroid/widget/ImageView;

.field private playerArtFile:Ljava/io/File;

.field private playerArtGlyph:Landroid/widget/TextView;

.field private playerPanel:Landroid/widget/LinearLayout;

.field private playlistListBox:Landroid/widget/LinearLayout;

.field private prefs:Landroid/content/SharedPreferences;

.field private settingsDialog:Landroid/app/AlertDialog;

.field private extDialog:Landroid/app/AlertDialog;

.field private extModules:Ljava/util/List;

.field private pluginClasses:Ljava/util/Map;

.field private final queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljp/melodyfiles/app/AudioInfo;",
            ">;"
        }
    .end annotation
.end field

.field private queueIndex:I

.field private final random:Ljava/util/Random;

.field private recursive:Z

.field private recursiveCheck:Landroid/widget/CheckBox;

.field private repeat:I

.field private repeatButton:Landroid/widget/Button;

.field private final rootDir:Ljava/io/File;

.field private scanning:Z

.field private searchBox:Landroid/widget/EditText;

.field private seekBar:Landroid/widget/SeekBar;

.field private seeking:Z

.field private selShareButton:Landroid/widget/Button;

.field private selMoreButton:Landroid/widget/Button;

.field private final selection:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private selectionBar:Landroid/widget/LinearLayout;

.field private selectionBarScroller:Landroid/widget/HorizontalScrollView;

.field private selectionCountLabel:Landroid/widget/TextView;

.field private selectionMode:Z

.field private savedTitle:Ljava/lang/CharSequence;

.field private showHidden:Z

.field private shuffle:Z

.field private shuffleButton:Landroid/widget/Button;

.field private signalPathLabel:Landroid/widget/TextView;

.field private silentButtonLabel:Landroid/widget/TextView;

.field private silentChip:Landroid/widget/TextView;

.field private silentDap:Z

.field private silentDesc:Landroid/widget/TextView;

.field private sortButton:Landroid/widget/Button;

.field private sortMode:I

.field private storageBar:Landroid/widget/ProgressBar;

.field private storagePct:Landroid/widget/TextView;

.field private storageText:Landroid/widget/TextView;

.field private textEditorEdit:Landroid/widget/EditText;

.field private textEditorFile:Ljava/io/File;

.field private textEditorName:Landroid/widget/TextView;

.field private textPanel:Landroid/widget/FrameLayout;

.field private final thumbCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final thumbLoading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final apkIconCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private final apkIconLoading:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final apkIconFailed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final searchDebounce:Ljava/lang/Runnable;

.field private final ticker:Ljava/lang/Runnable;

.field private final tileCaptions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private timeLabel:Landroid/widget/TextView;

.field private viewMode:I

.field private final viewerFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private viewerImage:Landroid/widget/ImageView;

.field private viewerIndex:I

.field private viewerName:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 113
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "jpg"

    const-string v2, "jpeg"

    const-string v3, "png"

    const-string v4, "gif"

    const-string v5, "bmp"

    const-string v6, "webp"

    const-string v7, "heic"

    const-string v8, "heif"

    const-string v9, "svg"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    .line 115
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "mp4"

    const-string v2, "mkv"

    const-string v3, "avi"

    const-string v4, "mov"

    const-string v5, "webm"

    const-string v6, "3gp"

    const-string v7, "wmv"

    const-string v8, "flv"

    const-string v9, "m4v"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ljp/melodyfiles/app/MainActivity;->VIDEO_EXTS:Ljava/util/Set;

    .line 117
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "txt"

    const-string v2, "lrc"

    const-string v3, "m3u"

    const-string v4, "m3u8"

    const-string v5, "log"

    const-string v6, "md"

    const-string v7, "csv"

    const-string v8, "json"

    const-string v9, "xml"

    const-string v10, "ini"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ljp/melodyfiles/app/MainActivity;->TEXT_EXTS:Ljava/util/Set;

    .line 119
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "pdf"

    const-string v2, "doc"

    const-string v3, "docx"

    const-string v4, "xls"

    const-string v5, "xlsx"

    const-string v6, "ppt"

    const-string v7, "pptx"

    const-string v8, "txt"

    const-string v9, "md"

    const-string v10, "csv"

    const-string v11, "rtf"

    const-string v12, "odt"

    const-string v13, "ods"

    const-string v14, "odp"

    const-string v15, "epub"

    const-string v16, "zip"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Ljp/melodyfiles/app/MainActivity;->DOC_EXTS:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 84
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 123
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    .line 127
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->sortMode:I

    .line 128
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    .line 129
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    .line 130
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->recursive:Z

    .line 131
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    .line 132
    const/4 v1, 0x0

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentPlaylist:Ljava/lang/String;

    .line 133
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    .line 134
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    .line 135
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    .line 136
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    .line 137
    const-string v1, ""

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    .line 138
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->scanning:Z

    .line 141
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    .line 145
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    .line 146
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    .line 160
    const/4 v1, -0x2

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->lastLyricIndex:I

    .line 169
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    .line 170
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerIndex:I

    .line 174
    new-instance v1, Ljp/melodyfiles/app/LruThumbCache;

    invoke-direct {v1}, Ljp/melodyfiles/app/LruThumbCache;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->thumbCache:Ljava/util/Map;

    .line 175
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->thumbLoading:Ljava/util/Set;

    new-instance v1, Ljp/melodyfiles/app/LruThumbCache;

    invoke-direct {v1}, Ljp/melodyfiles/app/LruThumbCache;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->apkIconCache:Ljava/util/Map;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->apkIconLoading:Ljava/util/Set;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->apkIconFailed:Ljava/util/Set;

    .line 181
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->tileCaptions:Ljava/util/Map;

    .line 182
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->homeStatsDone:Z

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->homeStatsLoading:Z

    .line 184
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    .line 185
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->chromeBars:Ljava/util/List;

    .line 198
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->appInfos:Ljava/util/List;

    .line 201
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    .line 205
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    .line 206
    const/4 v1, -0x1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    .line 207
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    .line 208
    const/4 v1, 0x1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    .line 209
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->random:Ljava/util/Random;

    .line 213
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->seeking:Z

    .line 214
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->handler:Landroid/os/Handler;

    .line 218
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->lastSignalUpdate:J

    .line 230
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artCache:Ljava/util/Map;

    .line 231
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artLoading:Ljava/util/Set;

    .line 233
    new-instance v0, Ljp/melodyfiles/app/MainActivity$1;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/MainActivity$1;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->ticker:Ljava/lang/Runnable;

    new-instance v0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda206;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda206;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchDebounce:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$100(Ljp/melodyfiles/app/MainActivity;)Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Ljp/melodyfiles/app/MainActivity;->seeking:Z

    return p0
.end method

.method static synthetic access$1000(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->dapLyric:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$102(Ljp/melodyfiles/app/MainActivity;Z)Z
    .locals 0

    .line 84
    iput-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->seeking:Z

    return p1
.end method

.method static synthetic access$1100(Ljp/melodyfiles/app/MainActivity;)Ljp/melodyfiles/app/AudioInfo;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    return-object p0
.end method

.method static synthetic access$1200(Ljp/melodyfiles/app/MainActivity;)J
    .locals 2

    .line 84
    iget-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->lastSignalUpdate:J

    return-wide v0
.end method

.method static synthetic access$1202(Ljp/melodyfiles/app/MainActivity;J)J
    .locals 0

    .line 84
    iput-wide p1, p0, Ljp/melodyfiles/app/MainActivity;->lastSignalUpdate:J

    return-wide p1
.end method

.method static synthetic access$1300(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    .line 84
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSignalPath()V

    return-void
.end method

.method static synthetic access$1400(Ljp/melodyfiles/app/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1500(Ljp/melodyfiles/app/MainActivity;)V
    .locals 4

    .line 84
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->searchDebounce:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->searchDebounce:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$debounceSearch$206$jp-melodyfiles-app-MainActivity()V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyFilter()V

    return-void
.end method

.method static synthetic access$1900(Ljp/melodyfiles/app/MainActivity;)Landroid/media/audiofx/Equalizer;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    return-object p0
.end method

.method static synthetic access$200(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/SeekBar;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2100(Ljp/melodyfiles/app/MainActivity;I)I
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/Bitmap;
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->thumbFor(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Ljp/melodyfiles/app/MainActivity;)Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    return p0
.end method

.method static synthetic access$2400(Ljp/melodyfiles/app/MainActivity;)Ljava/util/Set;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$2500(Ljp/melodyfiles/app/MainActivity;)Z
    .locals 0

    .line 84
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isDarkUi()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2600(Ljp/melodyfiles/app/MainActivity;)Z
    .locals 0

    .line 84
    iget-boolean p0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    return p0
.end method

.method static synthetic access$2700(Ljp/melodyfiles/app/MainActivity;)I
    .locals 0

    .line 84
    iget p0, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    return p0
.end method

.method static synthetic access$2800(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 84
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->groupKey(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2, p3}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$3000(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/FrameLayout;
    .locals 0

    .line 84
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->folderIcon()Landroid/widget/FrameLayout;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3100(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2}, Ljp/melodyfiles/app/MainActivity;->artworkFor(Ljava/io/File;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3200()Ljava/util/Set;
    .locals 1

    .line 84
    sget-object v0, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$3300(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Z)Landroid/widget/TextView;
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2}, Ljp/melodyfiles/app/MainActivity;->fileBadge(Ljava/io/File;Z)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3400(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3500(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3600(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->appInfos:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$3700(Ljp/melodyfiles/app/MainActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->infoIndex:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$3800(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->extOn(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$3900(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->fileIconDrawable(Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4000(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->apkIconFor(Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4010(Ljp/melodyfiles/app/MainActivity;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->gridFallbackIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4020(Ljp/melodyfiles/app/MainActivity;I)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->iconById(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/SeekBar;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$500(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->timeLabel:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->dapTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Ljp/melodyfiles/app/MainActivity;)Ljp/melodyfiles/app/Lyrics;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->currentLyrics:Ljp/melodyfiles/app/Lyrics;

    return-object p0
.end method

.method static synthetic access$800(Ljp/melodyfiles/app/MainActivity;)I
    .locals 0

    .line 84
    iget p0, p0, Ljp/melodyfiles/app/MainActivity;->lastLyricIndex:I

    return p0
.end method

.method static synthetic access$802(Ljp/melodyfiles/app/MainActivity;I)I
    .locals 0

    .line 84
    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->lastLyricIndex:I

    return p1
.end method

.method static synthetic access$900(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 84
    iget-object p0, p0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    return-object p0
.end method

.method private addBookmark(Ljava/io/File;)V
    .locals 4

    .line 1483
    if-nez p1, :cond_0

    return-void

    .line 1484
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getBookmarks()Ljava/util/List;

    move-result-object v0

    .line 1485
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 1486
    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1487
    const-string p1, "\u65e2\u306b\u30d6\u30c3\u30af\u30de\u30fc\u30af\u6e08\u307f\u3067\u3059"

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1488
    return-void

    .line 1490
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1491
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->saveBookmarks(Ljava/util/List;)V

    .line 1492
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u30d6\u30c3\u30af\u30de\u30fc\u30af\u3057\u307e\u3057\u305f: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1493
    return-void
.end method

.method private addToZip(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2061
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 2062
    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    .line 2063
    if-eqz p2, :cond_0

    array-length v0, p2

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p2, v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, p1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->addToZip(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2064
    :cond_0
    return-void

    .line 2066
    :cond_1
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 2067
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/zip/ZipEntry;->setTime(J)V

    .line 2068
    invoke-virtual {p1, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 2069
    new-instance p3, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {p3, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 2070
    const/high16 p2, 0x10000

    :try_start_0
    new-array p2, p2, [B

    .line 2072
    :goto_1
    invoke-virtual {p3, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-ltz v0, :cond_2

    invoke-virtual {p1, p2, v1, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 2073
    :cond_2
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 2074
    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 2075
    return-void

    .line 2069
    :catchall_0
    move-exception p1

    :try_start_1
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
.end method

.method private applyBrowseTheme()V
    .locals 9

    .line 363
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 364
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isDarkUi()Z

    move-result v0

    .line 365
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    const/high16 v2, -0x1000000

    const/4 v3, -0x1

    if-eqz v0, :cond_1

    move v4, v2

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 366
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->chromeBars:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    if-eqz v0, :cond_2

    const v5, -0xf5f5f6

    goto :goto_2

    :cond_2
    move v5, v3

    :goto_2
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    .line 367
    :cond_3
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    invoke-direct {p0, v4, v0}, Ljp/melodyfiles/app/MainActivity;->styleChromeButton(Landroid/widget/Button;Z)V

    goto :goto_3

    .line 368
    :cond_4
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    const/16 v4, -0x4d00

    const v5, -0xdededf

    if-eqz v0, :cond_5

    move v6, v4

    goto :goto_4

    :cond_5
    move v6, v5

    :goto_4
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 369
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    const v6, -0x555556

    goto :goto_5

    :cond_6
    const v6, -0x8a8a8b

    :goto_5
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 370
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    const v6, -0xd0d0e

    if-eqz v1, :cond_a

    .line 371
    if-eqz v0, :cond_7

    const v7, -0xe4e4e5

    goto :goto_6

    :cond_7
    const v7, -0xf0f0e

    :goto_6
    const/high16 v8, 0x41200000    # 10.0f

    invoke-static {p0, v7, v8}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 372
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_8

    move v7, v6

    goto :goto_7

    :cond_8
    move v7, v5

    :goto_7
    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 373
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_9

    const v7, -0x888889

    goto :goto_8

    :cond_9
    const v7, -0x616162

    :goto_8
    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 375
    :cond_a
    if-eqz v0, :cond_b

    move v1, v4

    goto :goto_9

    :cond_b
    const v1, -0xff7685

    :goto_9
    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    .line 376
    iget-object v7, p0, Ljp/melodyfiles/app/MainActivity;->hiddenCheck:Landroid/widget/CheckBox;

    if-eqz v7, :cond_d

    .line 377
    if-eqz v0, :cond_c

    move v8, v6

    goto :goto_a

    :cond_c
    move v8, v5

    :goto_a
    invoke-virtual {v7, v8}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 378
    iget-object v7, p0, Ljp/melodyfiles/app/MainActivity;->hiddenCheck:Landroid/widget/CheckBox;

    invoke-virtual {v7, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 380
    :cond_d
    iget-object v7, p0, Ljp/melodyfiles/app/MainActivity;->recursiveCheck:Landroid/widget/CheckBox;

    if-eqz v7, :cond_f

    .line 381
    if-eqz v0, :cond_e

    move v5, v6

    :cond_e
    invoke-virtual {v7, v5}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 382
    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->recursiveCheck:Landroid/widget/CheckBox;

    invoke-virtual {v5, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 384
    :cond_f
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    const v5, -0xff96a4

    const v6, -0xefeff0

    const v7, -0x1f0d0f

    if-eqz v1, :cond_12

    .line 385
    if-eqz v0, :cond_10

    const v8, -0xf0b3a4

    goto :goto_b

    :cond_10
    const v8, -0xf0b3a4

    :goto_b
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 386
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->pasteLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    const v8, -0x1

    goto :goto_c

    :cond_11
    const v8, -0x1

    :goto_c
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 388
    :cond_12
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_15

    .line 389
    if-eqz v0, :cond_13

    goto :goto_d

    :cond_13
    move v6, v7

    :goto_d
    const v6, -0xf0b3a4

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 390
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selectionCountLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    goto :goto_e

    :cond_14
    move v4, v5

    :goto_e
    const v4, -0x1

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 392
    :cond_15
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v1, :cond_18

    .line 393
    if-eqz v0, :cond_16

    move v4, v2

    goto :goto_f

    :cond_16
    move v4, v3

    :goto_f
    invoke-virtual {v1, v4}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 394
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 395
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 397
    :cond_18
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumbLine:Landroid/view/View;

    if-eqz v1, :run112_bc_skip

    if-eqz v0, :run112_bc_light

    const v4, -0xb2b2b3

    goto :run112_bc_set

    :run112_bc_light
    const v4, -0x575758

    :run112_bc_set
    invoke-virtual {v1, v4}, Landroid/view/View;->setBackgroundColor(I)V

    :run112_bc_skip
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v1, :cond_1a

    if-eqz v0, :cond_19

    goto :goto_11

    :cond_19
    move v2, v3

    :goto_11
    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setBackgroundColor(I)V

    .line 398
    :cond_1a
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    .line 399
    :cond_1b
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->notifyDataSetChanged()V

    .line 400
    :cond_1c
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyMaterialOverrides()V

    return-void
.end method

.method private toggleMaterialDesign()V
    .locals 3

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    if-eqz v0, :cond_tmd_on

    const/4 v0, 0x0

    goto :goto_tmd_set

    :cond_tmd_on
    const/4 v0, 0x1

    :goto_tmd_set
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    sput-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_tmd_live

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "material_mode"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_tmd_live
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyDesignLive()V

    return-void
.end method

.method private darkMappedColor(I)I
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :dmc_1

    const p1, -0xe0e0e1

    return p1

    :dmc_1
    const v0, -0x80807

    if-ne p1, v0, :dmc_2

    const p1, -0xededee

    return p1

    :dmc_2
    const v0, -0xdededf

    if-ne p1, v0, :dmc_3

    const p1, -0x111112

    return p1

    :dmc_3
    const v0, -0x8a8a8b

    if-ne p1, v0, :dmc_4

    const p1, -0x555556

    return p1

    :dmc_4
    const v0, -0x1f1f20

    if-ne p1, v0, :dmc_5

    const p1, -0xb2b2b3

    return p1

    :dmc_5
    const v0, -0xf0f0e

    if-ne p1, v0, :dmc_6

    const p1, -0xe0e0e1

    return p1

    :dmc_6
    const v0, -0xbdbdbe

    if-ne p1, v0, :dmc_done

    const p1, -0x111112

    :dmc_done
    return p1
.end method

.method private darkStroke(I)I
    .locals 1

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :ds_keep

    const v0, -0x1f1f20

    if-ne p1, v0, :ds_keep

    const p1, -0xb2b2b3

    :ds_keep
    return p1
.end method

.method private darkBtnStroke(Landroid/widget/Button;)V
    .locals 3

    if-eqz p1, :dbs_done

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :dbs_done

    invoke-virtual {p1}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :dbs_done

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    const v2, -0xb2b2b3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :dbs_done
    return-void
.end method

.method private applyDarkInputs(Landroid/view/View;)V
    .locals 4

    if-eqz p1, :adi_done

    instance-of v0, p1, Landroid/widget/EditText;

    if-eqz v0, :adi_kids

    move-object v0, p1

    check-cast v0, Landroid/widget/EditText;

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    const v1, -0x555556

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const v1, -0x111112

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    :adi_kids
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :adi_done

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :adi_loop
    if-ge v2, v1, :adi_done

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->applyDarkInputs(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :adi_loop

    :adi_done
    return-void
.end method

.method private alignDialogInputs(Landroid/app/AlertDialog;)V
    .locals 4

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "custom"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :alin_done

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :alin_done

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->alignInputTree(Landroid/view/View;)V

    :alin_done
    return-void
.end method

.method private alignInputTree(Landroid/view/View;)V
    .locals 5

    if-eqz p1, :ait2_done

    instance-of v0, p1, Landroid/widget/EditText;

    if-eqz v0, :ait2_kids

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :ait2_kids

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v1, 0x14

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :ait2_kids
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :ait2_done

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :ait2_loop
    if-ge v2, v1, :ait2_done

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->alignInputTree(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :ait2_loop

    :ait2_done
    return-void
.end method

.method private applyDarkTree(Landroid/view/View;)V
    .locals 7

    if-eqz p1, :adt_done

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :adt_text

    instance-of v1, v0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :adt_grad

    check-cast v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->darkMappedColor(I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setBackgroundColor(I)V

    goto :adt_text

    :adt_grad
    instance-of v1, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :adt_text

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/GradientDrawable;->getColor()Landroid/content/res/ColorStateList;

    move-result-object v1

    if-eqz v1, :adt_text

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->darkMappedColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :adt_text
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :adt_kids

    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->darkMappedColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :adt_kids
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :adt_done

    move-object v0, p1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :adt_loop
    if-ge v2, v1, :adt_done

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :adt_loop

    :adt_done
    return-void
.end method

.method private toggleColorMode()V
    .locals 3

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :cond_tcm_on

    const/4 v0, 0x0

    goto :goto_tcm_set

    :cond_tcm_on
    const/4 v0, 0x1

    :goto_tcm_set
    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_tcm_live

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "color_dark"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_tcm_live
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyDesignLive()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyRootBackdrop()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :cond_tcm_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    :cond_tcm_done
    return-void
.end method

.method private applyDesignLive()V
    .locals 5

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyActionBarTheme()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abBar:Landroid/widget/LinearLayout;

    if-eqz v0, :dl_bar_done

    const/4 v1, -0x1

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->matOnSurface(I)I

    move-result v1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    :dl_bar_loop
    if-ge v3, v2, :dl_bar_done

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/TextView;

    if-eqz v4, :dl_bar_next

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :dl_bar_next
    add-int/lit8 v3, v3, 0x1

    goto :dl_bar_loop

    :dl_bar_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abSelAllBtn:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->tintAbIcon(Landroid/widget/TextView;)V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abSelRangeBtn:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->tintAbIcon(Landroid/widget/TextView;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyBrowseTheme()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebuildHomePanel()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :dl_home_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    :dl_home_done
    return-void
.end method

.method private tintAbIcon(Landroid/widget/TextView;)V
    .locals 3

    if-eqz p1, :tai_done

    invoke-virtual {p1}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :tai_done

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    if-eqz v1, :tai_clear

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    goto :tai_done

    :tai_clear
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :tai_done
    return-void
.end method

.method private rebuildHomePanel()V
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    if-eqz v0, :rhp_done

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :rhp_done

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v5

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildHomePanel()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {v1, v4, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateStorageBar()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshBookmarks()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshPlaylists()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadHomeStats()V

    :rhp_done
    return-void
.end method

.method private applyMaterialOverrides()V
    .locals 9

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    if-eqz v0, :mo_done

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isDarkUi()Z

    move-result v0

    if-nez v0, :mo_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    if-eqz v0, :mo_skip_root

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :mo_skip_root
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->chromeBars:Ljava/util/List;

    if-eqz v0, :mo_bars_done

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :mo_bar_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :mo_bars_done

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :mo_bar_loop

    :mo_bars_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    if-eqz v0, :mo_btns_done

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :mo_btn_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :mo_btns_done

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const/4 v3, -0x1

    const v4, -0x1f1f20

    const/high16 v5, 0x41a00000    # 20.0f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {p0, v3, v4, v5, v6}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v3, -0xbdbdbe

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextColor(I)V

    goto :mo_btn_loop

    :mo_btns_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    if-eqz v0, :mo_skip_crumb

    const v2, -0xdededf

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :mo_skip_crumb
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    if-eqz v0, :mo_skip_mode

    const v2, -0x8a8a8b

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :mo_skip_mode
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :mo_skip_search

    const v2, -0xf0f0e

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {p0, v2, v3}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v2, -0xdededf

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextColor(I)V

    const v2, -0x616162

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    :mo_skip_search
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->hiddenCheck:Landroid/widget/CheckBox;

    if-eqz v0, :mo_skip_hidden

    const v2, -0xff7685

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    const v2, -0xdededf

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setTextColor(I)V

    :mo_skip_hidden
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->recursiveCheck:Landroid/widget/CheckBox;

    if-eqz v0, :mo_skip_rec

    const v2, -0xff7685

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    const v2, -0xdededf

    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setTextColor(I)V

    :mo_skip_rec
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    if-eqz v0, :mo_skip_paste

    const v2, -0xf0b3a4

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteLabel:Landroid/widget/TextView;

    if-eqz v0, :mo_skip_paste

    const v2, -0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :mo_skip_paste
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :mo_skip_selbar

    const v2, -0xf0b3a4

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selectionBarScroller:Landroid/widget/HorizontalScrollView;

    if-eqz v1, :mo_skip_scroller

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    :mo_skip_scroller
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selectionCountLabel:Landroid/widget/TextView;

    if-eqz v1, :mo_skip_count

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    :mo_skip_count
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    const/4 v4, 0x0

    :mo_sel_loop
    if-ge v4, v3, :mo_skip_selbar

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    instance-of v6, v5, Landroid/widget/Button;

    if-eqz v6, :mo_sel_next

    check-cast v5, Landroid/widget/Button;

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextColor(I)V

    invoke-virtual {v5}, Landroid/widget/Button;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const/4 v5, 0x1

    aget-object v6, v6, v5

    if-eqz v6, :mo_sel_next

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const/4 v5, -0x1

    invoke-virtual {v6, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :mo_sel_next
    add-int/lit8 v4, v4, 0x1

    goto :mo_sel_loop

    :mo_skip_selbar
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :mo_skip_list

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    :mo_skip_list
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :mo_done

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setBackgroundColor(I)V

    :mo_done
    return-void
.end method

.method private applyDialogShape(Landroid/app/AlertDialog;)V
    .locals 3

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    if-eqz v0, :dlgshape_done

    if-eqz p1, :dlgshape_done

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :dlgshape_done

    const/4 v1, -0x1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v1, v2}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :dlgshape_done
    return-void
.end method

.method private applyDarkDialogFrame(Landroid/app/AlertDialog;)V
    .locals 4

    if-eqz p1, :ddf_done

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->alignDialogInputs(Landroid/app/AlertDialog;)V

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :ddf_done

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :ddf_title

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    if-eqz v1, :ddf_legacy

    const v1, -0xe0e0e1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v1, v2}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :ddf_title

    :ddf_legacy
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0xe0e0e1

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :ddf_title
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "alertTitle"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :ddf_title_legacy

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :ddf_title_legacy

    check-cast v0, Landroid/widget/TextView;

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :ddf_btn

    :ddf_title_legacy
    const v0, 0x1020016

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :ddf_btn

    check-cast v0, Landroid/widget/TextView;

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :ddf_btn
    const/4 v0, -0x2

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :ddf_btn_pos

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    :ddf_btn_pos
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :ddf_btn_neu

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    :ddf_btn_neu
    const/4 v0, -0x3

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :ddf_msg

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    :ddf_msg
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :ddf_msg_legacy

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :ddf_custom

    check-cast v0, Landroid/widget/TextView;

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :ddf_custom

    :ddf_msg_legacy
    const v0, 0x102000b

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :ddf_custom

    check-cast v0, Landroid/widget/TextView;

    const v1, -0x111112

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :ddf_custom
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "custom"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :ddf_done

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :ddf_done

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkInputs(Landroid/view/View;)V

    :ddf_done
    return-void
.end method

.method private applyDarkListMenu(Landroid/app/AlertDialog;)V
    .locals 3

    if-eqz p1, :dlm_done

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :dlm_done

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    if-eqz v0, :dlm_done

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0xb2b2b3

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Ljp/melodyfiles/app/DarkListLayoutListener;

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/DarkListLayoutListener;-><init>(Landroid/widget/ListView;)V

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :dlm_done
    return-void
.end method

.method private applyRootBackdrop()V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    if-eqz v0, :arb_done

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v1, :arb_light

    const v1, -0xededee

    goto :arb_set

    :arb_light
    const v1, -0x80807

    :arb_set
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :arb_win

    invoke-virtual {v2, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :arb_win
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :arb_done

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :arb_done
    return-void
.end method

.method private animateNavView(Landroid/view/View;I)V
    .locals 7

    if-eqz p1, :nav_anim_ret

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v0, v1

    int-to-float v1, p2

    mul-float/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationX(F)V

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :nav_anim_ret
    return-void
.end method

.method private animateHomeIn()V
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    if-eqz v0, :ahin_ret

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v1, v2

    neg-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda227;

    invoke-direct {v1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda227;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :ahin_ret
    return-void
.end method

.method synthetic lambda$homeSlideStart$227$jp-melodyfiles-app-MainActivity()V
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    if-eqz v0, :hss_ret

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    if-nez v1, :hss_snap

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    if-nez v1, :hss_snap

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :hss_snap
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v1, 0x0

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :hss_ret
    return-void
.end method

.method private maybeAnimateNavSwap()V
    .locals 2

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    const/4 v1, 0x0

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    if-eqz v0, :mas_ret

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    if-nez v1, :mas_ret

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    invoke-direct {p0, v1, v0}, Ljp/melodyfiles/app/MainActivity;->animateNavView(Landroid/view/View;I)V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-direct {p0, v1, v0}, Ljp/melodyfiles/app/MainActivity;->animateNavView(Landroid/view/View;I)V

    :mas_ret
    return-void
.end method

.method private resetScrollIfLocChanged()V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez v1, :rsl_kind1

    const-string v1, "D:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    if-eqz v1, :rsl_key_done

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :rsl_key_done

    :rsl_kind1
    const/4 v2, 0x1

    if-ne v1, v2, :rsl_kind2

    const-string v1, "C:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-eqz v1, :rsl_artist_key

    const-string v1, ":G:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :rsl_key_done

    :rsl_artist_key
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v1, :rsl_key_done

    const-string v1, ":A:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :rsl_key_done

    :rsl_kind2
    const-string v1, "P:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentPlaylist:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :rsl_key_done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->scrollLocKey:Ljava/lang/String;

    if-eqz v1, :rsl_do_reset

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :rsl_return

    :rsl_do_reset
    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->scrollLocKey:Ljava/lang/String;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->maybeAnimateNavSwap()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :rsl_grid

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelection(I)V

    :rsl_grid
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :rsl_return

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setSelection(I)V

    :rsl_return
    return-void
.end method

.method private applyFilter()V
    .locals 5

    .line 1648
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1649
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1650
    :goto_0
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->buildAudioGroupList(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->buildAudioArtistList(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-eqz v3, :agf_pass

    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :agf_cmp

    goto :goto_1

    :agf_cmp
    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :agf_pass

    goto :goto_1

    :agf_pass
    .line 1651
    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 1652
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    .line 1653
    :cond_2
    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v3, :mf_keep

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :mf_af_file

    const/16 v3, 0x1f40

    iput v3, p0, Ljp/melodyfiles/app/MainActivity;->scanBudget:I

    const/16 v3, 0x8

    invoke-direct {p0, v2, v3}, Ljp/melodyfiles/app/MainActivity;->dirHasAudio(Ljava/io/File;I)Z

    move-result v3

    if-nez v3, :mf_keep

    goto :goto_1

    :mf_af_file
    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :mf_keep

    goto :goto_1

    :mf_keep
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1654
    goto :goto_1

    .line 1655
    :cond_3
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    .line 1656
    :cond_4
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->notifyDataSetChanged()V

    .line 1657
    :cond_5
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateGridVisibility()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->resetScrollIfLocChanged()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->revealPendingItem()V

    .line 1658
    return-void
.end method

.method private revealPendingItem()V
    .locals 7

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->pendingReveal:Ljava/io/File;

    if-nez v4, :cond_rv_have

    return-void

    :cond_rv_have
    invoke-virtual {v4}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_rv_pok

    goto :goto_rv_giveup

    :cond_rv_pok
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->browsePanel:Landroid/widget/LinearLayout;

    if-nez v3, :cond_rv_bp

    goto :goto_rv_navcheck

    :cond_rv_bp
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v3

    if-nez v3, :goto_rv_navcheck

    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez v3, :goto_rv_navcheck

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    if-nez v3, :cond_rv_cd

    goto :goto_rv_navcheck

    :cond_rv_cd
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_rv_search

    goto :goto_rv_navcheck

    :cond_rv_search
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_rv_loop
    if-ge v2, v1, :goto_rv_giveup

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_rv_found

    add-int/lit8 v2, v2, 0x1

    goto :goto_rv_loop

    :cond_rv_found
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingReveal:Ljava/io/File;

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->revealNavigated:Z

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :cond_rv_grid

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setSelection(I)V

    :cond_rv_grid
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :cond_rv_ret

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setSelection(I)V

    :cond_rv_ret
    return-void

    :goto_rv_navcheck
    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->revealNavigated:Z

    if-nez v3, :goto_rv_giveup

    const/4 v3, 0x1

    iput-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->revealNavigated:Z

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    if-nez v4, :cond_rv_navgo

    goto :goto_rv_giveup

    :cond_rv_navgo
    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void

    :goto_rv_giveup
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingReveal:Ljava/io/File;

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->revealNavigated:Z

    return-void
.end method

.method private applyKeepScreenOn()V
    .locals 2

    .line 2432
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/16 v1, 0x80

    if-nez v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2433
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 2435
    :cond_0
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 2437
    :goto_0
    return-void
.end method

.method private artworkFor(Ljava/io/File;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    const-string v0, "thumb"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->extOn(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :ext_gate_art_on

    const/4 v0, 0x0

    return-object v0

    :ext_gate_art_on
    .line 2472
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artCache:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 2473
    if-eqz v0, :cond_0

    return-object v0

    .line 2474
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artLoading:Ljava/util/Set;

    monitor-enter v0

    .line 2475
    :try_start_0
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->artLoading:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-object v2

    .line 2476
    :cond_1
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->artLoading:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2477
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2478
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda67;

    invoke-direct {v1, p0, p1, p2}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda67;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2494
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2495
    return-object v2

    .line 2477
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private btn(Ljava/lang/String;)Landroid/widget/Button;
    .locals 4

    .line 286
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 287
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 288
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 289
    const/16 p1, -0x4d00

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 290
    const p1, -0xe4e4e5

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, p1, v1}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 291
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 292
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x2

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/Button;->setPadding(IIII)V

    const/16 p1, 0x20

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 293
    return-object v0
.end method

.method private selIconBtn(Landroid/widget/Button;Ljava/lang/String;)V
    .locals 5

    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x33ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p2, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_sel_icon_done

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0x1e

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p1, v2, v0, v2, v2}, Landroid/widget/Button;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setCompoundDrawablePadding(I)V

    :cond_sel_icon_done
    return-void
.end method

.method private flatBarBtn(Landroid/widget/Button;)V
    .locals 3

    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v1, 0x33ffffff

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v0

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/Button;->setPadding(IIII)V

    const/16 v0, 0x30

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinimumHeight(I)V

    return-void
.end method

.method public static matPrimary(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_primary_keep

    :mat_primary_keep
    return p0
.end method

.method public static matOnSurface(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_onsurface_keep

    :mat_onsurface_keep
    return p0
.end method

.method public static matOnSurfaceVar(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_onsurfacevar_keep

    :mat_onsurfacevar_keep
    return p0
.end method

.method public static matSurface(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_surface_keep

    :mat_surface_keep
    return p0
.end method

.method public static matSurfaceContLow(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_sc_low_keep

    :mat_sc_low_keep
    return p0
.end method

.method public static matSurfaceCont(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_sc_keep

    :mat_sc_keep
    return p0
.end method

.method public static matSurfaceContHigh(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_sc_high_keep

    :mat_sc_high_keep
    return p0
.end method

.method public static matSecContainer(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_seccont_keep

    :mat_seccont_keep
    return p0
.end method

.method public static matOnSecContainer(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_onseccont_keep

    :mat_onseccont_keep
    return p0
.end method

.method public static matOutlineVar(I)I
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_outlinevar_keep

    :mat_outlinevar_keep
    return p0
.end method

.method public static matMenuRadius(F)F
    .locals 1

    sget-boolean v0, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v0, :mat_menuradius_keep

    const/high16 p0, 0x41800000    # 16.0f

    :mat_menuradius_keep
    return p0
.end method

.method private btnBlue(Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    .line 318
    const/4 v0, -0x1

    const/4 v1, 0x0

    const v2, -0xff7685

    invoke-static {v2}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v2

    invoke-static {p0, p1, v2, v0, v1}, Ljp/melodyfiles/app/Ui;->button(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/Button;

    move-result-object p1

    return-object p1
.end method

.method private btnLight(Ljava/lang/String;)Landroid/widget/Button;
    .locals 3

    .line 314
    const v0, -0xbdbdbe

    const v1, -0x1f1f20

    const/4 v2, -0x1

    invoke-static {p0, p1, v2, v0, v1}, Ljp/melodyfiles/app/Ui;->button(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/Button;

    move-result-object p1

    return-object p1
.end method

.method private buildBrowsePanel()Landroid/widget/LinearLayout;
    .locals 16

    .line 750
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    .line 751
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 752
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 753
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 754
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->chromeBars:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 757
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 758
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 759
    const/16 v5, 0x10

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 760
    const/16 v6, 0x8

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x2

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v1, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 761
    const-string v7, "\u30db\u30fc\u30e0"

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v7

    .line 762
    new-instance v9, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda79;

    invoke-direct {v9, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda79;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 763
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 764
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Landroid/widget/Button;->setVisibility(I)V

    .line 765
    const-string v7, ""

    const/high16 v9, 0x41900000    # 18.0f

    const v10, -0xdededf

    invoke-direct {v0, v7, v9, v10}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    .line 766
    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 767
    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 768
    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    const/16 v12, 0xa

    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v11, v13, v4, v14, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v14, 0x9

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v11, v13, v4, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 769
    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v13, v4, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setVisibility(I)V

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 770
    const-string v11, "\u2191 \u4e0a\u3078"

    invoke-direct {v0, v11}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v11

    .line 771
    new-instance v13, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda90;

    invoke-direct {v13, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda90;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v11, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 772
    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 773
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v13, 0x8

    invoke-virtual {v11, v13}, Landroid/widget/Button;->setVisibility(I)V

    .line 774
    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->chromeBars:Ljava/util/List;

    invoke-interface {v11, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 775
    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Ljp/melodyfiles/app/MainActivity;->breadcrumbLine:Landroid/view/View;

    invoke-direct {v0}, Ljp/melodyfiles/app/MainActivity;->isDarkUi()Z

    move-result v10

    if-eqz v10, :run112_bc_init_light

    const v10, -0xb2b2b3

    goto :run112_bc_init_set

    :run112_bc_init_light
    const v10, -0x575758

    :run112_bc_init_set
    invoke-virtual {v9, v10}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v10, 0x1

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v11, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    const v1, -0x8a8a8b

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v7, v11, v1}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 778
    const/16 v13, 0xe

    invoke-direct {v0, v13}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    const/4 v15, 0x2

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v1, v13, v4, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 779
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v11, 0x8

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 782
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    const/16 v11, 0x8

    invoke-virtual {v1, v11}, Landroid/widget/EditText;->setVisibility(I)V

    .line 783
    const-string v10, "\u3053\u306e\u30d5\u30a9\u30eb\u30c0\u5185\u3092\u691c\u7d22"

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 784
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 785
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setTextSize(F)V

    const/16 v10, 0x24

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v1, v10}, Landroid/widget/EditText;->setMinimumHeight(I)V

    .line 786
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    const/16 v10, 0xc

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    const/16 v13, 0x5

    invoke-direct {v0, v13}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v9, 0x5

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v1, v11, v13, v2, v9}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    const v11, 0x800013

    invoke-virtual {v1, v11}, Landroid/widget/EditText;->setGravity(I)V

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    .line 787
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    new-instance v2, Ljp/melodyfiles/app/MainActivity$2;

    invoke-direct {v2, v0}, Ljp/melodyfiles/app/MainActivity$2;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 792
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 794
    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    const/4 v9, 0x2

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v1, v2, v11, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 795
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v2, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 798
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 799
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 800
    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v2, v10, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 801
    const-string v2, "\u97f3\u697d\u30e2\u30fc\u30c9\u3078"

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->modeButton:Landroid/widget/Button;

    .line 802
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda95;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda95;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 803
    const-string v2, "\u4e26\u3073\u66ff\u3048: \u540d\u524d"

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->sortButton:Landroid/widget/Button;

    .line 804
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda96;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda96;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 809
    iget-boolean v2, v0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    if-eqz v2, :cond_0

    const-string v2, "\u8868\u793a: \u30b0\u30ea\u30c3\u30c9"

    goto :goto_0

    :cond_0
    const-string v2, "\u8868\u793a: \u30ea\u30b9\u30c8"

    :goto_0
    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->gridToggleButton:Landroid/widget/Button;

    .line 810
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda97;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda97;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 816
    const-string v2, "\uff0b \u65b0\u898f\u30d5\u30a9\u30eb\u30c0"

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 817
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda98;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda98;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 818
    const-string v8, "\u2605 \u30d6\u30c3\u30af\u30de\u30fc\u30af"

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v8

    .line 819
    new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda99;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda99;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v11, "\u8868\u793a\u8a2d\u5b9a"

    invoke-direct {v0, v11}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v11

    new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda200;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda200;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v11, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 820
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->modeButton:Landroid/widget/Button;

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 821
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->sortButton:Landroid/widget/Button;

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 822
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->gridToggleButton:Landroid/widget/Button;

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 823
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 824
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 825
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->modeButton:Landroid/widget/Button;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 826
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->sortButton:Landroid/widget/Button;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 827
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->gridToggleButton:Landroid/widget/Button;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 828
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 829
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 830
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->chromeBars:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 831
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 832
    invoke-virtual {v2, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 833
    invoke-virtual {v2, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 834
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v10, 0x8

    invoke-virtual {v2, v10}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 837
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 838
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 839
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 840
    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v1, v2, v4, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 841
    new-instance v2, Landroid/widget/CheckBox;

    invoke-direct {v2, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->hiddenCheck:Landroid/widget/CheckBox;

    .line 842
    const-string v8, "\u96a0\u3057\u30d5\u30a1\u30a4\u30eb\u8868\u793a"

    invoke-virtual {v2, v8}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 843
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->hiddenCheck:Landroid/widget/CheckBox;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v2, v8}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 844
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->hiddenCheck:Landroid/widget/CheckBox;

    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda100;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda100;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 845
    new-instance v2, Landroid/widget/CheckBox;

    invoke-direct {v2, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->recursiveCheck:Landroid/widget/CheckBox;

    .line 846
    const-string v8, "\u30b5\u30d6\u30d5\u30a9\u30eb\u30c0\u3082\u691c\u7d22 (\u97f3\u697d)"

    invoke-virtual {v2, v8}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 847
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->recursiveCheck:Landroid/widget/CheckBox;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v2, v8}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 848
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->recursiveCheck:Landroid/widget/CheckBox;

    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda101;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda101;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 849
    invoke-direct/range {p0 .. p0}, Ljp/melodyfiles/app/MainActivity;->groupLabel()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->groupButton:Landroid/widget/Button;

    .line 850
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda102;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda102;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 857
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    iget-object v8, v0, Ljp/melodyfiles/app/MainActivity;->groupButton:Landroid/widget/Button;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 858
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->hiddenCheck:Landroid/widget/CheckBox;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 859
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->recursiveCheck:Landroid/widget/CheckBox;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 860
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->groupButton:Landroid/widget/Button;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 861
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->chromeBars:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 862
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->checkRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 865
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    .line 866
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, -0xf0b3a4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 867
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 868
    const/4 v15, 0x6

    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v1, v2, v8, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 869
    const/16 v1, -0x1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v0, v7, v2, v1}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->pasteLabel:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 870
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v14, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 871
    const-string v1, "\u8cbc\u308a\u4ed8\u3051"

    invoke-direct {v0, v1}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    .line 872
    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda80;

    invoke-direct {v2, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda80;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 873
    const-string v2, "\u30af\u30ea\u30a2"

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 874
    new-instance v7, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda81;

    invoke-direct {v7, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda81;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 875
    invoke-direct {v0, v1}, Ljp/melodyfiles/app/MainActivity;->flatBarBtn(Landroid/widget/Button;)V

    .line 876
    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->flatBarBtn(Landroid/widget/Button;)V

    .line 877
    iget-object v7, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 878
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 879
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 883
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    .line 884
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 885
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 886
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    const/4 v15, 0x2

    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v2, v5, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 890
    const-string v2, "0/0"

    const/high16 v5, 0x41500000    # 13.0f

    const v7, -0xdededf

    invoke-direct {v0, v2, v5, v7}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->selectionCountLabel:Landroid/widget/TextView;

    .line 891
    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v5, v4, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 893
    const-string v2, "\u30b3\u30d4\u30fc"

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 894
    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda83;

    invoke-direct {v5, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda83;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v5, "ic_sel_copy"

    invoke-direct {v0, v2, v5}, Ljp/melodyfiles/app/MainActivity;->selIconBtn(Landroid/widget/Button;Ljava/lang/String;)V

    .line 895
    const-string v5, "\u79fb\u52d5"

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    .line 896
    new-instance v7, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda84;

    invoke-direct {v7, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda84;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v5, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v7, "ic_sel_move"

    invoke-direct {v0, v5, v7}, Ljp/melodyfiles/app/MainActivity;->selIconBtn(Landroid/widget/Button;Ljava/lang/String;)V

    .line 897
    const-string v7, "ZIP\u5727\u7e2e"

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v7

    .line 898
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda85;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda85;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 899
    const-string v8, "\u5171\u6709"

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v8

    iput-object v8, v0, Ljp/melodyfiles/app/MainActivity;->selShareButton:Landroid/widget/Button;

    .line 900
    new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda86;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda86;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 901
    const-string v8, "\u524a\u9664"

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v8

    .line 902
    new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda87;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda87;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v8, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v10, "ic_sel_delete"

    invoke-direct {v0, v8, v10}, Ljp/melodyfiles/app/MainActivity;->selIconBtn(Landroid/widget/Button;Ljava/lang/String;)V

    const-string v13, "\u540d\u524d\u306e\u5909\u66f4"

    invoke-direct {v0, v13}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v13

    new-instance v14, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda203;

    invoke-direct {v14, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda203;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v13, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v14, "ic_sel_rename"

    invoke-direct {v0, v13, v14}, Ljp/melodyfiles/app/MainActivity;->selIconBtn(Landroid/widget/Button;Ljava/lang/String;)V

    .line 903
    const-string v10, "\u305d\u306e\u4ed6"

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v10

    .line 904
    new-instance v11, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda88;

    invoke-direct {v11, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda88;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v10, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v11, "ic_sel_more"

    invoke-direct {v0, v10, v11}, Ljp/melodyfiles/app/MainActivity;->selIconBtn(Landroid/widget/Button;Ljava/lang/String;)V

    iput-object v10, v0, Ljp/melodyfiles/app/MainActivity;->selMoreButton:Landroid/widget/Button;

    .line 908
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 909
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->chromeBtns:Ljava/util/List;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity;->selShareButton:Landroid/widget/Button;

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 912
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 913
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 915
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 916
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 917
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 918
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBarScroller:Landroid/widget/HorizontalScrollView;

    const v2, -0xf0b3a4

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 919
    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 920
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    const v2, -0xf0b3a4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 921
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-direct {v0}, Ljp/melodyfiles/app/MainActivity;->equalizeSelectionBar()V

    .line 924
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    .line 925
    new-instance v1, Ljp/melodyfiles/app/MainActivity$FileAdapter;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Ljp/melodyfiles/app/MainActivity$FileAdapter;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/MainActivity$1;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    .line 926
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v5, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 927
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda89;

    invoke-direct {v5, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda89;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 929
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda91;

    invoke-direct {v5, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda91;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 935
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->registerForContextMenu(Landroid/view/View;)V

    .line 936
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 939
    new-instance v1, Landroid/widget/GridView;

    invoke-direct {v1, v0}, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    .line 940
    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setNumColumns(I)V

    .line 941
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    const/16 v5, 0x6e

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/GridView;->setColumnWidth(I)V

    .line 942
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-virtual {v1, v9}, Landroid/widget/GridView;->setStretchMode(I)V

    .line 943
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/GridView;->setHorizontalSpacing(I)V

    .line 944
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/GridView;->setVerticalSpacing(I)V

    .line 945
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v1, v5, v7, v8, v9}, Landroid/widget/GridView;->setPadding(IIII)V

    .line 946
    new-instance v1, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    invoke-direct {v1, v0, v2}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/MainActivity$1;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    .line 947
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-virtual {v5, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 948
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda92;

    invoke-direct {v5, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda92;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 953
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda93;

    invoke-direct {v5, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda93;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v5}, Landroid/widget/GridView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 959
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->registerForContextMenu(Landroid/view/View;)V

    .line 960
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-virtual {v1, v6}, Landroid/widget/GridView;->setVisibility(I)V

    .line 961
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 964
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    .line 965
    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 966
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    const v7, -0x1f1f20

    invoke-direct {v5, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 967
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    const/4 v5, 0x1

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 968
    new-instance v1, Ljp/melodyfiles/app/MainActivity$AppAdapter;

    invoke-direct {v1, v0, v2}, Ljp/melodyfiles/app/MainActivity$AppAdapter;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/MainActivity$1;)V

    iput-object v1, v0, Ljp/melodyfiles/app/MainActivity;->appAdapter:Ljp/melodyfiles/app/MainActivity$AppAdapter;

    .line 969
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 970
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda94;

    invoke-direct {v2, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda94;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 971
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    invoke-virtual {v1, v6}, Landroid/widget/ListView;->setVisibility(I)V

    .line 972
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 975
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity;->browseRoot:Landroid/widget/LinearLayout;

    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private buildDapPanel()Landroid/widget/FrameLayout;
    .locals 16

    .line 1112
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1113
    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1114
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1115
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1116
    const/16 v4, 0x14

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v8, 0x0

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v2, v5, v7, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1118
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1119
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1120
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1121
    const-string v5, "DAP PLAYER"

    const/high16 v7, 0x41300000    # 11.0f

    const/16 v9, -0x4d00

    invoke-direct {v0, v5, v7, v9}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 1122
    sget-object v10, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1123
    const/high16 v10, 0x3e800000    # 0.25f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1124
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1128
    const-string v5, "\u2715 \u9589\u3058\u308b"

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    .line 1129
    new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda29;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v5, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1130
    const/4 v13, 0x0

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setMinHeight(I)V

    const v13, -0xe4e4e5

    const/high16 v14, 0x41900000    # 18.0f

    invoke-static {v0, v13, v14}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x54

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    const/16 v15, 0x24

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x8

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v4, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1131
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Ljp/melodyfiles/app/DapHeaderTouchListener;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/DapHeaderTouchListener;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v1, v10}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1133
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1134
    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v13

    iget v14, v13, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v13, v13, Landroid/util/DisplayMetrics;->heightPixels:I

    if-gt v14, v13, :dap_ori_land

    move v13, v3

    goto :dap_ori_set

    :dap_ori_land
    const/4 v13, 0x0

    :dap_ori_set
    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iput-boolean v13, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    .line 1135
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1136
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v5, v10, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1139
    invoke-virtual/range {p0 .. p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v13, 0x48

    invoke-direct {v0, v13}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    sub-int/2addr v5, v13

    const/16 v13, 0x118

    invoke-direct {v0, v13}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v13

    iget v14, v13, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v13, v13, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v14, v13, :dap_cap_done

    const/16 v14, 0xc3

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    sub-int/2addr v13, v14

    invoke-static {v5, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    :dap_cap_done
    .line 1140
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1141
    const/high16 v14, 0x41400000    # 12.0f

    const v15, -0xf5f5f6

    const v6, -0xd9d9da

    invoke-static {v0, v15, v6, v14, v12}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v13, v12}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1142
    const-string v12, "\u266a"

    const/high16 v14, 0x42dc0000    # 110.0f

    invoke-direct {v0, v12, v14, v9}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapPlaceholder:Landroid/widget/TextView;

    .line 1143
    const/16 v14, 0x11

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1144
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapPlaceholder:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v15, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v12, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1146
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapArt:Landroid/widget/ImageView;

    .line 1147
    sget-object v15, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v15}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1148
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapArt:Landroid/widget/ImageView;

    new-instance v15, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v15, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v12, v15}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v12, 0x0

    iput-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapArtFile:Ljava/io/File;

    iput-boolean v12, v0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    .line 1150
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1151
    const/16 v5, 0x8

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1152
    invoke-virtual {v4, v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v13

    iget v15, v13, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v13, v13, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v15, v13, :dap_sub_done

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v15, v5, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v12, 0x10

    invoke-direct {v0, v12}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v12

    iput v12, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v4, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v4, v13

    :dap_sub_done

    .line 1154
    iget-boolean v12, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v12, :dap_c_title_land

    const/high16 v12, 0x41a00000    # 20.0f

    goto :dap_c_title_done

    :dap_c_title_land

    const/high16 v12, 0x41900000    # 18.0f

    :dap_c_title_done

    const v13, -0xd0d0e

    const-string v15, "\u518d\u751f\u4e2d\u306e\u66f2\u306f\u3042\u308a\u307e\u305b\u3093"

    invoke-direct {v0, v15, v12, v13}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapTitle:Landroid/widget/TextView;

    .line 1155
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1156
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapTitle:Landroid/widget/TextView;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1157
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapTitle:Landroid/widget/TextView;

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1158
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapTitle:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1159
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1161
    iget-boolean v13, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v13, :dap_c_tm_land

    const/16 v13, 0x12

    goto :dap_c_tm_done

    :dap_c_tm_land

    const/4 v13, 0x0

    :dap_c_tm_done

    invoke-direct {v0, v13}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1162
    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity;->dapTitle:Landroid/widget/TextView;

    invoke-virtual {v4, v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1163
    const v12, -0x265bbf

    const-string v13, ""

    const/high16 v15, 0x41600000    # 14.0f

    invoke-direct {v0, v13, v15, v12}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapArtist:Landroid/widget/TextView;

    .line 1164
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1165
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapArtist:Landroid/widget/TextView;

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1166
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->dapArtist:Landroid/widget/TextView;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1167
    iget-object v6, v0, Ljp/melodyfiles/app/MainActivity;->dapArtist:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1168
    const/high16 v6, 0x41400000    # 12.0f

    const v12, -0x555556

    invoke-direct {v0, v13, v6, v12}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Ljp/melodyfiles/app/MainActivity;->dapSpec:Landroid/widget/TextView;

    .line 1169
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1170
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapSpec:Landroid/widget/TextView;

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1171
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapSpec:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1172
    invoke-direct {v0, v13, v15, v9}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapLyric:Landroid/widget/TextView;

    .line 1173
    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1174
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapLyric:Landroid/widget/TextView;

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1175
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapLyric:Landroid/widget/TextView;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1176
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1177
    iget-boolean v6, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v6, :dap_c_lyh_land

    const/16 v6, 0x1a

    goto :dap_c_lyh_done

    :dap_c_lyh_land

    const/16 v6, 0x12

    :dap_c_lyh_done

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v5, v10, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1178
    iget-boolean v6, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v6, :dap_c_lym_land

    const/4 v6, 0x6

    goto :dap_c_lym_done

    :dap_c_lym_land

    const/4 v6, 0x2

    :dap_c_lym_done

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1179
    iget-object v6, v0, Ljp/melodyfiles/app/MainActivity;->dapLyric:Landroid/widget/TextView;

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1181
    new-instance v5, Landroid/widget/SeekBar;

    invoke-direct {v5, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    .line 1182
    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 1183
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 1184
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    new-instance v6, Ljp/melodyfiles/app/MainActivity$4;

    invoke-direct {v6, v0}, Ljp/melodyfiles/app/MainActivity$4;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1192
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v15, 0x20

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v6, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/widget/SeekBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :dap_c_seek_done

    .line 1193
    const-string v5, "0:00 / 0:00"

    invoke-direct {v0, v5, v7, v12}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapTime:Landroid/widget/TextView;

    .line 1194
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1195
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapTime:Landroid/widget/TextView;

    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1196
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapTime:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1198
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1199
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1200
    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1201
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1203
    iget-boolean v15, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v15, :dap_c_cm_land

    const/16 v15, 0xa

    goto :dap_c_cm_done

    :dap_c_cm_land

    const/4 v15, 0x4

    :dap_c_cm_done

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1204
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1205
    const-string v6, "\ud83d\udd00 OFF"

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    iput-object v6, v0, Ljp/melodyfiles/app/MainActivity;->dapShuffleButton:Landroid/widget/Button;

    .line 1206
    new-instance v14, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda30;

    invoke-direct {v14, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda30;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v6, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v14, 0x0

    invoke-virtual {v6, v14}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v6, v14}, Landroid/widget/Button;->setMinHeight(I)V

    const/high16 v14, 0x41300000    # 11.0f

    invoke-virtual {v6, v14}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v14, 0x6

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v6, v14, v15, v14, v15}, Landroid/widget/Button;->setPadding(IIII)V

    const v14, -0xe4e4e5

    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v0, v14, v15}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x40

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    const/16 v15, 0x30

    invoke-direct {v0, v15}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v10, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1207
    const-string v6, "\u23ee"

    iget-boolean v14, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v14, :dap_c_pv_land

    const/16 v14, 0x30

    goto :dap_c_pv_done

    :dap_c_pv_land

    const/16 v14, 0x2c

    :dap_c_pv_done

    const/high16 v15, 0x41880000    # 17.0f

    invoke-direct {v0, v6, v14, v8, v15}, Ljp/melodyfiles/app/MainActivity;->transportBtn(Ljava/lang/String;IZF)Landroid/widget/Button;

    move-result-object v6

    .line 1208
    new-instance v7, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda31;

    invoke-direct {v7, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda31;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1209
    const/high16 v7, 0x41c00000    # 24.0f

    const-string v10, "\u25b6"

    iget-boolean v9, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v9, :dap_c_pl_land

    const/16 v9, 0x38

    goto :dap_c_pl_done

    :dap_c_pl_land

    const/16 v9, 0x34

    :dap_c_pl_done

    invoke-direct {v0, v10, v9, v3, v7}, Ljp/melodyfiles/app/MainActivity;->transportBtn(Ljava/lang/String;IZF)Landroid/widget/Button;

    move-result-object v7

    iput-object v7, v0, Ljp/melodyfiles/app/MainActivity;->dapPlayButton:Landroid/widget/Button;

    .line 1210
    new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda32;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda32;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1211
    const-string v7, "\u23ed"

    invoke-direct {v0, v7, v14, v8, v15}, Ljp/melodyfiles/app/MainActivity;->transportBtn(Ljava/lang/String;IZF)Landroid/widget/Button;

    move-result-object v7

    .line 1212
    new-instance v10, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda33;

    invoke-direct {v10, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda33;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v7, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1213
    const-string v10, "\ud83d\udd01 \u5168\u3066"

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v10

    iput-object v10, v0, Ljp/melodyfiles/app/MainActivity;->dapRepeatButton:Landroid/widget/Button;

    .line 1214
    new-instance v15, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda34;

    invoke-direct {v15, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda34;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v10, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v8, 0x0

    invoke-virtual {v10, v8}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v10, v8}, Landroid/widget/Button;->setMinHeight(I)V

    const/high16 v8, 0x41300000    # 11.0f

    invoke-virtual {v10, v8}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v8, 0x6

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    const/4 v15, 0x0

    invoke-virtual {v10, v8, v15, v8, v15}, Landroid/widget/Button;->setPadding(IIII)V

    const v8, -0xe4e4e5

    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v0, v8, v15}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1215
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity;->dapShuffleButton:Landroid/widget/Button;

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1216
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v10, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1217
    const/16 v8, 0x8

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1218
    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1219
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1220
    const/16 v8, 0x8

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1221
    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1222
    iget-object v8, v0, Ljp/melodyfiles/app/MainActivity;->dapPlayButton:Landroid/widget/Button;

    invoke-virtual {v5, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1223
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1224
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x40

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x30

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1226
    const/16 v7, 0x8

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1227
    iget-object v7, v0, Ljp/melodyfiles/app/MainActivity;->dapRepeatButton:Landroid/widget/Button;

    invoke-virtual {v5, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1228
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1230
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    .line 1231
    const-string v6, "\u753b\u9762\u3092ON\u306e\u307e\u307e\u306b\u3059\u308b"

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 1232
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    invoke-virtual {v5, v12}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 1233
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    const/16 v6, -0x4d00

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 1234
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    invoke-virtual {v5, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1235
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    new-instance v6, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda35;

    invoke-direct {v6, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda35;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1236
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1238
    iget-boolean v6, v0, Ljp/melodyfiles/app/MainActivity;->dapPortrait:Z

    if-eqz v6, :dap_c_km_land

    const/16 v6, 0xc

    goto :dap_c_km_done

    :dap_c_km_land

    const/4 v6, 0x4

    :dap_c_km_done

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1239
    iget-object v6, v0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1242
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1243
    const v5, -0xd9d9da

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1244
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    const/4 v6, -0x1

    invoke-direct {v5, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1245
    const/high16 v3, 0x41300000    # 11.0f

    const/16 v4, -0x4d00

    invoke-direct {v0, v13, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Ljp/melodyfiles/app/MainActivity;->dapSignal:Landroid/widget/TextView;

    .line 1246
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1247
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity;->dapSignal:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1248
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity;->dapSignal:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v4, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1249
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity;->dapSignal:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1251
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1252
    return-object v1
.end method

.method private buildHomePanel()Landroid/widget/LinearLayout;
    .locals 20

    .line 576
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 577
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 578
    const/16 v3, 0xc

    invoke-direct {v0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v4, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 579
    const v4, -0x80807

    invoke-static {v4}, Ljp/melodyfiles/app/MainActivity;->matSurface(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 582
    const-string v4, "\u30db\u30fc\u30e0"

    const/high16 v6, 0x41900000    # 18.0f

    const v7, -0xdededf

    invoke-direct {v0, v4, v6, v7}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 583
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 584
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 585
    const-string v4, "\u30d5\u30a1\u30a4\u30eb\u30de\u30cd\u30fc\u30b8\u30e3\u30fc \u00d7 \u30cf\u30a4\u30ec\u30beDAP  v3.2"

    const/high16 v6, 0x41400000    # 12.0f

    const v8, -0x8a8a8b

    invoke-direct {v0, v4, v6, v8}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 588
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 589
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 590
    const/4 v9, -0x1

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->matSurfaceContLow(I)I

    move-result v9

    const v10, -0x1f1f20

    invoke-static {v10}, Ljp/melodyfiles/app/MainActivity;->matOutlineVar(I)I

    move-result v10

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity;->darkStroke(I)I

    move-result v10

    sget-boolean v11, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v11, :mat_card1_legacy

    const/high16 v11, 0x41800000    # 16.0f

    goto :mat_card1_done

    :mat_card1_legacy
    const/high16 v11, 0x41600000    # 14.0f

    :mat_card1_done
    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v0, v9, v10, v11, v12}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 591
    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    const/16 v14, 0xc

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v4, v13, v15, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 592
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 594
    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 595
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 597
    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 598
    const-string v13, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    invoke-direct {v0, v13, v11, v7}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v13

    .line 599
    sget-object v15, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 600
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v5, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 601
    const-string v13, ""

    const v15, -0xff7685

    invoke-static {v15}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v15

    invoke-direct {v0, v13, v11, v15}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Ljp/melodyfiles/app/MainActivity;->storagePct:Landroid/widget/TextView;

    .line 602
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 603
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity;->storagePct:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 604
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 605
    new-instance v2, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v7, 0x1010078

    invoke-direct {v2, v0, v3, v7}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->storageBar:Landroid/widget/ProgressBar;

    .line 606
    const/16 v3, 0x64

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 607
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->storageBar:Landroid/widget/ProgressBar;

    invoke-static {v15}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 608
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->storageBar:Landroid/widget/ProgressBar;

    invoke-static {v10}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 609
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 610
    const/16 v3, 0x8

    invoke-direct {v0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v2, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 611
    invoke-direct {v0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 612
    const/4 v7, 0x6

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    iput v9, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 613
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity;->storageBar:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 614
    invoke-direct {v0, v13, v6, v8}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->storageText:Landroid/widget/TextView;

    .line 615
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 616
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda201;

    invoke-direct {v2, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda201;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 619
    const-string v2, "\u30ab\u30c6\u30b4\u30ea"

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->sectionHeaderL(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 620
    invoke-direct/range {p0 .. p0}, Ljp/melodyfiles/app/MainActivity;->sdCardRoot()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v5

    .line 621
    :goto_0
    const/16 v4, 0xc

    new-array v9, v4, [[Ljava/lang/Object;

    .line 622
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const-string v8, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    const-string v6, "\u5185"

    filled-new-array {v8, v6, v15, v13}, [Ljava/lang/Object;

    move-result-object v6

    aput-object v6, v9, v5

    const/4 v6, 0x4

    new-array v8, v6, [Ljava/lang/Object;

    const-string v15, "SD\u30ab\u30fc\u30c9"

    aput-object v15, v8, v5

    const-string v15, "SD"

    const/16 v16, 0x1

    aput-object v15, v8, v16

    .line 623
    if-eqz v2, :cond_1

    const v15, -0xff7685

    invoke-static {v15}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v15

    goto :goto_1

    :cond_1
    const v15, -0x424243

    :goto_1
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v17, 0x2

    aput-object v15, v8, v17

    if-eqz v2, :cond_2

    const-string v2, "\u5229\u7528\u53ef\u80fd"

    goto :goto_2

    :cond_2
    const-string v2, "\u672a\u88c5\u7740"

    :goto_2
    const/4 v15, 0x3

    aput-object v2, v8, v15

    const/4 v2, 0x1

    aput-object v8, v9, v2

    .line 624
    const v2, -0x834cbe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v8, "\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9"

    const-string v10, "\u2193"

    filled-new-array {v8, v10, v2, v13}, [Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v9, v17

    .line 625
    const v2, -0x47400

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v8, "\u753b\u50cf"

    const-string v10, "\u753b"

    filled-new-array {v8, v10, v2, v13}, [Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v9, v15

    .line 626
    const v2, -0x27e4a0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v8, "\u97f3\u6e90"

    const-string v10, "\u97f3"

    filled-new-array {v8, v10, v2, v13}, [Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v9, v6

    .line 627
    const v2, -0xa1ca4f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v8, "\u52d5\u753b"

    const-string v10, "\u6620"

    filled-new-array {v8, v10, v2, v13}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x5

    aput-object v2, v9, v8

    .line 628
    const v2, -0xc6b655

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v8, "\u66f8\u985e"

    const-string v10, "\u6587"

    filled-new-array {v8, v10, v2, v13}, [Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v9, v7

    .line 629
    const v2, -0xff533f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v8, "\u30a2\u30d7\u30ea"

    const-string v10, "\u30a2"

    filled-new-array {v8, v10, v2, v13}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x7

    aput-object v2, v9, v8

    .line 630
    const v2, -0xbaee2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v8, "\u6700\u65b0200\u4ef6"

    const-string v10, "\u65b0\u3057\u3044\u30d5\u30a1\u30a4\u30eb"

    const-string v7, "\u65b0"

    filled-new-array {v10, v7, v2, v8}, [Ljava/lang/Object;

    move-result-object v2

    aput-object v2, v9, v3

    .line 631
    const v2, -0x92b3bf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v7, "\u5927\u304d\u3044\u9806200\u4ef6"

    const-string v8, "\u5927\u304d\u306a\u30d5\u30a1\u30a4\u30eb"

    const-string v10, "\u5927"

    filled-new-array {v8, v10, v2, v7}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v7, 0x9

    aput-object v2, v9, v7

    .line 632
    const v2, -0xab9186

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v7, "OFF"

    const-string v8, "PC\u304b\u3089\u30a2\u30af\u30bb\u30b9"

    const-string v10, "PC"

    filled-new-array {v8, v10, v2, v7}, [Ljava/lang/Object;

    move-result-object v2

    const/16 v7, 0xa

    aput-object v2, v9, v7

    invoke-direct/range {p0 .. p0}, Ljp/melodyfiles/app/MainActivity;->usbRoot()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    const/4 v7, 0x4

    new-array v10, v7, [Ljava/lang/Object;

    const-string v8, "USB\u30b9\u30c8\u30ec\u30fc\u30b8"

    const/4 v7, 0x0

    aput-object v8, v10, v7

    const-string v8, "USB"

    const/4 v7, 0x1

    aput-object v8, v10, v7

    if-eqz v2, :cond_4

    const v8, -0xff7685

    invoke-static {v8}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v8

    goto :goto_4

    :cond_4
    const v8, -0x424243

    :goto_4
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v7, 0x2

    aput-object v8, v10, v7

    if-eqz v2, :cond_5

    const-string v8, "\u5229\u7528\u53ef\u80fd"

    goto :goto_5

    :cond_5
    const-string v8, "\u672a\u88c5\u7740"

    :goto_5
    const/4 v7, 0x3

    aput-object v8, v10, v7

    const/16 v7, 0xb

    aput-object v10, v9, v7

    .line 634
    move v2, v5

    :goto_6
    const/16 v8, 0x11

    if-ge v2, v4, :cond_9

    .line 635
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 636
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 637
    move v3, v2

    :goto_7
    add-int/lit8 v11, v2, 0x3

    invoke-static {v11, v4}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-ge v3, v12, :cond_7

    .line 638
    aget-object v11, v9, v3

    aget-object v12, v11, v5

    check-cast v12, Ljava/lang/String;

    .line 639
    const/16 v16, 0x1

    aget-object v18, v11, v16

    move-object/from16 v4, v18

    check-cast v4, Ljava/lang/String;

    .line 640
    aget-object v11, v11, v17

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 641
    aget-object v18, v9, v3

    aget-object v18, v18, v15

    move-object/from16 v15, v18

    check-cast v15, Ljava/lang/String;

    .line 642
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 643
    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 644
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 645
    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    move-object/from16 v19, v9

    const/16 v6, 0xa

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v5, v7, v8, v14, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 646
    const/4 v6, -0x1

    invoke-static {v6}, Ljp/melodyfiles/app/MainActivity;->matSurfaceContLow(I)I

    move-result v6

    const v7, -0x1f1f20

    invoke-static {v7}, Ljp/melodyfiles/app/MainActivity;->matOutlineVar(I)I

    move-result v7

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->darkStroke(I)I

    move-result v7

    sget-boolean v8, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v8, :mat_card2_legacy

    const/high16 v8, 0x41800000    # 16.0f

    goto :mat_card2_done

    :mat_card2_legacy
    const/high16 v8, 0x41600000    # 14.0f

    :mat_card2_done
    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v0, v6, v7, v8, v9}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v14

    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 647
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_6

    const/high16 v6, 0x41500000    # 13.0f

    goto :goto_8

    :cond_6
    const/high16 v6, 0x41980000    # 19.0f

    :goto_8
    const/4 v7, -0x1

    invoke-static {v0, v4, v11, v7, v6}, Ljp/melodyfiles/app/MainActivity;->tileBadge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/view/View;

    move-result-object v4

    .line 648
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x32

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x32

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    const v4, -0xdededf

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v12, v6, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    .line 650
    const/16 v4, 0x11

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 651
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v8, -0x2

    invoke-direct {v4, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 653
    const/4 v6, 0x7

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 654
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 655
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 656
    const/high16 v4, 0x41200000    # 10.0f

    const v6, -0x8a8a8b

    invoke-direct {v0, v15, v4, v6}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 657
    const/16 v6, 0x11

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 658
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 659
    iget-object v6, v0, Ljp/melodyfiles/app/MainActivity;->tileCaptions:Ljava/util/Map;

    invoke-interface {v6, v12, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 660
    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda49;

    invoke-direct {v4, v0, v12}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda49;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 664
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    const/4 v8, 0x0

    invoke-direct {v4, v8, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 665
    const/4 v6, 0x4

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v4, v7, v8, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 666
    invoke-virtual {v10, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v9, v19

    const/16 v4, 0xb

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/16 v7, 0xa

    const/16 v8, 0x11

    const/high16 v11, 0x41600000    # 14.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/16 v14, 0xc

    const/4 v15, 0x3

    goto/16 :goto_7

    .line 668
    :cond_7
    move-object/from16 v19, v9

    rsub-int/lit8 v2, v2, 0xb

    :goto_9
    const/4 v3, 0x3

    if-ge v2, v3, :cond_8

    .line 669
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 670
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-direct {v5, v8, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 671
    const/4 v6, 0x4

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v5, v7, v8, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 672
    invoke-virtual {v10, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 668
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 674
    :cond_8
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 634
    move v15, v3

    move v2, v11

    move-object/from16 v9, v19

    const/16 v3, 0x8

    const/16 v4, 0xb

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/16 v7, 0xa

    const/high16 v11, 0x41600000    # 14.0f

    const/high16 v12, 0x3f800000    # 1.0f

    const/16 v14, 0xc

    goto/16 :goto_6

    .line 676
    :cond_9
    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x8a8a8b

    invoke-direct {v0, v13, v2, v3}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->ftpStatusLabel:Landroid/widget/TextView;

    .line 677
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V


    .line 740
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 741
    const v3, -0x80807

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 742
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 743
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 744
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 746
    return-object v1
.end method

.method private buildImagePanel()Landroid/widget/FrameLayout;
    .locals 8

    .line 2982
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 2983
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2984
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2985
    const/high16 v4, 0x41600000    # 14.0f

    const v5, -0xd0d0e

    const-string v6, ""

    invoke-direct {p0, v6, v4, v5}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Ljp/melodyfiles/app/MainActivity;->viewerName:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2986
    const-string v4, "\u2715 \u9589\u3058\u308b"

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda6;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2987
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2988
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->viewerImage:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 2989
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->viewerImage:Landroid/widget/ImageView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2990
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2991
    const-string v3, "\u2190 \u524d\u3078"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda7;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2992
    const-string v4, "\u6b21\u3078 \u2192"

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda8;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2993
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2994
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2995
    return-object v0
.end method

.method private buildPlayerPanel()Landroid/widget/LinearLayout;
    .locals 16

    .line 980
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 981
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 982
    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 983
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 984
    const v4, -0xd9d9da

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 985
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 987
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 988
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 989
    const/16 v4, 0xc

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v7, 0x8

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v5, v8, v9, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 990
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 993
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 994
    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 995
    const/16 v8, 0x10

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 996
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 997
    const v9, -0xe4e4e5

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v0, v9, v10}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 998
    const-string v9, "\u266a"

    const/high16 v10, 0x41a00000    # 20.0f

    const/16 v11, -0x4d00

    invoke-direct {v0, v9, v10, v11}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Ljp/melodyfiles/app/MainActivity;->playerArtGlyph:Landroid/widget/TextView;

    .line 999
    const/16 v10, 0x11

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1000
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity;->playerArtGlyph:Landroid/widget/TextView;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1002
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Ljp/melodyfiles/app/MainActivity;->playerArt:Landroid/widget/ImageView;

    .line 1003
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1004
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity;->playerArt:Landroid/widget/ImageView;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v9, 0x0

    iput-object v9, v0, Ljp/melodyfiles/app/MainActivity;->playerArtFile:Ljava/io/File;

    .line 1006
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2c

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v6, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1007
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1008
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1009
    const/16 v9, 0xa

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v6, v12, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1010
    const/high16 v12, 0x41600000    # 14.0f

    const v13, -0xd0d0e

    const-string v14, "\u518d\u751f\u4e2d\u306e\u66f2\u306f\u3042\u308a\u307e\u305b\u3093"

    invoke-direct {v0, v14, v12, v13}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Ljp/melodyfiles/app/MainActivity;->nowPlaying:Landroid/widget/TextView;

    .line 1011
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1012
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->nowPlaying:Landroid/widget/TextView;

    invoke-virtual {v12, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1013
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->nowPlaying:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1014
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity;->nowPlaying:Landroid/widget/TextView;

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1015
    const-string v12, ""

    const/high16 v13, 0x41300000    # 11.0f

    const v14, -0x555556

    invoke-direct {v0, v12, v13, v14}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v15

    iput-object v15, v0, Ljp/melodyfiles/app/MainActivity;->nowSpec:Landroid/widget/TextView;

    .line 1016
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1017
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->nowSpec:Landroid/widget/TextView;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1018
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v4, v7, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1020
    const-string v4, "\u2715"

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 1021
    new-instance v15, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v15, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda11;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1022
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1024
    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v4, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda13;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1025
    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v4, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda14;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v8, v4}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1026
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1028
    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v12, v4, v11}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    .line 1029
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1030
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1031
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    const/4 v5, 0x4

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v4, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1032
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1034
    new-instance v4, Landroid/widget/SeekBar;

    invoke-direct {v4, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    .line 1035
    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 1036
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 1037
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    new-instance v5, Ljp/melodyfiles/app/MainActivity$3;

    invoke-direct {v5, v0}, Ljp/melodyfiles/app/MainActivity$3;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1050
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1051
    const-string v4, "0:00 / 0:00"

    invoke-direct {v0, v4, v13, v14}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Ljp/melodyfiles/app/MainActivity;->timeLabel:Landroid/widget/TextView;

    .line 1052
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1053
    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1056
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1057
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1058
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1059
    const-string v5, "\ud83d\udd00 OFF"

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, v0, Ljp/melodyfiles/app/MainActivity;->shuffleButton:Landroid/widget/Button;

    .line 1060
    new-instance v6, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v6, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda15;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1061
    const-string v5, "\u23ee"

    const/16 v6, 0x2e

    const/high16 v8, 0x41800000    # 16.0f

    invoke-direct {v0, v5, v6, v7, v8}, Ljp/melodyfiles/app/MainActivity;->transportBtn(Ljava/lang/String;IZF)Landroid/widget/Button;

    move-result-object v5

    .line 1062
    new-instance v14, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v14, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda16;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v5, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1063
    const/high16 v14, 0x41b00000    # 22.0f

    const-string v15, "\u25b6"

    const/16 v11, 0x3a

    invoke-direct {v0, v15, v11, v2, v14}, Ljp/melodyfiles/app/MainActivity;->transportBtn(Ljava/lang/String;IZF)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->playButton:Landroid/widget/Button;

    .line 1064
    new-instance v14, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v14, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda17;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1065
    const-string v2, "\u23ed"

    invoke-direct {v0, v2, v6, v7, v8}, Ljp/melodyfiles/app/MainActivity;->transportBtn(Ljava/lang/String;IZF)Landroid/widget/Button;

    move-result-object v2

    .line 1066
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda18;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v2, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1067
    const-string v8, "\ud83d\udd01 \u5168\u3066"

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v8

    iput-object v8, v0, Ljp/melodyfiles/app/MainActivity;->repeatButton:Landroid/widget/Button;

    .line 1068
    new-instance v14, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v14, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda19;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v8, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1069
    iget-object v8, v0, Ljp/melodyfiles/app/MainActivity;->shuffleButton:Landroid/widget/Button;

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1070
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v8, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1071
    const/16 v14, 0xa

    invoke-direct {v0, v14}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v15

    iput v15, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1072
    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1073
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v11}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v5, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1074
    const/16 v8, 0xc

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v11

    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1075
    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1076
    iget-object v8, v0, Ljp/melodyfiles/app/MainActivity;->playButton:Landroid/widget/Button;

    invoke-virtual {v4, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1077
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v5, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1078
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1080
    const/16 v5, 0xa

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1081
    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->repeatButton:Landroid/widget/Button;

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1082
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1085
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1086
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1087
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1088
    const-string v4, "\u30a4\u30b3\u30e9\u30a4\u30b6\u30fc"

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 1089
    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v5, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda20;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1090
    const-string v5, "\u8a73\u7d30"

    invoke-direct {v0, v5}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    .line 1091
    new-instance v6, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v6, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda21;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1095
    const-string v6, "DAP\u753b\u9762"

    invoke-direct {v0, v6}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v6

    .line 1096
    new-instance v8, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v8, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda12;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1097
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1098
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1099
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1100
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1103
    const/16 v2, -0x4d00

    invoke-direct {v0, v12, v13, v2}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Ljp/melodyfiles/app/MainActivity;->signalPathLabel:Landroid/widget/TextView;

    .line 1104
    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1105
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->signalPathLabel:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-direct {v0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v7, v4, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1106
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity;->signalPathLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    const/4 v5, 0x4

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Ljp/melodyfiles/app/MainActivity;->playButton:Landroid/widget/Button;

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x2c

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x2c

    invoke-direct {v0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x8

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v8, 0x2

    invoke-virtual {v4, v6, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    const/16 v8, 0x8

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    const/4 v5, 0x5

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->timeLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->signalPathLabel:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, v0, Ljp/melodyfiles/app/MainActivity;->nowSpec:Landroid/widget/TextView;

    invoke-virtual {v5, v8}, Landroid/view/View;->setVisibility(I)V

    const/4 v5, 0x3

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/widget/Button;->setPadding(IIII)V

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextSize(F)V

    const v6, -0xe4e4e5

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v0, v6, v7}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2c

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x2c

    invoke-direct {v0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x8

    invoke-direct {v0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1107
    return-object v1
.end method

.method private buildQueueAndPlay(Ljava/io/File;)V
    .locals 3

    .line 2232
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2233
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v1}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-static {v1}, Ljp/melodyfiles/app/AudioUtil;->analyze(Ljava/io/File;)Ljp/melodyfiles/app/AudioInfo;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2234
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    const-string p1, "\u97f3\u58f0\u30d5\u30a1\u30a4\u30eb\u304c\u3042\u308a\u307e\u305b\u3093"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2235
    :cond_2
    nop

    .line 2236
    move v0, v1

    :goto_1
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/melodyfiles/app/AudioInfo;

    iget-object v2, v2, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v2, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v1, v0

    goto :goto_2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2237
    :cond_4
    :goto_2
    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->playAt(I)V

    .line 2239
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openDap()V

    .line 2240
    return-void
.end method

.method private buildSignalPath()Ljava/lang/String;
    .locals 10

    .line 2375
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 2376
    :cond_0
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 2377
    nop

    .line 2378
    nop

    .line 2379
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 2381
    :try_start_0
    const-string v3, "android.media.property.OUTPUT_SAMPLE_RATE"

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2382
    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    move v3, v2

    .line 2383
    :goto_0
    goto :goto_1

    :catch_0
    move-exception v3

    move v3, v2

    .line 2385
    :goto_1
    const/4 v4, 0x2

    :try_start_1
    invoke-virtual {v0, v4}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v0

    .line 2386
    array-length v4, v0

    move v5, v2

    :goto_2
    if-ge v5, v4, :cond_4

    aget-object v6, v0, v5

    .line 2387
    invoke-virtual {v6}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v6
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 2388
    const/16 v7, 0xb

    if-eq v6, v7, :cond_3

    const/16 v7, 0x16

    if-ne v6, v7, :cond_2

    goto :goto_3

    .line 2386
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 2388
    :cond_3
    :goto_3
    move v0, v1

    goto :goto_4

    .line 2386
    :cond_4
    move v0, v2

    .line 2390
    :goto_4
    goto :goto_5

    :catch_1
    move-exception v0

    move v0, v2

    goto :goto_5

    .line 2379
    :cond_5
    move v0, v2

    move v3, v0

    .line 2392
    :goto_5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 2393
    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {v5}, Ljp/melodyfiles/app/AudioInfo;->specLine()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u2192 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2394
    if-eqz v0, :cond_6

    const-string v0, "USB AUDIO \u2022 "

    goto :goto_6

    :cond_6
    const-string v0, "\u51fa\u529b "

    :goto_6
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2395
    if-lez v3, :cond_8

    .line 2396
    rem-int/lit16 v0, v3, 0x3e8

    const-string v5, "kHz"

    if-nez v0, :cond_7

    div-int/lit16 v0, v3, 0x3e8

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 2397
    :cond_7
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-double v6, v3

    const-wide v8, 0x408f400000000000L    # 1000.0

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%.1f"

    invoke-static {v0, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 2399
    :cond_8
    const-string v0, "\u4e0d\u660e"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2401
    :goto_7
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_8

    :cond_9
    move v1, v2

    .line 2402
    :goto_8
    if-nez v1, :cond_b

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget v0, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    if-lez v0, :cond_b

    if-lez v3, :cond_b

    .line 2403
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget v0, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    if-ne v0, v3, :cond_a

    const-string v0, " \u2022 DIRECT"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 2404
    :cond_a
    const-string v0, "\uff08\u5909\u63db\u3042\u308a\uff09"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2406
    :cond_b
    :goto_9
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private buildTextPanel()Landroid/widget/FrameLayout;
    .locals 10

    .line 3021
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 3022
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3023
    const-string v3, ""

    const/high16 v4, 0x41700000    # 15.0f

    const v5, -0xdededf

    invoke-direct {p0, v3, v4, v5}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorName:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorName:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3024
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, -0xff7685

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3025
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x2

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v4, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3026
    const/4 v6, 0x6

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 3027
    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3028
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    invoke-virtual {v3, v5}, Landroid/widget/EditText;->setTextColor(I)V

    .line 3029
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    const v4, -0x50506

    const v5, -0x1f1f20

    const/high16 v7, 0x41000000    # 8.0f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {p0, v4, v5, v7, v8}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3030
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    const/16 v4, 0x30

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setGravity(I)V

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setTextSize(F)V

    .line 3031
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v5, v7, v4, v9}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 3032
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3033
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3034
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3035
    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3036
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3037
    const-string v1, "\u4fdd\u5b58"

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->btnBlue(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda26;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3038
    const-string v4, "\u9589\u3058\u308b"

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->btnLight(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v5, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda27;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3039
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3040
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 3041
    return-object v0
.end method

.method private buildUi()V
    .locals 8

    .line 527
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 528
    const v1, -0x80807

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootFrame:Landroid/widget/FrameLayout;

    .line 530
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 531
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 532
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 534
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    .line 535
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 536
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    const/16 v4, -0xc20

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 537
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v1, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 538
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    const/16 v4, 0x10

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 539
    const-string v1, "\u6a29\u9650\u3092\u8a31\u53ef"

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->btnLight(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    .line 540
    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda42;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda42;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    const-string v4, "\u5168\u30d5\u30a1\u30a4\u30eb\u30a2\u30af\u30bb\u30b9\u8a2d\u5b9a"

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->btnLight(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 542
    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda43;

    invoke-direct {v5, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda43;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 543
    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 544
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 547
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildHomePanel()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    .line 548
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildBrowsePanel()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->browsePanel:Landroid/widget/LinearLayout;

    .line 552
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 555
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildPlayerPanel()Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playerPanel:Landroid/widget/LinearLayout;

    .line 556
    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 557
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playerPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 558
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 560
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildDapPanel()Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    .line 561
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 562
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 563
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildImagePanel()Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    .line 564
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 565
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 566
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildTextPanel()Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    .line 567
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 568
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 570
    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->setContentView(Landroid/view/View;)V

    .line 571
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePermBar()V

    .line 572
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateToggleLabels()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyRootBackdrop()V

    .line 573
    return-void
.end method

.method private calcSampleSize(Landroid/graphics/BitmapFactory$Options;I)I
    .locals 3

    .line 2551
    const/4 v0, 0x1

    .line 2552
    :goto_0
    iget v1, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v1, v0

    mul-int/lit8 v2, p2, 0x2

    if-gt v1, v2, :cond_1

    iget v1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    div-int/2addr v1, v0

    if-le v1, v2, :cond_0

    goto :goto_1

    .line 2553
    :cond_0
    return v0

    .line 2552
    :cond_1
    :goto_1
    mul-int/lit8 v0, v0, 0x2

    goto :goto_0
.end method

.method private closeDap()V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :cd_flags

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    if-eqz v1, :cd_check_vis

    goto :cd_instant

    :cd_check_vis
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cd_gone

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    if-eqz v1, :cd_start

    goto :cd_instant

    :cd_start
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->animateDapOut()V

    goto :cd_flags

    :cd_gone
    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    goto :cd_flags

    :cd_instant
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->finishDapCloseNow()V

    :cd_flags
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    return-void
.end method

.method private collectAllFiles(Ljava/io/File;Ljava/util/List;[II)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;[II)V"
        }
    .end annotation

    .line 1456
    const/4 v0, 0x0

    aget v1, p3, v0

    if-lt v1, p4, :cond_0

    return-void

    .line 1457
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1458
    if-nez p1, :cond_1

    return-void

    .line 1459
    :cond_1
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_6

    aget-object v3, p1, v2

    .line 1460
    aget v4, p3, v0

    if-lt v4, p4, :cond_2

    return-void

    .line 1461
    :cond_2
    iget-boolean v4, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    if-nez v4, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    .line 1462
    :cond_3
    aget v4, p3, v0

    add-int/lit8 v4, v4, 0x1

    aput v4, p3, v0

    .line 1463
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-direct {p0, v3, p2, p3, p4}, Ljp/melodyfiles/app/MainActivity;->collectAllFiles(Ljava/io/File;Ljava/util/List;[II)V

    goto :goto_1

    .line 1464
    :cond_4
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1459
    :cond_5
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1466
    :cond_6
    return-void
.end method

.method private collectAllRoots(Ljava/util/List;[II)V
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-direct {p0, v0, p1, p2, p3}, Ljp/melodyfiles/app/MainActivity;->collectAllFiles(Ljava/io/File;Ljava/util/List;[II)V

    invoke-static {p0}, Ljp/melodyfiles/app/UsbRoots;->extraRoots(Landroid/content/Context;)[Ljava/io/File;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    invoke-direct {p0, v4, p1, p2, p3}, Ljp/melodyfiles/app/MainActivity;->collectAllFiles(Ljava/io/File;Ljava/util/List;[II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private collectAudioRecursive(Ljava/io/File;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 1627
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1628
    if-nez p1, :cond_0

    return-void

    .line 1629
    :cond_0
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    aget-object v2, p1, v1

    .line 1630
    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 1631
    :cond_1
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-direct {p0, v2, p2}, Ljp/melodyfiles/app/MainActivity;->collectAudioRecursive(Ljava/io/File;Ljava/util/List;)V

    goto :goto_1

    .line 1632
    :cond_2
    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1629
    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1634
    :cond_4
    return-void
.end method

.method private dirHasAudio(Ljava/io/File;I)Z
    .locals 6

    if-gez p2, :dah_go

    const/4 v0, 0x0

    return v0

    :dah_go
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :dah_have

    const/4 v0, 0x0

    return v0

    :dah_have
    array-length v1, v0

    const/4 v2, 0x0

    :dah_loop1
    if-ge v2, v1, :dah_pass2

    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->scanBudget:I

    if-lez v3, :dah_notfound

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Ljp/melodyfiles/app/MainActivity;->scanBudget:I

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :dah_next1

    invoke-static {v3}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :dah_found

    :dah_next1
    add-int/lit8 v2, v2, 0x1

    goto :dah_loop1

    :dah_pass2
    const/4 v2, 0x0

    :dah_loop2
    if-ge v2, v1, :dah_notfound

    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->scanBudget:I

    if-lez v3, :dah_notfound

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Ljp/melodyfiles/app/MainActivity;->scanBudget:I

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :dah_next2

    add-int/lit8 v4, p2, -0x1

    invoke-direct {p0, v3, v4}, Ljp/melodyfiles/app/MainActivity;->dirHasAudio(Ljava/io/File;I)Z

    move-result v4

    if-nez v4, :dah_found

    :dah_next2
    add-int/lit8 v2, v2, 0x1

    goto :dah_loop2

    :dah_found
    const/4 v0, 0x1

    return v0

    :dah_notfound
    const/4 v0, 0x0

    return v0
.end method

.method private compressToZip(Ljava/io/File;)V
    .locals 5

    .line 2039
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    .line 2040
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 2041
    const/16 v2, 0x2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 2042
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    if-lez v2, :cond_1

    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 2043
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".zip"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->uniqueDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 2044
    const-string v1, "\u5727\u7e2e\u4e2d..."

    invoke-static {p0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 2045
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda65;

    invoke-direct {v2, p0, v0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda65;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2057
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2058
    return-void
.end method

.method private copyRecursive(Ljava/io/File;Ljava/io/File;)Z
    .locals 9

    .line 1860
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 1861
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 1862
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1863
    if-eqz p1, :cond_2

    array-length v1, p1

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p1, v3

    .line 1864
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v4, v5}, Ljp/melodyfiles/app/MainActivity;->copyRecursive(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_1

    return v0

    .line 1863
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1866
    :cond_2
    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    const/4 v3, 0x1

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->pasteProgress(Z)V

    return v2

    .line 1868
    :cond_3
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 1869
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 1870
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->pdCurSrc:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->pdCurDst:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->pasteProgress(Z)V

    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1871
    :try_start_1
    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1872
    const/high16 v4, 0x10000

    :try_start_2
    new-array v4, v4, [B

    .line 1874
    :goto_1
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-ltz v5, :cond_5

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v7, v5

    iget-wide v5, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneBytes:J

    add-long/2addr v5, v7

    iput-wide v5, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneBytes:J

    iget-boolean v5, p0, Ljp/melodyfiles/app/MainActivity;->pasteCancel:Z

    if-eqz v5, :pd_no_cancel

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    return v0

    :pd_no_cancel
    const/4 v5, 0x0

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->pasteProgress(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 1875
    :cond_5
    iget v5, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    const/4 v5, 0x1

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->pasteProgress(Z)V

    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1876
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Ljava/io/File;->setLastModified(J)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1877
    return v2

    .line 1870
    :catchall_0
    move-exception p1

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    :try_start_6
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p2

    :try_start_8
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 1878
    :catch_0
    move-exception p1

    .line 1879
    return v0
.end method

.method private copySelection(Z)V
    .locals 1

    .line 1930
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1931
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->selectionSnapshot()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljp/melodyfiles/app/MainActivity;->setClipboard(Ljava/util/List;Z)V

    .line 1932
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    .line 1933
    return-void
.end method

.method private createPlaylistWith(Ljava/lang/String;Ljava/io/File;)V
    .locals 2

    .line 2868
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getPlaylistNames()Ljava/util/List;

    move-result-object v0

    .line 2869
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->savePlaylistNames(Ljava/util/List;)V

    .line 2870
    :cond_0
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->getPlaylistPaths(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 2871
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    .line 2872
    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1, v0}, Ljp/melodyfiles/app/MainActivity;->savePlaylistPaths(Ljava/lang/String;Ljava/util/List;)V

    .line 2873
    :cond_1
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshPlaylists()V

    .line 2874
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u300c"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u300d\u306b\u8ffd\u52a0\u3057\u307e\u3057\u305f"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2875
    return-void
.end method

.method private cycleRepeat()V
    .locals 1

    .line 408
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x3

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    .line 409
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateToggleLabels()V

    .line 410
    return-void
.end method

.method private darkCtx()Landroid/content/Context;
    .locals 2

    .line 310
    new-instance v0, Landroid/view/ContextThemeWrapper;

    const v1, 0x1030224

    invoke-direct {v0, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private decodeSampled([BI)Landroid/graphics/Bitmap;
    .locals 3

    .line 2530
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 2531
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2532
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 2533
    invoke-direct {p0, v0, p2}, Ljp/melodyfiles/app/MainActivity;->calcSampleSize(Landroid/graphics/BitmapFactory$Options;I)I

    move-result p2

    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 2534
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2535
    array-length p2, p1

    invoke-static {p1, v2, p2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 2536
    :catch_0
    move-exception p1

    const/4 p1, 0x0

    return-object p1
.end method

.method private decodeSampledFile(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 2

    .line 2541
    :try_start_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 2542
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2543
    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 2544
    invoke-direct {p0, v0, p2}, Ljp/melodyfiles/app/MainActivity;->calcSampleSize(Landroid/graphics/BitmapFactory$Options;I)I

    move-result p2

    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 2545
    const/4 p2, 0x0

    iput-boolean p2, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2546
    invoke-static {p1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 2547
    :catch_0
    move-exception p1

    const/4 p1, 0x0

    return-object p1
.end method

.method private deleteRecursive(Ljava/io/File;)Z
    .locals 4

    .line 2179
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2180
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 2181
    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->deleteRecursive(Ljava/io/File;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2183
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    return p1
.end method

.method private deleteSelection()V
    .locals 4

    .line 1950
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1951
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->selectionSnapshot()Ljava/util/List;

    move-result-object v0

    .line 1952
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1953
    const-string v2, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1954
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u4ef6\u3092\u524a\u9664\u3057\u307e\u3059\u304b\uff1f\n\u30d5\u30a9\u30eb\u30c0\u306e\u5834\u5408\u306f\u4e2d\u8eab\u3082\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda36;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;)V

    .line 1955
    const-string v0, "\u524a\u9664"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1961
    const-string v1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 1962
    return-void
.end method

.method private deviceIp()Ljava/lang/String;
    .locals 4

    .line 2755
    const-string v0, "."

    :try_start_0
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 2756
    if-eqz v1, :cond_0

    .line 2757
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v1

    .line 2758
    if-eqz v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 v3, v1, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    shr-int/lit8 v3, v1, 0x8

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    shr-int/lit8 v3, v1, 0x10

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    shr-int/lit8 v1, v1, 0x18

    and-int/lit16 v1, v1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 2760
    :catch_0
    move-exception v0

    :cond_0
    nop

    .line 2762
    :try_start_1
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    .line 2763
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2764
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/NetworkInterface;

    .line 2765
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v1

    .line 2766
    :goto_1
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2767
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 2768
    invoke-virtual {v2}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v3

    if-nez v3, :cond_1

    instance-of v3, v2, Ljava/net/Inet4Address;

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    .line 2769
    :cond_1
    goto :goto_1

    .line 2770
    :cond_2
    goto :goto_0

    .line 2771
    :catch_1
    move-exception v0

    :cond_3
    nop

    .line 2772
    const-string v0, "?.?.?.?"

    return-object v0
.end method

.method private dismissPlayback()V
    .locals 1

    .line 2353
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->stopPlayback()V

    .line 2354
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->closeDap()V

    .line 2355
    :cond_0
    return-void
.end method

.method private doPaste()V
    .locals 8

    .line 1819
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1820
    :cond_0
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteRunning:Z

    if-eqz v0, :cond_pd_not_running

    const-string v0, "\u5225\u306e\u8cbc\u308a\u4ed8\u3051\u304c\u7d42\u308f\u308b\u307e\u3067\u304a\u5f85\u3061\u304f\u3060\u3055\u3044"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_pd_not_running
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 1821
    const-string v0, "\u8cbc\u308a\u4ed8\u3051\u5148\u306e\u30d5\u30a9\u30eb\u30c0\u3092\u958b\u3044\u3066\u304b\u3089\u8cbc\u308a\u4ed8\u3051\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1822
    return-void

    .line 1824
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1825
    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->clipboardCut:Z

    .line 1826
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    .line 1829
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    .line 1830
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    .line 1831
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 1832
    invoke-virtual {v6}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 1833
    :cond_2
    const-string v4, "\u30b3\u30d4\u30fc\u5143\u30d5\u30a9\u30eb\u30c0\u306e\u4e2d\u306b\u306f\u8cbc\u308a\u4ed8\u3051\u3067\u304d\u307e\u305b\u3093"

    invoke-static {p0, v4, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1834
    return-void

    .line 1836
    :cond_3
    goto :goto_0

    .line 1837
    :catch_0
    move-exception v1

    :cond_4
    nop

    .line 1838
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->pasteRunning:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->pasteCancel:Z

    iput-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->pdCut:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Ljp/melodyfiles/app/MainActivity;->pdStartTime:J

    iput-wide v4, p0, Ljp/melodyfiles/app/MainActivity;->pdLastPost:J

    const-wide/16 v4, 0x0

    iput-wide v4, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneBytes:J

    iput-wide v4, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalBytes:J

    const/4 v1, 0x0

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalItems:I

    const-string v1, ""

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->pdCurSrc:Ljava/lang/String;

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->pdCurDst:Ljava/lang/String;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildPasteDialog()V

    .line 1839
    new-instance v1, Ljava/lang/Thread;

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v4, p0, v0, v3, v2}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;Ljava/io/File;Z)V

    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1855
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1856
    return-void
.end method

.method private countPaste(Ljava/io/File;)V
    .locals 5

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalItems:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalItems:I

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :pdcp_file

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :pdcp_done

    array-length v1, v0

    const/4 v2, 0x0

    :pdcp_loop
    if-ge v2, v1, :pdcp_done

    aget-object v3, v0, v2

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->countPaste(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :pdcp_loop

    :pdcp_file
    iget-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalBytes:J

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalBytes:J

    :pdcp_done
    return-void
.end method

.method private pasteProgress(Z)V
    .locals 8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    if-nez p1, :pdpp_post

    iget-wide v2, p0, Ljp/melodyfiles/app/MainActivity;->pdLastPost:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x96

    cmp-long v6, v2, v4

    if-ltz v6, :pdpp_done

    :pdpp_post
    iput-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdLastPost:J

    invoke-virtual {p0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :pdpp_done
    return-void
.end method

.method public run()V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePasteDialog()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteRunning:Z

    if-eqz v0, :pd_click_done

    const/4 v0, -0x1

    if-ne p2, v0, :pd_click_done

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteCancel:Z

    :pd_click_done
    return-void
.end method

.method private buildPasteDialog()V
    .locals 10

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v6, 0x14

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v4, v6, v4, v7}, Landroid/view/View;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, ""

    const/high16 v3, 0x41900000    # 18.0f

    const v4, -0xdededf

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdTitle:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, ""

    const/high16 v3, 0x41900000    # 18.0f

    const v4, -0xdededf

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdPct:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x8a8a8b

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdSrc:Landroid/widget/TextView;

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v4, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x8a8a8b

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdDst:Landroid/widget/TextView;

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v4, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v4, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    const-string v2, ""

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0xdededf

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdBytes:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, ""

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0xdededf

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdSpeed:Landroid/widget/TextView;

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v4, 0x1010078

    invoke-direct {v2, p0, v3, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdBar:Landroid/widget/ProgressBar;

    const/16 v4, 0x2710

    invoke-virtual {v2, v4}, Landroid/widget/ProgressBar;->setMax(I)V

    const v4, -0xff7685

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    const v4, -0x1f1f20

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v6, -0x2

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v4, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x8a8a8b

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdItems:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x8a8a8b

    invoke-direct {p0, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->pdElapsed:Landroid/widget/TextView;

    const/4 v4, 0x5

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v2, "\u975e\u8868\u793a\u306b\u3059\u308b"

    invoke-virtual {v5, v2, p0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v2, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    invoke-virtual {v5, v2, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x0

    invoke-virtual {v5, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v5

    iput-object v5, p0, Ljp/melodyfiles/app/MainActivity;->pasteDialog:Landroid/app/AlertDialog;

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePasteDialog()V

    return-void
.end method

.method private updatePasteDialog()V
    .locals 14

    :try_start_pud
    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pasteDialog:Landroid/app/AlertDialog;

    if-eqz v8, :pud_return

    invoke-virtual {v8}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v7

    if-eqz v7, :pud_return

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdTitle:Landroid/widget/TextView;

    iget-boolean v7, p0, Ljp/melodyfiles/app/MainActivity;->pdCut:Z

    if-eqz v7, :pud_title_copy

    const-string v9, "\u79fb\u52d5\u3057\u3066\u3044\u307e\u3059"

    goto :pud_title_set

    :pud_title_copy
    const-string v9, "\u30b3\u30d4\u30fc\u3057\u3066\u3044\u307e\u3059"

    :pud_title_set
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneBytes:J

    iget-wide v2, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalBytes:J

    const-wide/16 v4, 0x0

    cmp-long v7, v2, v4

    if-lez v7, :pud_pct_items

    const-wide/16 v4, 0x2710

    mul-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-int v6, v0

    goto :pud_pct_cap

    :pud_pct_items
    iget v6, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalItems:I

    if-lez v6, :pud_pct_zero

    iget v7, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    mul-int/lit16 v7, v7, 0x2710

    div-int v6, v7, v6

    goto :pud_pct_cap

    :pud_pct_zero
    const/4 v6, 0x0

    :pud_pct_cap
    const/16 v7, 0x2710

    if-le v6, v7, :pud_pct_done

    move v6, v7

    :pud_pct_done
    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdBar:Landroid/widget/ProgressBar;

    invoke-virtual {v8, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v7, v6, 0x64

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-int/lit16 v10, v6, 0x64

    const/16 v7, 0xa

    if-ge v10, v7, :pud_frac_no_pad

    const-string v8, "0"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :pud_frac_no_pad
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "%"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdPct:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u30b3\u30d4\u30fc\u5143\uff08\u79fb\u52d5\u5143\uff09: "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdCurSrc:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdSrc:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u30b3\u30d4\u30fc\u5148\uff08\u79fb\u52d5\u5148\uff09: "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdCurDst:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdDst:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneBytes:J

    invoke-static {v0, v1}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " / "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalBytes:J

    invoke-static {v0, v1}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdBytes:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdStartTime:J

    sub-long/2addr v4, v0

    iget-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneBytes:J

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v7, v4, v2

    if-lez v7, :pud_speed_done

    div-long/2addr v0, v4

    :pud_speed_done
    invoke-static {v0, v1}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/s"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdSpeed:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u5b9f\u884c\u4e2d\u306e\u30a2\u30a4\u30c6\u30e0\u306e\u7dcf\u8a08: "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " / "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalItems:I

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdItems:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-wide/16 v2, 0x3e8

    div-long/2addr v4, v2

    long-to-int v7, v4

    div-int/lit16 v10, v7, 0xe10

    rem-int/lit16 v11, v7, 0xe10

    div-int/lit8 v7, v11, 0x3c

    rem-int/lit8 v11, v11, 0x3c

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ":"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0xa

    if-ge v7, v10, :pud_el_m

    const-string v8, "0"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :pud_el_m
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ":"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ge v11, v10, :pud_el_s

    const-string v8, "0"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :pud_el_s
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->pdElapsed:Landroid/widget/TextView;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :pud_return
    :try_end_pud
    .catch Ljava/lang/Exception; {:try_start_pud .. :try_end_pud} :pud_catch

    return-void

    :pud_catch
    move-exception v8

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 282
    int-to-float p1, p1

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private isAudioCategory()Z
    .locals 2

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_agc_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    if-eqz v0, :cond_agc_no

    const-string v1, "\u97f3\u6e90"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    :cond_agc_no
    const/4 v0, 0x0

    return v0
.end method

.method private audioGroupCount(Ljava/io/File;)I
    .locals 6

    const/4 v0, 0x0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_agct_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_agct_done

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :goto_agct_loop

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :goto_agct_loop

    add-int/lit8 v0, v0, 0x1

    goto :goto_agct_loop

    :cond_agct_done
    return v0
.end method

.method private buildAudioGroupList(Ljava/lang/String;)Z
    .locals 8

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isAudioCategory()Z

    move-result v0

    if-eqz v0, :cond_agl_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-nez v0, :cond_agl_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-nez v0, :cond_agl_no

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_agl_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_agl_done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :goto_agl_loop

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->audioArtistOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    if-nez v5, :agl_entry_ok

    move-object v5, v2

    :agl_entry_ok
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    if-nez v4, :agl_q

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :goto_agl_loop

    :agl_q
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :agl_add

    sget-object v4, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :goto_agl_loop

    :agl_add
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :goto_agl_loop

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_agl_loop

    :cond_agl_done
    const/4 v0, 0x1

    return v0

    :cond_agl_no
    const/4 v0, 0x0

    return v0
.end method

.method private audioDepthOf(Ljava/io/File;)I
    .locals 4

    const/4 v0, 0x0

    move-object v1, p1

    :goto_adp_loop
    if-eqz v1, :cond_adp_done

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_adp_done

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->isExtraRoot(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_adp_done

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :adp_up

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :adp_up

    add-int/lit8 v0, v0, 0x1

    :adp_up
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const/16 v2, 0xc

    if-ge v0, v2, :cond_adp_done

    goto :goto_adp_loop

    :cond_adp_done
    return v0
.end method

.method private audioArtistOf(Ljava/io/File;)Ljava/io/File;
    .locals 3

    if-eqz p1, :cond_aao_no

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_aao_no

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->audioDepthOf(Ljava/io/File;)I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_aao_no

    return-object v0

    :cond_aao_no
    const/4 v0, 0x0

    return-object v0
.end method

.method private audioArtistAlbums(Ljava/io/File;)Ljava/util/List;
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_aal_loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_aal_done

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :goto_aal_loop

    invoke-virtual {v3, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :aal_belongs

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->audioArtistOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :goto_aal_loop

    invoke-virtual {v4, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :goto_aal_loop

    :aal_belongs
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :goto_aal_loop

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_aal_loop

    :cond_aal_done
    return-object v0
.end method

.method private audioArtistAlbumCount(Ljava/io/File;)I
    .locals 2

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->audioArtistAlbums(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method private buildAudioArtistList(Ljava/lang/String;)Z
    .locals 8

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isAudioCategory()Z

    move-result v0

    if-eqz v0, :cond_aal2_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-nez v0, :cond_aal2_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v0, :cond_aal2_no

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->audioArtistAlbums(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_aal2_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_aal2_done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    iget-boolean v4, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    if-nez v4, :aal2_q

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :goto_aal2_loop

    :aal2_q
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :aal2_add

    sget-object v4, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :goto_aal2_loop

    :aal2_add
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_aal2_loop

    :cond_aal2_done
    const/4 v0, 0x1

    return v0

    :cond_aal2_no
    const/4 v0, 0x0

    return v0
.end method

.method private isAudioArtist(Ljava/io/File;)Z
    .locals 6

    if-eqz p1, :cond_aia_no

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->audioDepthOf(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_aia_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_aia_loop
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_aia_no

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :goto_aia_loop

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->audioArtistOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :goto_aia_loop

    invoke-virtual {v1, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :goto_aia_loop

    const/4 v0, 0x1

    return v0

    :cond_aia_no
    const/4 v0, 0x0

    return v0
.end method

.method private showAudioArtistView()V
    .locals 5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v0, :cond_aav_ret

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    const-string v2, "\u97f3\u6e90"

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->bcFirstLabel:Ljava/lang/String;

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->breadcrumbSpannedFor(Ljava/io/File;)Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->bcFirstLabel:Ljava/lang/String;

    sget-object v3, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    :cond_aav_ret
    return-void
.end method

.method private enterAudioArtist(Ljava/io/File;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showAudioArtistView()V

    return-void
.end method

.method private enterAudioGroup(Ljava/io/File;)V
    .locals 5

    const/4 v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    const-string v2, "\u97f3\u6e90"

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->bcFirstLabel:Ljava/lang/String;

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->breadcrumbSpannedFor(Ljava/io/File;)Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->bcFirstLabel:Ljava/lang/String;

    sget-object v3, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    return-void
.end method

.method private exitAudioGroup()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v0, :eag_top

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showAudioArtistView()V

    return-void

    :eag_top
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showAudioTopList()V

    return-void
.end method

.method private exitAudioArtist()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showAudioTopList()V

    return-void
.end method

.method private showAudioTopList()V
    .locals 4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83d\udccd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u4ef6)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->bcLabel(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    return-void
.end method

.method public audioGroupLabel(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isAudioCategory()Z

    move-result v0

    if-eqz v0, :cond_aglb_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-nez v0, :cond_aglb_no

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_aglb_no

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-nez v0, :aglb_count

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->isAudioArtist(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :aglb_count

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->audioArtistAlbumCount(Ljava/io/File;)I

    move-result v0

    if-lez v0, :cond_aglb_no

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u30a2\u30eb\u30d0\u30e0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :aglb_count
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->audioGroupCount(Ljava/io/File;)I

    move-result v0

    if-gtz v0, :cond_aglb_make

    :cond_aglb_no
    const/4 v0, 0x0

    return-object v0

    :cond_aglb_make
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u66f2"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private enterCategory(Ljava/lang/String;ILjava/util/Set;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 1414
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->scanning:Z

    if-eqz v0, :cond_0

    return-void

    .line 1415
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    const/4 v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    .line 1416
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->scanning:Z

    .line 1417
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    const/4 v0, 0x1

    .line 1418
    iput p2, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    .line 1419
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    .line 1420
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showBrowse()V

    .line 1421
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateModeUi()V

    .line 1422
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83d\udccd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (\u30b9\u30ad\u30e3\u30f3\u4e2d...)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->bcLabel(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    sget-object v3, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    .line 1423
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    const-string v1, "\u30b9\u30ad\u30e3\u30f3\u4e2d\u3067\u3059\u3002\u5927\u304d\u306a\u30b9\u30c8\u30ec\u30fc\u30b8\u3067\u306f\u5c11\u3057\u6642\u9593\u304c\u304b\u304b\u308a\u307e\u3059"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1424
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;

    move-object v1, v7

    move-object v2, p0

    move v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;-><init>(Ljp/melodyfiles/app/MainActivity;ILjava/util/Set;ZLjava/lang/String;)V

    invoke-direct {v0, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1452
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1453
    return-void
.end method

.method private enterPlaylist(Ljava/lang/String;)V
    .locals 3

    .line 2897
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    const/4 v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    .line 2898
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentPlaylist:Ljava/lang/String;

    .line 2899
    const/4 v0, 0x2

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    .line 2900
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    .line 2901
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    .line 2902
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    .line 2903
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateModeUi()V

    .line 2904
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showBrowse()V

    .line 2905
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->reloadPlaylistItems()V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    .line 2906
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83d\udccd \u30d7\u30ec\u30a4\u30ea\u30b9\u30c8: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\u4ef6)"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->bcLabel(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 2907
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    .line 2908
    return-void
.end method

.method private equalizeSelectionBar()V
    .locals 8

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_eq_done

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_eq_bar_new

    const/4 v2, -0x1

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :cond_eq_loop_init

    :cond_eq_bar_new
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_eq_loop_init
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :loop_eq
    if-ge v2, v1, :cond_eq_done

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    instance-of v4, v3, Landroid/widget/Button;

    if-eqz v4, :cond_eq_next

    check-cast v3, Landroid/widget/Button;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v4, 0x8

    const/16 v5, 0xd

    const/4 v6, 0x1

    const/4 v7, 0x2

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setMinimumWidth(I)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v4, 0x0

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x2

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v4, v5, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    const/16 v4, 0x36

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setMinimumHeight(I)V

    :cond_eq_next
    add-int/lit8 v2, v2, 0x1

    goto :loop_eq

    :cond_eq_done
    return-void
.end method

.method private animateSelectionEntry()V
    .locals 9

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :sel_anim_ab

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 v1, 0x8

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :sel_anim_ab
    :sel_anim_lists
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :sel_anim_grid

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :sel_anim_grid
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :sel_anim_ret

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :sel_anim_ret
    return-void
.end method

.method private animateMiniPlayerIn()V
    .locals 4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :mp_anim_ret

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 v1, 0x18

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :mp_anim_ret
    return-void
.end method

.method private animateDapIn()V
    .locals 5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :dap_anim_ret

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :dap_anim_ret
    return-void
.end method

.method private animateDapOut()V
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :dap_out_ret

    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    iget v5, p0, Ljp/melodyfiles/app/MainActivity;->dapCloseGen:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Ljp/melodyfiles/app/MainActivity;->dapCloseGen:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->setDapTreeEnabled(Landroid/view/View;Z)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v1, 0x0

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const/high16 v2, 0x3e800000    # 0.25f

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v3, 0xc8

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda226;

    invoke-direct {v1, p0, v5}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda226;-><init>(Ljp/melodyfiles/app/MainActivity;I)V

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v1, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v2

    :dap_out_ret
    return-void
.end method

.method public handleDapSwipeTouch(Landroid/view/MotionEvent;)Z
    .locals 9

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :dst_false

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :dst_panel_ok

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeActive:Z

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDragging:Z

    return v1

    :dst_panel_ok
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :dst_not_down

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    if-nez v1, :dst_false

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDownY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDownX:F

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeBaseY:F

    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeActive:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDragging:Z

    const/4 v0, 0x1

    return v0

    :dst_not_down
    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeActive:Z

    if-eqz v2, :dst_false

    const/4 v2, 0x2

    if-ne v1, v2, :dst_not_move

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDownY:F

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDownX:F

    sub-float/2addr v2, v3

    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDragging:Z

    if-nez v3, :dst_apply_drag

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    cmpg-float v4, v1, v3

    if-gtz v4, :dst_gate_dir

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v5, v4, v3

    if-gtz v5, :dst_giveup

    neg-float v4, v3

    cmpg-float v5, v1, v4

    if-ltz v5, :dst_giveup

    goto :dst_stay

    :dst_gate_dir
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v5, v1, v4

    if-gtz v5, :dst_start_drag

    goto :dst_stay

    :dst_start_drag
    const/4 v3, 0x1

    iput-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDragging:Z

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :dst_apply_drag
    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeBaseY:F

    add-float/2addr v3, v1

    const/4 v4, 0x0

    int-to-float v4, v4

    cmpg-float v5, v3, v4

    if-gez v5, :dst_ty_ok

    move v3, v4

    :dst_ty_ok
    invoke-virtual {v0, v3}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v4, v4

    const/high16 v5, 0x3e800000    # 0.25f

    mul-float/2addr v4, v5

    div-float v5, v3, v4

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v7, v5, v6

    if-gtz v7, :dst_ratio_ok

    move v5, v6

    :dst_ratio_ok
    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v5, v7

    sub-float v5, v6, v5

    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x1

    return v0

    :dst_giveup
    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeActive:Z

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDragging:Z

    :dst_stay
    const/4 v0, 0x1

    return v0

    :dst_not_move
    const/4 v2, 0x1

    if-ne v1, v2, :dst_check_cancel

    goto :dst_up_or_cancel

    :dst_check_cancel
    const/4 v2, 0x3

    if-ne v1, v2, :dst_consume_other

    goto :dst_up_or_cancel

    :dst_consume_other
    const/4 v0, 0x1

    return v0

    :dst_up_or_cancel
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDownY:F

    sub-float/2addr v1, v2

    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDragging:Z

    const/4 v3, 0x0

    iput-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeActive:Z

    iput-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSwipeDragging:Z

    if-eqz v2, :dst_done_true

    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    if-nez v2, :dst_done_true

    const/16 v2, 0x78

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    cmpg-float v3, v2, v1

    if-ltz v3, :dst_complete

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->snapBackDapSwipe()V

    goto :dst_done_true

    :dst_complete
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->animateDapOutFromCurrent()V

    :dst_done_true
    const/4 v0, 0x1

    return v0

    :dst_false
    const/4 v0, 0x0

    return v0
.end method

.method private animateDapOutFromCurrent()V
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :daoc_ret

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :daoc_ret

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    if-nez v1, :daoc_ret

    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    iget v5, p0, Ljp/melodyfiles/app/MainActivity;->dapCloseGen:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Ljp/melodyfiles/app/MainActivity;->dapCloseGen:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->setDapTreeEnabled(Landroid/view/View;Z)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float v2, v1, v3

    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v3

    cmpg-float v4, v3, v2

    if-ltz v4, :daoc_animate

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v4

    add-float v2, v3, v1

    :daoc_animate
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-virtual {v3, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v1, 0x96

    invoke-virtual {v3, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v3, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda226;

    invoke-direct {v1, p0, v5}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda226;-><init>(Ljp/melodyfiles/app/MainActivity;I)V

    invoke-virtual {v3, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result v2

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    :daoc_ret
    return-void
.end method

.method private snapBackDapSwipe()V
    .locals 4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :dsb_ret

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :dsb_ret
    return-void
.end method

.method private finishDapCloseGen(I)V
    .locals 1

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->dapCloseGen:I

    if-ne p1, v0, :fcg_ret

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    if-eqz v0, :fcg_ret

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->finishDapCloseNow()V

    :fcg_ret
    return-void
.end method

.method private finishDapClose()V
    .locals 1

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    if-eqz v0, :fdc_ret

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->finishDapCloseNow()V

    :fdc_ret
    return-void
.end method

.method private finishDapCloseNow()V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v1, :fdcn_ret

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v0, 0x0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Ljp/melodyfiles/app/MainActivity;->setDapTreeEnabled(Landroid/view/View;Z)V

    :fdcn_ret
    return-void
.end method

.method private setDapTreeEnabled(Landroid/view/View;Z)V
    .locals 3

    if-eqz p1, :sdte_ret

    invoke-virtual {p1, p2}, Landroid/view/View;->setEnabled(Z)V

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :sdte_ret

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :sdte_loop
    if-ge v1, v0, :sdte_ret

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v2, p2}, Ljp/melodyfiles/app/MainActivity;->setDapTreeEnabled(Landroid/view/View;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :sdte_loop

    :sdte_ret
    return-void
.end method

.method private animatePopupIn(Landroid/view/View;)V
    .locals 4

    if-eqz p1, :pop_anim_ret

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 v0, 0x8

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :pop_anim_ret
    return-void
.end method

.method private enterSelectionMode(Ljava/io/File;)V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->savedTitle:Ljava/lang/CharSequence;

    if-eqz v0, :cond_save_title

    goto :cond_title_saved

    :cond_save_title
    invoke-virtual {p0}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->savedTitle:Ljava/lang/CharSequence;

    :cond_title_saved
    .line 1885
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    .line 1886
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v1

    if-eqz v1, :cond_ab_on_done

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    sget v2, Landroid/R$drawable;->ic_menu_close_clear_cancel:I

    invoke-virtual {v1, v2}, Landroid/app/ActionBar;->setHomeAsUpIndicator(I)V

    :cond_ab_on_done
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->setSelectionBarChrome(Z)V

    .line 1887
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1888
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    .line 1889
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebindVisibleRows()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->animateSelectionEntry()V

    .line 1890
    return-void
.end method

.method private exitSelection()V
    .locals 2

    .line 1900
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    const/16 v1, 0x8

    if-nez v0, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1901
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1902
    :cond_0
    return-void

    .line 1904
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateRangeBtn()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    .line 1905
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1906
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1907
    :cond_2
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebindVisibleRows()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->savedTitle:Ljava/lang/CharSequence;

    if-eqz v0, :cond_no_title_restore

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->savedTitle:Ljava/lang/CharSequence;

    :cond_no_title_restore
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_ab_off_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    :cond_ab_off_done
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->setSelectionBarChrome(Z)V

    .line 1908
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sget v1, Landroid/R$id;->home:I

    if-ne v0, v1, :cond_super_item

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    if-eqz v0, :cond_super_item

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    const/4 v0, 0x1

    return v0

    :cond_super_item
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v0

    return v0
.end method

.method private exportPlaylistM3u(Ljava/lang/String;)V
    .locals 5

    .line 2927
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Landroid/os/Environment;->DIRECTORY_MUSIC:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "Playlists"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2928
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 2929
    :cond_0
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".m3u"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2930
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "#EXTM3U\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2931
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->getPlaylistPaths(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2932
    :cond_1
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 2933
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u66f8\u304d\u51fa\u3057\u307e\u3057\u305f: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 2936
    goto :goto_2

    .line 2932
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 2934
    :catch_0
    move-exception p1

    .line 2935
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u66f8\u304d\u51fa\u3057\u306b\u5931\u6557\u3057\u307e\u3057\u305f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2937
    :goto_2
    return-void
.end method

.method private extractZip(Ljava/io/File;)V
    .locals 4

    .line 2078
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    .line 2079
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    .line 2080
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 2081
    :cond_1
    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->uniqueDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 2082
    const-string v1, "\u5c55\u958b\u4e2d..."

    invoke-static {p0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 2083
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda55;

    invoke-direct {v2, p0, v0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda55;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2119
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2120
    return-void
.end method

.method private fetchArtwork(Ljava/io/File;)Landroid/graphics/Bitmap;
    .locals 10

    .line 2500
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 2502
    const/16 v1, 0x200

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 2503
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->getEmbeddedPicture()[B

    move-result-object v2

    .line 2504
    if-eqz v2, :cond_0

    .line 2505
    invoke-direct {p0, v2, v1}, Ljp/melodyfiles/app/MainActivity;->decodeSampled([BI)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2506
    if-eqz v2, :cond_0

    .line 2510
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2506
    :goto_0
    return-object v2

    .line 2510
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 2511
    :goto_1
    throw p1

    .line 2508
    :catch_2
    move-exception v2

    .line 2510
    :try_start_4
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_2

    :catch_3
    move-exception v0

    .line 2511
    nop

    .line 2513
    :goto_2
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    .line 2514
    if-eqz p1, :cond_2

    .line 2515
    const-string v2, "cover.jpg"

    const-string v3, "cover.png"

    const-string v4, "artwork.jpg"

    const-string v5, "artwork.png"

    const-string v6, "folder.jpg"

    const-string v7, "folder.png"

    const-string v8, "front.jpg"

    const-string v9, "front.png"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 2517
    const/4 v2, 0x0

    :goto_3
    const/16 v3, 0x8

    if-ge v2, v3, :cond_2

    aget-object v3, v0, v2

    .line 2518
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2519
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2520
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v1}, Ljp/melodyfiles/app/MainActivity;->decodeSampledFile(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 2521
    if-eqz v3, :cond_1

    return-object v3

    .line 2517
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 2525
    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private fileBadge(Ljava/io/File;Z)Landroid/widget/TextView;
    .locals 3

    .line 514
    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 515
    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result p1

    const/4 v1, -0x1

    if-eqz p1, :cond_2

    if-eqz p2, :cond_0

    const p1, -0xe4e4e5

    goto :goto_0

    :cond_0
    const p1, -0x27e4a0

    :goto_0
    if-eqz p2, :cond_1

    const/16 v1, -0x4d00

    :cond_1
    const/high16 p2, 0x41880000    # 17.0f

    const-string v0, "\u266a"

    invoke-static {p0, v0, p1, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1

    .line 516
    :cond_2
    sget-object p1, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/high16 p2, 0x41700000    # 15.0f

    if-eqz p1, :cond_3

    const-string p1, "\u753b"

    const v0, -0xbc5fb9

    invoke-static {p0, p1, v0, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1

    .line 517
    :cond_3
    sget-object p1, Ljp/melodyfiles/app/MainActivity;->VIDEO_EXTS:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "\u6620"

    const v0, -0xa1ca4f

    invoke-static {p0, p1, v0, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1

    .line 518
    :cond_4
    const-string p1, "zip"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "gz"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    const-string p1, "tar"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_3

    .line 519
    :cond_5
    const-string p1, "apk"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_pdf

    const-string p1, "A"

    const v0, -0xff7685

    invoke-static {p0, p1, v0, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1

    :cond_pdf
    const-string p1, "pdf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "PDF"

    const v0, -0x212bd1

    invoke-static {p0, p1, v0, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1

    .line 520
    :cond_6
    sget-object p1, Ljp/melodyfiles/app/MainActivity;->DOC_EXTS:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    sget-object p1, Ljp/melodyfiles/app/MainActivity;->TEXT_EXTS:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_2

    .line 521
    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "\u2022"

    goto :goto_1

    :cond_8
    const/4 p1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 522
    :goto_1
    const v0, -0x616162

    invoke-static {p0, p1, v0, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1

    .line 520
    :cond_9
    :goto_2
    const-string p1, "\u6587"

    const v0, -0xe1771b

    invoke-static {p0, p1, v0, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1

    .line 518
    :cond_a
    :goto_3
    const-string p1, "Z"

    const v0, -0x92b3bf

    invoke-static {p0, p1, v0, v1, p2}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method private fileTypeOf(Ljava/io/File;)I
    .locals 2

    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :ft_image

    const/4 v0, 0x2

    return v0

    :ft_image
    sget-object v1, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :ft_video

    const/4 v0, 0x1

    return v0

    :ft_video
    sget-object v1, Ljp/melodyfiles/app/MainActivity;->VIDEO_EXTS:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :ft_pdf

    const/4 v0, 0x3

    return v0

    :ft_pdf
    const-string v1, "pdf"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :ft_apk

    const/4 v0, 0x4

    return v0

    :ft_apk
    const-string v1, "apk"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :ft_archive

    const/4 v0, 0x7

    return v0

    :ft_archive
    const-string v1, "zip"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_archive_yes

    const-string v1, "rar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_archive_yes

    const-string v1, "7z"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_archive_yes

    const-string v1, "gz"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_archive_yes

    const-string v1, "tar"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_archive_yes

    const-string v1, "bz2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_archive_yes

    const-string v1, "xz"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_archive_yes

    const-string v1, "lzh"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :ft_doc

    :ft_archive_yes
    const/4 v0, 0x6

    return v0

    :ft_doc
    sget-object v1, Ljp/melodyfiles/app/MainActivity;->DOC_EXTS:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :ft_doc_yes

    sget-object v1, Ljp/melodyfiles/app/MainActivity;->TEXT_EXTS:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :ft_other

    :ft_doc_yes
    const/4 v0, 0x5

    return v0

    :ft_other
    const/16 v0, 0x8

    return v0
.end method

.method private namedDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :nd_null

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :nd_null
    const/4 v0, 0x0

    return-object v0
.end method

.method private iconById(I)Landroid/graphics/drawable/Drawable;
    .locals 2

    :try_start_ibid
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
    :try_end_ibid
    .catch Ljava/lang/Throwable; {:try_start_ibid .. :try_end_ibid} :ibid_catch

    :ibid_catch
    move-exception v0

    const/4 v0, 0x0

    return-object v0
.end method

.method private iconFor(ILjava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->iconById(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :if_named

    return-object v0

    :if_named
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->namedDrawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private fileIconDrawable(Ljava/io/File;)Landroid/graphics/drawable/Drawable;
    .locals 3

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :fid_file

    const v0, 0x7f020024

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->iconById(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :fid_folder_vec

    return-object v0

    :fid_folder_vec
    const v0, 0x7f020007

    const-string v1, "ic_file_folder"

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->iconFor(ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :fid_file
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->fileTypeOf(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :fid_typed

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->apkIconFor(Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :fid_apk_generic

    return-object v1

    :fid_apk_generic
    const v0, 0x7f02001f

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->iconById(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :fid_apk_vec

    return-object v0

    :fid_apk_vec
    const v0, 0x7f020002

    const-string v1, "ic_file_apk"

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->iconFor(ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :fid_typed
    packed-switch v0, :fid_pswitch

    const v0, 0x7f020006

    const-string v1, "ic_file_file"

    const v2, 0x7f020023

    goto :fid_load

    :fid_p_image
    const v0, 0x7f020008

    const-string v1, "ic_file_image"

    const v2, 0x7f020025

    goto :fid_load

    :fid_p_audio
    const v0, 0x7f020004

    const-string v1, "ic_file_audio"

    const v2, 0x7f020021

    goto :fid_load

    :fid_p_video
    const v0, 0x7f02000a

    const-string v1, "ic_file_video"

    const v2, 0x7f020027

    goto :fid_load

    :fid_p_pdf
    const v0, 0x7f020009

    const-string v1, "ic_file_pdf"

    const v2, 0x7f020026

    goto :fid_load

    :fid_p_doc
    const v0, 0x7f020005

    const-string v1, "ic_file_doc"

    const v2, 0x7f020022

    goto :fid_load

    :fid_p_archive
    const v0, 0x7f020003

    const-string v1, "ic_file_archive"

    const v2, 0x7f020020

    :fid_load
    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->iconById(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :fid_vec_load

    return-object v2

    :fid_vec_load
    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->iconFor(ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :fid_fallback

    return-object v0

    :fid_fallback
    const v0, 0x7f020006

    const-string v1, "ic_file_file"

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->iconFor(ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :fid_pswitch
    .packed-switch 0x1
        :fid_p_image
        :fid_p_audio
        :fid_p_video
        :fid_p_pdf
        :fid_p_doc
        :fid_p_archive
    .end packed-switch
.end method

.method private gridFallbackIcon()Landroid/graphics/drawable/Drawable;
    .locals 2

    const v0, 0x7f020023

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->iconById(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :gfb_vec

    return-object v0

    :gfb_vec
    const v0, 0x7f020006

    const-string v1, "ic_file_file"

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->iconFor(ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private apkIconFor(Ljava/io/File;)Landroid/graphics/drawable/Drawable;
    .locals 4

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->apkIconCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :aif_check

    return-object v0

    :aif_check
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->apkIconFailed:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :aif_start

    return-object v1

    :aif_start
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->apkIconLoading:Ljava/util/Set;

    monitor-enter v0

    :try_start_aif
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->apkIconLoading:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :aif_add

    monitor-exit v0

    return-object v1

    :aif_add
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->apkIconLoading:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_aif
    .catchall {:try_start_aif .. :try_end_aif} :aif_catchall

    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda222;

    invoke-direct {v2, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda222;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-object v1

    :aif_catchall
    move-exception p1

    :try_start_aif2
    monitor-exit v0
    :try_end_aif2
    .catchall {:try_start_aif2 .. :try_end_aif2} :aif_catchall

    throw p1
.end method

.method synthetic lambda$apkIconFor$226$jp-melodyfiles-app-MainActivity(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    :try_start_ail
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    if-eqz v2, :ail_done

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v2, :ail_done

    iput-object p1, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iput-object p1, v2, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_ail
    .catch Ljava/lang/Throwable; {:try_start_ail .. :try_end_ail} :ail_catch

    goto :ail_done

    :ail_catch
    move-exception v1

    const/4 v0, 0x0

    :ail_done
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->apkIconLoading:Ljava/util/Set;

    monitor-enter v1

    :try_start_ail2
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->apkIconLoading:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_ail2
    .catchall {:try_start_ail2 .. :try_end_ail2} :ail_catchall

    if-eqz v0, :ail_failed

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->apkIconCache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda223;

    invoke-direct {p1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda223;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :ail_failed
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->apkIconFailed:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :ail_catchall
    move-exception p1

    :try_start_ail3
    monitor-exit v1
    :try_end_ail3
    .catchall {:try_start_ail3 .. :try_end_ail3} :ail_catchall

    throw p1
.end method

.method synthetic lambda$apkIconFor$227$jp-melodyfiles-app-MainActivity()V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    if-eqz v0, :ain_next

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    :ain_next
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    if-eqz v0, :ain_done

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->notifyDataSetChanged()V

    :ain_done
    return-void
.end method

.method private folderIcon()Landroid/widget/FrameLayout;
    .locals 5

    .line 497
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 498
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 499
    const/16 v2, -0x6000

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {p0, v2, v3}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 500
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x7

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 501
    const/4 v3, 0x3

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 502
    const/4 v3, 0x2

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 503
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 505
    const/16 v2, -0x3ef9

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v2, v3}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 506
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x26

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 507
    const/16 v3, 0x8

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 508
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 509
    return-object v0
.end method

.method private getBookmarks()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1470
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "bookmarks"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1471
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1472
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1473
    :cond_1
    return-object v1
.end method

.method private getPlaylistNames()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2793
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "pl_names"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2794
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2795
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2796
    :cond_1
    return-object v1
.end method

.method private getPlaylistPaths(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2802
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pl_data_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2803
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2804
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2805
    :cond_1
    return-object v0
.end method

.method private isExtraRoot(Ljava/io/File;)Z
    .locals 3

    if-eqz p1, :cond_false

    invoke-static {p0}, Ljp/melodyfiles/app/UsbRoots;->extraRoots(Landroid/content/Context;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_false

    const/4 v1, 0x0

    :goto_loop
    array-length v2, v0

    if-ge v1, v2, :cond_false

    aget-object v2, v0, v1

    invoke-virtual {p1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_true

    add-int/lit8 v1, v1, 0x1

    goto :goto_loop

    :cond_true
    const/4 v0, 0x1

    return v0

    :cond_false
    const/4 v0, 0x0

    return v0
.end method

.method private isInternalDir(Ljava/io/File;)Z
    .locals 3

    move-object v0, p1

    :iid_loop
    if-eqz v0, :iid_false

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :iid_true

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->isExtraRoot(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :iid_false

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    goto :iid_loop

    :iid_true
    const/4 v0, 0x1

    return v0

    :iid_false
    const/4 v0, 0x0

    return v0
.end method

.method private downloadRootOf(Ljava/io/File;)Ljava/io/File;
    .locals 3

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :dro_null

    move-object v1, p1

    :dro_loop
    if-eqz v1, :dro_null

    invoke-virtual {v1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :dro_found

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    goto :dro_loop

    :dro_found
    return-object v0

    :dro_null
    const/4 v0, 0x0

    return-object v0
.end method

.method private goUp()V
    .locals 2

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-eqz v0, :agu_pass

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitAudioGroup()V

    return-void

    :agu_pass
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v0, :agu_pass2

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitAudioArtist()V

    return-void

    :agu_pass2
    .line 1678
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void

    .line 1679
    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void

    .line 1680
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homeEntryDir:Ljava/io/File;

    if-eqz v0, :cond_anchor_pass

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    if-eqz v1, :cond_anchor_pass

    invoke-virtual {v1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    :cond_anchor_pass
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->isExtraRoot(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 1681
    if-eqz v0, :cond_2

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_up_root

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->isExtraRoot(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_3

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    return-void

    .line 1682
    :cond_2
    return-void

    :cond_up_root
    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    return-void

    :cond_3
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void
.end method

.method private groupKey(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 2737
    nop

    .line 2738
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 2739
    if-ltz v0, :cond_0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/AudioInfo;

    goto :goto_0

    .line 2740
    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    const/4 v2, 0x1

    const-string v3, ""

    if-ne v1, v2, :cond_3

    .line 2741
    if-eqz v0, :cond_1

    iget-object v1, v0, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, v0, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object p1, v0, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    return-object p1

    .line 2742
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    :cond_2
    return-object v3

    .line 2743
    :cond_3
    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    .line 2744
    if-eqz v0, :cond_4

    iget-object p1, v0, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    if-eqz p1, :cond_4

    iget-object p1, v0, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, v0, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    return-object p1

    .line 2745
    :cond_4
    const-string p1, "\u4e0d\u660e\u306e\u30a2\u30fc\u30c6\u30a3\u30b9\u30c8"

    return-object p1

    .line 2746
    :cond_5
    const/4 v0, 0x3

    if-ne v1, v0, :cond_7

    .line 2747
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_6
    return-object v3

    .line 2749
    :cond_7
    return-object v3
.end method

.method private groupLabel()Ljava/lang/String;
    .locals 2

    .line 2734
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "\u30b0\u30eb\u30fc\u30d7: \u30a2\u30eb\u30d0\u30e0"

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const-string v0, "\u30b0\u30eb\u30fc\u30d7: \u30a2\u30fc\u30c6\u30a3\u30b9\u30c8"

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const-string v0, "\u30b0\u30eb\u30fc\u30d7: \u30d5\u30a9\u30eb\u30c0"

    goto :goto_0

    :cond_2
    const-string v0, "\u30b0\u30eb\u30fc\u30d7: \u306a\u3057"

    :goto_0
    return-object v0
.end method

.method private isDarkUi()Z
    .locals 2

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :cm_orig

    const/4 v0, 0x1

    return v0

    :cm_orig
    .line 306
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v0, :cond_0

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private label(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 297
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 298
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 299
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 300
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 301
    return-object v0
.end method

.method static synthetic lambda$enterCategory$52(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 1438
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$enterCategory$53(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 1441
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$refreshAfterChange$84(Ljava/io/File;)Z
    .locals 0

    .line 2173
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method static synthetic lambda$refreshList$62(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 1601
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$refreshList$63(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 1603
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$selectionSnapshot$72(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 1925
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$sortItems$66(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 1640
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$sortItems$67(Ljava/util/Comparator;Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 1642
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, -0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0

    .line 1643
    :cond_1
    invoke-interface {p0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private loadDir()V
    .locals 5

    .line 1580
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    .line 1581
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    return-void

    .line 1582
    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    return-void

    .line 1583
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1584
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->recursive:Z

    if-eqz v0, :cond_2

    .line 1585
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->collectAudioRecursive(Ljava/io/File;Ljava/util/List;)V

    goto :goto_2

    .line 1587
    :cond_2
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1588
    if-eqz v0, :cond_4

    .line 1589
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    .line 1590
    iget-boolean v4, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :mf_ld_file

    const/16 v4, 0x1f40

    iput v4, p0, Ljp/melodyfiles/app/MainActivity;->scanBudget:I

    const/16 v4, 0x8

    invoke-direct {p0, v3, v4}, Ljp/melodyfiles/app/MainActivity;->dirHasAudio(Ljava/io/File;I)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    :mf_ld_file
    invoke-static {v3}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    .line 1591
    :cond_3
    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1589
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1595
    :cond_4
    :goto_2
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83d\udccd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_title_folder

    const-string v1, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    goto :cond_title_done

    :cond_title_folder
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_title_set

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :cond_title_set
    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    :cond_title_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->breadcrumbSpanned()Ljava/lang/CharSequence;

    move-result-object v2

    sget-object v3, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 1596
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    .line 1597
    return-void
.end method

.method public bcSpanHome()V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void
.end method

.method public bcSpanOpen(Ljava/io/File;)V
    .locals 2

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isAudioCategory()Z

    move-result v0

    if-eqz v0, :bcso_open

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-eqz v0, :bcso_artist_screen

    invoke-virtual {p1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :bcso_return

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v0, :bcso_top

    invoke-virtual {p1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :bcso_to_artist

    :bcso_top
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitAudioArtist()V

    return-void

    :bcso_to_artist
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitAudioGroup()V

    return-void

    :bcso_artist_screen
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v0, :bcso_open

    invoke-virtual {p1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :bcso_return

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitAudioArtist()V

    return-void

    :bcso_open
    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    :bcso_return
    return-void
.end method

.method public static tileBadge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/view/View;
    .locals 4

    const/4 v0, 0x0

    const-string v1, "\u5185"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n1

    const-string v0, "ic_tile_storage"

    goto :tb_mapped

    :tb_n1
    const-string v1, "SD"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n2

    const-string v0, "ic_tile_sd"

    goto :tb_mapped

    :tb_n2
    const-string v1, "\u2193"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n3

    const-string v0, "ic_tile_download"

    goto :tb_mapped

    :tb_n3
    const-string v1, "\u753b"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n4

    const-string v0, "ic_tile_image"

    goto :tb_mapped

    :tb_n4
    const-string v1, "\u97f3"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n5

    const-string v0, "ic_tile_audio"

    goto :tb_mapped

    :tb_n5
    const-string v1, "\u6620"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n6

    const-string v0, "ic_tile_video"

    goto :tb_mapped

    :tb_n6
    const-string v1, "\u6587"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n7

    const-string v0, "ic_tile_doc"

    goto :tb_mapped

    :tb_n7
    const-string v1, "\u30a2"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n8

    const-string v0, "ic_tile_app"

    goto :tb_mapped

    :tb_n8
    const-string v1, "\u65b0"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n9

    const-string v0, "ic_tile_recent"

    goto :tb_mapped

    :tb_n9
    const-string v1, "\u5927"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n10

    const-string v0, "ic_tile_large"

    goto :tb_mapped

    :tb_n10
    const-string v1, "PC"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_n11

    const-string v0, "ic_tile_pc"

    goto :tb_mapped

    :tb_n11
    const-string v1, "USB"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :tb_mapped

    const-string v0, "ic_tile_usb"

    :tb_mapped
    if-eqz v0, :tb_fallback

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {v1, v0, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :tb_fallback

    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object v2

    :tb_fallback
    invoke-static {p0, p1, p2, p3, p4}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v0

    return-object v0
.end method

.method private bcIconSpan(Ljava/lang/String;)Landroid/text/style/ImageSpan;
    .locals 4

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :bcis_null

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :bcis_null

    const/16 v1, 0x1d

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance v1, Landroid/text/style/ImageSpan;

    const/4 v2, 0x2

    invoke-direct {v1, v0, v2}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    return-object v1

    :bcis_null
    const/4 v0, 0x0

    return-object v0
.end method

.method private bcLabel(Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 5

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    const-string v1, "\ufffc"

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    const-string v1, "ic_bc_home"

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->bcIconSpan(Ljava/lang/String;)Landroid/text/style/ImageSpan;

    move-result-object v1

    if-eqz v1, :bcl_icon_done

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x21

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :bcl_icon_done
    new-instance v1, Ljp/melodyfiles/app/MainActivity$BcSpan;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ljp/melodyfiles/app/MainActivity$BcSpan;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/4 v2, 0x0

    const/16 v4, 0x21

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    const-string v1, " > "

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    const-string v1, "\ud83d\udccd"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :bcl_append_all

    const-string v2, "ic_bc_pin"

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->bcIconSpan(Ljava/lang/String;)Landroid/text/style/ImageSpan;

    move-result-object v2

    if-eqz v2, :bcl_append_all

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const-string v3, "\ufffc"

    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    add-int/lit8 v3, v1, 0x1

    const/16 v4, 0x21

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    return-object v0

    :bcl_append_all
    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$buildBrowsePanel$212$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    instance-of v1, v0, Landroid/text/Spanned;

    if-eqz v1, :bc212_home

    check-cast v0, Landroid/text/Spanned;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-class v2, Ljp/melodyfiles/app/MainActivity$BcSpan;

    invoke-interface {v0, v3, v1, v2}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v3

    array-length v3, v3

    if-nez v3, :bc212_home

    return-void

    :bc212_home
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void
.end method

.method private breadcrumbSpanned()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->breadcrumbSpannedFor(Ljava/io/File;)Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method private breadcrumbSpannedFor(Ljava/io/File;)Ljava/lang/CharSequence;
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x0

    move-object v2, p1

    :bcs_loop
    if-eqz v2, :bcs_done

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :bcs_done

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->isExtraRoot(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :bcs_done

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :bcs_next

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :bcs_next

    const/4 v4, 0x0

    invoke-interface {v0, v4, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    const/4 v4, 0x0

    invoke-interface {v1, v4, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :bcs_next
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0xc

    if-ge v3, v4, :bcs_done

    goto :bcs_loop

    :bcs_done
    new-instance v5, Landroid/text/SpannableStringBuilder;

    invoke-direct {v5}, Landroid/text/SpannableStringBuilder;-><init>()V

    const-string v2, "\ufffc"

    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    const-string v2, "ic_bc_home"

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->bcIconSpan(Ljava/lang/String;)Landroid/text/style/ImageSpan;

    move-result-object v2

    if-eqz v2, :bcs_home_icon_done

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/16 v6, 0x21

    invoke-virtual {v5, v2, v3, v4, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :bcs_home_icon_done
    new-instance v2, Ljp/melodyfiles/app/MainActivity$BcSpan;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Ljp/melodyfiles/app/MainActivity$BcSpan;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const/4 v3, 0x0

    const/16 v6, 0x21

    invoke-virtual {v5, v2, v3, v4, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :bcs_segments

    const-string v2, " > "

    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const-string v2, "\ufffc"

    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    const-string v2, "ic_bc_folder"

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->bcIconSpan(Ljava/lang/String;)Landroid/text/style/ImageSpan;

    move-result-object v2

    if-eqz v2, :bcs_root_icon_done

    add-int/lit8 v4, v6, 0x1

    const/16 v3, 0x21

    invoke-virtual {v5, v2, v6, v4, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :bcs_root_icon_done
    const-string v2, " "

    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    move-object v2, p1

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :bcs_rn_internal

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :bcs_rn_path

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :bcs_rn_path

    goto :bcs_rn_append

    :bcs_rn_path
    move-object v2, p1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    goto :bcs_rn_append

    :bcs_rn_internal
    const-string v2, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    :bcs_rn_append
    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    goto :bcs_build_done

    :bcs_segments
    iget-object v6, p0, Ljp/melodyfiles/app/MainActivity;->bcFirstLabel:Ljava/lang/String;

    if-eqz v6, :bcs_pin_check

    const/4 v6, 0x0

    goto :bcs_seg_begin

    :bcs_pin_check
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->isInternalDir(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :bcs_seg_begin

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->downloadRootOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    if-eqz v6, :bcs_pin_append

    const/4 v7, 0x0

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    invoke-virtual {v7, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :bcs_seg_begin

    const/4 v8, 0x1

    goto :bcs_seg_begin

    :bcs_pin_append
    const-string v7, " > "

    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const-string v7, "\ufffc"

    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    const-string v7, "ic_bc_folder"

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity;->bcIconSpan(Ljava/lang/String;)Landroid/text/style/ImageSpan;

    move-result-object v7

    if-eqz v7, :bcs_pin_icon_done

    add-int/lit8 v4, v6, 0x1

    const/16 v3, 0x21

    invoke-virtual {v5, v7, v6, v4, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :bcs_pin_icon_done
    const-string v7, " "

    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    const-string v7, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    invoke-virtual {v5, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    new-instance v7, Ljp/melodyfiles/app/MainActivity$BcSpan;

    invoke-direct {v7, p0, p1}, Ljp/melodyfiles/app/MainActivity$BcSpan;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v4, 0x21

    invoke-virtual {v5, v7, v6, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :bcs_seg_begin
    const/4 v3, 0x0

    if-eqz v8, :bcs_seg_loop

    const/4 v4, 0x4

    if-le v2, v4, :bcs_seg_loop

    const-string v3, " > \u2026"

    invoke-virtual {v5, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    add-int/lit8 v3, v2, -0x3

    :bcs_seg_loop
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :bcs_build_done

    const-string v2, " > "

    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    const-string v2, "\ufffc"

    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    const-string v2, "ic_bc_folder"

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->bcIconSpan(Ljava/lang/String;)Landroid/text/style/ImageSpan;

    move-result-object v2

    if-eqz v2, :bcs_seg_icon_done

    add-int/lit8 v4, v6, 0x1

    const/16 v7, 0x21

    invoke-virtual {v5, v2, v6, v4, v7}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :bcs_seg_icon_done
    const-string v2, " "

    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v3, :bcs_lbl_done

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v7, 0x1

    if-le v4, v7, :bcs_lbl_done

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->bcFirstLabel:Ljava/lang/String;

    if-eqz v4, :bcs_lbl_done

    move-object v2, v4

    :bcs_lbl_done
    invoke-virtual {v5, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ne v3, v2, :bcs_seg_span

    goto :bcs_seg_next

    :bcs_seg_span
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    new-instance v7, Ljp/melodyfiles/app/MainActivity$BcSpan;

    invoke-direct {v7, p0, v4}, Ljp/melodyfiles/app/MainActivity$BcSpan;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v4, 0x21

    invoke-virtual {v5, v7, v6, v2, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :bcs_seg_next
    if-eqz v8, :bcs_next_incr

    if-nez v3, :bcs_next_incr

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v6, v4, -0x1

    const/4 v7, 0x4

    if-le v6, v7, :bcs_next_incr

    const-string v6, " > \u2026"

    invoke-virtual {v5, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v5

    add-int/lit8 v3, v4, -0x4

    const/4 v8, 0x0

    :bcs_next_incr
    add-int/lit8 v3, v3, 0x1

    goto :bcs_seg_loop

    :bcs_build_done
    return-object v5
.end method

.method private breadcrumbText()Ljava/lang/String;
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    :bc_loop
    if-eqz v1, :bc_done

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :bc_done

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->isExtraRoot(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :bc_done

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :bc_next

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :bc_next

    const/4 v3, 0x0

    invoke-interface {v0, v3, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :bc_next
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0xc

    if-ge v2, v3, :bc_done

    goto :bc_loop

    :bc_done
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83c\udfe0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :bc_segments

    const-string v2, " > \ud83d\udcc1 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :bc_rootname_internal

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :bc_rootname_path

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :bc_rootname_path

    goto :bc_rootname_append

    :bc_rootname_path
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    goto :bc_rootname_append

    :bc_rootname_internal
    const-string v2, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    :bc_rootname_append
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    goto :bc_build_done

    :bc_segments
    const/4 v3, 0x0

    const/4 v4, 0x4

    if-le v2, v4, :bc_seg_loop

    const-string v3, " > \u2026"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v2, -0x3

    :bc_seg_loop
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :bc_build_done

    const-string v2, " > \ud83d\udcc1 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    goto :bc_seg_loop

    :bc_build_done
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private loadHomeStats()V
    .locals 2

    .line 454
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->homeStatsDone:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->homeStatsLoading:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 455
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->homeStatsLoading:Z

    .line 456
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda70;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 487
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 488
    return-void

    .line 454
    :cond_1
    :goto_0
    return-void
.end method

.method private notifyListsChanged()V
    .locals 1

    .line 1911
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    .line 1912
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->notifyDataSetChanged()V

    .line 1913
    :cond_1
    return-void
.end method

.method private rebindVisibleRows()V
    .locals 7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :rvb_grid

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    if-eqz v1, :rvb_grid

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x0

    :rvb_list_loop
    if-ge v4, v3, :rvb_grid

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :rvb_list_next

    add-int v6, v2, v4

    invoke-virtual {v1, v6, v5, v0}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :rvb_list_next
    add-int/lit8 v4, v4, 0x1

    goto :rvb_list_loop

    :rvb_grid
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :rvb_done

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    if-eqz v1, :rvb_done

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    const/4 v4, 0x0

    :rvb_grid_loop
    if-ge v4, v3, :rvb_done

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :rvb_grid_next

    add-int v6, v2, v4

    invoke-virtual {v1, v6, v5, v0}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    :rvb_grid_next
    add-int/lit8 v4, v4, 0x1

    goto :rvb_grid_loop

    :rvb_done
    return-void
.end method

.method private onItemClick(I)V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    .line 1704
    if-ltz p1, :cond_7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_1

    .line 1705
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 1707
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    if-eqz v0, :cond_click_normal_sel

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->onRangeItemClick(Ljava/io/File;)V

    return-void

    :cond_click_normal_sel
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->toggleSelection(Ljava/io/File;)V

    return-void

    .line 1709
    :cond_1
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->isAudioCategory()Z

    move-result v0

    if-eqz v0, :agc_pass

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-nez v0, :agc_pass

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :agc_pass

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-nez v0, :agc_enter_group

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->isAudioArtist(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :agc_enter_group

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->enterAudioArtist(Ljava/io/File;)V

    return-void

    :agc_enter_group
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->enterAudioGroup(Ljava/io/File;)V

    return-void

    :agc_pass
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openImageViewer(Ljava/io/File;)V

    return-void

    .line 1710
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Ljp/melodyfiles/app/MainActivity;->TEXT_EXTS:Ljava/util/Set;

    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openTextEditor(Ljava/io/File;)V

    return-void

    .line 1711
    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "zip"

    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->showZipPrompt(Ljava/io/File;)V

    return-void

    .line 1712
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homeEntryDir:Ljava/io/File;

    if-eqz v0, :anchor_nav_ok

    move-object v1, p1

    :anchor_nav_loop
    if-eqz v1, :anchor_nav_clear

    invoke-virtual {v1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :anchor_nav_ok

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    goto :anchor_nav_loop

    :anchor_nav_clear
    const/4 v1, 0x0

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->homeEntryDir:Ljava/io/File;

    :anchor_nav_ok
    const/4 v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    .line 1713
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    .line 1714
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    .line 1715
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    .line 1716
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1717
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    goto :goto_0

    .line 1718
    :cond_5
    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1720
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->buildQueueAndPlay(Ljava/io/File;)V

    goto :goto_0

    .line 1721
    :cond_6
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openFile(Ljava/io/File;)V

    .line 1722
    :goto_0
    return-void

    .line 1704
    :cond_7
    :goto_1
    return-void
.end method

.method private onTileClicked(Ljava/lang/String;)V
    .locals 11

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    .line 1360
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const-string v2, "\u65b0\u3057\u3044\u30d5\u30a1\u30a4\u30eb"

    const-string v3, "\u5927\u304d\u306a\u30d5\u30a1\u30a4\u30eb"

    const-string v4, "\u97f3\u6e90"

    const-string v5, "\u753b\u50cf"

    const-string v6, "\u66f8\u985e"

    const-string v7, "\u52d5\u753b"

    const/4 v8, 0x1

    const/4 v9, 0x3

    const/4 v10, 0x0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_1

    :sswitch_1
    const-string v0, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v10

    goto :goto_1

    :sswitch_2
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x9

    goto :goto_1

    :sswitch_3
    const-string v0, "SD\u30ab\u30fc\u30c9"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v8

    goto :goto_1

    :sswitch_4
    const-string v0, "\u30a2\u30d7\u30ea"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x7

    goto :goto_1

    :sswitch_5
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_6
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v9

    goto :goto_1

    :sswitch_7
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x6

    goto :goto_1

    :sswitch_8
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_9
    const-string v0, "\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_1

    :sswitch_a
    const-string v0, "USB\u30b9\u30c8\u30ec\u30fc\u30b8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xa

    goto :goto_1

    :goto_0
    const/4 p1, -0x1

    :goto_1
    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    goto :goto_2

    .line 1394
    :pswitch_0
    invoke-direct {p0, v3, v1, v0, v10}, Ljp/melodyfiles/app/MainActivity;->enterCategory(Ljava/lang/String;ILjava/util/Set;Z)V

    goto :goto_2

    .line 1391
    :pswitch_1
    invoke-direct {p0, v2, v8, v0, v10}, Ljp/melodyfiles/app/MainActivity;->enterCategory(Ljava/lang/String;ILjava/util/Set;Z)V

    .line 1392
    goto :goto_2

    .line 1388
    :pswitch_2
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showApps()V

    .line 1389
    goto :goto_2

    .line 1385
    :pswitch_3
    sget-object p1, Ljp/melodyfiles/app/MainActivity;->DOC_EXTS:Ljava/util/Set;

    invoke-direct {p0, v6, v9, p1, v10}, Ljp/melodyfiles/app/MainActivity;->enterCategory(Ljava/lang/String;ILjava/util/Set;Z)V

    .line 1386
    goto :goto_2

    .line 1382
    :pswitch_4
    sget-object p1, Ljp/melodyfiles/app/MainActivity;->VIDEO_EXTS:Ljava/util/Set;

    invoke-direct {p0, v7, v9, p1, v10}, Ljp/melodyfiles/app/MainActivity;->enterCategory(Ljava/lang/String;ILjava/util/Set;Z)V

    .line 1383
    goto :goto_2

    .line 1377
    :pswitch_5
    iput-boolean v8, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    .line 1378
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateModeUi()V

    .line 1379
    new-instance p1, Ljava/util/HashSet;

    sget-object v0, Ljp/melodyfiles/app/AudioUtil;->EXTENSIONS:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, v4, v9, p1, v8}, Ljp/melodyfiles/app/MainActivity;->enterCategory(Ljava/lang/String;ILjava/util/Set;Z)V

    .line 1380
    goto :goto_2

    .line 1374
    :pswitch_6
    sget-object p1, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-direct {p0, v5, v9, p1, v10}, Ljp/melodyfiles/app/MainActivity;->enterCategory(Ljava/lang/String;ILjava/util/Set;Z)V

    .line 1375
    goto :goto_2

    .line 1371
    :pswitch_7
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {p1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->homeEntryDir:Ljava/io/File;

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    .line 1372
    goto :goto_2

    .line 1365
    :pswitch_8
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->sdCardRoot()Ljava/io/File;

    move-result-object p1

    .line 1366
    if-nez p1, :cond_1

    const-string p1, "SD\u30ab\u30fc\u30c9\u304c\u898b\u3064\u304b\u308a\u307e\u305b\u3093"

    invoke-static {p0, p1, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    .line 1367
    :cond_1
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    .line 1368
    goto :goto_2

    .line 1362
    :pswitch_9
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    .line 1363
    nop

    goto :goto_2

    :pswitch_a
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->usbRoot()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    const-string p1, "USB\u30b9\u30c8\u30ec\u30fc\u30b8\u304c\u898b\u3064\u304b\u308a\u307e\u305b\u3093"

    invoke-static {p0, p1, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_2
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    .line 1397
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x25755f4b -> :sswitch_a
        -0xb363bf3 -> :sswitch_9
        0xa7d06 -> :sswitch_8
        0xd1066 -> :sswitch_7
        0xe82f4 -> :sswitch_6
        0x12d4fd -> :sswitch_5
        0xbcab15 -> :sswitch_4
        0x56d5947 -> :sswitch_3
        0x46dcc757 -> :sswitch_2
        0x5f9bc576 -> :sswitch_1
        0x6fd28230 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_a
    .end packed-switch
.end method

.method private onTrackCompleted()V
    .locals 2

    .line 2301
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    if-ltz v0, :cond_0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->playAt(I)V

    return-void

    .line 2302
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->playRelative(IZ)V

    .line 2303
    return-void
.end method

.method private openAllFilesSettings()V
    .locals 3

    .line 1288
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 1290
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1291
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1292
    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1293
    :catch_0
    move-exception v0

    .line 1294
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 1295
    :goto_0
    goto :goto_1

    .line 1297
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->requestBasicPermissions()V

    .line 1299
    :goto_1
    return-void
.end method

.method private openAppSettings(I)V
    .locals 3

    .line 1567
    if-ltz p1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 1568
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    .line 1570
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1571
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1572
    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1575
    goto :goto_0

    .line 1573
    :catch_0
    move-exception p1

    .line 1574
    const-string p1, "\u8a2d\u5b9a\u753b\u9762\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1576
    :goto_0
    return-void

    .line 1567
    :cond_1
    :goto_1
    return-void
.end method

.method private openDap()V
    .locals 3

    .line 2417
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v2

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    if-eqz v1, :od_was_state

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->dapCloseGen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->dapCloseGen:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->dapClosing:Z

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->setDapTreeEnabled(Landroid/view/View;Z)V

    const/16 v2, 0x8

    :od_was_state
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    if-nez v2, :cond_dap_anim_try

    goto :cond_dap_anim_done

    :cond_dap_anim_try
    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    if-nez v2, :cond_dap_anim_done

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->animateDapIn()V

    :cond_dap_anim_done
    .line 2418
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyKeepScreenOn()V

    .line 2419
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateDapInfo()V

    .line 2420
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSignalPath()V

    .line 2421
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-nez v0, :cond_0

    .line 2422
    const-string v0, "\u66f2\u3092\u9078\u3076\u3068\u3053\u3053\u306b\u30b8\u30e3\u30b1\u30c3\u30c8\u304c\u5927\u304d\u304f\u8868\u793a\u3055\u308c\u307e\u3059"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2424
    :cond_0
    return-void
.end method

.method private openDir(Ljava/io/File;)V
    .locals 2

    .line 1400
    const/4 v0, 0x0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1404
    :cond_0
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    .line 1405
    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    .line 1406
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    if-nez v1, :od_mark_done

    const/4 v1, 0x1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    :od_mark_done
    .line 1407
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showBrowse()V

    .line 1408
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateModeUi()V

    .line 1409
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    .line 1410
    return-void

    .line 1401
    :cond_1
    :goto_0
    const-string p1, "\u30d5\u30a9\u30eb\u30c0\u304c\u958b\u3051\u307e\u305b\u3093"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1402
    return-void
.end method

.method private openParentFolderOf(Ljava/io/File;)V
    .locals 2

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :opf_ret

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :opf_ret

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    const/4 v1, 0x0

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->pendingReveal:Ljava/io/File;

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->revealNavigated:Z

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    :opf_ret
    return-void
.end method

.method private openFile(Ljava/io/File;)V
    .locals 4

    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "apk"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :of_generic

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openApk(Ljava/io/File;)V

    return-void

    :of_generic
    .line 2202
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p1}, Ljp/melodyfiles/app/ShareProvider;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 2203
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2204
    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 2205
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2206
    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "*/*"

    :goto_0
    invoke-virtual {v2, v1, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 2207
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2208
    const-string p1, "\u958b\u304f\u30a2\u30d7\u30ea\u3092\u9078\u629e"

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2211
    goto :goto_1

    .line 2209
    :catch_0
    move-exception p1

    .line 2210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2212
    :goto_1
    return-void
.end method

.method private openApk(Ljava/io/File;)V
    .locals 5

    :try_start_oa
    invoke-static {p1}, Ljp/melodyfiles/app/ShareProvider;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const v0, 0x10000001

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_oa
    .catch Landroid/content/ActivityNotFoundException; {:try_start_oa .. :try_end_oa} :oa_catch_notfound
    .catch Ljava/lang/Exception; {:try_start_oa .. :try_end_oa} :oa_catch_generic

    return-void

    :oa_catch_notfound
    move-exception v0

    const-string v0, "\u30a4\u30f3\u30b9\u30c8\u30fc\u30e9\u304c\u898b\u3064\u304b\u308a\u307e\u305b\u3093"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :oa_catch_generic
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private openHomeSettings()V
    .locals 2

    .line 2613
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.HOME_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2619
    goto :goto_1

    .line 2614
    :catch_0
    move-exception v0

    .line 2616
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 2617
    const-string v0, "\u8a2d\u5b9a\u306e\u300c\u6a19\u6e96\u30a2\u30d7\u30ea\u300d\u304b\u3089\u30db\u30fc\u30e0\u30a2\u30d7\u30ea\u3092\u5909\u66f4\u3067\u304d\u307e\u3059"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 2618
    :catch_1
    move-exception v0

    :goto_0
    nop

    .line 2620
    :goto_1
    return-void
.end method

.method private openImageViewer(Ljava/io/File;)V
    .locals 4

    .line 2998
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2999
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-static {v1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3000
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3001
    :cond_2
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->viewerIndex:I

    const/4 v0, 0x0

    if-gez p1, :cond_3

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerIndex:I

    .line 3002
    :cond_3
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showViewerImage()V

    .line 3003
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 3004
    return-void
.end method

.method private openTextEditor(Ljava/io/File;)V
    .locals 6

    .line 3044
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x80000

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-lez v0, :cond_0

    const-string p1, "\u30d5\u30a1\u30a4\u30eb\u304c\u5927\u304d\u3059\u304e\u307e\u3059 (512KB\u307e\u3067)"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 3046
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 3047
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v5, "UTF-8"

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3048
    const/16 v3, 0x2000

    :try_start_1
    new-array v3, v3, [C

    :goto_0
    invoke-virtual {v2, v3}, Ljava/io/BufferedReader;->read([C)I

    move-result v4

    const/4 v5, 0x0

    if-ltz v4, :cond_1

    invoke-virtual {v0, v3, v5, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 3049
    :cond_1
    :try_start_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 3050
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->textEditorFile:Ljava/io/File;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->textEditorName:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3051
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 3052
    goto :goto_2

    .line 3047
    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 3052
    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 3053
    :goto_2
    return-void
.end method

.method private playAt(I)V
    .locals 2

    .line 2243
    if-ltz p1, :cond_3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_1

    .line 2244
    :cond_0
    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    .line 2245
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljp/melodyfiles/app/AudioInfo;

    .line 2246
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    .line 2247
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePlayerVisibility()V

    .line 2248
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentLyrics:Ljp/melodyfiles/app/Lyrics;

    const/4 v1, -0x2

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->lastLyricIndex:I

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->lyricsForFile:Ljava/io/File;

    .line 2249
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    const-string v1, ""

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2250
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapLyric:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2252
    :cond_2
    :try_start_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->releasePlayer()V

    .line 2253
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    .line 2254
    iget-object v1, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 2255
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda23;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/AudioInfo;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 2278
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda24;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 2279
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda25;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/AudioInfo;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 2289
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2292
    goto :goto_0

    .line 2290
    :catch_0
    move-exception p1

    .line 2291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u518d\u751f\u3067\u304d\u307e\u305b\u3093: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2293
    :goto_0
    return-void

    .line 2243
    :cond_3
    :goto_1
    return-void
.end method

.method private playRelative(IZ)V
    .locals 2

    .line 2306
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2308
    :cond_0
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_2

    .line 2309
    :cond_1
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->random:Ljava/util/Random;

    iget-object p2, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    iget p2, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    if-eq p1, p2, :cond_1

    goto :goto_2

    .line 2311
    :cond_2
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    add-int/2addr v0, p1

    .line 2312
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt v0, p1, :cond_5

    .line 2313
    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    if-eq p1, v1, :cond_4

    if-eqz p2, :cond_3

    goto :goto_0

    :cond_3
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->stopPlayback()V

    return-void

    :cond_4
    :goto_0
    const/4 p1, 0x0

    goto :goto_1

    .line 2312
    :cond_5
    move p1, v0

    .line 2315
    :goto_1
    if-gez p1, :cond_6

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v1

    .line 2317
    :cond_6
    :goto_2
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->playAt(I)V

    .line 2318
    return-void
.end method

.method private refreshAfterChange()V
    .locals 2

    .line 2170
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentPlaylist:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->reloadPlaylistItems()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    return-void

    .line 2171
    :cond_0
    if-nez v0, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    goto :goto_0

    .line 2173
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda37;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 2174
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    .line 2176
    :goto_0
    return-void
.end method

.method private refreshBookmarks()V
    .locals 14

    .line 1496
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->bookmarkListBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 1497
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1498
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getBookmarks()Ljava/util/List;

    move-result-object v0

    .line 1499
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const v2, -0x8a8a8b

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v1, :cond_1

    .line 1500
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->bookmarkListBox:Landroid/widget/LinearLayout;

    const-string v1, "\uff08\u307e\u3060\u3042\u308a\u307e\u305b\u3093\u3002\u30d5\u30a9\u30eb\u30c0\u3092\u958b\u3044\u3066 \u2605 \u304b\u3089\u8ffd\u52a0\u3067\u304d\u307e\u3059\uff09"

    invoke-direct {p0, v1, v3, v2}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->bookmarkListBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDarkToBox(Landroid/widget/LinearLayout;)V

    .line 1501
    return-void

    .line 1503
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1504
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1505
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1506
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1507
    const v6, -0x1f1f20

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->darkStroke(I)I

    move-result v6

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {p0, v7, v6, v3, v8}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1508
    const/16 v6, 0xc

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v9, 0x9

    invoke-direct {p0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    const/16 v11, 0xa

    invoke-direct {p0, v11}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v6, v10, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1509
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1511
    const/4 v7, 0x6

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1512
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1513
    const/16 v6, -0x4d00

    const v7, -0xc1d8dd

    const-string v10, "\u2605"

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {p0, v10, v6, v7, v12}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v6

    .line 1514
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x22

    invoke-direct {p0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {p0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v7, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1515
    invoke-direct {p0, v11}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1516
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1517
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1518
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1519
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    const v11, -0xdededf

    invoke-direct {p0, v10, v12, v11}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1520
    const/high16 v10, 0x41300000    # 11.0f

    invoke-direct {p0, v1, v10, v2}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    .line 1521
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1522
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1523
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1524
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1525
    const/high16 v5, 0x41a00000    # 20.0f

    const v6, -0x424243

    const-string v7, "\u203a"

    invoke-direct {p0, v7, v5, v6}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1526
    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda44;

    invoke-direct {v5, p0, v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda44;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1527
    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda45;

    invoke-direct {v5, p0, v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda45;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1538
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->bookmarkListBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1539
    goto/16 :goto_0

    .line 1540
    :cond_2
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->bookmarkListBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDarkToBox(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private rebuildInfoIndex()V
    .locals 5

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-interface {v0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->infoIndex:Ljava/util/Map;

    return-void
.end method

.method private refreshList()V
    .locals 3

    .line 1600
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1601
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda72;

    invoke-direct {v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda72;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    goto :goto_0

    .line 1602
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1603
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda73;

    invoke-direct {v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda73;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    goto :goto_0

    .line 1605
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->sortItems(Ljava/util/List;)V

    .line 1607
    :goto_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1608
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1609
    :cond_2
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebuildInfoIndex()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v0, :cond_3

    .line 1610
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1611
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda74;

    invoke-direct {v2, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda74;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1621
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 1623
    :cond_3
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyFilter()V

    .line 1624
    return-void
.end method

.method private refreshPlaylists()V
    .locals 13

    .line 2811
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playlistListBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 2812
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2813
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getPlaylistNames()Ljava/util/List;

    move-result-object v0

    .line 2814
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const v2, -0x8a8a8b

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v1, :cond_1

    .line 2815
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playlistListBox:Landroid/widget/LinearLayout;

    const-string v1, "\uff08\u307e\u3060\u3042\u308a\u307e\u305b\u3093\uff09"

    invoke-direct {p0, v1, v3, v2}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playlistListBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDarkToBox(Landroid/widget/LinearLayout;)V

    .line 2816
    return-void

    .line 2818
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2819
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2820
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2821
    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2822
    const v6, -0x1f1f20

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->darkStroke(I)I

    move-result v6

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {p0, v7, v6, v3, v8}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2823
    const/16 v6, 0xc

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v9, 0x9

    invoke-direct {p0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    const/16 v11, 0xa

    invoke-direct {p0, v11}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v6, v10, v12, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2824
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2826
    const/4 v10, 0x6

    invoke-direct {p0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2827
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2828
    const v6, -0xff7685

    invoke-static {v6}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v6

    const/high16 v10, 0x41700000    # 15.0f

    const-string v12, "\u266a"

    invoke-static {p0, v12, v6, v7, v10}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v6

    .line 2829
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x22

    invoke-direct {p0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {p0, v10}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v7, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2830
    invoke-direct {p0, v11}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v10

    iput v10, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2831
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2832
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2833
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2834
    const/high16 v7, 0x41600000    # 14.0f

    const v10, -0xdededf

    invoke-direct {p0, v1, v7, v10}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2835
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->getPlaylistPaths(Ljava/lang/String;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "\u66f2"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v10, 0x41300000    # 11.0f

    invoke-direct {p0, v7, v10, v2}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2836
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2837
    const/high16 v5, 0x41a00000    # 20.0f

    const v6, -0x424243

    const-string v7, "\u203a"

    invoke-direct {p0, v7, v5, v6}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2838
    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda46;

    invoke-direct {v5, p0, v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda46;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2839
    new-instance v5, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda47;

    invoke-direct {v5, p0, v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda47;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 2851
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playlistListBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2852
    goto/16 :goto_0

    .line 2853
    :cond_2
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playlistListBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDarkToBox(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private startKeepAlive()V
    .locals 3

    :try_start_ka0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-eqz v0, :cond_ka_title_done

    iget-object v1, v0, Ljp/melodyfiles/app/AudioInfo;->title:Ljava/lang/String;

    if-eqz v1, :cond_ka_file

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_ka_set

    :cond_ka_file
    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    if-eqz v0, :cond_ka_title_done

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_ka_title_done

    :cond_ka_set
    sput-object v1, Ljp/melodyfiles/app/PlaybackService;->sTitle:Ljava/lang/String;

    :cond_ka_title_done
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/melodyfiles/app/PlaybackService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_ka0
    .catch Ljava/lang/Exception; {:try_start_ka0 .. :try_end_ka0} :catch_ka0

    return-void

    :catch_ka0
    move-exception v0

    return-void
.end method

.method private stopKeepAlive()V
    .locals 2

    :try_start_ks0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/melodyfiles/app/PlaybackService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->stopService(Landroid/content/Intent;)Z
    :try_end_ks0
    .catch Ljava/lang/Exception; {:try_start_ks0 .. :try_end_ks0} :catch_ks0

    return-void

    :catch_ks0
    move-exception v0

    return-void
.end method

.method private releasePlayer()V
    .locals 2

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->stopKeepAlive()V

    .line 2368
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Landroid/media/audiofx/Equalizer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    .line 2369
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->bassBoost:Landroid/media/audiofx/BassBoost;

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, Landroid/media/audiofx/BassBoost;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_1
    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->bassBoost:Landroid/media/audiofx/BassBoost;

    .line 2370
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_2

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    :try_start_2
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v1

    :goto_2
    :try_start_3
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-exception v0

    :goto_3
    .line 2371
    :cond_2
    return-void
.end method

.method private reloadPlaylistItems()V
    .locals 3

    .line 2910
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2911
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentPlaylist:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 2912
    :cond_0
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->getPlaylistPaths(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 2913
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2914
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2915
    :cond_1
    goto :goto_0

    .line 2916
    :cond_2
    return-void
.end method

.method private removeFromCurrentPlaylist(Ljava/io/File;)V
    .locals 1

    .line 2918
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentPlaylist:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 2919
    :cond_0
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->getPlaylistPaths(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 2920
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 2921
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentPlaylist:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Ljp/melodyfiles/app/MainActivity;->savePlaylistPaths(Ljava/lang/String;Ljava/util/List;)V

    .line 2922
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->reloadPlaylistItems()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    .line 2923
    const-string p1, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u304b\u3089\u524a\u9664\u3057\u307e\u3057\u305f"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2924
    return-void
.end method

.method private requestBasicPermissions()V
    .locals 4

    .line 1272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1273
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    .line 1274
    const-string v1, "android.permission.READ_MEDIA_AUDIO"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1275
    const-string v1, "android.permission.READ_MEDIA_IMAGES"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1276
    const-string v1, "android.permission.READ_MEDIA_VIDEO"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1276
    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1278
    :cond_0
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1279
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-gt v1, v2, :cond_1

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1281
    :cond_1
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1282
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljp/melodyfiles/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1283
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 1284
    :cond_4
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePermBar()V

    .line 1285
    return-void
.end method

.method private saveBookmarks(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1477
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1478
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1479
    :cond_1
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "bookmarks"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1480
    return-void
.end method

.method private savePlaylistNames(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2799
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "\n"

    invoke-static {v1, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "pl_names"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2800
    return-void
.end method

.method private savePlaylistPaths(Ljava/lang/String;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2808
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pl_data_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "\n"

    invoke-static {v1, p2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2809
    return-void
.end method

.method private saveTextEditor()V
    .locals 3

    .line 3055
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textEditorFile:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 3056
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->textEditorFile:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3057
    :try_start_1
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 3058
    const-string v1, "\u4fdd\u5b58\u3057\u307e\u3057\u305f"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3059
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 3056
    :catchall_0
    move-exception v1

    :try_start_3
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 3059
    :catch_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4fdd\u5b58\u306b\u5931\u6557\u3057\u307e\u3057\u305f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3060
    :goto_1
    return-void
.end method

.method private sdCardRoot()Ljava/io/File;
    .locals 1

    invoke-static {p0}, Ljp/melodyfiles/app/UsbRoots;->sdRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private sectionHeaderL(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 322
    const/high16 v0, 0x41700000    # 15.0f

    const v1, -0xdededf

    invoke-direct {p0, p1, v0, v1}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    .line 323
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 324
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 326
    const/16 v1, 0x12

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 327
    const/4 v1, 0x6

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 328
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    return-object p1
.end method

.method private selectionSnapshot()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 1924
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1925
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 1926
    return-object v0
.end method

.method private setClipboard(Ljava/io/File;Z)V
    .locals 1

    .line 1782
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1783
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1784
    invoke-direct {p0, v0, p2}, Ljp/melodyfiles/app/MainActivity;->setClipboard(Ljava/util/List;Z)V

    .line 1785
    return-void
.end method

.method private setClipboard(Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;Z)V"
        }
    .end annotation

    .line 1788
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1789
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1790
    iput-boolean p2, p0, Ljp/melodyfiles/app/MainActivity;->clipboardCut:Z

    .line 1791
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePasteBar()V

    .line 1792
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u4ef6"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1793
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_1

    const-string p2, "\u5207\u308a\u53d6\u308a\u307e\u3057\u305f: "

    goto :goto_1

    :cond_1
    const-string p2, "\u30b3\u30d4\u30fc\u3057\u307e\u3057\u305f: "

    :goto_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1794
    return-void
.end method

.method private setPlayUi(Z)V
    .locals 4

    if-eqz p1, :mf_keepalive_skip

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->startKeepAlive()V

    :mf_keepalive_skip
    .line 2296
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playButton:Landroid/widget/Button;

    const-string v1, "\u275a\u275a"

    const-string v2, "\u25b6"

    if-eqz p1, :cond_0

    move-object v3, v1

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2297
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPlayButton:Landroid/widget/Button;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2298
    return-void
.end method

.method private setTileCaption(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 448
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->tileCaptions:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 449
    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    :cond_0
    return-void
.end method

.method private setupEqualizer()V
    .locals 4

    .line 2625
    :try_start_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    .line 2626
    new-instance v1, Landroid/media/audiofx/Equalizer;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    .line 2627
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    .line 2628
    new-instance v1, Landroid/media/audiofx/BassBoost;

    invoke-direct {v1, v2, v0}, Landroid/media/audiofx/BassBoost;-><init>(II)V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->bassBoost:Landroid/media/audiofx/BassBoost;

    .line 2629
    invoke-virtual {v1, v2}, Landroid/media/audiofx/BassBoost;->setEnabled(Z)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2630
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 2631
    return-void
.end method

.method private shareFile(Ljava/io/File;)V
    .locals 4

    .line 2215
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u30d5\u30a9\u30eb\u30c0\u306f\u5171\u6709\u3067\u304d\u307e\u305b\u3093"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2217
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p1}, Ljp/melodyfiles/app/ShareProvider;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    .line 2218
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2219
    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 2220
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2221
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "*/*"

    :goto_0
    invoke-virtual {v2, p1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2222
    const-string p1, "android.intent.extra.STREAM"

    invoke-virtual {v2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2223
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2224
    const-string p1, "\u5171\u6709"

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2227
    goto :goto_1

    .line 2225
    :catch_0
    move-exception p1

    .line 2226
    const-string p1, "\u5171\u6709\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2228
    :goto_1
    return-void
.end method

.method private shareSelection()V
    .locals 3

    .line 1936
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 1937
    const-string v0, "\u5171\u6709\u306f1\u3064\u306e\u30d5\u30a1\u30a4\u30eb\u306e\u307f\u9078\u629e\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1938
    return-void

    .line 1940
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 1941
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1942
    const-string v0, "\u30d5\u30a9\u30eb\u30c0\u306f\u5171\u6709\u3067\u304d\u307e\u305b\u3093"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1943
    return-void

    .line 1945
    :cond_1
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    .line 1946
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->shareFile(Ljava/io/File;)V

    .line 1947
    return-void
.end method

.method private showAddToPlaylistDialog(Ljava/io/File;)V
    .locals 4

    .line 2877
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getPlaylistNames()Ljava/util/List;

    move-result-object v0

    .line 2878
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v0, "\uff0b \u65b0\u898f\u4f5c\u6210"

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2879
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u306b\u8ffd\u52a0"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 2880
    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, v1, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda10;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;Ljava/io/File;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2894
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkListMenu(Landroid/app/AlertDialog;)V

    .line 2895
    return-void
.end method

.method private showApps()V
    .locals 3

    .line 1544
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    .line 1545
    const/4 v0, 0x2

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    .line 1546
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1547
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->browsePanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1548
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1549
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1550
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    const-string v1, "\ud83d\udccd \u30a2\u30d7\u30ea"

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->bcLabel(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v1

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 1551
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    const-string v1, "\u30bf\u30c3\u30d7\u3059\u308b\u3068\u3001\u305d\u306e\u30a2\u30d7\u30ea\u306e\u30b7\u30b9\u30c6\u30e0\u8a2d\u5b9a\u753b\u9762\u3092\u958b\u304d\u307e\u3059"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v1, "\u30a2\u30d7\u30ea"

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    .line 1552
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyBrowseTheme()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    if-nez v0, :sa_anim_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->animateNavView(Landroid/view/View;I)V

    :sa_anim_done

    .line 1553
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1554
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda108;

    invoke-direct {v1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda108;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1563
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1564
    return-void
.end method

.method private showAudioDetails(Ljp/melodyfiles/app/AudioInfo;)V
    .locals 7

    .line 2694
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2695
    const-string v1, "\u30d5\u30a1\u30a4\u30eb: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2696
    const-string v1, "\u30d1\u30b9: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2697
    const-string v1, "\u5f62\u5f0f: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2698
    iget-object v1, p1, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "\u7b26\u53f7\u5316: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2699
    :cond_0
    iget-object v1, p1, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 2700
    const-string v1, "DSD\u30ec\u30fc\u30c8: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2701
    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " Hz)\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 2702
    :cond_1
    iget v1, p1, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    if-lez v1, :cond_2

    .line 2703
    const-string v1, "\u30b5\u30f3\u30d7\u30eb\u30ec\u30fc\u30c8: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " Hz\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2705
    :cond_2
    :goto_0
    iget v1, p1, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    if-lez v1, :cond_3

    iget-object v1, p1, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "\u30d3\u30c3\u30c8\u6df1\u5ea6: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " bit\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2706
    :cond_3
    iget v1, p1, Ljp/melodyfiles/app/AudioInfo;->channels:I

    if-lez v1, :cond_4

    const-string v1, "\u30c1\u30e3\u30f3\u30cd\u30eb: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Ljp/melodyfiles/app/AudioInfo;->channels:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ch\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2707
    :cond_4
    iget-wide v3, p1, Ljp/melodyfiles/app/AudioInfo;->totalSamples:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_5

    const-string v1, "\u7dcf\u30b5\u30f3\u30d7\u30eb\u6570: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p1, Ljp/melodyfiles/app/AudioInfo;->totalSamples:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2708
    :cond_5
    const-string v1, "\u518d\u751f\u6642\u9593: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v3, p1, Ljp/melodyfiles/app/AudioInfo;->durationMs:J

    invoke-static {v3, v4}, Ljp/melodyfiles/app/AudioUtil;->formatDuration(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2709
    iget v1, p1, Ljp/melodyfiles/app/AudioInfo;->bitrate:I

    if-lez v1, :cond_6

    const-string v1, "\u30d3\u30c3\u30c8\u30ec\u30fc\u30c8: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p1, Ljp/melodyfiles/app/AudioInfo;->bitrate:I

    div-int/lit16 v3, v3, 0x3e8

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " kbps\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2710
    :cond_6
    const-string v1, "\u30d5\u30a1\u30a4\u30eb\u30b5\u30a4\u30ba: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2711
    const-string v1, "\u30cf\u30a4\u30ec\u30be: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljp/melodyfiles/app/AudioInfo;->isHiRes()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v3, "\u306f\u3044 (Hi-Res)"

    goto :goto_1

    :cond_7
    const-string v3, "\u3044\u3044\u3048"

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2712
    iget-object v1, p1, Ljp/melodyfiles/app/AudioInfo;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "\u30bf\u30a4\u30c8\u30eb: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->title:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2713
    :cond_8
    iget-object v1, p1, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "\u30a2\u30fc\u30c6\u30a3\u30b9\u30c8: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2714
    :cond_9
    iget-object v1, p1, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "\u30a2\u30eb\u30d0\u30e0: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2715
    :cond_a
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    .line 2716
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    .line 2717
    const-string v2, "\u30b7\u30b0\u30ca\u30eb\u30d1\u30b9: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildSignalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2718
    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    .line 2719
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->darkCtx()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u97f3\u58f0\u306e\u8a73\u7d30"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2720
    const-string v1, "\u9589\u3058\u308b"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda109;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda109;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/AudioInfo;)V

    .line 2721
    const-string p1, "\u25b6 \u518d\u751f"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2722
    return-void
.end method

.method private showBrowse()V
    .locals 3

    .line 1322
    const/4 v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    .line 1323
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1324
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->browsePanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1325
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1326
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appsListView:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1327
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyBrowseTheme()V

    .line 1328
    return-void
.end method

.method private showDeleteDialog(Ljava/io/File;)V
    .locals 3

    .line 2159
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2160
    const-string v1, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2161
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\u3092\u524a\u9664\u3057\u307e\u3059\u304b\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\n\u30d5\u30a9\u30eb\u30c0\u5185\u306e\u30d5\u30a1\u30a4\u30eb\u3082\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda71;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda71;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V

    .line 2162
    const-string p1, "\u524a\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2166
    const-string v0, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2167
    return-void
.end method

.method private showEqualizerDialog()V
    .locals 14

    .line 2634
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 2638
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2639
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2640
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    const/4 v6, 0x4

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v4, v5, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2641
    const/high16 v3, -0x1000000

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 2643
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v3}, Landroid/media/audiofx/Equalizer;->getNumberOfPresets()S

    move-result v6

    .line 2644
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u30d7\u30ea\u30bb\u30c3\u30c8: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->getCurrentPreset()S

    move-result v5

    invoke-virtual {v4, v5}, Landroid/media/audiofx/Equalizer;->getPresetName(S)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->btn(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 2645
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2646
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 2647
    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->getNumberOfBands()S

    move-result v11

    .line 2648
    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v4}, Landroid/media/audiofx/Equalizer;->getBandLevelRange()[S

    move-result-object v10

    .line 2649
    move v4, v1

    :goto_0
    const v12, -0xd0d0e

    if-ge v4, v11, :cond_2

    .line 2650
    nop

    .line 2651
    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v5, v4}, Landroid/media/audiofx/Equalizer;->getCenterFreq(S)I

    move-result v5

    const/16 v7, 0x3e8

    div-int/2addr v5, v7

    .line 2652
    if-lt v5, v7, :cond_1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    div-int/lit16 v5, v5, 0x3e8

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " kHz"

    goto :goto_1

    :cond_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " Hz"

    :goto_1
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41500000    # 13.0f

    invoke-direct {p0, v5, v7, v12}, Ljp/melodyfiles/app/MainActivity;->label(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 2653
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2654
    new-instance v5, Landroid/widget/SeekBar;

    invoke-direct {v5, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 2655
    const/16 v7, -0x4d00

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2656
    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    .line 2657
    aget-short v7, v10, v2

    aget-short v8, v10, v1

    sub-int/2addr v7, v8

    invoke-virtual {v5, v7}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2658
    iget-object v7, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v7, v4}, Landroid/media/audiofx/Equalizer;->getBandLevel(S)S

    move-result v7

    aget-short v8, v10, v1

    sub-int/2addr v7, v8

    invoke-virtual {v5, v7}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2659
    new-instance v7, Ljp/melodyfiles/app/MainActivity$5;

    invoke-direct {v7, p0, v4, v10}, Ljp/melodyfiles/app/MainActivity$5;-><init>(Ljp/melodyfiles/app/MainActivity;S[S)V

    invoke-virtual {v5, v7}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 2666
    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2667
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2649
    add-int/lit8 v4, v4, 0x1

    int-to-short v4, v4

    goto :goto_0

    .line 2669
    :cond_2
    new-instance v13, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;

    move-object v4, v13

    move-object v5, p0

    move-object v7, v3

    move v8, v11

    invoke-direct/range {v4 .. v10}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;-><init>(Ljp/melodyfiles/app/MainActivity;SLandroid/widget/Button;SLjava/util/List;[S)V

    invoke-virtual {v3, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2677
    new-instance v3, Landroid/widget/CheckBox;

    invoke-direct {v3, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 2678
    const-string v4, "\u30d9\u30fc\u30b9\u30d6\u30fc\u30b9\u30c8"

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 2679
    invoke-virtual {v3, v12}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 2680
    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->bassBoost:Landroid/media/audiofx/BassBoost;

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/media/audiofx/BassBoost;->getEnabled()Z

    move-result v4

    if-eqz v4, :cond_3

    move v1, v2

    :cond_3
    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 2681
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda3;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2687
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2688
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->darkCtx()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u30a4\u30b3\u30e9\u30a4\u30b6\u30fc ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u30d0\u30f3\u30c9)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2689
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u9589\u3058\u308b"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2690
    return-void

    .line 2635
    :cond_4
    :goto_2
    const-string v0, "\u518d\u751f\u3092\u958b\u59cb\u3059\u308b\u3068\u30a4\u30b3\u30e9\u30a4\u30b6\u30fc\u304c\u4f7f\u3048\u307e\u3059"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2636
    return-void
.end method

.method private showHome()V
    .locals 3

    .line 1311
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    iget v2, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homeEntryDir:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->scrollLocKey:Ljava/lang/String;

    .line 1312
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    .line 1313
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1314
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->browsePanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :sh_search_reset_done

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    :sh_search_reset_done

    .line 1315
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateStorageBar()V

    .line 1316
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshBookmarks()V

    .line 1317
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshPlaylists()V

    .line 1318
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadHomeStats()V

    const-string v0, "\u30db\u30fc\u30e0"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :sh_nodark

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    :sh_nodark
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingNavAnim:I

    if-eqz v2, :sh_noanim

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    if-nez v0, :sh_noanim

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->animateHomeIn()V

    :sh_noanim
    .line 1319
    return-void
.end method

.method private showNewFolderDialog()V
    .locals 3

    .line 2124
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-eqz v0, :cond_0

    .line 2125
    const-string v0, "\u30d5\u30a9\u30eb\u30c0\u3092\u958b\u3044\u3066\u304b\u3089\u4f5c\u6210\u3057\u3066\u304f\u3060\u3055\u3044"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2126
    return-void

    .line 2128
    :cond_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2129
    const-string v1, "\u30d5\u30a9\u30eb\u30c0\u540d"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2130
    const v1, -0xdededf

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2131
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u65b0\u898f\u30d5\u30a9\u30eb\u30c0\u4f5c\u6210"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda77;

    invoke-direct {v2, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda77;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/EditText;)V

    .line 2132
    const-string v0, "\u4f5c\u6210"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2139
    const-string v1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2140
    return-void
.end method

.method private showNewPlaylistDialog()V
    .locals 3

    .line 2855
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v1, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u540d"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v1, -0xdededf

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2856
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u65b0\u898f\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda106;

    invoke-direct {v2, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda106;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/EditText;)V

    .line 2857
    const-string v0, "\u4f5c\u6210"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2865
    const-string v1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2866
    return-void
.end method

.method private showProperties(Ljava/io/File;)V
    .locals 5

    .line 2187
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy/MM/dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 2188
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u540d\u524d: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u30d1\u30b9: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2189
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u7a2e\u985e: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2190
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\u30d5\u30a9\u30eb\u30c0"

    goto :goto_0

    :cond_0
    const-string v2, "\u30d5\u30a1\u30a4\u30eb"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u30b5\u30a4\u30ba: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2191
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u30d0\u30a4\u30c8)\n\u66f4\u65b0\u65e5\u6642: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    .line 2192
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-direct {v2, v3, v4}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u8aad\u307f\u53d6\u308a\u53ef\u80fd: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2193
    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v1

    const-string v2, "\u306f\u3044"

    const-string v3, "\u3044\u3044\u3048"

    if-eqz v1, :cond_1

    move-object v1, v2

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u66f8\u304d\u8fbc\u307f\u53ef\u80fd: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2194
    invoke-virtual {p1}, Ljava/io/File;->canWrite()Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v1, v2

    goto :goto_2

    :cond_2
    move-object v1, v3

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u96a0\u3057\u30d5\u30a1\u30a4\u30eb: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2195
    invoke-virtual {p1}, Ljava/io/File;->isHidden()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    move-object v2, v3

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2196
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u30d7\u30ed\u30d1\u30c6\u30a3"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2197
    const-string v0, "\u9589\u3058\u308b"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2198
    return-void
.end method

.method private showRenameDialog(Ljava/io/File;)V
    .locals 3

    .line 2143
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2144
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2145
    const v1, -0xdededf

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2146
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 2147
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u540d\u524d\u3092\u5909\u66f4"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda76;

    invoke-direct {v2, p0, v0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda76;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/EditText;Ljava/io/File;)V

    .line 2148
    const-string p1, "\u5909\u66f4"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2155
    const-string v0, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2156
    return-void
.end method

.method private showSelectionMore()V
    .locals 10

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_m_start

    return-void

    :cond_m_start
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "\u5171\u6709"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0x66

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "\u5727\u7e2e"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0x67

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "\u8a2d\u5b9a"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0x68

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_m_nosingle

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    move-object v2, v3

    goto :cond_m_hassingle

    :cond_m_nosingle
    const/4 v2, 0x0

    :cond_m_hassingle
    if-eqz v2, :cond_m_build

    const-string v3, "\u304a\u6c17\u306b\u5165\u308a\u306b\u8ffd\u52a0"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xc

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "\u30a2\u30d7\u30ea\u3067\u958b\u304f"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "\u30d7\u30ed\u30d1\u30c6\u30a3"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-eqz v3, :cond_m_noparent

    const-string v3, "\u4fdd\u5b58\u5148\u30d5\u30a9\u30eb\u30c0\u3092\u958b\u304f"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0x69

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_m_noparent
    const-string v3, "zip"

    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_m_nozip

    const-string v3, "ZIP\u3092\u5c55\u958b"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xb

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_m_nozip
    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_m_noaudio

    const-string v3, "\u97f3\u58f0\u306e\u8a73\u7d30"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u306b\u8ffd\u52a0"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xd

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_m_noplrm

    const-string v3, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u304b\u3089\u524a\u9664"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xe

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_m_noplrm
    :cond_m_noaudio
    sget-object v3, Ljp/melodyfiles/app/MainActivity;->TEXT_EXTS:Ljava/util/Set;

    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_m_notext

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_m_notext

    const-string v3, "\u30c6\u30ad\u30b9\u30c8\u3068\u3057\u3066\u958b\u304f"

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xf

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_m_notext
    :cond_m_build
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v4, -0x1

    invoke-static {v4}, Ljp/melodyfiles/app/MainActivity;->matSurfaceCont(I)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Ljp/melodyfiles/app/MainActivity;->matMenuRadius(F)F

    move-result v5

    invoke-static {p0, v4, v5}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-boolean v4, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v4, :mp_bg_done

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/GradientDrawable;

    const v5, -0xe0e0e1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :mp_bg_done
    const/4 v4, 0x6

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Ljp/melodyfiles/app/MorePopupWindow;

    const/4 v5, -0x2

    const/4 v6, -0x2

    const/4 v7, 0x1

    invoke-direct {v4, v3, v5, v6, v7}, Ljp/melodyfiles/app/MorePopupWindow;-><init>(Landroid/view/View;IIZ)V

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v5}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/PopupWindow;->setElevation(F)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    const/4 v5, 0x0

    :loop_m_rows
    if-ge v5, v6, :cond_m_show

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v8, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v8, :mp_row_light

    const v8, -0x111112

    goto :mp_row_set

    :mp_row_light
    const v8, -0xdededf

    :mp_row_set
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v8, 0xe

    invoke-direct {p0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0xb

    invoke-direct {p0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v7, v8, v9, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    new-instance v9, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;

    invoke-direct {v9, p0, v4, v8, v2}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/PopupWindow;Ljava/lang/Integer;Ljava/io/File;)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :loop_m_rows

    :cond_m_show
    iget-object v7, p0, Ljp/melodyfiles/app/MainActivity;->selMoreButton:Landroid/widget/Button;

    if-nez v7, :cond_m_anchor_done

    iget-object v7, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    :cond_m_anchor_done
    if-eqz v7, :cond_m_ret

    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    const/4 v6, 0x0

    if-eqz v5, :cond_m_y_calc

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v6

    :cond_m_y_calc
    if-gtz v6, :cond_m_y_def

    goto :cond_m_y_ok

    :cond_m_y_def
    const/16 v5, 0x40

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    :cond_m_y_ok
    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    add-int/2addr v6, v5

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v8, 0x55

    invoke-virtual {v4, v7, v8, v5, v6}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->animatePopupIn(Landroid/view/View;)V

    :cond_m_ret
    return-void
.end method

.method synthetic lambda$selectionMorePopup$204$jp-melodyfiles-app-MainActivity(ILjava/io/File;)V
    .locals 3

    const/16 v0, 0x64

    if-ne p1, v0, :cond_p_share

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    return-void

    :cond_p_share
    const/16 v0, 0x66

    if-ne p1, v0, :cond_p_zip

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->shareSelection()V

    return-void

    :cond_p_zip
    const/16 v0, 0x67

    if-ne p1, v0, :cond_p_settings

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->zipSelection()V

    return-void

    :cond_p_settings
    const/16 v0, 0x68

    if-ne p1, v0, :cond_p_parent

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSettingsDialog()V

    return-void

    :cond_p_parent
    const/16 v0, 0x69

    if-ne p1, v0, :cond_p_single

    if-eqz p2, :cond_p_done

    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->openParentFolderOf(Ljava/io/File;)V

    return-void

    :cond_p_single
    if-eqz p2, :cond_p_done

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, p2, v1, v2}, Ljp/melodyfiles/app/MainActivity;->lambda$showSelectionMore$76$jp-melodyfiles-app-MainActivity(Ljava/util/List;Ljava/io/File;Landroid/content/DialogInterface;I)V

    :cond_p_done
    return-void
.end method


.method private showViewerImage()V
    .locals 4

    .line 3006
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3007
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->viewerIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 3008
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->viewerName:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Ljp/melodyfiles/app/MainActivity;->viewerIndex:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3009
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x500

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->decodeSampledFile(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3010
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->viewerImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 3011
    return-void
.end method

.method private showZipPrompt(Ljava/io/File;)V
    .locals 3

    .line 1726
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1727
    const-string v1, "ZIP\u30d5\u30a1\u30a4\u30eb"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1728
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\u3092\u5c55\u958b\u3057\u307e\u3059\u304b\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda59;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda59;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V

    .line 1729
    const-string v2, "\u5c55\u958b\u3059\u308b"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda60;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V

    .line 1730
    const-string p1, "\u4ed6\u306e\u30a2\u30d7\u30ea\u3067\u958b\u304f"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1731
    const-string v0, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1732
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 1733
    return-void
.end method

.method private settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 8

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x10

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0xdededf

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0xff7685

    invoke-static {v3}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda217;

    invoke-direct {v2, p0, p3}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda217;-><init>(Ljp/melodyfiles/app/MainActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v2, -0x1f1f20

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private showSettingsDialog()V
    .locals 7

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-boolean v1, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v1, :cond_setdlg_legacy

    const/4 v1, -0x1

    const/high16 v2, 0x41e00000    # 28.0f

    invoke-static {p0, v1, v2}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    goto :cond_setdlg_bgdone

    :cond_setdlg_legacy
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :cond_setdlg_bgdone
    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    if-eqz v1, :cond_set_h_off

    const-string v2, "ON"

    goto :goto_set_h

    :cond_set_h_off
    const-string v2, "OFF"

    :goto_set_h
    const-string v1, "隠しファイル表示"

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->recursive:Z

    if-eqz v1, :cond_set_r_off

    const-string v2, "ON"

    goto :goto_set_r

    :cond_set_r_off
    const-string v2, "OFF"

    :goto_set_r
    const-string v1, "サブフォルダも検索 (音楽)"

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    if-eqz v1, :cond_set_g_list

    const-string v2, "グリッド"

    goto :goto_set_g

    :cond_set_g_list
    const-string v2, "リスト"

    :goto_set_g
    const-string v1, "表示"

    const/4 v3, 0x2

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->sortMode:I

    if-nez v1, :cond_set_s_1

    const-string v2, "名前"

    goto :goto_set_s

    :cond_set_s_1
    const/4 v3, 0x1

    if-ne v1, v3, :cond_set_s_2

    const-string v2, "日付"

    goto :goto_set_s

    :cond_set_s_2
    const-string v2, "サイズ"

    :goto_set_s
    const-string v1, "並び替え"

    const/4 v3, 0x3

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    if-nez v1, :cond_set_gr_1

    const-string v2, "なし"

    goto :goto_set_gr

    :cond_set_gr_1
    const/4 v3, 0x1

    if-ne v1, v3, :cond_set_gr_2

    const-string v2, "アルバム"

    goto :goto_set_gr

    :cond_set_gr_2
    const/4 v3, 0x2

    if-ne v1, v3, :cond_set_gr_3

    const-string v2, "アーティスト"

    goto :goto_set_gr

    :cond_set_gr_3
    const-string v2, "フォルダ"

    :goto_set_gr
    const-string v1, "グループ表示"

    const/4 v3, 0x4

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v1, :cond_set_m_off

    const-string v2, "ON"

    goto :goto_set_m

    :cond_set_m_off
    const-string v2, "OFF"

    :goto_set_m
    const-string v1, "音楽モード"

    const/4 v3, 0x5

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    if-eqz v1, :cond_set_d_off

    const-string v2, "ON"

    goto :goto_set_d

    :cond_set_d_off
    const-string v2, "OFF"

    :goto_set_d
    const-string v1, "サイレントDAPモード"

    const/4 v3, 0x6

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "DAP再生画面を開く"

    const-string v2, "›"

    const/16 v3, 0xb

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "ホームアプリとして設定 (DAPモード)"

    const-string v2, "›"

    const/16 v3, 0xc

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    if-eqz v1, :cond_set_mat_off

    const-string v2, "Material"

    goto :goto_set_mat

    :cond_set_mat_off
    const-string v2, "現行"

    :goto_set_mat
    const-string v1, "デザイン"

    const/16 v3, 0x8

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v1, :cond_set_cm_off

    const-string v2, "ダーク"

    goto :goto_set_cm

    :cond_set_cm_off
    const-string v2, "ライト"

    :goto_set_cm
    const-string v1, "カラーモード"

    const/16 v3, 0xa

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "拡張機能"

    const-string v2, "›"

    const/4 v3, 0x7

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "バージョン"

    sget-object v2, Ljp/melodyfiles/app/MainActivity;->POLISH_VERSION:Ljava/lang/String;

    const/16 v3, 0x9

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->settingsRow(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v1, :cond_setdlg_nodark

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    :cond_setdlg_nodark
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "設定"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "閉じる"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$settingsRow$217$jp-melodyfiles-app-MainActivity(I)V
    .locals 2

    if-nez p1, :cond_sr_not0

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$16$jp-melodyfiles-app-MainActivity(Landroid/widget/CompoundButton;Z)V

    goto :goto_sr_refresh

    :cond_sr_not0
    const/4 v0, 0x1

    if-eq p1, v0, :cond_sr_rec

    const/4 v0, 0x2

    if-eq p1, v0, :cond_sr_grid

    const/4 v0, 0x3

    if-eq p1, v0, :cond_sr_sort

    const/4 v0, 0x4

    if-eq p1, v0, :cond_sr_group

    const/4 v0, 0x5

    if-eq p1, v0, :cond_sr_mode

    const/4 v0, 0x6

    if-eq p1, v0, :cond_sr_silent

    const/4 v0, 0x7

    if-eq p1, v0, :cond_sr_ext

    const/16 v0, 0x8

    if-eq p1, v0, :cond_sr_design

    const/16 v0, 0xa

    if-eq p1, v0, :cond_sr_color

    const/16 v0, 0xb

    if-eq p1, v0, :cond_sr_dap

    const/16 v0, 0xc

    if-eq p1, v0, :cond_sr_homeapp

    return-void

    :cond_sr_ext
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_sr_ext_go

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_sr_ext_go
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showExtensionsDialog()V

    return-void

    :cond_sr_rec
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->recursive:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$17$jp-melodyfiles-app-MainActivity(Landroid/widget/CompoundButton;Z)V

    goto :goto_sr_refresh

    :cond_sr_grid
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$13$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    goto :goto_sr_refresh

    :cond_sr_sort
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_sr_sort_go

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_sr_sort_go
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSortDialog()V

    return-void

    :cond_sr_group
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$18$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    goto :goto_sr_refresh

    :cond_sr_mode
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$11$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    goto :goto_sr_refresh

    :cond_sr_silent
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleSilentDap()V

    goto :goto_sr_refresh

    :cond_sr_design
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleMaterialDesign()V

    goto :goto_sr_refresh

    :cond_sr_color
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleColorMode()V

    goto :goto_sr_refresh

    :cond_sr_dap
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_sr_dap_go

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_sr_dap_go
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openDap()V

    return-void

    :cond_sr_homeapp
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_sr_homeapp_go

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_sr_homeapp_go
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openHomeSettings()V

    return-void

    :goto_sr_refresh
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_sr_reshow

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :cond_sr_reshow
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSettingsDialog()V

    return-void
.end method

.method private extOn(Ljava/lang/String;)Z
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private extSet(Ljava/lang/String;Z)V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    return-void
.end method

.method private pluginDir()Ljava/io/File;
    .locals 3

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "plugins"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    return-object v1
.end method

.method private pluginJarFor([Ljava/lang/String;)Ljava/io/File;
    .locals 8

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->pluginDir()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, p1, v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".jar"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x5

    aget-object v2, p1, v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :pjf_done

    :try_start_pjf
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :pjf_extract

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v7

    :pjf_extract
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v5, 0x1000

    new-array v5, v5, [B

    :pjf_copy_loop
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :pjf_copy_chunk

    goto :pjf_copy_done

    :pjf_copy_chunk
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :pjf_copy_loop

    :pjf_copy_done
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/File;->setReadOnly()Z

    move-result v7

    :try_end_pjf

    :pjf_done
    return-object v1

    :catch_pjf
    return-object v1

    .catch Ljava/lang/Exception; {:try_start_pjf .. :try_end_pjf} :catch_pjf
.end method

.method private loadPluginClass([Ljava/lang/String;)Ljava/lang/Class;
    .locals 9

    const/4 v0, 0x0

    aget-object v1, p1, v0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pluginClasses:Ljava/util/Map;

    if-eqz v0, :lpc_initmap

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :lpc_load

    check-cast v2, Ljava/lang/Class;

    return-object v2

    :lpc_initmap
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pluginClasses:Ljava/util/Map;

    :lpc_load
    const/4 v2, 0x4

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :lpc_fail

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->pluginJarFor([Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :lpc_fail

    :try_start_lpc
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getCodeCacheDir()Ljava/io/File;

    move-result-object v4

    new-instance v6, Ljava/io/File;

    const-string v7, "plugin_opt"

    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->mkdirs()Z

    move-result v4

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    new-instance v7, Ldalvik/system/DexClassLoader;

    const/4 v8, 0x0

    invoke-direct {v7, v5, v6, v8, v4}, Ldalvik/system/DexClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    invoke-virtual {v7, v3}, Ldalvik/system/DexClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    invoke-interface {v0, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v7

    :try_end_lpc

    :lpc_fail
    const/4 v0, 0x0

    return-object v0

    :catch_lpc
    const/4 v0, 0x0

    return-object v0

    .catch Ljava/lang/Throwable; {:try_start_lpc .. :try_end_lpc} :catch_lpc
.end method

.method private pluginString(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    :try_start_pstr
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    invoke-virtual {p1, p2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    return-object v1

    :try_end_pstr

    :catch_pstr
    const/4 v0, 0x0

    return-object v0

    .catch Ljava/lang/Throwable; {:try_start_pstr .. :try_end_pstr} :catch_pstr
.end method

.method private fillPluginMeta([Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x3

    aget-object v1, p1, v0

    const-string v2, "plugin"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :pfm_done

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->loadPluginClass([Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :pfm_done

    const-string v2, "pluginName"

    invoke-direct {p0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->pluginString(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :pfm_desc

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :pfm_desc

    const/4 v3, 0x1

    aput-object v2, p1, v3

    :pfm_desc
    const-string v2, "pluginDesc"

    invoke-direct {p0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->pluginString(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :pfm_done

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :pfm_done

    const/4 v3, 0x2

    aput-object v2, p1, v3

    :pfm_done
    return-void
.end method

.method private callPluginOnEnabled([Ljava/lang/String;)V
    .locals 8

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->loadPluginClass([Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    if-eqz v0, :cpo_fail

    :try_start_cpo
    const-class v1, Landroid/content/Context;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onEnabled"

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cpo_done

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cpo_done

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cpo_done
    :try_end_cpo
    return-void

    :cpo_fail
    const-string v0, "プラグインの読み込みに失敗しました"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :catch_cpo
    const-string v0, "プラグインの読み込みに失敗しました"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .catch Ljava/lang/Throwable; {:try_start_cpo .. :try_end_cpo} :catch_cpo
.end method

.method private fetchPluginJar(Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    :try_start_fpj
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->pluginDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".jar.tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ".jar"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v4, 0x2710

    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x7530

    invoke-virtual {v1, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v5, 0x1000

    new-array v5, v5, [B

    :fpj_loop
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :fpj_chunk

    goto :fpj_copied

    :fpj_chunk
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :fpj_loop

    :fpj_copied
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :fpj_rename

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v1

    :fpj_rename
    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :fpj_cleanup

    invoke-virtual {v3}, Ljava/io/File;->setReadOnly()Z

    move-result v1

    :try_end_fpj
    return-void

    :fpj_cleanup
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v1

    return-void

    :catch_fpj
    return-void

    .catch Ljava/lang/Exception; {:try_start_fpj .. :try_end_fpj} :catch_fpj
.end method

.method private buildExtModules()Ljava/util/List;
    .locals 10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v9, "thumb"

    aput-object v9, v1, v2

    const/4 v2, 0x1

    const-string v9, "サムネイル表示"

    aput-object v9, v1, v2

    const/4 v2, 0x2

    const-string v9, "一覧とプレイヤーのサムネイル・アートワークを表示する"

    aput-object v9, v1, v2

    const/4 v2, 0x3

    const-string v9, "bundled"

    aput-object v9, v1, v2

    const/4 v2, 0x4

    const-string v9, ""

    aput-object v9, v1, v2

    const/4 v2, 0x5

    const-string v9, ""

    aput-object v9, v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "thumb"

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v9, "size"

    aput-object v9, v1, v2

    const/4 v2, 0x1

    const-string v9, "ファイルサイズ表示"

    aput-object v9, v1, v2

    const/4 v2, 0x2

    const-string v9, "一覧の各行にファイルサイズを表示する"

    aput-object v9, v1, v2

    const/4 v2, 0x3

    const-string v9, "bundled"

    aput-object v9, v1, v2

    const/4 v2, 0x4

    const-string v9, ""

    aput-object v9, v1, v2

    const/4 v2, 0x5

    const-string v9, ""

    aput-object v9, v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "size"

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v9, "info"

    aput-object v9, v1, v2

    const/4 v2, 0x1

    const-string v9, "音源情報表示"

    aput-object v9, v1, v2

    const/4 v2, 0x2

    const-string v9, "音源のスペック・再生時間・アーティストを表示する"

    aput-object v9, v1, v2

    const/4 v2, 0x3

    const-string v9, "bundled"

    aput-object v9, v1, v2

    const/4 v2, 0x4

    const-string v9, ""

    aput-object v9, v1, v2

    const/4 v2, 0x5

    const-string v9, ""

    aput-object v9, v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "info"

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v9, "sample"

    aput-object v9, v1, v2

    const/4 v2, 0x1

    const-string v9, "サンプルプラグイン"

    aput-object v9, v1, v2

    const/4 v2, 0x2

    const-string v9, "同梱サンプル（読み込み前の仮表示）"

    aput-object v9, v1, v2

    const/4 v2, 0x3

    const-string v9, "plugin"

    aput-object v9, v1, v2

    const/4 v2, 0x4

    const-string v9, "jp.melodyfiles.plugin.sample.SamplePlugin"

    aput-object v9, v1, v2

    const/4 v2, 0x5

    const-string v9, "plugins/sample.jar"

    aput-object v9, v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->fillPluginMeta([Ljava/lang/String;)V

    const-string v1, "sample"

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :try_start_extmods
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "ext_repo_defs"

    const-string v9, ""

    invoke-interface {v1, v2, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :ext_mods_done

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v4, 0x0

    :ext_mods_loop
    if-ge v4, v5, :ext_mods_done

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v1, "id"

    const-string v9, ""

    invoke-virtual {v6, v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :ext_mods_next

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :ext_mods_next

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v7, v1, v9

    const-string v8, "name"

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v1, v9

    const-string v8, "desc"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    aput-object v8, v1, v9

    const-string v8, "entry"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x4

    aput-object v8, v1, v9

    const-string v8, "plugin"

    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :ext_mods_src_repo

    const/4 v9, 0x4

    aget-object v8, v1, v9

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :ext_mods_src_repo

    const-string v8, "plugin"

    goto :ext_mods_src_fill

    :ext_mods_src_repo
    const-string v8, "repo"

    :ext_mods_src_fill
    const/4 v9, 0x3

    aput-object v8, v1, v9

    const/4 v9, 0x5

    const-string v8, ""

    aput-object v8, v1, v9

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->fillPluginMeta([Ljava/lang/String;)V

    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :ext_mods_next
    add-int/lit8 v4, v4, 0x1

    goto :ext_mods_loop

    :ext_mods_done
    :try_end_extmods
    return-object v0

    :catch_extmods
    return-object v0

    .catch Ljava/lang/Exception; {:try_start_extmods .. :try_end_extmods} :catch_extmods
.end method

.method private extRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 9

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x10

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xdededf

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x8a8a8b

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0xff7685

    invoke-static {v3}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda218;

    invoke-direct {v2, p0, p4}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda218;-><init>(Ljp/melodyfiles/app/MainActivity;I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v2, -0x1f1f20

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    return-void
.end method

.method private showExtensionsDialog()V
    .locals 10

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildExtModules()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->extModules:Ljava/util/List;

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-boolean v2, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v2, :cond_extdlg_legacy

    const/4 v2, -0x1

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {p0, v2, v3}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    goto :cond_extdlg_bgdone

    :cond_extdlg_legacy
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    :cond_extdlg_bgdone

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :ext_dlg_loop
    if-ge v3, v2, :ext_dlg_rows_done

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    const/4 v6, 0x0

    aget-object v5, v4, v6

    const/4 v6, 0x1

    aget-object v7, v4, v6

    const/4 v6, 0x2

    aget-object v8, v4, v6

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->extOn(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :ext_dlg_off

    const-string v6, "ON"

    goto :ext_dlg_val

    :ext_dlg_off
    const-string v6, "OFF"

    :ext_dlg_val
    invoke-direct {p0, v7, v8, v6, v3}, Ljp/melodyfiles/app/MainActivity;->extRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :ext_dlg_loop

    :ext_dlg_rows_done
    const-string v4, "レポジトリを追加"

    const-string v5, "URLからモジュール一覧を取得する"

    const-string v6, "›"

    const/4 v7, -0x1

    invoke-direct {p0, v4, v5, v6, v7}, Ljp/melodyfiles/app/MainActivity;->extRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v2, :ext_dlg_nodark

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    :ext_dlg_nodark
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "拡張機能"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "閉じる"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-virtual {v3, p0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iput-object v3, p0, Ljp/melodyfiles/app/MainActivity;->extDialog:Landroid/app/AlertDialog;

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->extDialog:Landroid/app/AlertDialog;

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->extDialog:Landroid/app/AlertDialog;

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$extRow$218$jp-melodyfiles-app-MainActivity(I)V
    .locals 3

    if-gez p1, :ext_row_chkadd

    const/4 v0, -0x1

    if-ne p1, v0, :ext_row_ret

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showRepoAddDialog()V

    return-void

    :ext_row_ret
    return-void

    :ext_row_chkadd
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->extModules:Ljava/util/List;

    if-eqz v0, :ext_row_ret

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :ext_row_do

    return-void

    :ext_row_do
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v2, v0, v1

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->extOn(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v2, v1}, Ljp/melodyfiles/app/MainActivity;->extSet(Ljava/lang/String;Z)V

    if-eqz v1, :ext_row_plugin_done

    const/4 v1, 0x3

    aget-object v1, v0, v1

    const-string v2, "plugin"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :ext_row_plugin_done

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->callPluginOnEnabled([Ljava/lang/String;)V

    :ext_row_plugin_done
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->extDialog:Landroid/app/AlertDialog;

    if-eqz v1, :ext_row_reshow

    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    :ext_row_reshow
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showExtensionsDialog()V

    return-void
.end method

.method private showRepoAddDialog()V
    .locals 4

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v1, "https://example.com/modules.json"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "レポジトリを追加"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "追加"

    new-instance v3, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda219;

    invoke-direct {v3, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda219;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "キャンセル"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$repoAdd$219$jp-melodyfiles-app-MainActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 4

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :ext_ra_go

    const-string v1, "URLを入力してください"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    return-void

    :ext_ra_go
    const-string v1, "レポジトリを取得中"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda220;

    invoke-direct {v2, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda220;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$extFetch$220$jp-melodyfiles-app-MainActivity(Ljava/lang/String;)V
    .locals 14

    const-string v0, "レポジトリの取得に失敗しました"

    :try_start_fetch
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x2710

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x2710

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0x1000

    new-array v4, v4, [B

    :ext_fetch_read
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :ext_fetch_chunk

    goto :ext_fetch_read_done

    :ext_fetch_chunk
    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :ext_fetch_read

    :ext_fetch_read_done
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    const-string v2, "UTF-8"

    invoke-virtual {v3, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "modules"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "ext_repo_defs"

    const-string v5, ""

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :ext_fetch_defs_empty

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    goto :ext_fetch_defs_ready

    :ext_fetch_defs_empty
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    :ext_fetch_defs_ready
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x0

    :ext_fetch_ids_loop
    if-ge v7, v6, :ext_fetch_ids_done

    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "id"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :ext_fetch_ids_loop

    :ext_fetch_ids_done
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :ext_fetch_merge_loop
    if-ge v7, v6, :ext_fetch_merge_done

    invoke-virtual {v3, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-string v10, "id"

    const-string v11, ""

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :ext_fetch_merge_next

    const-string v11, "name"

    const-string v12, ""

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :ext_fetch_merge_next

    invoke-interface {v5, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :ext_fetch_merge_next

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-interface {v5, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    const-string v11, "plugin"

    const-string v12, ""

    invoke-virtual {v9, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :ext_fetch_merge_next

    const-string v12, "entry"

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :ext_fetch_merge_next

    invoke-direct {p0, v10, v11}, Ljp/melodyfiles/app/MainActivity;->fetchPluginJar(Ljava/lang/String;Ljava/lang/String;)V

    :ext_fetch_merge_next
    add-int/lit8 v7, v7, 0x1

    goto :ext_fetch_merge_loop

    :ext_fetch_merge_done
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "ext_repo_defs"

    invoke-virtual {v4}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "ext_repos"

    const-string v4, ""

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :ext_fetch_msg

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :ext_fetch_repos_join

    move-object v2, p1

    goto :ext_fetch_repos_save

    :ext_fetch_repos_join
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :ext_fetch_repos_save
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "ext_repos"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :ext_fetch_msg
    if-lez v8, :ext_fetch_nomsg

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "モジュールを追加しました: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "件"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :ext_fetch_post

    :ext_fetch_nomsg
    const-string v0, "新しいモジュールはありませんでした"

    :ext_fetch_post
    :try_end_fetch
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda221;

    invoke-direct {v1, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda221;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_fetch
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda221;

    invoke-direct {v1, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda221;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .catch Ljava/lang/Exception; {:try_start_fetch .. :try_end_fetch} :catch_fetch
.end method

.method synthetic lambda$extFetchDone$221$jp-melodyfiles-app-MainActivity(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->extDialog:Landroid/app/AlertDialog;

    if-eqz v0, :ext_done_ret

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :ext_done_ret

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showExtensionsDialog()V

    :ext_done_ret
    return-void
.end method

.method private showSortDialog()V
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u540d\u524d"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "\u65e5\u4ed8"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "\u30b5\u30a4\u30ba"

    aput-object v2, v0, v1

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u4e26\u3073\u66ff\u3048"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity;->sortMode:I

    new-instance v3, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda205;

    invoke-direct {v3, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda205;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v1, v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->applyDarkListMenu(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private sortItems(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 1638
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->sortMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    new-instance v0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda38;

    invoke-direct {v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda38;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v0

    goto :goto_0

    .line 1639
    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    new-instance v0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda39;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparingLong(Ljava/util/function/ToLongFunction;)Ljava/util/Comparator;

    move-result-object v0

    goto :goto_0

    .line 1640
    :cond_1
    new-instance v0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda40;

    invoke-direct {v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda40;-><init>()V

    .line 1641
    :goto_0
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda41;-><init>(Ljava/util/Comparator;)V

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1645
    return-void
.end method

.method private stepViewer(I)V
    .locals 1

    .line 3013
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 3014
    :cond_0
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerIndex:I

    add-int/2addr v0, p1

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/2addr v0, p1

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->viewerFiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    rem-int/2addr v0, p1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->viewerIndex:I

    .line 3015
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showViewerImage()V

    .line 3016
    return-void
.end method

.method private stopPlayback()V
    .locals 5

    .line 2321
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->releasePlayer()V

    .line 2322
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    .line 2323
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2324
    const/4 v1, -0x1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    .line 2325
    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentLyrics:Ljp/melodyfiles/app/Lyrics;

    const/4 v1, -0x2

    iput v1, p0, Ljp/melodyfiles/app/MainActivity;->lastLyricIndex:I

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->lyricsForFile:Ljava/io/File;

    .line 2326
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->lyricLabel:Landroid/widget/TextView;

    const-string v2, ""

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2327
    :cond_0
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->dapLyric:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2328
    :cond_1
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->setPlayUi(Z)V

    .line 2329
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->nowPlaying:Landroid/widget/TextView;

    const-string v4, "\u518d\u751f\u4e2d\u306e\u66f2\u306f\u3042\u308a\u307e\u305b\u3093"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2330
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->nowSpec:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2331
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->timeLabel:Landroid/widget/TextView;

    const-string v4, "0:00 / 0:00"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2332
    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArtFile:Ljava/io/File;

    .line 2333
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->playerArt:Landroid/widget/ImageView;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2334
    :cond_2
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArtGlyph:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2335
    :cond_3
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->signalPathLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2336
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapSignal:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2337
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2338
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 2339
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapTime:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2340
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateDapInfo()V

    .line 2341
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePlayerVisibility()V

    .line 2342
    return-void
.end method

.method private styleChromeButton(Landroid/widget/Button;Z)V
    .locals 3

    .line 352
    const/high16 v0, 0x41200000    # 10.0f

    if-eqz p2, :cond_0

    .line 353
    const p2, -0xe4e4e5

    invoke-static {p0, p2, v0}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 354
    const/16 p2, -0x4d00

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_0

    .line 356
    :cond_0
    const p2, -0x1f1f20

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    invoke-static {p0, v2, p2, v0, v1}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 357
    const p2, -0xbdbdbe

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setTextColor(I)V

    .line 359
    :goto_0
    return-void
.end method

.method private thumbFor(Ljava/io/File;)Landroid/graphics/Bitmap;
    .locals 3

    const-string v0, "thumb"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->extOn(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :ext_gate_thumb_on

    const/4 v0, 0x0

    return-object v0

    :ext_gate_thumb_on
    .line 2941
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 2942
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->thumbCache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 2943
    if-eqz v0, :cond_0

    return-object v0

    .line 2944
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->thumbLoading:Ljava/util/Set;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->thumbLoading:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    monitor-exit v0

    return-object v2

    :cond_1
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->thumbLoading:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2945
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda68;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2953
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2954
    return-object v2

    .line 2944
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private toggleFtp()V
    .locals 5

    .line 2775
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->ftpServer:Ljp/melodyfiles/app/FtpServer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/FtpServer;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2776
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->ftpServer:Ljp/melodyfiles/app/FtpServer;

    invoke-virtual {v0}, Ljp/melodyfiles/app/FtpServer;->stop()V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->ftpServer:Ljp/melodyfiles/app/FtpServer;

    .line 2777
    const-string v0, ""

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0}, Ljp/melodyfiles/app/MainActivity;->updateFtpUi(ZLjava/lang/String;)V

    .line 2778
    const-string v0, "FTP\u30b5\u30fc\u30d0\u30fc\u3092\u505c\u6b62\u3057\u307e\u3057\u305f"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2779
    return-void

    .line 2782
    :cond_0
    const/4 v0, 0x1

    :try_start_0
    new-instance v2, Ljp/melodyfiles/app/FtpServer;

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    const/16 v4, 0x849

    invoke-direct {v2, v3, v4}, Ljp/melodyfiles/app/FtpServer;-><init>(Ljava/io/File;I)V

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->ftpServer:Ljp/melodyfiles/app/FtpServer;

    .line 2783
    invoke-virtual {v2}, Ljp/melodyfiles/app/FtpServer;->start()V

    .line 2784
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ftp://"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->deviceIp()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":2121 (\u533f\u540d\u30ed\u30b0\u30a4\u30f3\u53ef\u3002\u3053\u306e\u30a2\u30d7\u30ea\u3092\u9589\u3058\u308b\u3068\u505c\u6b62\u3057\u307e\u3059)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Ljp/melodyfiles/app/MainActivity;->updateFtpUi(ZLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2788
    goto :goto_0

    .line 2785
    :catch_0
    move-exception v2

    .line 2786
    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->ftpServer:Ljp/melodyfiles/app/FtpServer;

    .line 2787
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FTP\u30b5\u30fc\u30d0\u30fc\u3092\u958b\u59cb\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2789
    :goto_0
    return-void
.end method

.method private togglePlay()V
    .locals 2

    .line 2358
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 2359
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    if-ltz v0, :cond_0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->playAt(I)V

    goto :goto_0

    .line 2360
    :cond_0
    const-string v0, "\u307e\u305a\u66f2\u3092\u9078\u629e\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2361
    :goto_0
    return-void

    .line 2363
    :cond_1
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->setPlayUi(Z)V

    goto :goto_1

    .line 2364
    :cond_2
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->setPlayUi(Z)V

    .line 2365
    :goto_1
    return-void
.end method

.method private toggleSelection(Ljava/io/File;)V
    .locals 5

    .line 1893
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1894
    :cond_0
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    if-eqz v0, :cond_ts_rng_done

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    if-gez v0, :cond_ts_rng_done

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_ts_rng_check

    goto :cond_ts_rng_clear

    :cond_ts_rng_check
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ts_rng_done

    :cond_ts_rng_clear
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateRangeBtn()V

    :cond_ts_rng_done
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    return-void

    .line 1895
    :cond_1
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    .line 1896
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebindVisibleRows()V

    .line 1897
    return-void
.end method

.method private selectAllDisplayed()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_sa_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_sa_add

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    return-void

    :cond_sa_add
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateRangeBtn()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebindVisibleRows()V

    return-void

    :cond_sa_done
    return-void
.end method

.method private updateSelAllIcon()V
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abSelAllBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_uai_done

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_uai_notall

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_uai_notall

    const-string v1, "ic_sel_none"

    goto :goto_uai_name

    :cond_uai_notall
    const-string v1, "ic_sel_all"

    :goto_uai_name
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {v2, v1, v4, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-eqz v4, :cond_uai_done

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v5, v5}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    sget-boolean v5, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v5, :cond_uai_done

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v5, -0x1

    invoke-virtual {v1, v5}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_uai_done
    return-void
.end method

.method private updateRangeBtn()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abSelRangeBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_urb_done

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    if-eqz v1, :cond_urb_off

    const v1, 0x55ffffff

    goto :goto_urb_set

    :cond_urb_off
    const/4 v1, 0x0

    :goto_urb_set
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_urb_done
    return-void
.end method

.method private toggleRangeMode()V
    .locals 7

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    if-eqz v0, :cond_trm_on

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateRangeBtn()V

    return-void

    :cond_trm_on
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :loop_trm_scan
    if-ge v3, v2, :cond_trm_scanned

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    iget-object v6, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v6, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_trm_next

    iput v3, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    goto :cond_trm_scanned

    :cond_trm_next
    add-int/lit8 v3, v3, 0x1

    goto :loop_trm_scan

    :cond_trm_scanned
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateRangeBtn()V

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    if-gez v0, :cond_trm_toast_end

    const-string v0, "範囲選択：起点をタップしてください"

    goto :goto_trm_toast

    :cond_trm_toast_end
    const-string v0, "範囲選択：終点をタップしてください"

    :goto_trm_toast
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private onRangeItemClick(Ljava/io/File;)V
    .locals 7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_rng_idx_ok

    return-void

    :cond_rng_idx_ok
    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    if-gez v1, :cond_rng_have_anchor

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebindVisibleRows()V

    return-void

    :cond_rng_have_anchor
    if-gt v1, v0, :cond_rng_swap

    move v2, v1

    move v3, v0

    goto :goto_rng_loop_init

    :cond_rng_swap
    move v2, v0

    move v3, v1

    :goto_rng_loop_init
    move v4, v2

    :loop_rng_add
    if-gt v4, v3, :cond_rng_done

    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v6, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :loop_rng_add

    :cond_rng_done
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeMode:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->rangeAnchor:I

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateRangeBtn()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->rebindVisibleRows()V

    return-void
.end method

.method private toggleShuffle()V
    .locals 1

    .line 403
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    .line 404
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateToggleLabels()V

    .line 405
    return-void
.end method

.method private toggleSilentDap()V
    .locals 12

    .line 2569
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 2570
    if-nez v0, :cond_0

    return-void

    .line 2571
    :cond_0
    const/4 v1, 0x2

    const/4 v2, 0x4

    const/4 v3, 0x5

    filled-new-array {v3, v1, v2}, [I

    move-result-object v1

    .line 2572
    const-string v2, "vol_ring"

    const-string v3, "vol_alarm"

    const-string v4, "vol_notification"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 2573
    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    const-string v4, "silent_dap"

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x3

    if-nez v3, :cond_6

    .line 2574
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 2575
    nop

    .line 2576
    move v8, v5

    move v11, v5

    :goto_0
    if-ge v8, v7, :cond_1

    .line 2577
    :try_start_0
    aget-object v9, v2, v8

    aget v10, v1, v8

    invoke-virtual {v0, v10}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v10

    invoke-interface {v3, v9, v10}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v9

    move v11, v6

    .line 2576
    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 2579
    :cond_1
    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 2580
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v9

    if-nez v9, :cond_2

    move v11, v6

    .line 2581
    :cond_2
    move v2, v5

    move v3, v2

    :goto_2
    if-ge v2, v7, :cond_3

    aget v4, v1, v2

    .line 2582
    :try_start_1
    invoke-virtual {v0, v4, v5, v5}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v3

    move v3, v6

    .line 2581
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2584
    :cond_3
    or-int v3, v3, v11

    iput-boolean v6, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    .line 2585
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSilentButton()V

    .line 2586
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 2587
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/app/NotificationManager;->isNotificationPolicyAccessGranted()Z

    move-result v0

    if-nez v0, :cond_4

    .line 2588
    const-string v0, "\u30b5\u30a4\u30ec\u30f3\u30c8DAP\u30e2\u30fc\u30c9 ON\u3002\u7aef\u672b\u306b\u3088\u3063\u3066\u306f\u901a\u77e5\u97f3\u91cf\u306e\u5909\u66f4\u306b\u300c\u304a\u3084\u3059\u307f\u30e2\u30fc\u30c9\u306e\u30a2\u30af\u30bb\u30b9\u8a31\u53ef\u300d\u304c\u5fc5\u8981\u3067\u3059\uff08\u8a2d\u5b9a\u2192\u30a2\u30d7\u30ea\u2192\u7279\u5225\u306a\u30a2\u30af\u30bb\u30b9\uff09"

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_4

    .line 2589
    :cond_4
    if-eqz v3, :cond_5

    .line 2590
    const-string v0, "\u30b5\u30a4\u30ec\u30f3\u30c8DAP\u30e2\u30fc\u30c9 ON\uff08\u4e00\u90e8\u306e\u97f3\u91cf\u306f\u5909\u66f4\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\uff09"

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_4

    .line 2592
    :cond_5
    const-string v0, "\u30b5\u30a4\u30ec\u30f3\u30c8DAP\u30e2\u30fc\u30c9 ON: \u901a\u77e5\u30fb\u7740\u4fe1\u30fb\u30a2\u30e9\u30fc\u30e0\u97f3\u3092\u30df\u30e5\u30fc\u30c8\u3057\u307e\u3057\u305f"

    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2594
    :goto_4
    goto :goto_8

    .line 2595
    :cond_6
    nop

    .line 2596
    move v3, v5

    move v8, v3

    :goto_5
    if-ge v3, v7, :cond_8

    .line 2597
    iget-object v9, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    aget-object v10, v2, v3

    const/4 v11, -0x1

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 2598
    if-ltz v9, :cond_7

    .line 2599
    :try_start_2
    aget v10, v1, v3

    invoke-virtual {v0, v10, v9, v5}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_6

    :catch_2
    move-exception v8

    move v8, v6

    .line 2596
    :cond_7
    move v8, v6

    :goto_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 2602
    :cond_8
    iput-boolean v5, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    .line 2603
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2604
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSilentButton()V

    .line 2605
    if-eqz v8, :cond_9

    .line 2606
    const-string v0, "\u30b5\u30a4\u30ec\u30f3\u30c8DAP\u30e2\u30fc\u30c9 OFF\uff08\u4e00\u90e8\u306e\u97f3\u91cf\u3092\u5fa9\u5143\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\uff09"

    goto :goto_7

    .line 2607
    :cond_9
    const-string v0, "\u30b5\u30a4\u30ec\u30f3\u30c8DAP\u30e2\u30fc\u30c9 OFF: \u97f3\u91cf\u3092\u5143\u306b\u623b\u3057\u307e\u3057\u305f"

    :goto_7
    nop

    .line 2605
    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 2607
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2609
    :goto_8
    return-void
.end method

.method private transportBtn(Ljava/lang/String;IZF)Landroid/widget/Button;
    .locals 2

    .line 334
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 335
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 336
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 337
    invoke-virtual {v0, p4}, Landroid/widget/Button;->setTextSize(F)V

    .line 338
    invoke-virtual {v0, p1, p1, p1, p1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 339
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 340
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 341
    const/16 p1, -0x4d00

    if-eqz p3, :cond_0

    .line 342
    invoke-static {p0, p1}, Ljp/melodyfiles/app/Ui;->circle(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 343
    const/high16 p1, -0x1000000

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    goto :goto_0

    .line 345
    :cond_0
    int-to-float p2, p2

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    const/high16 p3, 0x3f800000    # 1.0f

    const p4, -0xe4e4e5

    const v1, -0xd9d9da

    invoke-static {p0, p4, v1, p2, p3}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 348
    :goto_0
    return-object v0
.end method

.method private uniqueDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 6

    .line 1806
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1807
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 1808
    :cond_0
    nop

    .line 1809
    const/16 v0, 0x2e

    invoke-virtual {p2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 1810
    if-lez v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    move-object v1, p2

    .line 1811
    :goto_0
    const/4 v2, 0x1

    :goto_1
    const/16 v3, 0x3e8

    if-ge v2, v3, :cond_3

    .line 1812
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1813
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2

    return-object v3

    .line 1811
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1815
    :cond_3
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "_"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private updateDapInfo()V
    .locals 6

    .line 2440
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, ""

    if-nez v0, :cond_0

    .line 2441
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapTitle:Landroid/widget/TextView;

    const-string v4, "\u518d\u751f\u4e2d\u306e\u66f2\u306f\u3042\u308a\u307e\u305b\u3093"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2442
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapArtist:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2443
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapSpec:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2444
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapArt:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2445
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPlaceholder:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2446
    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->dapArtFile:Ljava/io/File;

    .line 2447
    return-void

    .line 2449
    :cond_0
    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->dapTitle:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljp/melodyfiles/app/AudioInfo;->displayTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2450
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapArtist:Landroid/widget/TextView;

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v4, v4, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 2451
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v5, v5, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v5, v5, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "  \u2014  "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v5, v5, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2450
    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2452
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {v0}, Ljp/melodyfiles/app/AudioInfo;->specLine()Ljava/lang/String;

    move-result-object v0

    .line 2453
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {v3}, Ljp/melodyfiles/app/AudioInfo;->isHiRes()Z

    move-result v3

    if-eqz v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u2605Hi-Res"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2454
    :cond_3
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSpec:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2455
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePlayerArt()V

    .line 2456
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->dapArtFile:Ljava/io/File;

    invoke-virtual {v0, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 2457
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapArtFile:Ljava/io/File;

    .line 2458
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v3, v3, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Ljp/melodyfiles/app/MainActivity;->artworkFor(Ljava/io/File;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2459
    if-eqz v0, :cond_4

    .line 2460
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->dapArt:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2461
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPlaceholder:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_2

    .line 2463
    :cond_4
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapArt:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2464
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPlaceholder:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2467
    :cond_5
    :goto_2
    return-void
.end method

.method private updateFtpUi(ZLjava/lang/String;)V
    .locals 1

    .line 491
    if-eqz p1, :cond_0

    const-string p1, "ON \u30fb \u30dd\u30fc\u30c8 2121"

    goto :goto_0

    :cond_0
    const-string p1, "OFF"

    :goto_0
    const-string v0, "PC\u304b\u3089\u30a2\u30af\u30bb\u30b9"

    invoke-direct {p0, v0, p1}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->ftpStatusLabel:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    :cond_1
    return-void
.end method

.method private updateGridVisibility()V
    .locals 6

    .line 1661
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :cond_7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-nez v0, :cond_0

    goto :goto_4

    .line 1662
    :cond_0
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 1663
    :goto_0
    goto :cond_4

    .line 1664
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 1665
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_3

    sget-object v5, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-static {v4}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_2

    .line 1666
    :cond_2
    goto :goto_1

    .line 1665
    :cond_3
    :goto_2
    move v0, v2

    .line 1668
    :cond_4
    const/16 v3, 0x8

    if-eqz v0, :cond_5

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    if-ne v0, v1, :cond_5

    .line 1669
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-virtual {v0, v2}, Landroid/widget/GridView;->setVisibility(I)V

    .line 1670
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setVisibility(I)V

    goto :goto_3

    .line 1672
    :cond_5
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    invoke-virtual {v0, v3}, Landroid/widget/GridView;->setVisibility(I)V

    .line 1673
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 1675
    :cond_6
    :goto_3
    return-void

    .line 1661
    :cond_7
    :goto_4
    return-void
.end method

.method private updateModeUi()V
    .locals 3

    .line 1256
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeButton:Landroid/widget/Button;

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v1, :cond_0

    const-string v1, "\u30d5\u30a1\u30a4\u30eb\u30e2\u30fc\u30c9\u3078"

    goto :goto_0

    :cond_0
    const-string v1, "\u97f3\u697d\u30e2\u30fc\u30c9\u3078"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1257
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v1, :cond_1

    .line 1258
    const-string v1, "\ud83c\udfb5 \u97f3\u697d\u30e2\u30fc\u30c9\uff1a\u97f3\u58f0\u30d5\u30a1\u30a4\u30eb\u306e\u307f\u8868\u793a\u3057\u307e\u3059"

    goto :goto_1

    .line 1259
    :cond_1
    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83d\uddc2 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->categoryTitle:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "\ud83d\udcc1 \u30d5\u30a1\u30a4\u30eb\u30e2\u30fc\u30c9"

    .line 1257
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1260
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyBrowseTheme()V

    .line 1261
    return-void
.end method

.method private updatePasteBar()V
    .locals 5

    .line 1797
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 1798
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 1799
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u4ef6"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1800
    :goto_0
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->pasteLabel:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v4, p0, Ljp/melodyfiles/app/MainActivity;->clipboardCut:Z

    if-eqz v4, :cond_2

    const-string v4, "\u2702 \u5207\u308a\u53d6\u308a\u4e2d: "

    goto :goto_1

    :cond_2
    const-string v4, "\ud83d\udccb \u30b3\u30d4\u30fc\u4e2d: "

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1801
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1802
    return-void
.end method

.method private updatePermBar()V
    .locals 3

    .line 1264
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 1265
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    goto :goto_0

    .line 1266
    :cond_0
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 1267
    :goto_0
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->permBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/16 v2, 0x8

    :cond_2
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1268
    return-void
.end method

.method private updatePlayerArt()V
    .locals 2

    .line 433
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArt:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-nez v0, :cond_0

    goto :goto_1

    .line 434
    :cond_0
    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playerArtFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 435
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArtFile:Ljava/io/File;

    .line 436
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v1, v1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->artworkFor(Ljava/io/File;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 437
    if-eqz v0, :cond_1

    .line 438
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playerArt:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 439
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArtGlyph:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 441
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArt:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 442
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArtGlyph:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 445
    :cond_2
    :goto_0
    return-void

    .line 433
    :cond_3
    :goto_1
    return-void
.end method

.method private updatePlayerVisibility()V
    .locals 3

    .line 2346
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v2

    .line 2347
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-nez v1, :cond_1

    if-eqz v2, :cond_1

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    if-nez v1, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->animateMiniPlayerIn()V

    .line 2349
    :cond_1
    return-void
.end method

.method private updateSelectionBar()V
    .locals 3

    .line 1916
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionCountLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    if-eqz v2, :cond_sel_title_skip

    invoke-virtual {p0, v1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    :cond_sel_title_skip
    .line 1917
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selShareButton:Landroid/widget/Button;

    if-eqz v0, :cond_3

    .line 1918
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 1919
    :goto_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selShareButton:Landroid/widget/Button;

    if-eqz v1, :cond_2

    const/16 v1, -0x4d00

    goto :goto_1

    :cond_2
    const v1, -0x555556

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 1921
    :cond_3
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelAllIcon()V

    return-void
.end method

.method private updateSignalPath()V
    .locals 2

    .line 2410
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildSignalPath()Ljava/lang/String;

    move-result-object v0

    .line 2411
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->signalPathLabel:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2412
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->dapSignal:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2413
    return-void
.end method

.method private updateSilentButton()V
    .locals 3

    .line 2558
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->silentChip:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 2559
    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    if-eqz v1, :cond_0

    const-string v1, "ON"

    goto :goto_0

    :cond_0
    const-string v1, "OFF"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2560
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->silentChip:Landroid/widget/TextView;

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    if-eqz v1, :cond_1

    const v1, -0xc1d8dd

    goto :goto_1

    :cond_1
    const v1, -0x8a8a8b

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2561
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->silentChip:Landroid/widget/TextView;

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    if-eqz v1, :cond_2

    const/16 v1, -0x4d00

    goto :goto_2

    :cond_2
    const v1, -0xf0f0e

    :goto_2
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v1, v2}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2563
    :cond_3
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->silentDesc:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    .line 2564
    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    if-eqz v1, :cond_4

    const-string v1, "\u901a\u77e5\u30fb\u7740\u4fe1\u30fb\u30a2\u30e9\u30fc\u30e0\u3092\u30df\u30e5\u30fc\u30c8\u4e2d"

    goto :goto_3

    :cond_4
    const-string v1, "\u901a\u77e5\u97f3\u3084\u7740\u4fe1\u97f3\u3092\u6d88\u3057\u3066\u518d\u751f\u306b\u96c6\u4e2d\u3067\u304d\u307e\u3059"

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2566
    :cond_5
    return-void
.end method

.method private updateStorageBar()V
    .locals 10

    .line 1332
    const-string v0, "\u4f7f\u7528 "

    :try_start_0
    new-instance v1, Landroid/os/StatFs;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 1333
    invoke-virtual {v1}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v2

    .line 1334
    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v4

    .line 1335
    sub-long v6, v2, v4

    .line 1336
    const-wide/16 v8, 0x0

    cmp-long v1, v2, v8

    if-lez v1, :cond_0

    const-wide/16 v8, 0x64

    mul-long/2addr v8, v6

    div-long/2addr v8, v2

    long-to-int v1, v8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 1337
    :goto_0
    iget-object v8, p0, Ljp/melodyfiles/app/MainActivity;->storageText:Landroid/widget/TextView;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v6, v7}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " / \u5408\u8a08 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 1338
    invoke-static {v2, v3}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u30fb \u7a7a\u304d "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1339
    invoke-static {v4, v5}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1337
    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1340
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->storageBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1341
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->storagePct:Landroid/widget/TextView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "%"

    if-eqz v2, :cond_1

    :try_start_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1342
    :cond_1
    const-string v2, "\u5185\u90e8\u30b9\u30c8\u30ec\u30fc\u30b8"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 1343
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 1344
    return-void
.end method

.method private updateToggleLabels()V
    .locals 11

    .line 413
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->shuffleButton:Landroid/widget/Button;

    const-string v1, "ON"

    const-string v2, "OFF"

    const-string v3, "\ud83d\udd00 "

    const/16 v4, -0x4d00

    const v5, -0x555556

    if-eqz v0, :cond_2

    .line 414
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-boolean v7, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    if-eqz v7, :cond_0

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object v7, v2

    :goto_0
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 415
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->shuffleButton:Landroid/widget/Button;

    iget-boolean v6, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    if-eqz v6, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    invoke-virtual {v0, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 417
    :cond_2
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->repeatButton:Landroid/widget/Button;

    const-string v6, "\ud83d\udd01 \u5168\u3066"

    const-string v7, "\ud83d\udd02 1\u66f2"

    const-string v8, "\ud83d\udd01 OFF"

    const/4 v9, 0x1

    if-eqz v0, :cond_6

    .line 418
    iget v10, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    if-nez v10, :cond_3

    move-object v10, v8

    goto :goto_2

    :cond_3
    if-ne v10, v9, :cond_4

    move-object v10, v6

    goto :goto_2

    :cond_4
    move-object v10, v7

    :goto_2
    invoke-virtual {v0, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 419
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->repeatButton:Landroid/widget/Button;

    iget v10, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    if-nez v10, :cond_5

    move v10, v5

    goto :goto_3

    :cond_5
    move v10, v4

    :goto_3
    invoke-virtual {v0, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 421
    :cond_6
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapShuffleButton:Landroid/widget/Button;

    if-eqz v0, :cond_9

    .line 422
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v10, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    if-eqz v10, :cond_7

    goto :goto_4

    :cond_7
    move-object v1, v2

    :goto_4
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 423
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapShuffleButton:Landroid/widget/Button;

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    if-eqz v1, :cond_8

    move v1, v4

    goto :goto_5

    :cond_8
    move v1, v5

    :goto_5
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 425
    :cond_9
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapRepeatButton:Landroid/widget/Button;

    if-eqz v0, :cond_d

    .line 426
    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    if-nez v1, :cond_a

    move-object v6, v8

    goto :goto_6

    :cond_a
    if-ne v1, v9, :cond_b

    goto :goto_6

    :cond_b
    move-object v6, v7

    :goto_6
    invoke-virtual {v0, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 427
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapRepeatButton:Landroid/widget/Button;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    if-nez v1, :cond_c

    move v4, v5

    :cond_c
    invoke-virtual {v0, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 429
    :cond_d
    return-void
.end method

.method private usbRoot()Ljava/io/File;
    .locals 1

    invoke-static {p0}, Ljp/melodyfiles/app/UsbRoots;->usbRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private zipSelection()V
    .locals 4

    .line 1965
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1966
    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->selectionSnapshot()Ljava/util/List;

    move-result-object v0

    .line 1967
    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez v1, :cond_1

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    .line 1968
    :goto_0
    const-string v2, "archive.zip"

    invoke-direct {p0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->uniqueDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 1969
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    .line 1970
    const-string v2, "\u5727\u7e2e\u4e2d..."

    const/4 v3, 0x0

    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 1971
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda54;

    invoke-direct {v3, p0, v1, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda54;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Ljava/util/List;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1983
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 1984
    return-void
.end method


# virtual methods
.method synthetic lambda$animateDapOut$225$jp-melodyfiles-app-MainActivity()V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->finishDapClose()V

    return-void
.end method

.method synthetic lambda$dapCloseGuard$226$jp-melodyfiles-app-MainActivity(I)V
    .locals 0

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->finishDapCloseGen(I)V

    return-void
.end method

.method synthetic lambda$artworkFor$90$jp-melodyfiles-app-MainActivity()V
    .locals 2

    .line 2485
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    .line 2486
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->playerArtFile:Ljava/io/File;

    .line 2487
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePlayerArt()V

    .line 2488
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-eqz v1, :cond_0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    .line 2489
    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapArtFile:Ljava/io/File;

    .line 2490
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateDapInfo()V

    .line 2492
    :cond_0
    return-void
.end method

.method synthetic lambda$artworkFor$91$jp-melodyfiles-app-MainActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 2

    .line 2479
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->fetchArtwork(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 2480
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artLoading:Ljava/util/Set;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->artLoading:Ljava/util/Set;

    invoke-interface {v1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2481
    if-eqz p1, :cond_1

    .line 2482
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2483
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->artCache:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2484
    new-instance p1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda0;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2494
    :cond_1
    return-void

    .line 2480
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method synthetic lambda$buildBrowsePanel$10$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 771
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->goUp()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$200$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 819
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->checkRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->checkRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_1

    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildBrowsePanel$11$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 802
    iget-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateModeUi()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$12$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 805
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSortDialog()V

    return-void
.end method

.method synthetic lambda$showSortDialog$205$jp-melodyfiles-app-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 4

    iput p2, p0, Ljp/melodyfiles/app/MainActivity;->sortMode:I

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->sortButton:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e26\u3073\u66ff\u3048: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity;->sortMode:I

    if-nez v2, :cond_sort_0

    const-string v2, "\u540d\u524d"

    goto :goto_sort_0

    :cond_sort_0
    const/4 v3, 0x1

    if-ne v2, v3, :cond_sort_1

    const-string v2, "\u65e5\u4ed8"

    goto :goto_sort_0

    :cond_sort_1
    const-string v2, "\u30b5\u30a4\u30ba"

    :goto_sort_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$13$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 811
    iget-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    .line 812
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "grid_mode"

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 813
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->gridToggleButton:Landroid/widget/Button;

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    if-eqz v0, :cond_0

    const-string v0, "\u8868\u793a: \u30b0\u30ea\u30c3\u30c9"

    goto :goto_0

    :cond_0
    const-string v0, "\u8868\u793a: \u30ea\u30b9\u30c8"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 814
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyFilter()V

    .line 815
    return-void
.end method

.method synthetic lambda$buildBrowsePanel$14$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 817
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showNewFolderDialog()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$15$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 819
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->addBookmark(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$16$jp-melodyfiles-app-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 844
    iput-boolean p2, p0, Ljp/melodyfiles/app/MainActivity;->showHidden:Z

    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez p1, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyFilter()V

    :goto_0
    return-void
.end method

.method synthetic lambda$buildBrowsePanel$17$jp-melodyfiles-app-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 848
    iput-boolean p2, p0, Ljp/melodyfiles/app/MainActivity;->recursive:Z

    iget-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz p1, :cond_0

    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez p1, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildBrowsePanel$18$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 2

    .line 851
    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    add-int/lit8 p1, p1, 0x1

    rem-int/lit8 p1, p1, 0x4

    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    .line 852
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "group_mode"

    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 853
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->groupButton:Landroid/widget/Button;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->groupLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 854
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    .line 855
    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->notifyDataSetChanged()V

    .line 856
    :cond_1
    return-void
.end method

.method synthetic lambda$buildBrowsePanel$19$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 872
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->doPaste()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$20$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 874
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePasteBar()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$21$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 888
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$22$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 894
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->copySelection(Z)V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$23$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 896
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->copySelection(Z)V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$24$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 898
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->zipSelection()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$25$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 900
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->shareSelection()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$26$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 902
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->deleteSelection()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$27$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 904
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSelectionMore()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$203$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->renameSelection()V

    return-void
.end method

.method private renameSelection()V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_rename_multi

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->showRenameDialog(Ljava/io/File;)V

    return-void

    :cond_rename_multi
    const-string v0, "\u540d\u524d\u306e\u5909\u66f4\u306f1\u4ef6\u9078\u629e\u6642\u306e\u307f\u4f7f\u3048\u307e\u3059"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$28$jp-melodyfiles-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 927
    invoke-direct {p0, p3}, Ljp/melodyfiles/app/MainActivity;->onItemClick(I)V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$29$jp-melodyfiles-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0

    .line 930
    if-ltz p3, :cond_2

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto :goto_1

    .line 931
    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 932
    iget-boolean p2, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->toggleSelection(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->enterSelectionMode(Ljava/io/File;)V

    .line 933
    :goto_0
    const/4 p1, 0x1

    return p1

    .line 930
    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$buildBrowsePanel$30$jp-melodyfiles-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 949
    invoke-direct {p0, p3}, Ljp/melodyfiles/app/MainActivity;->onItemClick(I)V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$31$jp-melodyfiles-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0

    .line 954
    if-ltz p3, :cond_2

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lt p3, p1, :cond_0

    goto :goto_1

    .line 955
    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    .line 956
    iget-boolean p2, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    if-eqz p2, :cond_1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->toggleSelection(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->enterSelectionMode(Ljava/io/File;)V

    .line 957
    :goto_0
    const/4 p1, 0x1

    return p1

    .line 954
    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method synthetic lambda$buildBrowsePanel$32$jp-melodyfiles-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .line 970
    invoke-direct {p0, p3}, Ljp/melodyfiles/app/MainActivity;->openAppSettings(I)V

    return-void
.end method

.method synthetic lambda$buildBrowsePanel$9$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 762
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void
.end method

.method synthetic lambda$buildDapPanel$44$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1126
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->dismissPlayback()V

    return-void
.end method

.method synthetic lambda$buildDapPanel$45$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1129
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->closeDap()V

    return-void
.end method

.method synthetic lambda$buildDapPanel$46$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1206
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleShuffle()V

    return-void
.end method

.method synthetic lambda$buildDapPanel$47$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 1208
    const/4 p1, -0x1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ljp/melodyfiles/app/MainActivity;->playRelative(IZ)V

    return-void
.end method

.method synthetic lambda$buildDapPanel$48$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1210
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->togglePlay()V

    return-void
.end method

.method synthetic lambda$buildDapPanel$49$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1212
    const/4 p1, 0x1

    invoke-direct {p0, p1, p1}, Ljp/melodyfiles/app/MainActivity;->playRelative(IZ)V

    return-void
.end method

.method synthetic lambda$buildDapPanel$50$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1214
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->cycleRepeat()V

    return-void
.end method

.method synthetic lambda$buildDapPanel$51$jp-melodyfiles-app-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1235
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyKeepScreenOn()V

    return-void
.end method

.method synthetic lambda$buildHomePanel$201$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 2

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$buildHomePanel$4$jp-melodyfiles-app-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 661
    const-string p2, "PC\u304b\u3089\u30a2\u30af\u30bb\u30b9"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleFtp()V

    goto :goto_0

    .line 662
    :cond_0
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->onTileClicked(Ljava/lang/String;)V

    .line 663
    :goto_0
    return-void
.end method

.method synthetic lambda$buildHomePanel$5$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 685
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showNewPlaylistDialog()V

    return-void
.end method

.method synthetic lambda$buildHomePanel$6$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 701
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openDap()V

    return-void
.end method

.method synthetic lambda$buildHomePanel$7$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 725
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleSilentDap()V

    return-void
.end method

.method synthetic lambda$buildHomePanel$8$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 729
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openHomeSettings()V

    return-void
.end method

.method synthetic lambda$buildImagePanel$103$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 2986
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$buildImagePanel$104$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2991
    const/4 p1, -0x1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->stepViewer(I)V

    return-void
.end method

.method synthetic lambda$buildImagePanel$105$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 2992
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->stepViewer(I)V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$33$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1021
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->dismissPlayback()V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$34$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1024
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openDap()V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$35$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1025
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openDap()V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$36$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1060
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleShuffle()V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$37$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 1062
    const/4 p1, -0x1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ljp/melodyfiles/app/MainActivity;->playRelative(IZ)V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$38$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1064
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->togglePlay()V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$39$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1066
    const/4 p1, 0x1

    invoke-direct {p0, p1, p1}, Ljp/melodyfiles/app/MainActivity;->playRelative(IZ)V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$40$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1068
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->cycleRepeat()V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$41$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1089
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showEqualizerDialog()V

    return-void
.end method

.method synthetic lambda$buildPlayerPanel$42$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 1092
    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    if-ltz p1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->queue:Ljava/util/List;

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->queueIndex:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljp/melodyfiles/app/AudioInfo;

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->showAudioDetails(Ljp/melodyfiles/app/AudioInfo;)V

    goto :goto_0

    .line 1093
    :cond_0
    const-string p1, "\u66f2\u3092\u9078\u629e\u3057\u3066\u304f\u3060\u3055\u3044"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1094
    :goto_0
    return-void
.end method

.method synthetic lambda$buildPlayerPanel$43$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 1096
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openDap()V

    return-void
.end method

.method synthetic lambda$buildTextPanel$106$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 3037
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->saveTextEditor()V

    return-void
.end method

.method synthetic lambda$buildTextPanel$107$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 1

    .line 3038
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$buildUi$2$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 540
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->requestBasicPermissions()V

    return-void
.end method

.method synthetic lambda$buildUi$3$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    .line 542
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->openAllFilesSettings()V

    return-void
.end method

.method synthetic lambda$compressToZip$77$jp-melodyfiles-app-MainActivity(ZLjava/io/File;)V
    .locals 1

    .line 2053
    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5727\u7e2e\u3057\u307e\u3057\u305f: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "\u5727\u7e2e\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    :goto_0
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 2054
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2055
    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez p1, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    .line 2056
    :cond_1
    return-void
.end method

.method synthetic lambda$compressToZip$78$jp-melodyfiles-app-MainActivity(Ljava/io/File;Ljava/io/File;)V
    .locals 4

    .line 2046
    nop

    .line 2047
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2048
    :try_start_1
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, p2, v2}, Ljp/melodyfiles/app/MainActivity;->addToZip(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2049
    nop

    .line 2050
    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    .line 2047
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 2050
    :catch_0
    move-exception p2

    .line 2051
    :goto_1
    nop

    .line 2052
    new-instance p2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;

    invoke-direct {p2, p0, v0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;-><init>(Ljp/melodyfiles/app/MainActivity;ZLjava/io/File;)V

    invoke-virtual {p0, p2}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2057
    return-void
.end method

.method synthetic lambda$deleteSelection$73$jp-melodyfiles-app-MainActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1956
    nop

    .line 1957
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/io/File;

    invoke-direct {p0, p3}, Ljp/melodyfiles/app/MainActivity;->deleteRecursive(Ljava/io/File;)Z

    move-result p3

    if-nez p3, :cond_0

    move p2, v0

    goto :goto_0

    .line 1958
    :cond_1
    if-eqz p2, :cond_2

    const-string p1, "\u524a\u9664\u3057\u307e\u3057\u305f"

    goto :goto_1

    :cond_2
    const-string p1, "\u4e00\u90e8\u306e\u524a\u9664\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    :goto_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1959
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    .line 1960
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshAfterChange()V

    .line 1961
    return-void
.end method

.method synthetic lambda$doPaste$70$jp-melodyfiles-app-MainActivity(ZZ)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteDialog:Landroid/app/AlertDialog;

    if-eqz v0, :pd70_no_dialog

    :try_start_pd70
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_pd70
    .catch Ljava/lang/Exception; {:try_start_pd70 .. :try_end_pd70} :pd70_dismissed

    :pd70_dismissed
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteDialog:Landroid/app/AlertDialog;

    :pd70_no_dialog
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteRunning:Z

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteCancel:Z

    if-eqz v0, :pd70_not_cancel

    const-string v0, "\u30ad\u30e3\u30f3\u30bb\u30eb\u3057\u307e\u3057\u305f"

    goto :pd70_toast

    :pd70_not_cancel
    if-eqz p1, :pd70_fail_text

    const-string v0, "\u8cbc\u308a\u4ed8\u3051\u307e\u3057\u305f"

    goto :pd70_toast

    :pd70_fail_text
    const-string v0, "\u4e00\u90e8\u306e\u8cbc\u308a\u4ed8\u3051\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    :pd70_toast
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->pasteCancel:Z

    if-eqz v0, :pd70_proceed

    if-eqz p2, :pd70_refresh

    goto :pd70_clear

    :pd70_proceed
    if-eqz p1, :pd70_refresh

    :pd70_clear
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->clipboardCut:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePasteBar()V

    :pd70_refresh
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    return-void
.end method

.method synthetic lambda$doPaste$71$jp-melodyfiles-app-MainActivity(Ljava/util/List;Ljava/io/File;Z)V
    .locals 4

    .line 1840
    nop

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneBytes:J

    iput-wide v0, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalBytes:J

    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pdDoneItems:I

    iput v0, p0, Ljp/melodyfiles/app/MainActivity;->pdTotalItems:I

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :pd_count_loop
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :pd_count_done

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->countPaste(Ljava/io/File;)V

    goto :pd_count_loop

    :pd_count_done
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->pasteProgress(Z)V

    .line 1841
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 1842
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p2, v2}, Ljp/melodyfiles/app/MainActivity;->uniqueDest(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 1843
    invoke-direct {p0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->copyRecursive(Ljava/io/File;Ljava/io/File;)Z

    move-result v3

    .line 1844
    if-eqz v3, :cond_0

    if-eqz p3, :cond_0

    .line 1845
    invoke-virtual {v1, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->deleteRecursive(Ljava/io/File;)Z

    .line 1847
    :cond_0
    if-nez v3, :cond_1

    const/4 v0, 0x0

    .line 1848
    :cond_1
    goto :goto_0

    .line 1849
    :cond_2
    nop

    .line 1850
    new-instance p1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda78;

    invoke-direct {p1, p0, v0, p3}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda78;-><init>(Ljp/melodyfiles/app/MainActivity;ZZ)V

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1855
    return-void
.end method

.method synthetic lambda$enterCategory$54$jp-melodyfiles-app-MainActivity(Ljava/util/List;Ljava/lang/String;)V
    .locals 3

    .line 1446
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->scanning:Z

    .line 1447
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1448
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0, p2}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    .line 1449
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\ud83d\udccd "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " ("

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u4ef6)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->bcLabel(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    sget-object v2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 1450
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u30b9\u30ad\u30e3\u30f3\u4e2d\u3067\u3059\u3002\u5927\u304d\u306a\u30b9\u30c8\u30ec\u30fc\u30b8\u3067\u306f\u5c11\u3057\u6642\u9593\u304c\u304b\u304b\u308a\u307e\u3059"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :scan_notice_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :scan_notice_done
    .line 1451
    return-void
.end method

.method synthetic lambda$enterCategory$55$jp-melodyfiles-app-MainActivity(ILjava/util/Set;ZLjava/lang/String;)V
    .locals 5

    .line 1425
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1426
    const/4 v1, 0x0

    filled-new-array {v1}, [I

    move-result-object v2

    .line 1427
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    const/16 v4, 0x7530

    invoke-direct {p0, v0, v2, v4}, Ljp/melodyfiles/app/MainActivity;->collectAllRoots(Ljava/util/List;[II)V

    .line 1428
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1429
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    .line 1430
    const/4 v4, 0x3

    if-ne p1, v4, :cond_2

    if-eqz p2, :cond_2

    .line 1431
    invoke-static {v3}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 1432
    if-eqz p3, :cond_0

    invoke-static {v3}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_0
    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    :goto_1
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1433
    :cond_1
    goto :goto_2

    .line 1434
    :cond_2
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1436
    :goto_2
    goto :goto_0

    .line 1437
    :cond_3
    const/4 p2, 0x1

    const/16 p3, 0xc8

    if-ne p1, p2, :cond_4

    .line 1438
    new-instance p1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda103;

    invoke-direct {p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda103;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 1439
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p3, :cond_5

    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {v2, v1, p3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v2, p1

    goto :goto_3

    .line 1440
    :cond_4
    const/4 p2, 0x2

    if-ne p1, p2, :cond_5

    .line 1441
    new-instance p1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda104;

    invoke-direct {p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda104;-><init>()V

    invoke-interface {v2, p1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 1442
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p3, :cond_5

    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {v2, v1, p3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v2, p1

    .line 1444
    :cond_5
    :goto_3
    nop

    .line 1445
    new-instance p1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda105;

    invoke-direct {p1, p0, v2, p4}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda105;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1452
    return-void
.end method

.method synthetic lambda$extractZip$79$jp-melodyfiles-app-MainActivity(ZLjava/io/File;)V
    .locals 1

    .line 2115
    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5c55\u958b\u3057\u307e\u3057\u305f: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "\u5c55\u958b\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    :goto_0
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 2116
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2117
    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez p1, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    .line 2118
    :cond_1
    return-void
.end method

.method synthetic lambda$extractZip$80$jp-melodyfiles-app-MainActivity(Ljava/io/File;Ljava/io/File;)V
    .locals 8

    .line 2084
    nop

    .line 2086
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 2087
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 2088
    new-instance v2, Ljava/util/zip/ZipInputStream;

    new-instance v3, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2090
    const/high16 p2, 0x10000

    :try_start_1
    new-array p2, p2, [B

    .line 2091
    :goto_0
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-eqz v3, :cond_6

    .line 2092
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2094
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 2095
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 2096
    :cond_1
    new-instance p2, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u4e0d\u6b63\u306a\u30a8\u30f3\u30c8\u30ea: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 2098
    :cond_2
    :goto_1
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2099
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    goto :goto_3

    .line 2101
    :cond_3
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 2102
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 2103
    :cond_4
    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 2105
    :goto_2
    :try_start_2
    invoke-virtual {v2, p2}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_5

    invoke-virtual {v3, p2, v0, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    .line 2106
    :cond_5
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 2108
    :goto_3
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 2109
    goto/16 :goto_0

    .line 2103
    :catchall_0
    move-exception p2

    :try_start_4
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 2110
    :cond_6
    :try_start_6
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 2111
    nop

    .line 2112
    const/4 v0, 0x1

    goto :goto_6

    .line 2088
    :catchall_2
    move-exception p2

    :try_start_7
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p2
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 2112
    :catch_0
    move-exception p2

    .line 2113
    :goto_6
    nop

    .line 2114
    new-instance p2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda69;

    invoke-direct {p2, p0, v0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda69;-><init>(Ljp/melodyfiles/app/MainActivity;ZLjava/io/File;)V

    invoke-virtual {p0, p2}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2119
    return-void
.end method

.method synthetic lambda$loadHomeStats$0$jp-melodyfiles-app-MainActivity(IIIIII)V
    .locals 2

    .line 478
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->homeStatsLoading:Z

    .line 479
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->homeStatsDone:Z

    .line 480
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\u4ef6"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "\u753b\u50cf"

    invoke-direct {p0, v1, p1}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u97f3\u6e90"

    invoke-direct {p0, p2, p1}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u52d5\u753b"

    invoke-direct {p0, p2, p1}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u66f8\u985e"

    invoke-direct {p0, p2, p1}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    if-ltz p5, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u30a2\u30d7\u30ea"

    invoke-direct {p0, p2, p1}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u30c0\u30a6\u30f3\u30ed\u30fc\u30c9"

    invoke-direct {p0, p2, p1}, Ljp/melodyfiles/app/MainActivity;->setTileCaption(Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    return-void
.end method

.method synthetic lambda$loadHomeStats$1$jp-melodyfiles-app-MainActivity()V
    .locals 10

    .line 457
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 458
    const/4 v1, 0x0

    filled-new-array {v1}, [I

    move-result-object v2

    .line 459
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    const/16 v4, 0x7530

    invoke-direct {p0, v0, v2, v4}, Ljp/melodyfiles/app/MainActivity;->collectAllRoots(Ljava/util/List;[II)V

    .line 460
    nop

    .line 461
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v4, v1

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 462
    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    .line 463
    sget-object v8, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-interface {v8, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 464
    :cond_0
    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 465
    :cond_1
    sget-object v2, Ljp/melodyfiles/app/MainActivity;->VIDEO_EXTS:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 466
    :cond_2
    sget-object v2, Ljp/melodyfiles/app/MainActivity;->DOC_EXTS:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    add-int/lit8 v7, v7, 0x1

    .line 467
    :cond_3
    :goto_1
    goto :goto_0

    .line 468
    :cond_4
    nop

    .line 469
    :try_start_0
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    const/4 v0, -0x1

    :goto_2
    move v8, v0

    .line 470
    nop

    .line 472
    :try_start_1
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 473
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 474
    if-eqz v0, :cond_5

    array-length v0, v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move v1, v0

    goto :goto_3

    .line 475
    :catch_1
    move-exception v0

    :cond_5
    :goto_3
    move v9, v1

    .line 476
    nop

    .line 477
    new-instance v0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda9;

    move-object v2, v0

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda9;-><init>(Ljp/melodyfiles/app/MainActivity;IIIIII)V

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 487
    return-void
.end method

.method synthetic lambda$playAt$85$jp-melodyfiles-app-MainActivity(Ljp/melodyfiles/app/AudioInfo;Ljp/melodyfiles/app/Lyrics;)V
    .locals 1

    .line 2272
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2273
    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity;->currentLyrics:Ljp/melodyfiles/app/Lyrics;

    iget-object p1, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->lyricsForFile:Ljava/io/File;

    const/4 p1, -0x2

    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->lastLyricIndex:I

    .line 2275
    :cond_0
    return-void
.end method

.method synthetic lambda$playAt$86$jp-melodyfiles-app-MainActivity(Ljp/melodyfiles/app/AudioInfo;)V
    .locals 2

    .line 2270
    iget-object v0, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-static {v0}, Ljp/melodyfiles/app/Lyrics;->load(Ljava/io/File;)Ljp/melodyfiles/app/Lyrics;

    move-result-object v0

    .line 2271
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;

    invoke-direct {v1, p0, p1, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/AudioInfo;Ljp/melodyfiles/app/Lyrics;)V

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2276
    return-void
.end method

.method synthetic lambda$playAt$87$jp-melodyfiles-app-MainActivity(Ljp/melodyfiles/app/AudioInfo;Landroid/media/MediaPlayer;)V
    .locals 4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    if-ne p2, v0, :l87_stale

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-eqz v0, :l87_stale

    goto :l87_current

    :l87_stale
    :try_start_l87a
    invoke-virtual {p2}, Landroid/media/MediaPlayer;->stop()V
    :try_end_l87a
    .catch Ljava/lang/Exception; {:try_start_l87a .. :try_end_l87a} :catch_l87a

    goto :l87_rel

    :catch_l87a
    move-exception v0

    :l87_rel
    :try_start_l87b
    invoke-virtual {p2}, Landroid/media/MediaPlayer;->release()V
    :try_end_l87b
    .catch Ljava/lang/Exception; {:try_start_l87b .. :try_end_l87b} :catch_l87b

    goto :l87_done

    :catch_l87b
    move-exception v0

    :l87_done
    return-void

    :l87_current
    .line 2256
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2257
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    invoke-virtual {p2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 2258
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->nowPlaying:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljp/melodyfiles/app/AudioInfo;->displayTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2259
    iget-object v2, p1, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " \u2014 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p1, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2258
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2260
    invoke-virtual {p1}, Ljp/melodyfiles/app/AudioInfo;->specLine()Ljava/lang/String;

    move-result-object v0

    .line 2261
    invoke-virtual {p1}, Ljp/melodyfiles/app/AudioInfo;->isHiRes()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u2605Hi-Res"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2262
    :cond_1
    iget v1, p1, Ljp/melodyfiles/app/AudioInfo;->bitrate:I

    if-lez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Ljp/melodyfiles/app/AudioInfo;->bitrate:I

    div-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "kbps"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2263
    :cond_2
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->nowSpec:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2264
    invoke-virtual {p2}, Landroid/media/MediaPlayer;->start()V

    .line 2265
    const/4 p2, 0x1

    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->setPlayUi(Z)V

    .line 2266
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->setupEqualizer()V

    .line 2267
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSignalPath()V

    .line 2268
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateDapInfo()V

    .line 2269
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda1;-><init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/AudioInfo;)V

    invoke-direct {p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2276
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 2277
    return-void
.end method

.method synthetic lambda$playAt$88$jp-melodyfiles-app-MainActivity(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eq p1, v0, :l88_current

    return-void

    :l88_current
    .line 2278
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->onTrackCompleted()V

    return-void
.end method

.method synthetic lambda$playAt$89$jp-melodyfiles-app-MainActivity(Ljp/melodyfiles/app/AudioInfo;Landroid/media/MediaPlayer;II)Z
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eq p2, v0, :l89_current

    const/4 v0, 0x1

    return v0

    :l89_current
    .line 2280
    iget-object p1, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-static {p1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 2281
    const-string p2, "dsf"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 p3, 0x1

    if-nez p2, :cond_1

    const-string p2, "dff"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 2284
    :cond_0
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda202;

    invoke-direct {p2, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda202;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    const-wide/16 v0, 0x7d0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 2282
    :cond_1
    :goto_0
    const-string p1, "\u3053\u306e\u7aef\u672b\u3067\u306fDSD (DSF/DFF) \u306e\u518d\u751f\u306b\u5bfe\u5fdc\u3057\u3066\u3044\u306a\u3044\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->repeat:I

    const/4 p2, 0x1

    if-eq p1, p2, :goto_1

    iget-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->shuffle:Z

    if-nez p1, :goto_1

    const/4 p1, 0x1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Ljp/melodyfiles/app/MainActivity;->playRelative(IZ)V

    const/4 p3, 0x1

    .line 2286
    :goto_1
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->setPlayUi(Z)V

    .line 2287
    return p3
.end method

.method synthetic delayedPlayErrorToast()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_show

    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_ret

    :cond_show
    const-string v0, "\u518d\u751f\u30a8\u30e9\u30fc\u304c\u767a\u751f\u3057\u307e\u3057\u305f\uff08\u7aef\u672b\u306e\u30b3\u30fc\u30c7\u30c3\u30af\u672a\u5bfe\u5fdc\u306e\u53ef\u80fd\u6027\u304c\u3042\u308a\u307e\u3059\uff09"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_ret
    return-void

    :catch_0
    move-exception v0

    goto :cond_show
.end method

.method synthetic lambda$refreshBookmarks$56$jp-melodyfiles-app-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->dismissListDialog()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    .line 1526
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity;->homeEntryDir:Ljava/io/File;

    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$refreshBookmarks$57$jp-melodyfiles-app-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1531
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getBookmarks()Ljava/util/List;

    move-result-object p2

    .line 1532
    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1533
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->saveBookmarks(Ljava/util/List;)V

    .line 1534
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshBookmarks()V

    .line 1535
    return-void
.end method

.method synthetic lambda$refreshBookmarks$58$jp-melodyfiles-app-MainActivity(Ljava/lang/String;Landroid/view/View;)Z
    .locals 2

    .line 1528
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u30d6\u30c3\u30af\u30de\u30fc\u30af\u524a\u9664"

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u3053\u306e\u30d6\u30c3\u30af\u30de\u30fc\u30af\u3092\u524a\u9664\u3057\u307e\u3059\u304b\uff1f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1529
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda4;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    .line 1530
    const-string p1, "\u524a\u9664"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1535
    const-string p2, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 1536
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$refreshList$64$jp-melodyfiles-app-MainActivity(Ljava/util/List;Ljava/util/List;)V
    .locals 1

    .line 1615
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->allItems:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1616
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1617
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->audioInfos:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1618
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    invoke-virtual {p1}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    .line 1620
    :cond_0
    return-void
.end method

.method synthetic lambda$refreshList$65$jp-melodyfiles-app-MainActivity(Ljava/util/List;)V
    .locals 4

    .line 1612
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1613
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->analyze(Ljava/io/File;)Ljp/melodyfiles/app/AudioInfo;

    move-result-object v2

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1614
    :cond_1
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda107;

    invoke-direct {v1, p0, p1, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda107;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1621
    return-void
.end method

.method synthetic lambda$refreshPlaylists$95$jp-melodyfiles-app-MainActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 2838
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->dismissListDialog()V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->enterPlaylist(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$refreshPlaylists$96$jp-melodyfiles-app-MainActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2842
    if-nez p3, :cond_0

    .line 2843
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getPlaylistNames()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->savePlaylistNames(Ljava/util/List;)V

    .line 2844
    iget-object p2, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pl_data_"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2845
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshPlaylists()V

    .line 2846
    const-string p1, "\u524a\u9664\u3057\u307e\u3057\u305f"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2847
    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->exportPlaylistM3u(Ljava/lang/String;)V

    .line 2848
    :goto_0
    return-void
.end method

.method synthetic lambda$refreshPlaylists$97$jp-melodyfiles-app-MainActivity(Ljava/lang/String;Landroid/view/View;)Z
    .locals 2

    .line 2840
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "\u524a\u9664"

    const-string v1, ".m3u\u306b\u66f8\u304d\u51fa\u3057"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda58;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda58;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    .line 2841
    invoke-virtual {p2, v0, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2848
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkListMenu(Landroid/app/AlertDialog;)V

    .line 2849
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$showAddToPlaylistDialog$100$jp-melodyfiles-app-MainActivity(Ljava/util/List;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2881
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    if-ne p4, p3, :cond_0

    .line 2882
    new-instance p1, Landroid/widget/EditText;

    invoke-direct {p1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string p3, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u540d"

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const p3, -0xdededf

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2883
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p4, "\u65b0\u898f\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8"

    invoke-virtual {p3, p4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance p4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda62;

    invoke-direct {p4, p0, p1, p2}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda62;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/EditText;Ljava/io/File;)V

    .line 2884
    const-string p1, "\u4f5c\u6210\u3057\u3066\u8ffd\u52a0"

    invoke-virtual {p3, p1, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2887
    const-string p2, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    .line 2888
    goto :goto_0

    .line 2889
    :cond_0
    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 2890
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->getPlaylistPaths(Ljava/lang/String;)Ljava/util/List;

    move-result-object p3

    .line 2891
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p3, p4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1, p3}, Ljp/melodyfiles/app/MainActivity;->savePlaylistPaths(Ljava/lang/String;Ljava/util/List;)V

    .line 2892
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u8ffd\u52a0\u3057\u307e\u3057\u305f: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2894
    :goto_0
    return-void
.end method

.method synthetic lambda$showAddToPlaylistDialog$99$jp-melodyfiles-app-MainActivity(Landroid/widget/EditText;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2885
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p3, "\n"

    const-string p4, " "

    invoke-virtual {p1, p3, p4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 2886
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_0

    invoke-direct {p0, p1, p2}, Ljp/melodyfiles/app/MainActivity;->createPlaylistWith(Ljava/lang/String;Ljava/io/File;)V

    .line 2887
    :cond_0
    return-void
.end method

.method synthetic lambda$showApps$59$jp-melodyfiles-app-MainActivity(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 1

    .line 1556
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1557
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    .line 1556
    return p1
.end method

.method synthetic lambda$showApps$60$jp-melodyfiles-app-MainActivity(Ljava/util/List;)V
    .locals 1

    .line 1559
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1560
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->appInfos:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1561
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->appAdapter:Ljp/melodyfiles/app/MainActivity$AppAdapter;

    invoke-virtual {p1}, Ljp/melodyfiles/app/MainActivity$AppAdapter;->notifyDataSetChanged()V

    .line 1562
    return-void
.end method

.method synthetic lambda$showApps$61$jp-melodyfiles-app-MainActivity()V
    .locals 2

    .line 1555
    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    .line 1556
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda56;

    invoke-direct {v1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda56;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1558
    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda57;

    invoke-direct {v1, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda57;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;)V

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1563
    return-void
.end method

.method synthetic lambda$showAudioDetails$94$jp-melodyfiles-app-MainActivity(Ljp/melodyfiles/app/AudioInfo;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2721
    iget-object p1, p1, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->buildQueueAndPlay(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$showDeleteDialog$83$jp-melodyfiles-app-MainActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2163
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->deleteRecursive(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u524a\u9664\u3057\u307e\u3057\u305f"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2164
    :cond_0
    const-string p1, "\u524a\u9664\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2165
    :goto_0
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshAfterChange()V

    .line 2166
    return-void
.end method

.method synthetic lambda$showEqualizerDialog$92$jp-melodyfiles-app-MainActivity(SLandroid/widget/Button;SLjava/util/List;[SLandroid/view/View;)V
    .locals 2

    .line 2670
    iget-object p6, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p6}, Landroid/media/audiofx/Equalizer;->getCurrentPreset()S

    move-result p6

    const/4 v0, 0x1

    add-int/2addr p6, v0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    rem-int/2addr p6, p1

    int-to-short p1, p6

    .line 2672
    :try_start_0
    iget-object p6, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p6, p1}, Landroid/media/audiofx/Equalizer;->usePreset(S)V

    .line 2673
    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u30d7\u30ea\u30bb\u30c3\u30c8: "

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Equalizer;->getPresetName(S)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 2674
    const/4 p1, 0x0

    move p2, p1

    :goto_0
    if-ge p2, p3, :cond_0

    invoke-interface {p4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Landroid/widget/SeekBar;

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->equalizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {v0, p2}, Landroid/media/audiofx/Equalizer;->getBandLevel(S)S

    move-result v0

    aget-short v1, p5, p1

    sub-int/2addr v0, v1

    invoke-virtual {p6, v0}, Landroid/widget/SeekBar;->setProgress(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p2, p2, 0x1

    int-to-short p2, p2

    goto :goto_0

    .line 2675
    :catch_0
    move-exception p1

    :cond_0
    nop

    .line 2676
    return-void
.end method

.method synthetic lambda$showEqualizerDialog$93$jp-melodyfiles-app-MainActivity(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 2682
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->bassBoost:Landroid/media/audiofx/BassBoost;

    if-eqz p1, :cond_0

    .line 2683
    invoke-virtual {p1, p2}, Landroid/media/audiofx/BassBoost;->setEnabled(Z)I

    .line 2684
    if-eqz p2, :cond_0

    :try_start_0
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->bassBoost:Landroid/media/audiofx/BassBoost;

    const/16 p2, 0x320

    invoke-virtual {p1, p2}, Landroid/media/audiofx/BassBoost;->setStrength(S)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2686
    :cond_0
    :goto_0
    return-void
.end method

.method synthetic lambda$showNewFolderDialog$81$jp-melodyfiles-app-MainActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2133
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2134
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 2135
    :cond_0
    new-instance p2, Ljava/io/File;

    iget-object p3, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p2, p3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2136
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_1

    const-string p1, "\u540c\u540d\u306e\u30d5\u30a1\u30a4\u30eb\u304c\u5b58\u5728\u3057\u307e\u3059"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2137
    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "\u4f5c\u6210\u3057\u307e\u3057\u305f"

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity;->pendingReveal:Ljava/io/File;

    const/4 p3, 0x0

    iput-boolean p3, p0, Ljp/melodyfiles/app/MainActivity;->revealNavigated:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    goto :goto_0

    .line 2138
    :cond_2
    const-string p1, "\u4f5c\u6210\u306b\u5931\u6557\u3057\u307e\u3057\u305f\uff08\u6a29\u9650\u3092\u78ba\u8a8d\uff09"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2139
    :goto_0
    return-void
.end method

.method synthetic lambda$showNewPlaylistDialog$98$jp-melodyfiles-app-MainActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2858
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2859
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 2860
    :cond_0
    const-string p2, "\n"

    const-string p3, " "

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 2861
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->getPlaylistNames()Ljava/util/List;

    move-result-object p2

    .line 2862
    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const-string p1, "\u540c\u540d\u306e\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u304c\u3042\u308a\u307e\u3059"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2863
    :cond_1
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->savePlaylistNames(Ljava/util/List;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, p2}, Ljp/melodyfiles/app/MainActivity;->savePlaylistPaths(Ljava/lang/String;Ljava/util/List;)V

    .line 2864
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshPlaylists()V

    .line 2865
    return-void
.end method

.method synthetic lambda$showRenameDialog$82$jp-melodyfiles-app-MainActivity(Landroid/widget/EditText;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2149
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2150
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_3

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    goto :goto_1

    .line 2151
    :cond_0
    new-instance p3, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p4

    invoke-direct {p3, p4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2152
    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 p4, 0x0

    if-eqz p1, :cond_1

    const-string p1, "\u540c\u540d\u306e\u30d5\u30a1\u30a4\u30eb\u304c\u5b58\u5728\u3057\u307e\u3059"

    invoke-static {p0, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2153
    :cond_1
    invoke-virtual {p2, p3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "\u5909\u66f4\u3057\u307e\u3057\u305f"

    invoke-static {p0, p1, p4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshAfterChange()V

    goto :goto_0

    .line 2154
    :cond_2
    const-string p1, "\u5909\u66f4\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2155
    :goto_0
    return-void

    .line 2150
    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$showSelectionMore$76$jp-melodyfiles-app-MainActivity(Ljava/util/List;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2010
    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 2011
    const/16 p3, 0x64

    if-ne p1, p3, :cond_0

    .line 2012
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->selection:Ljava/util/Set;

    iget-object p2, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 2013
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    .line 2014
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->notifyListsChanged()V

    .line 2015
    return-void

    .line 2017
    :cond_0
    const/16 p3, 0x65

    if-ne p1, p3, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    return-void

    .line 2018
    :cond_1
    if-nez p2, :cond_2

    return-void

    .line 2019
    :cond_2
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    .line 2020
    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    .line 2032
    :pswitch_1
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->openTextEditor(Ljava/io/File;)V

    goto :goto_1

    .line 2031
    :pswitch_2
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->removeFromCurrentPlaylist(Ljava/io/File;)V

    goto :goto_1

    .line 2030
    :pswitch_3
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->showAddToPlaylistDialog(Ljava/io/File;)V

    goto :goto_1

    .line 2029
    :pswitch_4
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    :goto_0
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->addBookmark(Ljava/io/File;)V

    goto :goto_1

    .line 2028
    :pswitch_5
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->extractZip(Ljava/io/File;)V

    goto :goto_1

    .line 2027
    :pswitch_6
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->showProperties(Ljava/io/File;)V

    goto :goto_1

    .line 2026
    :pswitch_7
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->showRenameDialog(Ljava/io/File;)V

    goto :goto_1

    .line 2023
    :pswitch_8
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x0

    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    goto :goto_1

    .line 2024
    :cond_4
    invoke-direct {p0, p2}, Ljp/melodyfiles/app/MainActivity;->openFile(Ljava/io/File;)V

    .line 2025
    goto :goto_1

    .line 2021
    :pswitch_9
    invoke-static {p2}, Ljp/melodyfiles/app/AudioUtil;->analyze(Ljava/io/File;)Ljp/melodyfiles/app/AudioInfo;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->showAudioDetails(Ljp/melodyfiles/app/AudioInfo;)V

    .line 2034
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method synthetic lambda$showZipPrompt$68$jp-melodyfiles-app-MainActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1729
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->extractZip(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$showZipPrompt$69$jp-melodyfiles-app-MainActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1730
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->openFile(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$thumbFor$101$jp-melodyfiles-app-MainActivity()V
    .locals 1

    .line 2951
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGridAdapter:Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->notifyDataSetChanged()V

    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->adapter:Ljp/melodyfiles/app/MainActivity$FileAdapter;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method synthetic lambda$thumbFor$102$jp-melodyfiles-app-MainActivity(Ljava/lang/String;)V
    .locals 3

    .line 2946
    const/16 v0, 0x100

    invoke-direct {p0, p1, v0}, Ljp/melodyfiles/app/MainActivity;->decodeSampledFile(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2947
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->thumbLoading:Ljava/util/Set;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->thumbLoading:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2948
    if-eqz v0, :cond_1

    .line 2950
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->thumbCache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2951
    new-instance p1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda64;

    invoke-direct {p1, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda64;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2953
    :cond_1
    return-void

    .line 2947
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method synthetic lambda$zipSelection$74$jp-melodyfiles-app-MainActivity(ZLjava/io/File;)V
    .locals 1

    .line 1979
    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u5727\u7e2e\u3057\u307e\u3057\u305f: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "\u5727\u7e2e\u306b\u5931\u6557\u3057\u307e\u3057\u305f"

    :goto_0
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1980
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1981
    iget p1, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-nez p1, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    .line 1982
    :cond_1
    return-void
.end method

.method synthetic lambda$zipSelection$75$jp-melodyfiles-app-MainActivity(Ljava/io/File;Ljava/util/List;)V
    .locals 4

    .line 1972
    nop

    .line 1973
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1974
    :try_start_1
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->addToZip(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1975
    :cond_0
    nop

    .line 1976
    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 1973
    :catchall_0
    move-exception p2

    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 1976
    :catch_0
    move-exception p2

    .line 1977
    :goto_2
    nop

    .line 1978
    new-instance p2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda48;

    invoke-direct {p2, p0, v0, p1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda48;-><init>(Ljp/melodyfiles/app/MainActivity;ZLjava/io/File;)V

    invoke-virtual {p0, p2}, Ljp/melodyfiles/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1983
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 1685
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void

    .line 1686
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void

    .line 1688
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->closeDap()V

    return-void

    .line 1690
    :cond_2
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitSelection()V

    return-void

    .line 1691
    :cond_3
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void

    .line 1692
    :cond_4
    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    .line 1693
    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-eqz v0, :cond_5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioGroupDir:Ljava/io/File;

    if-eqz v0, :agb_artist

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitAudioGroup()V

    return-void

    :agb_artist
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->audioArtistDir:Ljava/io/File;

    if-eqz v0, :agb_home

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->exitAudioArtist()V

    return-void

    :agb_home
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void

    .line 1695
    :cond_5
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    .line 1696
    :goto_0
    if-eqz v0, :cond_7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->goUp()V

    return-void

    .line 1697
    :cond_7
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    .line 1698
    return-void

    .line 1700
    :cond_8
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 1701
    return-void
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 1757
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 1758
    if-eqz v0, :cond_3

    iget v1, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    if-ltz v1, :cond_3

    iget v1, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    goto :goto_2

    .line 1759
    :cond_0
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    iget v0, v0, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 1760
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    .line 1777
    invoke-super {p0, p1}, Landroid/app/Activity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 1775
    :pswitch_0
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openTextEditor(Ljava/io/File;)V

    return v3

    .line 1774
    :pswitch_1
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->removeFromCurrentPlaylist(Ljava/io/File;)V

    return v3

    .line 1773
    :pswitch_2
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->showAddToPlaylistDialog(Ljava/io/File;)V

    return v3

    .line 1772
    :pswitch_3
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    :goto_0
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->addBookmark(Ljava/io/File;)V

    return v3

    .line 1771
    :pswitch_4
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->extractZip(Ljava/io/File;)V

    return v3

    .line 1770
    :pswitch_5
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->compressToZip(Ljava/io/File;)V

    return v3

    .line 1769
    :pswitch_6
    invoke-direct {p0, v0, v3}, Ljp/melodyfiles/app/MainActivity;->setClipboard(Ljava/io/File;Z)V

    return v3

    .line 1768
    :pswitch_7
    invoke-direct {p0, v0, v2}, Ljp/melodyfiles/app/MainActivity;->setClipboard(Ljava/io/File;Z)V

    return v3

    .line 1767
    :pswitch_8
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->showProperties(Ljava/io/File;)V

    return v3

    .line 1766
    :pswitch_9
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->showDeleteDialog(Ljava/io/File;)V

    return v3

    .line 1765
    :pswitch_a
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->showRenameDialog(Ljava/io/File;)V

    return v3

    .line 1764
    :pswitch_b
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->shareFile(Ljava/io/File;)V

    return v3

    .line 1763
    :pswitch_c
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_2

    iput v2, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    iput v2, p0, Ljp/melodyfiles/app/MainActivity;->categoryType:I

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    goto :goto_1

    :cond_2
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openFile(Ljava/io/File;)V

    :goto_1
    return v3

    .line 1762
    :pswitch_d
    invoke-static {v0}, Ljp/melodyfiles/app/AudioUtil;->analyze(Ljava/io/File;)Ljp/melodyfiles/app/AudioInfo;

    move-result-object p1

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->showAudioDetails(Ljp/melodyfiles/app/AudioInfo;)V

    return v3

    .line 1761
    :pswitch_e
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->buildQueueAndPlay(Ljava/io/File;)V

    return v3

    .line 1758
    :cond_3
    :goto_2
    invoke-super {p0, p1}, Landroid/app/Activity;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 268
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 269
    const-string p1, "melody"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Ljp/melodyfiles/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 270
    const-string v1, "silent_dap"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->silentDap:Z

    .line 271
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "grid_mode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->gridMode:Z

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "material_mode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->materialMode:Z

    sput-boolean p1, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "color_dark"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    .line 272
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "group_mode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ljp/melodyfiles/app/MainActivity;->groupMode:I

    .line 273
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    .line 274
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildUi()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyActionBarTheme()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildActionBarCustomView()V

    .line 275
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->requestBasicPermissions()V

    .line 276
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    .line 277
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    .line 278
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 279
    return-void
.end method

.method private applyActionBarTheme()V
    .locals 3

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0xf0b3a4

    invoke-static {v2}, Ljp/melodyfiles/app/MainActivity;->matSurfaceCont(I)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method private abBtn(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->matOnSurface(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private abIconBtn(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 5

    const-string v0, ""

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->abBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "drawable"

    invoke-virtual {v1, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_ab_icon_done

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    sget-boolean v2, Ljp/melodyfiles/app/MainActivity;->matDesign:Z

    if-eqz v2, :cond_ab_icon_done

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    :cond_ab_icon_done
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-object v0
.end method

.method private buildActionBarCustomView()V
    .locals 8

    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    if-eqz v0, :cond_ab_done

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->abBar:Landroid/widget/LinearLayout;

    const-string v3, "ic_ab_menu"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->abIconBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    neg-int v5, v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda207;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda207;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Ljp/melodyfiles/app/MainActivity;->abTitle:Landroid/widget/TextView;

    const/4 v4, -0x1

    invoke-static {v4}, Ljp/melodyfiles/app/MainActivity;->matOnSurface(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v4, 0x3

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "ic_ab_search"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->abIconBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda208;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda208;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    const-string v3, "ic_ab_sort"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->abIconBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda96;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda96;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    const-string v3, "ic_ab_overflow"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->abIconBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    neg-int v5, v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda209;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda209;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    const-string v3, "ic_sel_all"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->abIconBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Ljp/melodyfiles/app/MainActivity;->abSelAllBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda215;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda215;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v3, "ic_sel_range"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->abIconBtn(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Ljp/melodyfiles/app/MainActivity;->abSelRangeBtn:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda216;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda216;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowCustomEnabled(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    new-instance v2, Landroid/app/ActionBar$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/app/ActionBar$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/ActionBar;->setCustomView(Landroid/view/View;Landroid/app/ActionBar$LayoutParams;)V

    :cond_ab_done
    return-void
.end method

.method private setSelectionBarChrome(Z)V
    .locals 4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_chrome_done

    if-eqz p1, :cond_chrome_normal

    const/16 v1, 0x8

    goto :goto_chrome_vis

    :cond_chrome_normal
    const/4 v1, 0x0

    :goto_chrome_vis
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_chrome_2

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_chrome_2
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_chrome_3

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_chrome_3
    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_chrome_4

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_chrome_4
    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_chrome_selbtns

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_chrome_selbtns
    if-eqz p1, :cond_chrome_selvis_off

    const/4 v1, 0x0

    goto :goto_chrome_selvis

    :cond_chrome_selvis_off
    const/16 v1, 0x8

    :goto_chrome_selvis
    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_chrome_5

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_chrome_5
    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_chrome_title

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_chrome_title
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity;->abTitle:Landroid/widget/TextView;

    if-eqz v2, :cond_chrome_done

    if-eqz p1, :cond_chrome_center

    const/16 v3, 0x13

    goto :goto_chrome_gravity

    :cond_chrome_center
    const/16 v3, 0x11

    :goto_chrome_gravity
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    :cond_chrome_done
    return-void
.end method

.method private showNavMenu()V
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "ホーム"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "内部ストレージ"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->sdCardRoot()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_nav_nosd

    const-string v2, "SDカード"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_nav_nosd
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->usbRoot()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_nav_nousb

    const-string v2, "USBストレージ"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_nav_nousb
    const-string v2, "ダウンロード"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "プレイリスト"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "お気に入り"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda210;

    invoke-direct {v4, p0, v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda210;-><init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;)V

    invoke-virtual {v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v3

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->applyDarkListMenu(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private showOverflowMenu()V
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "新規作成 ▶"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "ブックマークに追加"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-boolean v2, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-eqz v2, :cond_om_tomusic

    const-string v2, "ファイルモードへ"

    goto :goto_om_mode

    :cond_om_tomusic
    const-string v2, "音楽モードへ"

    :goto_om_mode
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "表示切替"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "更新"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "設定"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->showOverflowPopup(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private showOverflowPopup(Ljava/util/List;Ljava/util/List;)V
    .locals 10

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v4, -0x1

    invoke-static {v4}, Ljp/melodyfiles/app/MainActivity;->matSurfaceCont(I)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v5}, Ljp/melodyfiles/app/MainActivity;->matMenuRadius(F)F

    move-result v5

    invoke-static {p0, v4, v5}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-boolean v4, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v4, :op_bg_done

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/GradientDrawable;

    const v5, -0xe0e0e1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :op_bg_done
    const/4 v4, 0x6

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/widget/PopupWindow;

    const/4 v5, -0x2

    const/4 v6, -0x2

    const/4 v7, 0x1

    invoke-direct {v4, v3, v5, v6, v7}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v5}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/PopupWindow;->setElevation(F)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    const/4 v5, 0x0

    :loop_op_rows
    if-ge v5, v6, :cond_op_show

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v8, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v8, :op_row_light

    const v8, -0x111112

    goto :op_row_set

    :op_row_light
    const v8, -0xdededf

    :op_row_set
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v8, 0xe

    invoke-direct {p0, v8}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0xb

    invoke-direct {p0, v9}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v7, v8, v9, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    new-instance v9, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;

    invoke-direct {v9, p0, v4, v8}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/PopupWindow;Ljava/lang/Integer;)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v5, v5, 0x1

    goto :loop_op_rows

    :cond_op_show
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_op_ret

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_op_anchor

    goto :cond_op_ret

    :cond_op_anchor
    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_op_ret

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v5}, Landroid/view/View;->measure(II)V

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    const/4 v6, 0x2

    new-array v6, v6, [I

    invoke-virtual {v1, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v7, 0x1

    aget v7, v6, v7

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v8

    add-int/2addr v7, v8

    invoke-virtual {p0}, Ljp/melodyfiles/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v8, v7

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    sub-int/2addr v8, v7

    sub-int/2addr v8, v5

    if-ltz v8, :cond_op_yoff_floor

    const/4 v8, 0x0

    :cond_op_yoff_floor
    const/16 v7, 0x40

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    neg-int v7, v7

    if-ge v8, v7, :cond_op_yoff_show

    move v8, v7

    :cond_op_yoff_show
    const/4 v9, 0x0

    invoke-virtual {v4, v1, v9, v8}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    :cond_op_ret
    return-void
.end method

.method private showCreateSubmenu()V
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "フォルダ"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "ファイル"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0xb

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0, v1}, Ljp/melodyfiles/app/MainActivity;->showOverflowPopup(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method private showNewFileDialog()V
    .locals 3

    iget v0, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-eqz v0, :cond_nf_0

    const-string v0, "フォルダを開いてから作成してください"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_nf_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v1, "ファイル名"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v1, -0xdededf

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "新規ファイル作成"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda214;

    invoke-direct {v2, p0, v0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda214;-><init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/EditText;)V

    const-string v0, "作成"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "キャンセル"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    return-void
.end method

.method synthetic lambda$overflowPopup$213$jp-melodyfiles-app-MainActivity(I)V
    .locals 1

    if-nez p1, :cond_opc_not0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showCreateSubmenu()V

    return-void

    :cond_opc_not0
    const/4 v0, 0x1

    if-eq p1, v0, :cond_opc_bookmark

    const/4 v0, 0x2

    if-eq p1, v0, :cond_opc_mode

    const/4 v0, 0x3

    if-eq p1, v0, :cond_opc_grid

    const/4 v0, 0x4

    if-eq p1, v0, :cond_opc_refresh

    const/16 v0, 0xa

    if-eq p1, v0, :cond_opc_folder

    const/16 v0, 0xb

    if-eq p1, v0, :cond_opc_file

    const/4 v0, 0x5

    if-eq p1, v0, :cond_opc_settings

    return-void

    :cond_opc_bookmark
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->addBookmark(Ljava/io/File;)V

    return-void

    :cond_opc_mode
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$11$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    return-void

    :cond_opc_grid
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$13$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    return-void

    :cond_opc_refresh
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    return-void

    :cond_opc_folder
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showNewFolderDialog()V

    return-void

    :cond_opc_file
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showNewFileDialog()V

    return-void

    :cond_opc_settings
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSettingsDialog()V

    return-void
.end method

.method synthetic lambda$showNewFileDialog$214$jp-melodyfiles-app-MainActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 2

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_nfc_go

    return-void

    :cond_nfc_go
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_nfc_create

    const-string p1, "同名のファイルが存在します"

    const/4 p3, 0x0

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_nfc_create
    :try_start_nfc
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result v1
    :try_end_nfc
    .catch Ljava/io/IOException; {:try_start_nfc .. :try_end_nfc} :catch_nfc

    if-eqz v1, :cond_nfc_fail

    const-string p1, "作成しました"

    const/4 p3, 0x0

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->pendingReveal:Ljava/io/File;

    const/4 p3, 0x0

    iput-boolean p3, p0, Ljp/melodyfiles/app/MainActivity;->revealNavigated:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    return-void

    :catch_nfc
    move-exception v1

    :cond_nfc_fail
    const-string p1, "作成に失敗しました（権限を確認）"

    const/4 p3, 0x1

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$abSelAll$215$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->selectAllDisplayed()V

    return-void
.end method

.method synthetic lambda$abSelRange$216$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->toggleRangeMode()V

    return-void
.end method

.method synthetic lambda$abNav$207$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showNavMenu()V

    return-void
.end method

.method synthetic lambda$abSearch$208$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->browsePanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_as_nav

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_as_nav

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_as_done

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v1

    if-nez v1, :cond_as_show

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_as_show
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    :cond_as_nav
    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :cond_as_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    :cond_as_done
    return-void
.end method

.method synthetic lambda$abOverflow$209$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showOverflowMenu()V

    return-void
.end method

.method synthetic lambda$navMenuClick$210$jp-melodyfiles-app-MainActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 3

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_nm_not5

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSettingsDialog()V

    return-void

    :cond_nm_not5
    const/4 v1, 0x6

    if-ne v0, v1, :cond_nm_not6

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showPlaylistListDialog()V

    return-void

    :cond_nm_not6
    const/4 v1, 0x7

    if-ne v0, v1, :cond_nm_not7

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showBookmarkListDialog()V

    return-void

    :cond_nm_not7
    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->musicMode:Z

    if-nez v0, :cond_nm_not0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    return-void

    :cond_nm_not0
    const/4 v1, 0x1

    if-eq v0, v1, :cond_nm_internal

    const/4 v1, 0x2

    if-eq v0, v1, :cond_nm_sd

    const/4 v1, 0x3

    if-eq v0, v1, :cond_nm_usb

    const/4 v1, 0x4

    if-eq v0, v1, :cond_nm_dl

    return-void

    :cond_nm_internal
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->rootDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void

    :cond_nm_sd
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->sdCardRoot()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_nm_sdnone

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void

    :cond_nm_sdnone
    const-string p1, "SDカードが見つかりません"

    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_nm_usb
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->usbRoot()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_nm_usbnone

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void

    :cond_nm_usbnone
    const-string p1, "USBストレージが見つかりません"

    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_nm_dl
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->homeEntryDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->openDir(Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$overflowClick$211$jp-melodyfiles-app-MainActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    if-nez p2, :cond_oc_not0

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showNewFolderDialog()V

    return-void

    :cond_oc_not0
    const/4 v0, 0x1

    if-eq p2, v0, :cond_oc_bookmark

    const/4 v0, 0x2

    if-eq p2, v0, :cond_oc_settings

    const/4 v0, 0x3

    if-eq p2, v0, :cond_oc_mode

    const/4 v0, 0x4

    if-eq p2, v0, :cond_oc_grid

    const/4 v0, 0x5

    if-eq p2, v0, :cond_oc_refresh

    return-void

    :cond_oc_bookmark
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentDir:Ljava/io/File;

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity;->addBookmark(Ljava/io/File;)V

    return-void

    :cond_oc_settings
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$200$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    return-void

    :cond_oc_mode
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$11$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    return-void

    :cond_oc_grid
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$13$jp-melodyfiles-app-MainActivity(Landroid/view/View;)V

    return-void

    :cond_oc_refresh
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abTitle:Landroid/widget/TextView;

    if-eqz v0, :cond_ab_system

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-super {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    return-void

    :cond_ab_system
    if-eqz p1, :cond_null

    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    const v2, -0x1

    invoke-direct {v1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v2, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/16 v4, 0x21

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    invoke-super {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    return-void

    :cond_null
    invoke-super {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 3

    .line 1737
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 1738
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eq p2, v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eq p2, v0, :cond_0

    return-void

    .line 1739
    :cond_0
    check-cast p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;

    .line 1740
    iget-object p2, p0, Ljp/melodyfiles/app/MainActivity;->displayItems:Ljava/util/List;

    iget p3, p3, Landroid/widget/AdapterView$AdapterContextMenuInfo;->position:I

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    .line 1741
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p3}, Landroid/view/ContextMenu;->setHeaderTitle(Ljava/lang/CharSequence;)Landroid/view/ContextMenu;

    .line 1742
    invoke-static {p2}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    const/4 p3, 0x1

    const-string v1, "\u25b6 \u518d\u751f"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const-string p3, "\u97f3\u58f0\u306e\u8a73\u7d30"

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1, v0, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    const/16 p3, 0xd

    const-string v2, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u306b\u8ffd\u52a0"

    invoke-interface {p1, v0, p3, v0, v2}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    iget p3, p0, Ljp/melodyfiles/app/MainActivity;->browseKind:I

    if-ne p3, v1, :cond_1

    const/16 p3, 0xe

    const-string v1, "\u30d7\u30ec\u30a4\u30ea\u30b9\u30c8\u304b\u3089\u524a\u9664"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1743
    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result p3

    if-nez p3, :cond_2

    sget-object p3, Ljp/melodyfiles/app/MainActivity;->TEXT_EXTS:Ljava/util/Set;

    invoke-static {p2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const/16 p3, 0xf

    const-string v1, "\u30c6\u30ad\u30b9\u30c8\u3068\u3057\u3066\u958b\u304f"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1744
    :cond_2
    const/4 p3, 0x3

    const-string v1, "\u958b\u304f"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1745
    const/4 p3, 0x4

    const-string v1, "\u5171\u6709"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1746
    const/16 p3, 0x8

    const-string v1, "\u30b3\u30d4\u30fc"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1747
    const/16 p3, 0x9

    const-string v1, "\u5207\u308a\u53d6\u308a"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1748
    const/16 p3, 0xa

    const-string v1, "ZIP\u306b\u5727\u7e2e"

    invoke-interface {p1, v0, p3, v0, v1}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1749
    const-string p3, "zip"

    invoke-static {p2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/16 p2, 0xb

    const-string p3, "ZIP\u3092\u5c55\u958b"

    invoke-interface {p1, v0, p2, v0, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1750
    :cond_3
    const/16 p2, 0xc

    const-string p3, "\u3053\u306e\u30d5\u30a9\u30eb\u30c0\u3092\u30d6\u30c3\u30af\u30de\u30fc\u30af"

    invoke-interface {p1, v0, p2, v0, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1751
    const/4 p2, 0x5

    const-string p3, "\u540d\u524d\u3092\u5909\u66f4"

    invoke-interface {p1, v0, p2, v0, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1752
    const/4 p2, 0x6

    const-string p3, "\u524a\u9664"

    invoke-interface {p1, v0, p2, v0, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1753
    const/4 p2, 0x7

    const-string p3, "\u30d7\u30ed\u30d1\u30c6\u30a3"

    invoke-interface {p1, v0, p2, v0, p3}, Landroid/view/ContextMenu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1754
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 2725
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->ftpServer:Ljp/melodyfiles/app/FtpServer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/FtpServer;->stop()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->ftpServer:Ljp/melodyfiles/app/FtpServer;

    .line 2726
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2727
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->releasePlayer()V

    .line 2728
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 2729
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 3

    .line 1302
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    if-eqz p3, :perm_done

    const/4 v0, 0x0

    :perm_loop
    array-length v1, p3

    if-ge v0, v1, :perm_done

    aget v1, p3, v0

    const/4 v2, -0x1

    if-ne v1, v2, :perm_next

    const-string v1, "\u6a29\u9650\u304c\u8a31\u53ef\u3055\u308c\u3066\u3044\u306a\u3044\u305f\u3081\u3001\u4e00\u90e8\u306e\u30d5\u30a1\u30a4\u30eb\u304c\u8868\u793a\u3067\u304d\u307e\u305b\u3093"

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    goto :perm_done

    :perm_next
    add-int/lit8 v0, v0, 0x1

    goto :perm_loop

    :perm_done
    .line 1303
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePermBar()V

    .line 1304
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->loadDir()V

    .line 1305
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 1307
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePermBar()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 12

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x4

    new-array v6, v1, [I

    new-array v7, v1, [Ljava/lang/CharSequence;

    iget v4, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->abTitle:Landroid/widget/TextView;

    if-eqz v0, :ccx_cap_title_done

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v7, v1

    :ccx_cap_title_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    if-eqz v0, :ccx_cap_bc_done

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v7, v1

    :ccx_cap_bc_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :ccx_cap_search_done

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v1

    if-eqz v1, :ccx_cap_search_open

    goto :ccx_cap_search_done

    :ccx_cap_search_open
    or-int/lit8 v5, v5, 0x1

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v7, v1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v1

    if-eqz v1, :ccx_cap_search_done

    or-int/lit8 v5, v5, 0x2

    :ccx_cap_search_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :ccx_cap_dap_done

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :ccx_cap_dap_open

    goto :ccx_cap_dap_done

    :ccx_cap_dap_open

    or-int/lit8 v5, v5, 0x4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    if-eqz v0, :ccx_cap_dap_done

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :ccx_cap_dap_done

    or-int/lit8 v5, v5, 0x20

    :ccx_cap_dap_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    if-eqz v0, :ccx_cap_img_done

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :ccx_cap_img_open

    goto :ccx_cap_img_done

    :ccx_cap_img_open

    or-int/lit8 v5, v5, 0x8

    :ccx_cap_img_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :ccx_cap_txt_done

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :ccx_cap_txt_open

    goto :ccx_cap_txt_done

    :ccx_cap_txt_open

    or-int/lit8 v5, v5, 0x10

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    if-eqz v0, :ccx_cap_txt_done

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v7, v1

    :ccx_cap_txt_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->settingsDialog:Landroid/app/AlertDialog;

    if-eqz v0, :ccx_cap_set_done

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :ccx_cap_set_done

    or-int/lit16 v5, v5, 0x40

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :ccx_cap_set_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->extDialog:Landroid/app/AlertDialog;

    if-eqz v0, :ccx_cap_ext_done

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :ccx_cap_ext_done

    or-int/lit16 v5, v5, 0x80

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :ccx_cap_ext_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :ccx_cap_list_done

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v1

    const/4 v2, 0x0

    aput v1, v6, v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :ccx_cap_list_done

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v1

    const/4 v2, 0x1

    aput v1, v6, v2

    :ccx_cap_list_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :ccx_cap_grid_done

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getFirstVisiblePosition()I

    move-result v1

    const/4 v2, 0x2

    aput v1, v6, v2

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :ccx_cap_grid_done

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v1

    const/4 v2, 0x3

    aput v1, v6, v2

    :ccx_cap_grid_done
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildUi()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyActionBarTheme()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->buildActionBarCustomView()V

    const/4 v1, 0x2

    if-ne v4, v1, :ccx_scr_not_apps

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showApps()V

    goto :ccx_scr_done

    :ccx_scr_not_apps
    if-eqz v4, :ccx_scr_home

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showBrowse()V

    goto :ccx_scr_done

    :ccx_scr_home
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showHome()V

    :ccx_scr_done
    const/4 v11, 0x0

    aget-object v3, v7, v11

    if-eqz v3, :ccx_ttl_done

    invoke-virtual {p0, v3}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    :ccx_ttl_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->breadcrumb:Landroid/widget/TextView;

    if-eqz v0, :ccx_bc_done

    const/4 v11, 0x1

    aget-object v3, v7, v11

    if-eqz v3, :ccx_bc_done

    sget-object v10, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v0, v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    :ccx_bc_done
    const/4 v1, 0x1

    if-eq v4, v1, :ccx_browse_start

    goto :ccx_browse_done

    :ccx_browse_start
    and-int/lit8 v1, v5, 0x1

    if-eqz v1, :ccx_br_search_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->searchBox:Landroid/widget/EditText;

    if-eqz v0, :ccx_br_search_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    const/4 v11, 0x2

    aget-object v3, v7, v11

    if-eqz v3, :ccx_br_search_focus

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :ccx_br_search_focus
    and-int/lit8 v1, v5, 0x2

    if-eqz v1, :ccx_br_search_done

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    :ccx_br_search_done
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshList()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :ccx_br_scroll1_done

    const/4 v11, 0x0

    aget v1, v6, v11

    const/4 v11, 0x1

    aget v2, v6, v11

    invoke-virtual {v0, v1, v2}, Landroid/widget/AbsListView;->setSelectionFromTop(II)V

    :ccx_br_scroll1_done
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imageGrid:Landroid/widget/GridView;

    if-eqz v0, :ccx_br_scroll2_done

    const/4 v11, 0x2

    aget v1, v6, v11

    const/4 v11, 0x3

    aget v2, v6, v11

    invoke-virtual {v0, v1, v2}, Landroid/widget/AbsListView;->setSelectionFromTop(II)V

    :ccx_br_scroll2_done
    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->selectionMode:Z

    if-eqz v1, :ccx_br_sel_done

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->setSelectionBarChrome(Z)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSelectionBar()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->selectionBar:Landroid/widget/LinearLayout;

    if-eqz v0, :ccx_br_selbar_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :ccx_br_selbar_done
    :ccx_br_sel_done
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePasteBar()V

    :ccx_browse_done
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updatePlayerVisibility()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    if-eqz v0, :ccx_pl_done

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateDapInfo()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->nowPlaying:Landroid/widget/TextView;

    if-eqz v0, :ccx_pl_spec

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {v9}, Ljp/melodyfiles/app/AudioInfo;->displayTitle()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v9, v9, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :ccx_pl_title_set

    const-string v9, " \u2014 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget-object v9, v9, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    :ccx_pl_title_set
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :ccx_pl_spec
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {v0}, Ljp/melodyfiles/app/AudioInfo;->specLine()Ljava/lang/String;

    move-result-object v8

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {v0}, Ljp/melodyfiles/app/AudioInfo;->isHiRes()Z

    move-result v1

    if-eqz v1, :ccx_pl_spec_bitrate

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v8, " \u2605Hi-Res"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :ccx_pl_spec_bitrate
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->currentInfo:Ljp/melodyfiles/app/AudioInfo;

    iget v1, v0, Ljp/melodyfiles/app/AudioInfo;->bitrate:I

    if-lez v1, :ccx_pl_spec_set

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v8, "  "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    div-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v8, "kbps"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :ccx_pl_spec_set
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->nowSpec:Landroid/widget/TextView;

    if-eqz v0, :ccx_pl_seek

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :ccx_pl_seek
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :ccx_pl_done

    :try_start_ccx
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    if-eqz v3, :ccx_dur2

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setMax(I)V

    :ccx_dur2
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    if-eqz v3, :ccx_pos

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setMax(I)V

    :ccx_pos
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->seekBar:Landroid/widget/SeekBar;

    if-eqz v3, :ccx_pos2

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    :ccx_pos2
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity;->dapSeek:Landroid/widget/SeekBar;

    if-eqz v3, :ccx_playing

    invoke-virtual {v3, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    :ccx_playing
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/MainActivity;->setPlayUi(Z)V
    :try_end_ccx
    .catch Ljava/lang/Exception; {:try_start_ccx .. :try_end_ccx} :ccx_catch

    goto :ccx_pl_done

    :ccx_catch
    move-exception v0

    :ccx_pl_done
    and-int/lit8 v1, v5, 0x4

    if-eqz v1, :ccx_ov_dap_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :ccx_ov_dap_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    and-int/lit8 v1, v5, 0x20

    if-eqz v1, :ccx_ov_dap_sync

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->dapKeepOn:Landroid/widget/CheckBox;

    if-eqz v0, :ccx_ov_dap_sync

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    :ccx_ov_dap_sync
    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->applyKeepScreenOn()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateDapInfo()V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->updateSignalPath()V

    :ccx_ov_dap_done
    and-int/lit8 v1, v5, 0x8

    if-eqz v1, :ccx_ov_img_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->imagePanel:Landroid/widget/FrameLayout;

    if-eqz v0, :ccx_ov_img_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showViewerImage()V

    :ccx_ov_img_done
    and-int/lit8 v1, v5, 0x10

    if-eqz v1, :ccx_ov_txt_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :ccx_ov_txt_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textEditorName:Landroid/widget/TextView;

    if-eqz v0, :ccx_ov_txt_edit

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity;->textEditorFile:Ljava/io/File;

    if-eqz v1, :ccx_ov_txt_edit

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :ccx_ov_txt_edit
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->textEditorEdit:Landroid/widget/EditText;

    if-eqz v0, :ccx_ov_txt_done

    const/4 v11, 0x3

    aget-object v3, v7, v11

    if-eqz v3, :ccx_ov_txt_done

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :ccx_ov_txt_done
    and-int/lit16 v1, v5, 0xc0

    if-eqz v1, :ccx_dlg_done

    new-instance v1, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;

    invoke-direct {v1, p0, v5}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;-><init>(Ljp/melodyfiles/app/MainActivity;I)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :ccx_dlg_now

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :ccx_dlg_now

    const-wide/16 v3, 0xc8

    invoke-virtual {v2, v1, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :ccx_dlg_done

    :ccx_dlg_now
    invoke-virtual {v1}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;->run()V

    :ccx_dlg_done
    iget v1, p0, Ljp/melodyfiles/app/MainActivity;->viewMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :ccx_scan_done

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->modeLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity;->scanning:Z

    if-eqz v1, :ccx_scan_hide

    const-string v1, "\u30b9\u30ad\u30e3\u30f3\u4e2d\u3067\u3059\u3002\u5927\u304d\u306a\u30b9\u30c8\u30ec\u30fc\u30b8\u3067\u306f\u5c11\u3057\u6642\u9593\u304c\u304b\u304b\u308a\u307e\u3059"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :ccx_scan_done

    :ccx_scan_hide
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :ccx_scan_done
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->suppressNavAnim:Z

    return-void
.end method

.method synthetic lambda$onConfigurationChanged$224$jp-melodyfiles-app-MainActivity(I)V
    .locals 1

    and-int/lit16 v0, p1, 0x80

    if-eqz v0, :ccxl_ext_done

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showExtensionsDialog()V

    goto :ccxl_done

    :ccxl_ext_done
    and-int/lit16 v0, p1, 0x40

    if-eqz v0, :ccxl_done

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->showSettingsDialog()V

    :ccxl_done
    return-void
.end method

.method private applyDarkToBox(Landroid/widget/LinearLayout;)V
    .locals 1

    if-eqz p1, :atb_done

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity;->darkMode:Z

    if-eqz v0, :atb_done

    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity;->applyDarkTree(Landroid/view/View;)V

    :atb_done
    return-void
.end method

.method private dismissListDialog()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity;->listDialog:Landroid/app/AlertDialog;

    if-eqz v0, :dld_done

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :dld_done

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :dld_done
    return-void
.end method

.method private showPlaylistListDialog()V
    .locals 9

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x10

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity;->playlistListBox:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "＋ 新規プレイリスト"

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->btnLight(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->darkBtnStroke(Landroid/widget/Button;)V

    new-instance v4, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda50;

    invoke-direct {v4, p0}, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda50;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshPlaylists()V

    new-instance v8, Landroid/app/AlertDialog$Builder;

    invoke-direct {v8, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "プレイリスト"

    invoke-virtual {v8, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v8, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v4, "閉じる"

    const/4 v5, 0x0

    invoke-virtual {v8, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v8}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v8

    iput-object v8, p0, Ljp/melodyfiles/app/MainActivity;->listDialog:Landroid/app/AlertDialog;

    invoke-direct {p0, v8}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v8}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    return-void
.end method

.method private showBookmarkListDialog()V
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/melodyfiles/app/MainActivity;->bookmarkListBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x10

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/ScrollView;->setPadding(IIII)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/MainActivity;->refreshBookmarks()V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "お気に入り"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const-string v3, "閉じる"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    iput-object v2, p0, Ljp/melodyfiles/app/MainActivity;->listDialog:Landroid/app/AlertDialog;

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->applyDialogShape(Landroid/app/AlertDialog;)V

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/MainActivity;->applyDarkDialogFrame(Landroid/app/AlertDialog;)V

    return-void
.end method
