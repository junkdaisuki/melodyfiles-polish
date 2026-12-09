.class public Ljp/melodyfiles/app/MorePopupWindow;
.super Landroid/widget/PopupWindow;
.source "MorePopupWindow.java"


# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private outAnimating:Z

.field private outFinished:Z


# direct methods
.method public constructor <init>(Landroid/view/View;IIZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    return-void
.end method

.method private finishOut()V
    .locals 1

    iget-boolean v0, p0, Ljp/melodyfiles/app/MorePopupWindow;->outFinished:Z

    if-eqz v0, :cond_fin_open

    return-void

    :cond_fin_open
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MorePopupWindow;->outFinished:Z

    invoke-virtual {p0}, Ljp/melodyfiles/app/MorePopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_fin_dismiss

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    :cond_fin_dismiss
    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .locals 5

    iget-boolean v0, p0, Ljp/melodyfiles/app/MorePopupWindow;->outFinished:Z

    if-eqz v0, :cond_out_start

    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void

    :cond_out_start
    iget-boolean v0, p0, Ljp/melodyfiles/app/MorePopupWindow;->outAnimating:Z

    if-eqz v0, :cond_out_check

    invoke-direct {p0}, Ljp/melodyfiles/app/MorePopupWindow;->finishOut()V

    return-void

    :cond_out_check
    invoke-virtual {p0}, Ljp/melodyfiles/app/MorePopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_out_view

    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void

    :cond_out_view
    invoke-virtual {p0}, Ljp/melodyfiles/app/MorePopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_out_anim

    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void

    :cond_out_anim
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/melodyfiles/app/MorePopupWindow;->outAnimating:Z

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/4 v1, 0x0

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x12c

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public run()V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MorePopupWindow;->finishOut()V

    return-void
.end method
