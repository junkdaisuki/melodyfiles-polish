.class Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;
.super Landroid/widget/BaseAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImageGridAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method private constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    .line 2956
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/MainActivity$1;)V
    .locals 0

    .line 2956
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    return-void
.end method

.method private gridName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-eqz p1, :gn_done

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xf

    if-gt v0, v1, :gn_long

    return-object p1

    :gn_long
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gtz v0, :gn_split

    return-object p1

    :gn_split
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0xf

    if-gt v0, v2, :gn_trunc

    goto :gn_join

    :gn_trunc
    const/4 v0, 0x0

    const/16 v2, 0xe

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :gn_join
    return-object v1

    :gn_done
    return-object p1
.end method

.method private gridPngIdFor(Ljava/lang/String;)I
    .locals 2

    const-string v0, "flac"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "wav"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "mp3"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "m4a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "aac"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "ogg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "opus"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "aif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "aiff"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "alac"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "mka"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "wma"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "dsf"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "dff"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_audio

    const-string v0, "jpg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "jpeg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "png"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "gif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "bmp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "webp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "heic"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "heif"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "svg"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_image

    const-string v0, "mp4"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "mkv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "avi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "mov"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "webm"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "3gp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "wmv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "flv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "m4v"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_video

    const-string v0, "pdf"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_pdf

    const-string v0, "apk"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_apk

    const-string v0, "zip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "rar"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "7z"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "gz"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "tar"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "bz2"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "xz"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "lzh"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_archive

    const-string v0, "doc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "docx"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "xls"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "xlsx"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "ppt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "pptx"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "txt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "md"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "csv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "rtf"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "odt"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "ods"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "odp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "epub"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "lrc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "m3u"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "m3u8"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "log"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "json"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "xml"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const-string v0, "ini"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :gid_doc

    const/4 v0, 0x0

    return v0

    :gid_audio
    const v0, 0x7f020021

    return v0

    :gid_image
    const v0, 0x7f020025

    return v0

    :gid_video
    const v0, 0x7f020027

    return v0

    :gid_pdf
    const v0, 0x7f020026

    return v0

    :gid_apk
    const v0, 0x7f02001f

    return v0

    :gid_archive
    const v0, 0x7f020020

    return v0

    :gid_doc
    const v0, 0x7f020022

    return v0

.end method

.method private gridNormExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :gne_done

    const-string v0, "( \\(\\d+\\))+$"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :gne_done
    return-object p1
.end method

