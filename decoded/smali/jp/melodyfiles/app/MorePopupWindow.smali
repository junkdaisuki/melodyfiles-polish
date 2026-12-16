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
    .locals 0

    invoke-super {p0}, Landroid/widget/PopupWindow;->dismiss()V

    return-void
.end method

.method public run()V
    .locals 0

    invoke-direct {p0}, Ljp/melodyfiles/app/MorePopupWindow;->finishOut()V

    return-void
.end method
