.class public final Ljp/melodyfiles/app/MainActivity$TileTouchGuard;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;

.field private downX:F

.field private downY:F

.field private cancelled:Z

.field private final slop:F

.method public constructor <init>(F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->slop:F

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_move

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->downY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->cancelled:Z

    return v0

    :cond_move
    const/4 v1, 0x2

    if-ne v0, v1, :cond_up

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->cancelled:Z

    if-eqz v0, :cond_check

    const/4 v0, 0x1

    return v0

    :cond_check
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->downX:F

    sub-float v0, v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->downY:F

    sub-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->slop:F

    cmpl-float v3, v0, v2

    if-gtz v3, :cond_cancel

    cmpl-float v3, v1, v2

    if-lez v3, :cond_pass

    :cond_cancel
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->cancelled:Z

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0

    :cond_pass
    const/4 v0, 0x0

    return v0

    :cond_up
    const/4 v1, 0x1

    if-eq v0, v1, :cond_end

    const/4 v1, 0x3

    if-ne v0, v1, :cond_other

    :cond_end
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->cancelled:Z

    if-eqz v0, :cond_pass2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->cancelled:Z

    const/4 v0, 0x1

    return v0

    :cond_pass2
    const/4 v0, 0x0

    return v0

    :cond_other
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$TileTouchGuard;->cancelled:Z

    return v0
.end method
