.class public Ljp/melodyfiles/app/RadioMarkDrawable;
.super Landroid/graphics/drawable/Drawable;


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final onColor:I

.field private final offColor:I

.field private final iw:I

.field private final ih:I

.field private checked:Z

.field private stateDriven:Z


# direct methods
.method public constructor <init>(IIII)V
    .locals 1

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput p1, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->onColor:I

    iput p2, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->offColor:I

    iput p3, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->iw:I

    iput p4, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->ih:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->stateDriven:Z

    new-instance v0, Landroid/graphics/Paint;

    const/4 p1, 0x1

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->paint:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    invoke-virtual {p0}, Ljp/melodyfiles/app/RadioMarkDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v2, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    iget v3, v0, Landroid/graphics/Rect;->bottom:I

    iget v4, v0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v4

    if-lez v1, :rmd_done

    if-lez v3, :rmd_done

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    const/high16 v3, 0x40000000

    div-float/2addr v2, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    const/high16 v4, 0x40000000

    div-float/2addr v3, v4

    int-to-float v1, v1

    const/high16 v4, 0x42000000

    div-float v4, v1, v4

    iget-object v5, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x40000000

    mul-float v6, v6, v4

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-boolean v6, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->checked:Z

    if-eqz v6, :rmd_off

    iget v6, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->onColor:I

    goto :rmd_color

    :rmd_off
    iget v6, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->offColor:I

    :rmd_color
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x41100000

    mul-float v6, v6, v4

    invoke-virtual {p1, v2, v3, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-boolean v6, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->checked:Z

    if-eqz v6, :rmd_done

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget v6, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->onColor:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v6, 0x40a00000

    mul-float v6, v6, v4

    invoke-virtual {p1, v2, v3, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :rmd_done
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    iget v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->ih:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    iget v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->iw:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public isStateful()Z
    .locals 1

    iget-boolean v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->stateDriven:Z

    return v0
.end method

.method protected onStateChange([I)Z
    .locals 5

    iget-boolean v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->stateDriven:Z

    if-nez v0, :osc_go

    const/4 v0, 0x0

    return v0

    :osc_go
    const/4 v0, 0x0

    array-length v1, p1

    const/4 v2, 0x0

    :osc_loop
    if-ge v2, v1, :osc_cmp

    aget v3, p1, v2

    const v4, 0x10100a0

    if-ne v3, v4, :osc_next

    const/4 v0, 0x1

    :osc_next
    add-int/lit8 v2, v2, 0x1

    goto :osc_loop

    :osc_cmp
    iget-boolean v1, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->checked:Z

    if-ne v0, v1, :osc_changed

    const/4 v0, 0x0

    return v0

    :osc_changed
    iput-boolean v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->checked:Z

    invoke-virtual {p0}, Ljp/melodyfiles/app/RadioMarkDrawable;->invalidateSelf()V

    const/4 v0, 0x1

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Ljp/melodyfiles/app/RadioMarkDrawable;->invalidateSelf()V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Ljp/melodyfiles/app/RadioMarkDrawable;->invalidateSelf()V

    return-void
.end method

.method public setChecked(Z)V
    .locals 0

    iput-boolean p1, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->checked:Z

    invoke-virtual {p0}, Ljp/melodyfiles/app/RadioMarkDrawable;->invalidateSelf()V

    return-void
.end method

.method public setStateDriven(Z)V
    .locals 0

    iput-boolean p1, p0, Ljp/melodyfiles/app/RadioMarkDrawable;->stateDriven:Z

    return-void
.end method
