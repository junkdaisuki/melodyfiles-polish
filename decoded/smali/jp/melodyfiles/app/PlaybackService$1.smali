.class Ljp/melodyfiles/app/PlaybackService$1;
.super Landroid/media/session/MediaSession$Callback;
.source "PlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/PlaybackService;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/PlaybackService;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/PlaybackService$1;->this$0:Ljp/melodyfiles/app/PlaybackService;

    invoke-direct {p0}, Landroid/media/session/MediaSession$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPause()V
    .locals 2

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationTogglePlay()V

    :cond_0
    return-void
.end method

.method public onPlay()V
    .locals 2

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationTogglePlay()V

    :cond_0
    return-void
.end method

.method public onSetRepeatMode(I)V
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljp/melodyfiles/app/MainActivity;->notificationSetRepeatMode(I)V

    :cond_0
    return-void
.end method

.method public onSetShuffleMode(I)V
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljp/melodyfiles/app/MainActivity;->notificationSetShuffleMode(I)V

    :cond_0
    return-void
.end method

.method public onSeekTo(J)V
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Ljp/melodyfiles/app/MainActivity;->notificationSeekTo(J)V

    :cond_0
    return-void
.end method

.method public onSkipToNext()V
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationNext()V

    :cond_0
    return-void
.end method

.method public onSkipToPrevious()V
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationPrevious()V

    :cond_0
    return-void
.end method

.method public onStop()V
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationStop()V

    :cond_0
    return-void
.end method

.method public onCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 2

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    const-string v1, "jp.melodyfiles.app.action.SHUFFLE_TRACK"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_repeat

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationToggleShuffle()V

    return-void

    :cond_repeat
    const-string v1, "jp.melodyfiles.app.action.REPEAT_TRACK"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationCycleRepeat()V

    :cond_0
    return-void
.end method
