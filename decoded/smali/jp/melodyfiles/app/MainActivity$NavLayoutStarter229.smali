.class public final Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field private final activity:Ljp/melodyfiles/app/MainActivity;

.field private final host:Landroid/view/View;

.field private final dir:I

.field private final gen:I

.field private fired:Z


# direct methods
.method public constructor <init>(Ljp/melodyfiles/app/MainActivity;Landroid/view/View;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->activity:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->host:Landroid/view/View;

    iput p3, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->dir:I

    iput p4, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->gen:I

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->fired:Z

    if-nez v0, :nls229_done

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->fired:Z

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->host:Landroid/view/View;

    if-eqz v0, :nls229_fire

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :nls229_fire
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->activity:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->dir:I

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$NavLayoutStarter229;->gen:I

    invoke-virtual {v0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->lambda$navSwapAnimStart$229$jp-melodyfiles-app-MainActivity(II)V

    :nls229_done
    return-void
.end method
