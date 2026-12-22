.class public final Ljp/melodyfiles/app/TabGlowDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "TabGlowDrawable.java"

# Pressed glow for the drawer tabs. The drawn width is
# capped at the measured label width plus the normal
# button padding, and the drawn height at the normal
# button height, centered in whatever bounds the view
# gives this drawable, so no inset or layer width
# setting can stretch it wider or taller.

.field private final paint:Landroid/graphics/Paint;

.field private final baseAlpha:I

.field private final rgb:I

.field private final radius:F

.field private final maxWidth:I

.field private final maxHeight:I

.field private alpha:I


.method public constructor <init>(IFII)V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ljp/melodyfiles/app/TabGlowDrawable;->paint:Landroid/graphics/Paint;

    ushr-int/lit8 v0, p1, 0x18

    iput v0, p0, Ljp/melodyfiles/app/TabGlowDrawable;->baseAlpha:I

    const v0, 0xffffff

    and-int v0, p1, v0

    iput v0, p0, Ljp/melodyfiles/app/TabGlowDrawable;->rgb:I

    iput p2, p0, Ljp/melodyfiles/app/TabGlowDrawable;->radius:F

    iput p3, p0, Ljp/melodyfiles/app/TabGlowDrawable;->maxWidth:I

    iput p4, p0, Ljp/melodyfiles/app/TabGlowDrawable;->maxHeight:I

    const/16 v0, 0xff

    iput v0, p0, Ljp/melodyfiles/app/TabGlowDrawable;->alpha:I

    return-void
.end method


.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, v0, Landroid/graphics/Rect;->right:I

    sub-int v3, v2, v1

    iget v4, p0, Ljp/melodyfiles/app/TabGlowDrawable;->maxWidth:I

    if-le v4, v3, :mf681_width_capped

    move v4, v3

    :mf681_width_capped
    add-int v5, v1, v2

    sub-int v5, v5, v4

    div-int/lit8 v5, v5, 0x2

    add-int v6, v5, v4

    iget v7, v0, Landroid/graphics/Rect;->top:I

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    sub-int v3, v8, v7

    iget v4, p0, Ljp/melodyfiles/app/TabGlowDrawable;->maxHeight:I

    if-le v4, v3, :mf683_height_capped

    move v4, v3

    :mf683_height_capped
    add-int v7, v7, v8

    sub-int v7, v7, v4

    div-int/lit8 v7, v7, 0x2

    add-int v8, v7, v4

    iget v1, p0, Ljp/melodyfiles/app/TabGlowDrawable;->baseAlpha:I

    iget v2, p0, Ljp/melodyfiles/app/TabGlowDrawable;->alpha:I

    mul-int v1, v1, v2

    const/16 v2, 0xff

    div-int v1, v1, v2

    shl-int/lit8 v1, v1, 0x18

    iget v2, p0, Ljp/melodyfiles/app/TabGlowDrawable;->rgb:I

    or-int v1, v1, v2

    iget-object v2, p0, Ljp/melodyfiles/app/TabGlowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v1, v5

    int-to-float v2, v7

    int-to-float v3, v6

    int-to-float v4, v8

    iget v5, p0, Ljp/melodyfiles/app/TabGlowDrawable;->radius:F

    move v6, v5

    iget-object v7, p0, Ljp/melodyfiles/app/TabGlowDrawable;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    return-void
.end method


.method public setAlpha(I)V
    .locals 0

    iput p1, p0, Ljp/melodyfiles/app/TabGlowDrawable;->alpha:I

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method


.method public getAlpha()I
    .locals 1

    iget v0, p0, Ljp/melodyfiles/app/TabGlowDrawable;->alpha:I

    return v0
.end method


.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/TabGlowDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method


.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method
