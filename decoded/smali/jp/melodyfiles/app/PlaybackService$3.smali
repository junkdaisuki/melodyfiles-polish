.class Ljp/melodyfiles/app/PlaybackService$3;
.super Ljava/lang/Object;
.source "PlaybackService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/PlaybackService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final activity:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/PlaybackService$3;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService$3;->activity:Ljp/melodyfiles/app/MainActivity;

    if-eqz v0, :cond_mf630_watchdog_done

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->restorePlaybackVolumeAfterDuck()V

    :cond_mf630_watchdog_done
    return-void
.end method
