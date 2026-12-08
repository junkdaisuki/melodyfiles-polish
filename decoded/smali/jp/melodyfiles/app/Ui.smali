.class public final Ljp/melodyfiles/app/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static badge(Landroid/content/Context;Ljava/lang/String;IIF)Landroid/widget/TextView;
    .locals 1

    .line 49
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 50
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 52
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 53
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 54
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 55
    invoke-static {p0, p2}, Ljp/melodyfiles/app/Ui;->circle(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 56
    return-object v0
.end method

.method public static button(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/Button;
    .locals 1

    .line 61
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 62
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 63
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 64
    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 65
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 66
    const/high16 p1, 0x41200000    # 10.0f

    if-eqz p4, :cond_0

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p0, p2, p4, p1, p3}, Ljp/melodyfiles/app/Ui;->roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {p0, p2, p1}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 68
    :goto_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 p3, 0x40800000    # 4.0f

    invoke-static {p0, p3}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p4

    invoke-static {p0, p1}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, p3}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-virtual {v0, p2, p4, p1, p3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 69
    const/high16 p1, 0x42200000    # 40.0f

    invoke-static {p0, p1}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setMinHeight(I)V

    .line 70
    return-object v0
.end method

.method public static circle(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 41
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 42
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 43
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 44
    return-object p0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 20
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method public static lp(IIF)Landroid/widget/LinearLayout$LayoutParams;
    .locals 1

    .line 74
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    return-object v0
.end method

.method public static margins(Landroid/view/ViewGroup$LayoutParams;Landroid/content/Context;FFFF)Landroid/view/ViewGroup$MarginLayoutParams;
    .locals 1

    .line 79
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-direct {v0, p0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    invoke-static {p1, p2}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-static {p1, p3}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p1, p4}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p1, p5}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p0, p2, p3, p1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 81
    return-object v0
.end method

.method public static rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 25
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 26
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 27
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 28
    invoke-static {p0, p2}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 29
    return-object v0
.end method

.method public static roundedStroke(Landroid/content/Context;IIFF)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    .line 34
    invoke-static {p0, p1, p3}, Ljp/melodyfiles/app/Ui;->rounded(Landroid/content/Context;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 35
    invoke-static {p0, p4}, Ljp/melodyfiles/app/Ui;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 36
    return-object p1
.end method