.method private gridExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :ge_null

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xf

    if-gt v0, v1, :ge_long

    goto :ge_null

    :ge_long
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-gtz v0, :ge_has

    goto :ge_null

    :ge_has
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :ge_null
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 2957
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 2958
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 2959
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    :try_start_0
    invoke-direct {p0, p1, p2, p3}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->getViewInner(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_grid

    return-object v0

    :catch_grid
    move-exception v0

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\ud83d\udcc4"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x42000000    # 32.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method private getViewInner(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 12

    .line 2962
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    const/16 v11, 0x70

    invoke-static {v0, v11}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v11

    instance-of v3, p3, Landroid/widget/GridView;

    if-eqz v3, :grid_thumb_size_ready

    move-object v3, p3

    check-cast v3, Landroid/widget/GridView;

    invoke-virtual {v3}, Landroid/widget/GridView;->getColumnWidth()I

    move-result v3

    if-lez v3, :grid_thumb_size_ready

    const/16 v4, 0xc

    invoke-static {v0, v4}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v4

    sub-int v3, v3, v4

    if-lez v3, :grid_thumb_size_ready

    move v11, v3

    :grid_thumb_size_ready
    .line 2963
    instance-of v2, p2, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_cell_new

    check-cast p2, Landroid/widget/LinearLayout;

    move-object v2, p2

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    goto :goto_cell_ready

    :cond_cell_new
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v5, 0x38

    invoke-static {v0, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v5

    add-int v5, v5, v11

    new-instance v3, Landroid/widget/AbsListView$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v5}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_cell_ready
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v5, 0x38

    invoke-static {v0, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v5

    add-int v5, v5, v11

    new-instance v3, Landroid/widget/AbsListView$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v5}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0x38

    invoke-static {v0, v3}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v3

    add-int v3, v3, v11

    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    const/4 v3, 0x6

    invoke-static {v0, v3}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v3

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 2965
    :try_start_icon
    invoke-static {v1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->gridNormExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->gridPngIdFor(Ljava/lang/String;)I

    move-result v6

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :grid_thumb_file

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->audioGroupLabel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_gicon_thumb_done

    goto :grid_thumb_get

    :grid_thumb_file
    const v4, 0x7f020025

    if-eq v6, v4, :grid_thumb_get

    const v4, 0x7f020027

    if-ne v6, v4, :cond_gicon_thumb_done

    :grid_thumb_get
    invoke-static {v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$2200(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v3

    :cond_gicon_thumb_done
    if-eqz v3, :cond_gicon_drawable

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setCropToPadding(Z)V

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v6, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    :cond_gicon_drawable
    const/4 v5, 0x0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_gicon_file

    invoke-static {v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$3900(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    goto :cond_gicon_have

    :cond_gicon_file
    const-string v4, "apk"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_gicon_byid

    invoke-static {v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$4000(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_gicon_byid

    goto :cond_gicon_have

    :cond_gicon_byid
    if-eqz v6, :cond_gicon_have

    invoke-static {v0, v6}, Ljp/melodyfiles/app/MainActivity;->access$4020(Ljp/melodyfiles/app/MainActivity;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    :cond_gicon_have
    if-eqz v5, :cond_icon_text

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v6, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    :cond_icon_text
    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$4010(Ljp/melodyfiles/app/MainActivity;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_icon_emoji

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v6, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    :cond_icon_emoji
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\ud83d\udcc4"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v6, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_icon
    .line 2970
    :goto_name
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :gridbadge_done

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v6, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2300(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v3

    if-eqz v3, :gridcat_badge

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2400(Ljp/melodyfiles/app/MainActivity;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :gridcat_badge

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v3

    if-eqz v3, :gridbadge_light

    const/16 v6, -0x4d00

    const/high16 v7, -0x1000000

    goto :gridbadge_colors

    :gridbadge_light
    const v6, -0xff7685

    invoke-static {v6}, Ljp/melodyfiles/app/MainActivity;->matPrimary(I)I

    move-result v6

    const/4 v7, -0x1

    :gridbadge_colors
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v8, 0x7f02003a

    invoke-static {v8}, Ljp/melodyfiles/app/MainActivity;->iconIdV2(I)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setColorFilter(I)V

    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v8, 0x5

    invoke-static {v0, v8}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v8

    invoke-virtual {v4, v8, v8, v8, v8}, Landroid/view/View;->setPadding(IIII)V

    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v8, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    invoke-virtual {v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v8, 0x18

    invoke-static {v0, v8}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v8

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x35

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/4 v8, 0x2

    invoke-static {v0, v8}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v8

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :gridwrap_done

    :gridcat_badge
    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->audioGroupLabel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :gridwrap_done

    const v8, 0x7f02003b

    invoke-virtual {v0}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :gridcat_icon_ready

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u52d5\u753b"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :gridcat_not_video

    const v8, 0x7f02003d

    goto :gridcat_icon_ready

    :gridcat_not_video
    const-string v4, "\u30aa\u30fc\u30c7\u30a3\u30aa"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :gridcat_audio

    const-string v4, "\u97f3\u6e90"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :gridcat_icon_ready

    :gridcat_audio
    const v8, 0x7f02003c

    :gridcat_icon_ready
    invoke-static {v8}, Ljp/melodyfiles/app/MainActivity;->iconIdV2(I)I

    move-result v8

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v3

    if-eqz v3, :gridcat_bg_light

    const v3, -0xefeff0

    goto :gridcat_bg_set

    :gridcat_bg_light
    const v3, -0x111112

    :gridcat_bg_set
    invoke-virtual {v4, v3}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v8, 0x2

    invoke-static {v0, v8}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v8

    invoke-virtual {v4, v8, v8, v8, v8}, Landroid/view/View;->setPadding(IIII)V

    const/16 v8, 0x18

    invoke-static {v0, v8}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v8

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x55

    iput v8, v6, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v5, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :gridwrap_done
    const/4 v3, 0x0

    invoke-virtual {v2, v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :gridbadge_done
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->gridName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->audioGroupLabel(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :grid_name_set

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v5, " "

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :grid_name_set
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->gridExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v9, :grid_ext_check

    const-string v6, ""

    goto :gn_single

    :grid_ext_check
    if-eqz v6, :gn_ext_empty

    goto :gn_single

    :gn_ext_empty
    const-string v6, ""

    :gn_single
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    :gn_ellipsize
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v5

    if-eqz v5, :cond_name_light

    const v7, -0xa0a0b

    goto :goto_name_color

    :cond_name_light
    const v7, -0xdededf

    :goto_name_color
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    const/16 v5, 0x16

    invoke-static {v0, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v5

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    const/16 v5, 0x16

    invoke-static {v0, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v5

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :gn_ext_done

    .line 2974
    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2300(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_bg_normal

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2400(Ljp/melodyfiles/app/MainActivity;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_bg_normal

    const v4, -0xd95966

    invoke-static {v4}, Ljp/melodyfiles/app/MainActivity;->matSecContainer(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v5, 0x10

    invoke-virtual {v0, v2, v4, v5}, Ljp/melodyfiles/app/MainActivity;->materialRowBg(Landroid/view/View;II)V

    goto :goto_return

    :cond_bg_normal
    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_bg_light

    const v4, -0xefeff0

    goto :goto_bg_set

    :cond_bg_light
    const v4, -0x111112

    :goto_bg_set
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v5, 0x10

    invoke-virtual {v0, v2, v4, v5}, Ljp/melodyfiles/app/MainActivity;->materialRowBg(Landroid/view/View;II)V

    :goto_return
    return-object v2

    :catch_icon
    move-exception v3

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$4010(Ljp/melodyfiles/app/MainActivity;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :catch_icon_emoji

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v6, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v6, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    :catch_icon_emoji
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\ud83d\udcc4"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v6, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    .catch Ljava/lang/Throwable; {:try_start_icon .. :try_end_icon} :catch_icon
.end method
