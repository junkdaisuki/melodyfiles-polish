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
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :gn_done
    return-object p1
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
    .locals 9

    .line 2962
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2000(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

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

    new-instance v3, Landroid/widget/AbsListView$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/AbsListView$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_cell_ready
    const/4 v3, 0x6

    invoke-static {v0, v3}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v3

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 2965
    :try_start_icon
    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_icon_done

    sget-object v4, Ljp/melodyfiles/app/MainActivity;->IMAGE_EXTS:Ljava/util/Set;

    invoke-static {v1}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_icon_done

    invoke-static {v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$2200(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v3

    :cond_icon_done
    if-eqz v3, :cond_emoji

    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-virtual {v4, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/16 v5, 0x50

    invoke-static {v0, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    :cond_emoji
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    invoke-static {v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$3900(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_icon_text

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x50

    invoke-static {v0, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    :cond_icon_text
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\ud83d\udcc4"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :try_end_icon
    .line 2970
    :goto_name
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/MainActivity$ImageGridAdapter;->gridName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v5

    if-eqz v5, :cond_name_light

    const/4 v5, -0x1

    goto :goto_name_color

    :cond_name_light
    const/high16 v5, -0x1000000

    :goto_name_color
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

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

    :goto_return
    return-object v2

    :catch_icon
    move-exception v3

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "\ud83d\udcc4"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x42000000    # 32.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v5, 0x11

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_name

    .catch Ljava/lang/Throwable; {:try_start_icon .. :try_end_icon} :catch_icon
.end method
