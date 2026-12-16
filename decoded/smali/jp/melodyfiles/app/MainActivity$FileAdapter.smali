.class Ljp/melodyfiles/app/MainActivity$FileAdapter;
.super Landroid/widget/BaseAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FileAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method private constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    .line 3063
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/MainActivity$1;)V
    .locals 0

    .line 3063
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity$FileAdapter;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    return-void
.end method

.method private infoFor(Ljava/io/File;)Ljp/melodyfiles/app/AudioInfo;
    .locals 2

    .line 3190
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$3700(Ljp/melodyfiles/app/MainActivity;)Ljava/util/Map;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$3400(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 3191
    :goto_0
    if-ltz v1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$3500(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$3500(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/AudioInfo;

    return-object v0

    .line 3192
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private listNormExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    const-string v0, "( \\(\\d+\\))+$"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private listPngIdFor(Ljava/lang/String;)I
    .locals 2

    const-string v0, "apk"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "mp4"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "mkv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "avi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "mov"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "webm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "3gp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "wmv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "flv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "m4v"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v0, "pdf"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v0, "zip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "rar"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "7z"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "gz"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "tar"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "bz2"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "xz"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "lzh"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v0, "doc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "docx"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "xls"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "xlsx"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "ppt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "pptx"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "txt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "md"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "csv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "rtf"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "odt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "ods"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "odp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "epub"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "lrc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "m3u"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "m3u8"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "log"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "json"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "xml"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v0, "ini"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const v0, 0x7f020023

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    const v0, 0x7f020027

    return v0

    :cond_2
    const v0, 0x7f020026

    return v0

    :cond_3
    const v0, 0x7f020020

    return v0

    :cond_4
    const v0, 0x7f020022

    return v0
.end method

.method private parentOf(Ljava/io/File;)Ljava/io/File;
    .locals 1

    .line 3185
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 3186
    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    return-object p1
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 3064
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 3065
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 3066
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 17

    .line 3069
    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v2}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 3070
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v3}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v3

    .line 3071
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v4, :cond_0

    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_0

    :cond_0
    move v4, v5

    .line 3072
    :goto_0
    iget-object v7, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v7}, Ljp/melodyfiles/app/MainActivity;->access$2300(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v7

    if-eqz v7, :cond_1

    iget-object v7, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v7}, Ljp/melodyfiles/app/MainActivity;->access$2400(Ljp/melodyfiles/app/MainActivity;)Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move v7, v6

    goto :goto_1

    :cond_1
    move v7, v5

    .line 3073
    :goto_1
    move-object/from16 v9, p2

    if-eqz v9, :cond_2

    instance-of v10, v9, Landroid/widget/LinearLayout;

    if-eqz v10, :cond_2

    move-object v8, v9

    check-cast v8, Landroid/widget/LinearLayout;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->removeAllViews()V

    goto :goto_2

    :cond_2
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3074
    :goto_2
    const/4 v15, 0x0

    int-to-float v15, v15

    invoke-virtual {v8, v15}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v8, v15}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x10

    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v8, v5, v5, v5, v5}, Landroid/view/View;->setPadding(IIII)V

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v10, 0x34

    invoke-virtual {v9}, Ljp/melodyfiles/app/MainActivity;->materialModeOn()Z

    move-result v11

    if-eqz v11, :cond_material_minheight

    const/16 v10, 0x30

    :cond_material_minheight
    invoke-static {v9, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/view/View;->setMinimumHeight(I)V

    .line 3075
    if-eqz v7, :cond_4

    if-eqz v3, :cond_3

    const v10, -0xffb2c0

    goto :goto_3

    :cond_3
    const v10, -0x4d2025

    invoke-static {v10}, Ljp/melodyfiles/app/MainActivity;->matSecContainer(I)I

    move-result v10

    goto :goto_3

    .line 3076
    :cond_4
    if-eqz v3, :cond_5

    const/high16 v10, -0x1000000

    goto :goto_3

    :cond_5
    const/4 v10, -0x1

    .line 3075
    :goto_3
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v12, 0xc

    invoke-virtual {v11, v8, v10, v12}, Ljp/melodyfiles/app/MainActivity;->materialRowBg(Landroid/view/View;II)V

    .line 3079
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v10}, Ljp/melodyfiles/app/MainActivity;->access$2600(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v10

    const/16 v11, -0x4d00

    const/16 v12, 0xc

    if-eqz v10, :cond_9

    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v10}, Ljp/melodyfiles/app/MainActivity;->access$2700(Ljp/melodyfiles/app/MainActivity;)I

    move-result v10

    if-lez v10, :cond_9

    if-eqz v4, :cond_9

    .line 3080
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v10, v2}, Ljp/melodyfiles/app/MainActivity;->access$2800(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    .line 3081
    nop

    .line 3082
    if-lez v1, :cond_6

    .line 3083
    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v13}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v13

    sub-int/2addr v1, v6

    invoke-interface {v13, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 3084
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v13

    if-nez v13, :cond_6

    invoke-static {v1}, Ljp/melodyfiles/app/AudioUtil;->isAudio(Ljava/io/File;)Z

    move-result v13

    if-eqz v13, :cond_6

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    .line 3085
    invoke-static {v13, v1}, Ljp/melodyfiles/app/MainActivity;->access$2800(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    move v1, v5

    goto :goto_4

    .line 3087
    :cond_6
    move v1, v6

    :goto_4
    if-eqz v1, :cond_9

    .line 3089
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$2700(Ljp/melodyfiles/app/MainActivity;)I

    move-result v1

    if-ne v1, v6, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\ud83d\udcbf "

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 3090
    :cond_7
    iget-object v1, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$2700(Ljp/melodyfiles/app/MainActivity;)I

    move-result v1

    const/4 v13, 0x2

    if-ne v1, v13, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\ud83c\udfa4 "

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 3091
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\ud83d\udcc1 "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->parentOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3092
    :goto_5
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/high16 v13, 0x41500000    # 13.0f

    invoke-static {v10, v1, v13, v11}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 3093
    const v10, -0xefeff0

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 3094
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v10, v12}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v10

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v14, 0x7

    invoke-static {v13, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v13

    iget-object v15, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v15, v12}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v15

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    invoke-virtual {v1, v10, v13, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3095
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3099
    :cond_9
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v1, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3100
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3101
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v10, 0xa

    invoke-static {v9, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v13, 0x4

    invoke-virtual {v10}, Ljp/melodyfiles/app/MainActivity;->materialModeOn()Z

    move-result v11

    if-eqz v11, :cond_material_rowpad

    const/4 v13, 0x3

    :cond_material_rowpad
    invoke-static {v10, v13}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v10

    iget-object v14, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v14, v12}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    iget-object v15, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v15, v13}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v13

    invoke-virtual {v1, v9, v10, v14, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3102
    const/16 v9, 0x10

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v10, 0x28

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v13, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v13

    invoke-direct {v7, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3115
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v12}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3116
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_a

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v9, v2}, Ljp/melodyfiles/app/MainActivity;->audioGroupLabel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cat_dir_folder

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v13, 0x48

    const/16 v10, 0xc

    invoke-static {v9, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v10

    invoke-virtual {v1, v5, v5, v10, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    :cat_dir_size_done
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    move v10, v13

    invoke-static {v9, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;


    invoke-static {v10, v13}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v10

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v10, 0x8

    invoke-static {v9, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v2}, Ljp/melodyfiles/app/MainActivity;->access$2200(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v11

    if-eqz v11, :cat_dir_no_thumb

    new-instance v10, Landroid/widget/ImageView;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v10, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    :cat_dir_badge
    new-instance v13, Landroid/widget/FrameLayout;

    invoke-direct {v13, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v11, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v14

    const-string v15, "\u52d5\u753b"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cat_badge_audio_check

    const v14, 0x7f02000a

    goto :cat_badge_icon_done

    :cat_badge_audio_check
    invoke-virtual {v9}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v14

    const-string v15, "\u30aa\u30fc\u30c7\u30a3\u30aa"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cat_badge_image

    const v14, 0x7f020004

    goto :cat_badge_icon_done

    :cat_badge_image
    const v14, 0x7f020008

    :cat_badge_icon_done
    invoke-static {v14}, Ljp/melodyfiles/app/MainActivity;->iconIdV2(I)I

    move-result v14

    invoke-virtual {v10, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    if-eqz v3, :cat_badge_light

    const v14, -0xcccccd

    goto :cat_badge_bg_done

    :cat_badge_light
    const v14, -0xa0a0b

    :cat_badge_bg_done
    invoke-virtual {v10, v14}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    const/4 v14, 0x2

    invoke-static {v9, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    invoke-virtual {v10, v14, v14, v14, v14}, Landroid/view/View;->setPadding(IIII)V

    const/16 v14, 0x14

    invoke-static {v9, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x55

    iput v14, v11, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v13, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_b

    :cat_dir_no_thumb
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2600(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v9

    if-eqz v9, :cat_dir_folder_icon

    new-instance v10, Landroid/widget/FrameLayout;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v10, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v9, -0xe4e4e5

    const v14, -0x1000000

    if-nez v3, :cat_note_colors

    const v9, -0x27e4a0

    const/4 v14, -0x1

    :cat_note_colors
    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const-string v13, "\u266a"

    const/high16 v15, 0x41a00000    # 20.0f

    invoke-static {v12, v13, v9, v14, v15}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v9

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v14, 0x30

    invoke-static {v13, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v13

    invoke-direct {v11, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v13, 0x11

    iput v13, v11, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v10, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_b

    :cat_dir_folder_icon
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$3000(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v13

    const v14, 0x3fd9999a    # 1.7f

    invoke-virtual {v13, v14}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v13, v14}, Landroid/view/View;->setScaleY(F)V

    const/16 v14, 0x28

    invoke-static {v9, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    const/16 v15, 0x22

    invoke-static {v9, v15}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v15

    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x11

    iput v14, v11, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v10, v13, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_b

    :cat_dir_folder
    .line 3117
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v10, 0x28

    invoke-static {v9, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v13, 0x22

    invoke-static {v10, v13}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v10

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3118
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v12}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3119
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$3000(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v9

    invoke-virtual {v1, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3120
    goto/16 :goto_b

    :cond_a
    const v9, -0xe4e4e5

    if-eqz v4, :cond_f

    .line 3121
    new-instance v12, Landroid/widget/FrameLayout;

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v12, v13}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 3122
    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    if-eqz v3, :cond_b

    goto :goto_6

    :cond_b
    const v9, -0x27e4a0

    .line 3123
    :goto_6
    if-eqz v3, :cond_c

    move v14, v11

    goto :goto_7

    :cond_c
    const/4 v14, -0x1

    .line 3122
    :goto_7
    const-string v15, "\u266a"

    const/high16 v11, 0x41880000    # 17.0f

    invoke-static {v13, v15, v9, v14, v11}, Ljp/melodyfiles/app/Ui;->badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;

    move-result-object v9

    .line 3124
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v13, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v13

    iget-object v14, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v14, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    invoke-direct {v11, v13, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3125
    new-instance v9, Landroid/widget/ImageView;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v9, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 3126
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 3127
    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v11}, Ljp/melodyfiles/app/MainActivity;->access$2600(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v11

    if-eqz v11, :cond_d

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v11}, Ljp/melodyfiles/app/MainActivity;->access$2700(Ljp/melodyfiles/app/MainActivity;)I

    move-result v11

    if-lez v11, :cond_d

    .line 3128
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "grp:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v13, v2}, Ljp/melodyfiles/app/MainActivity;->access$2800(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_8

    .line 3129
    :cond_d
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    .line 3130
    :goto_8
    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v13, v2, v11}, Ljp/melodyfiles/app/MainActivity;->access$3100(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 3131
    if-eqz v11, :cond_e

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 3132
    :cond_e
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v13, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v13

    iget-object v14, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v14, v10}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v10

    invoke-direct {v11, v13, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3133
    invoke-virtual {v1, v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3134
    goto/16 :goto_b

    :cond_f
    invoke-static {}, Ljp/melodyfiles/app/MainActivity;->access$3200()Ljava/util/Set;

    move-result-object v10

    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->listNormExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_13

    .line 3135
    new-instance v10, Landroid/widget/ImageView;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v10, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 3136
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 3137
    if-eqz v3, :cond_10

    goto :goto_9

    :cond_10
    const v9, -0x111112

    :goto_9
    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 3138
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v2}, Ljp/melodyfiles/app/MainActivity;->access$2200(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 3139
    if-eqz v9, :cond_11

    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_a

    :cond_11
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v2}, Ljp/melodyfiles/app/MainActivity;->access$3900(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-eqz v9, :cond_12

    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    sget-object v11, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setBackgroundColor(I)V

    .line 3140
    :cond_12
    :goto_a
    invoke-virtual {v1, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3141
    goto :goto_b

    :cond_13
    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->listNormExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "apk"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_14

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v2}, Ljp/melodyfiles/app/MainActivity;->access$4000(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-eqz v9, :cond_14

    new-instance v10, Landroid/widget/ImageView;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v10, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v11, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b

    .line 3142
    :cond_14
    invoke-static {v2}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->listNormExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->listPngIdFor(Ljava/lang/String;)I

    move-result v11

    if-eqz v11, :cond_15

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v11}, Ljp/melodyfiles/app/MainActivity;->access$4020(Ljp/melodyfiles/app/MainActivity;I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    if-eqz v9, :cond_15

    new-instance v10, Landroid/widget/ImageView;

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v10, v11}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v11, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v10, v9}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b

    :cond_15
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v2, v3}, Ljp/melodyfiles/app/MainActivity;->access$3300(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;Z)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v1, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3145
    :goto_b
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3146
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v7, v5}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 3147
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    if-eqz v3, :cond_16

    const v11, -0xd0d0e

    goto :goto_c

    :cond_16
    const v11, -0xdededf

    :goto_c
    const/high16 v12, 0x41700000    # 15.0f

    invoke-static {v9, v10, v12, v11}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    .line 3148
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3149
    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 3150
    iget-object v10, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const v11, -0x555556

    if-eqz v3, :cond_17

    move v12, v11

    goto :goto_d

    :cond_17
    const v12, -0x8a8a8b

    :goto_d
    const-string v13, ""

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v10, v13, v14, v12}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    const/4 v14, 0x2

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 3151
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3152
    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x50

    invoke-virtual {v14, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v14, v5}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    const/high16 v15, 0x3f800000    # 1.0f

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v11, v5, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const-string v13, ""

    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v11, v13, v15, v12}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v11

    const v13, 0x800055

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v15, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v13, 0x8

    invoke-static {v15, v13}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v13

    invoke-virtual {v11, v13, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v15, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v12, 0x3

    invoke-static {v13, v12}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v12

    const/4 v12, 0x0

    iput v12, v15, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v14, v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v13, ""

    if-eqz v3, :mf416_name_light

    const v11, -0xd0d0e

    goto :mf416_name_done

    :mf416_name_light
    const v11, -0xdededf

    :mf416_name_done
    invoke-virtual {v10, v9}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 3153
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3155
    new-instance v7, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy/MM/dd HH:mm"

    sget-object v12, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-direct {v7, v9, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 3156
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_1a

    iget-object v4, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v4, v2}, Ljp/melodyfiles/app/MainActivity;->audioGroupLabel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_18

    const-string v4, ""

    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 3157
    :cond_18
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u30d5\u30a9\u30eb\u30c0"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/util/Date;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    invoke-direct {v5, v12, v13}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    const-string v2, ""

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3158
    :goto_e
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    if-eqz v3, :cond_19

    goto :goto_f

    :cond_19
    const v11, -0x424243

    :goto_f
    const-string v3, "\u203a"

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v2, v3, v4, v11}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    goto/16 :goto_14

    .line 3159
    :cond_1a
    const-string v3, "  "

    if-eqz v4, :cond_21

    .line 3160
    invoke-direct {v0, v2}, Ljp/melodyfiles/app/MainActivity$FileAdapter;->infoFor(Ljava/io/File;)Ljp/melodyfiles/app/AudioInfo;

    move-result-object v4

    .line 3161
    nop

    .line 3162
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2600(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v9

    if-eqz v9, :cond_1b

    if-eqz v4, :cond_1b

    .line 3163
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Ljp/melodyfiles/app/AudioInfo;->specLine()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-wide v11, v4, Ljp/melodyfiles/app/AudioInfo;->durationMs:J

    invoke-static {v11, v12}, Ljp/melodyfiles/app/AudioUtil;->formatDuration(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 3164
    iget-object v11, v4, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1c

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, v4, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_10

    .line 3166
    :cond_1b
    move-object v9, v13

    :cond_1c
    :goto_10
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const-string v14, "size"

    invoke-static {v12, v14}, Ljp/melodyfiles/app/MainActivity;->access$3800(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1d

    iget-object v12, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v12, v2}, Ljp/melodyfiles/app/MainActivity;->remoteDisplaySize(Ljava/io/File;)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    goto :goto_11

    :cond_1d
    move-object v3, v11

    :goto_11
    new-instance v11, Ljava/util/Date;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    invoke-direct {v11, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    const-string v2, ""

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 3167
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const-string v11, "info"

    invoke-static {v3, v11}, Ljp/melodyfiles/app/MainActivity;->access$3800(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1e

    move-object v9, v13

    :cond_1e
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1f

    goto :goto_12

    :cond_1f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\n"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_12
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3166
    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3168
    iget-object v2, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v2}, Ljp/melodyfiles/app/MainActivity;->access$2600(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v2

    if-eqz v2, :cond_20

    if-eqz v4, :cond_20

    invoke-virtual {v4}, Ljp/melodyfiles/app/AudioInfo;->isHiRes()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 3169
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3170
    const-string v3, "Hi-Res"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3171
    const/high16 v3, 0x41100000    # 9.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3172
    const/16 v3, -0x4d00

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3173
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v4, 0x5

    invoke-static {v3, v4}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v3

    iget-object v7, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v7, v6}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v7

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v4}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v4

    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9, v6}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v6

    invoke-virtual {v2, v3, v7, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3174
    iget-object v3, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/high16 v4, 0x40800000    # 4.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/16 v7, -0x4d00

    invoke-static {v3, v5, v7, v4, v6}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3175
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3177
    :cond_20
    goto :goto_14

    .line 3178
    :cond_21
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const-string v12, "size"

    invoke-static {v11, v12}, Ljp/melodyfiles/app/MainActivity;->access$3800(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_22

    iget-object v11, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v11, v2}, Ljp/melodyfiles/app/MainActivity;->remoteDisplaySize(Ljava/io/File;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljp/melodyfiles/app/AudioUtil;->formatSize(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    goto :goto_13

    :cond_22
    move-object v3, v4

    :goto_13
    new-instance v4, Ljava/util/Date;

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-direct {v4, v5, v6}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v7, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    const-string v2, ""

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3180
    :goto_14
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v11

    move/from16 v12, p1

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/File;

    new-instance v12, Ljava/text/SimpleDateFormat;

    const-string v13, "yyyy/MM/dd HH:mm"

    sget-object v14, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-direct {v12, v13, v14}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v13, Ljava/util/Date;

    invoke-virtual {v11}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    invoke-direct {v13, v14, v15}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v12, v13}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v12

    check-cast v12, Landroid/view/ViewGroup;

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move/from16 v11, p1

    invoke-virtual {v9, v10, v11}, Ljp/melodyfiles/app/MainActivity;->searchResultDecor(Landroid/widget/TextView;I)V

    iget-object v13, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v13}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v13

    move/from16 v11, p1

    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/io/File;

    invoke-virtual {v9, v13}, Ljp/melodyfiles/app/MainActivity;->audioGroupLabel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cat_count_done

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v15, 0x41600000    # 14.0f

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v10}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v13

    check-cast v13, Landroid/view/ViewGroup;

    invoke-virtual {v13, v12}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/16 v11, 0x8

    invoke-virtual {v13, v11}, Landroid/view/View;->setVisibility(I)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v13, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0x10

    iput v11, v13, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v11, 0x8

    invoke-static {v9, v11}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v11

    iput v11, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cat_count_done
    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2300(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v10

    if-eqz v10, :cond_24

    move/from16 v10, p1

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/File;

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2400(Ljp/melodyfiles/app/MainActivity;)Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_24

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v10

    if-eqz v10, :cond_23

    const/16 v11, -0x4d00

    const/high16 v12, -0x1000000

    goto :goto_15

    :cond_23
    const v11, -0xff7685

    invoke-static {v11}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v11

    const/4 v12, -0x1

    :goto_15
    new-instance v13, Landroid/widget/ImageView;

    invoke-direct {v13, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v14, 0x7f02003a

    invoke-static {v14}, Ljp/melodyfiles/app/MainActivity;->iconIdV2(I)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v13, v12}, Landroid/widget/ImageView;->setColorFilter(I)V

    sget-object v14, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v13, v14}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v14, 0x5

    invoke-static {v9, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    invoke-virtual {v13, v14, v14, v14, v14}, Landroid/view/View;->setPadding(IIII)V

    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v15, 0x1

    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v14, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v14, 0x1a

    invoke-static {v9, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0x8

    invoke-static {v9, v14}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v14

    iput v14, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_24
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3181
    iget-object v9, v0, Ljp/melodyfiles/app/MainActivity$FileAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-static {v9}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v11

    if-eqz v11, :cond_25

    const v12, -0xb2b2b3

    goto :goto_16

    :cond_25
    const v12, -0x575758

    :goto_16
    invoke-virtual {v10, v12}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v11, 0x0

    invoke-static {v9, v11}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v11

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v8
.end method
