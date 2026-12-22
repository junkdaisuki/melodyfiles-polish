.class public final Ljp/melodyfiles/app/MainActivity$SortGlowRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final activity:Ljp/melodyfiles/app/MainActivity;

.method public constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$SortGlowRunnable;->activity:Ljp/melodyfiles/app/MainActivity;

    return-void
.end method

.method public run()V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$SortGlowRunnable;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->showSortDialogDelayed()V

    return-void
.end method
