.class Ljp/melodyfiles/app/MainActivity$AppAdapter;
.super Landroid/widget/BaseAdapter;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method private constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    .line 3196
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/MainActivity$1;)V
    .locals 0

    .line 3196
    invoke-direct {p0, p1}, Ljp/melodyfiles/app/MainActivity$AppAdapter;-><init>(Ljp/melodyfiles/app/MainActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 3197
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$3600(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 3198
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$3600(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 3199
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 7

    .line 3202
    iget-object p2, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p2}, Ljp/melodyfiles/app/MainActivity;->access$3600(Ljp/melodyfiles/app/MainActivity;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    .line 3203
    iget-object p2, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {p2}, Ljp/melodyfiles/app/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 3204
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3205
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3206
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v2, 0xe

    invoke-static {v1, v2}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v3, 0xa

    invoke-static {v2, v3}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v2

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v5, 0xc

    invoke-static {v4, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v4

    iget-object v6, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v6, v3}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v3

    invoke-virtual {p3, v1, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 3207
    const/16 v1, 0x10

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3208
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v1

    if-eqz v1, :cond_row_light

    const/high16 v1, -0x1000000

    goto :goto_row_bg

    :cond_row_light
    const/4 v1, -0x1

    :goto_row_bg
    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 3209
    new-instance v1, Landroid/widget/ImageView;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 3210
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 3211
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/16 v4, 0x2a

    invoke-static {v3, v4}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v3

    iget-object v6, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v6, v4}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3212
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v3, v5}, Ljp/melodyfiles/app/MainActivity;->access$2100(Ljp/melodyfiles/app/MainActivity;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3213
    invoke-virtual {p3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3214
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3215
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3216
    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {p1, p2}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    const/high16 v4, 0x41700000    # 15.0f

    iget-object v6, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v6}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v6

    if-eqz v6, :cond_title_light

    const v5, -0xd0d0e

    goto :goto_title_color

    :cond_title_light
    const v5, -0xdededf

    :goto_title_color

    invoke-static {v3, p2, v4, v5}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 3217
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3218
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 3219
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3220
    iget-object p2, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/high16 v2, 0x41400000    # 12.0f

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v4}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v4

    if-eqz v4, :cond_sub_light

    const v3, -0x555556

    goto :goto_sub_color

    :cond_sub_light
    const v3, -0x8a8a8b

    :goto_sub_color

    invoke-static {p2, p1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3221
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p1, v0, p2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3222
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/high16 p2, 0x41b00000    # 22.0f

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity$AppAdapter;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v3}, Ljp/melodyfiles/app/MainActivity;->access$2500(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v3

    if-eqz v3, :cond_chev_light

    const v0, -0x555556

    goto :goto_chev_color

    :cond_chev_light
    const v0, -0x424243

    :goto_chev_color

    const-string v1, "\u203a"

    invoke-static {p1, v1, p2, v0}, Ljp/melodyfiles/app/MainActivity;->access$2900(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-static {p3}, Ljp/melodyfiles/app/AppCategorySupport;->prepareAppRow(Landroid/view/View;)V

    .line 3223
    return-object p3
.end method
