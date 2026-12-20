.class public Ljp/melodyfiles/app/PlaybackService;
.super Landroid/app/Service;
.source "PlaybackService.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# static fields
.field public static final ACTION_DISMISSED:Ljava/lang/String; = "jp.melodyfiles.app.action.NOTIFICATION_DISMISSED"

.field public static final ACTION_NEXT:Ljava/lang/String; = "jp.melodyfiles.app.action.NEXT_TRACK"

.field public static final ACTION_REPEAT:Ljava/lang/String; = "jp.melodyfiles.app.action.REPEAT_TRACK"

.field public static final ACTION_PREVIOUS:Ljava/lang/String; = "jp.melodyfiles.app.action.PREVIOUS_TRACK"

.field public static final ACTION_SHUFFLE:Ljava/lang/String; = "jp.melodyfiles.app.action.SHUFFLE_TRACK"

.field public static final ACTION_STOP:Ljava/lang/String; = "jp.melodyfiles.app.action.STOP_PLAYBACK"

.field public static final ACTION_TOGGLE:Ljava/lang/String; = "jp.melodyfiles.app.action.TOGGLE_PLAYBACK"

.field public static final ACTION_UPDATE:Ljava/lang/String; = "jp.melodyfiles.app.action.UPDATE_PLAYBACK"

.field private static final CHANNEL_ID:Ljava/lang/String; = "playback_live"

.field public static final EXTRA_OPEN_DAP:Ljava/lang/String; = "jp.melodyfiles.app.extra.OPEN_DAP"

.field private static final NOTIFICATION_ID:I = 0x1

.field private static sActivityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljp/melodyfiles/app/MainActivity;",
            ">;"
        }
    .end annotation
.end field

.field public static sAlbum:Ljava/lang/String;

.field public static sArtist:Ljava/lang/String;

.field public static sArtwork:Landroid/graphics/Bitmap;

.field public static sDismissed:Z

.field public static sDurationMs:I

.field public static sMediaId:Ljava/lang/String;

.field private static sInstanceRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljp/melodyfiles/app/PlaybackService;",
            ">;"
        }
    .end annotation
.end field

.field private static sPlaceholderArtwork:Landroid/graphics/Bitmap;

.field public static sPlaying:Z

.field public static sActivityResumed:Z

.field public static sRetainedActivity:Ljp/melodyfiles/app/MainActivity;

.field public static sPositionMs:I

.field public static sRepeat:I

.field private static sScaledArtwork:Landroid/graphics/Bitmap;

.field private static sScaledArtworkSource:Landroid/graphics/Bitmap;

.field public static sShuffle:Z

.field public static sTitle:Ljava/lang/String;


# instance fields
.field private mediaSession:Landroid/media/session/MediaSession;

.field private noisyReceiver:Landroid/content/BroadcastReceiver;

.field private guardWakeLock:Landroid/os/PowerManager$WakeLock;

.field private guardHandler:Landroid/os/Handler;

.field private guardRunnable:Ljava/lang/Runnable;

.field private guardFocusRequest:Landroid/media/AudioFocusRequest;

.field private guardFocusHeld:Z

.field private guardDucked:Z

.field private guardDuckedSince:J

.field private guardResume:Z

.field private guardLastPlayer:Landroid/media/MediaPlayer;

.field private guardLastPosition:I

.field private guardStallCount:I

.field private foregroundActive:Z

.field private guardKeepAliveCount:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljp/melodyfiles/app/MainActivity;
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->activity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    return-object v0
.end method

.method private static activity()Ljp/melodyfiles/app/MainActivity;
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sActivityRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/MainActivity;

    :goto_0
    return-object v0
.end method

.method private buildNotification()Landroid/app/Notification;
    .locals 13

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncActualPosition()V

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sTitle:Ljava/lang/String;

    const-string v1, "\u518d\u751f\u4e2d"

    invoke-static {v0, v1}, Ljp/melodyfiles/app/PlaybackService;->nonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljp/melodyfiles/app/PlaybackService;->sArtist:Ljava/lang/String;

    const-string v3, ""

    if-nez v2, :cond_0

    move-object v4, v3

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object v4, v2

    :goto_0
    sget-object v2, Ljp/melodyfiles/app/PlaybackService;->sAlbum:Ljava/lang/String;

    if-nez v2, :cond_1

    move-object v5, v3

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v8, "\u4e00\u6642\u505c\u6b62\u4e2d"

    if-nez v2, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v9, v2

    goto :goto_3

    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    move-object v9, v4

    goto :goto_3

    :cond_3
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    move-object v9, v5

    goto :goto_3

    :cond_4
    sget-boolean v2, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v2, :cond_5

    move-object v2, v1

    goto :goto_2

    :cond_5
    move-object v2, v8

    :goto_2
    move-object v9, v2

    :goto_3
    sget v2, Ljp/melodyfiles/app/PlaybackService;->sDurationMs:I

    const/4 v10, 0x0

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v11

    sget v2, Ljp/melodyfiles/app/PlaybackService;->sPositionMs:I

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-lez v11, :cond_6

    invoke-static {v2, v11}, Ljava/lang/Math;->min(II)I

    move-result v2

    move v12, v2

    goto :goto_4

    :cond_6
    move v12, v2

    :goto_4
    move-object v2, p0

    move-object v3, v0

    move v6, v12

    move v7, v11

    invoke-direct/range {v2 .. v7}, Ljp/melodyfiles/app/PlaybackService;->updateMediaSession(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    new-instance v2, Landroid/content/Intent;

    const-class v3, Ljp/melodyfiles/app/MainActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "jp.melodyfiles.app.extra.OPEN_DAP"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/high16 v3, 0x34000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/16 v3, 0x64

    const/high16 v5, 0xc000000

    invoke-static {p0, v3, v2, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    iget-object v3, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    if-eqz v3, :cond_no_session_activity

    invoke-virtual {v3, v2}, Landroid/media/session/MediaSession;->setSessionActivity(Landroid/app/PendingIntent;)V

    :cond_no_session_activity
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v5, "playback_live"

    invoke-direct {v3, p0, v5}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v5, 0x1080024

    invoke-virtual {v3, v5}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    sget-boolean v3, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v3, :cond_7

    goto :goto_5

    :cond_7
    move-object v1, v8

    :goto_5
    if-lez v11, :cond_sub_done

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v12}, Ljp/melodyfiles/app/PlaybackService;->formatTime(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " / "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v11}, Ljp/melodyfiles/app/PlaybackService;->formatTime(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_sub_done
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSubText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "transport"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const/16 v1, 0x68

    const-string v2, "jp.melodyfiles.app.action.NOTIFICATION_DISMISSED"

    invoke-direct {p0, v2, v1}, Ljp/melodyfiles/app/PlaybackService;->servicePendingIntent(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setDeleteIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->scaledArtwork()Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroid/app/Notification$Builder;

    :cond_8
    if-lez v11, :cond_9

    invoke-virtual {v0, v11, v12, v10}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_6

    :cond_9
    invoke-virtual {v0, v10, v10, v4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    :goto_6
    new-instance v1, Landroid/app/Notification$Action$Builder;

    sget-boolean v7, Ljp/melodyfiles/app/PlaybackService;->sShuffle:Z

    if-eqz v7, :cond_shuffle_off

    const v6, 0x7f02002d

    const-string v7, "\u30b7\u30e3\u30c3\u30d5\u30eb ON"

    goto :goto_shuffle_label

    :cond_shuffle_off
    const v6, 0x7f02002e

    const-string v7, "\u30b7\u30e3\u30c3\u30d5\u30eb OFF"

    :goto_shuffle_label
    const/16 v3, 0x69

    const-string v4, "jp.melodyfiles.app.action.SHUFFLE_TRACK"

    invoke-direct {p0, v4, v3}, Ljp/melodyfiles/app/PlaybackService;->servicePendingIntent(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v3

    invoke-direct {v1, v6, v7, v3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    new-instance v1, Landroid/app/Notification$Action$Builder;

    const v2, 0x1080025

    const/16 v3, 0x65

    const-string v4, "jp.melodyfiles.app.action.PREVIOUS_TRACK"

    invoke-direct {p0, v4, v3}, Ljp/melodyfiles/app/PlaybackService;->servicePendingIntent(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v3

    const-string v4, "\u524d\u3078"

    invoke-direct {v1, v2, v4, v3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    new-instance v1, Landroid/app/Notification$Action$Builder;

    sget-boolean v2, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v2, :cond_a

    const v5, 0x1080023

    goto :goto_7

    :cond_a
    nop

    :goto_7
    sget-boolean v2, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v2, :cond_b

    const-string v2, "\u4e00\u6642\u505c\u6b62"

    goto :goto_8

    :cond_b
    const-string v2, "\u518d\u751f"

    :goto_8
    const/16 v3, 0x66

    const-string v4, "jp.melodyfiles.app.action.TOGGLE_PLAYBACK"

    invoke-direct {p0, v4, v3}, Ljp/melodyfiles/app/PlaybackService;->servicePendingIntent(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v3

    invoke-direct {v1, v5, v2, v3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    new-instance v1, Landroid/app/Notification$Action$Builder;

    const v2, 0x1080022

    const/16 v3, 0x67

    const-string v4, "jp.melodyfiles.app.action.NEXT_TRACK"

    invoke-direct {p0, v4, v3}, Ljp/melodyfiles/app/PlaybackService;->servicePendingIntent(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v3

    const-string v4, "\u6b21\u3078"

    invoke-direct {v1, v2, v4, v3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    new-instance v1, Landroid/app/Notification$Action$Builder;

    sget v7, Ljp/melodyfiles/app/PlaybackService;->sRepeat:I

    const/4 v6, 0x1

    if-ne v7, v6, :cond_repeat_not_all

    const v6, 0x7f020030

    const-string v7, "\u30eb\u30fc\u30d7 \u5168\u3066"

    goto :goto_repeat_label

    :cond_repeat_not_all
    const/4 v6, 0x2

    if-ne v7, v6, :cond_repeat_off

    const v6, 0x7f020031

    const-string v7, "\u30eb\u30fc\u30d7 1\u66f2"

    goto :goto_repeat_label

    :cond_repeat_off
    const v6, 0x7f02002f

    const-string v7, "\u30eb\u30fc\u30d7 OFF"

    :goto_repeat_label
    const/16 v3, 0x6a

    const-string v4, "jp.melodyfiles.app.action.REPEAT_TRACK"

    invoke-direct {p0, v4, v3}, Ljp/melodyfiles/app/PlaybackService;->servicePendingIntent(Ljava/lang/String;I)Landroid/app/PendingIntent;

    move-result-object v3

    invoke-direct {v1, v6, v7, v3}, Landroid/app/Notification$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    new-instance v1, Landroid/app/Notification$MediaStyle;

    invoke-direct {v1}, Landroid/app/Notification$MediaStyle;-><init>()V

    const/4 v2, 0x5

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/4 v4, 0x1

    aput v4, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x2

    aput v4, v2, v3

    const/4 v3, 0x2

    const/4 v4, 0x3

    aput v4, v2, v3

    const/4 v3, 0x3

    const/4 v4, 0x0

    aput v4, v2, v3

    const/4 v3, 0x4

    aput v3, v2, v3

    invoke-virtual {v1, v2}, Landroid/app/Notification$MediaStyle;->setShowActionsInCompactView([I)Landroid/app/Notification$MediaStyle;

    iget-object v2, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    if-eqz v2, :cond_no_session_token

    invoke-virtual {v2}, Landroid/media/session/MediaSession;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$MediaStyle;->setMediaSession(Landroid/media/session/MediaSession$Token;)Landroid/app/Notification$MediaStyle;

    :cond_no_session_token
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->applyPromotedOngoing(Landroid/app/Notification$Builder;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->applyForegroundServiceBehaviorImmediate(Landroid/app/Notification$Builder;)V

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method private ensureChannel()V
    .locals 5

    nop

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Landroid/app/NotificationChannel;

    const/4 v2, 0x3

    const-string v3, "playback_live"

    const-string v4, "\u518d\u751f"

    invoke-direct {v1, v3, v4, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v2, "\u518d\u751f\u4e2d\u306e\u66f2\u3068\u64cd\u4f5c"

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method private ensureMediaSession()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/media/session/MediaSession;

    const-string v1, "MelodyFilesPlayback"

    invoke-direct {v0, p0, v1}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    new-instance v1, Ljp/melodyfiles/app/PlaybackService$1;

    invoke-direct {v1, p0}, Ljp/melodyfiles/app/PlaybackService$1;-><init>(Ljp/melodyfiles/app/PlaybackService;)V

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setCallback(Landroid/media/session/MediaSession$Callback;)V

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setFlags(I)V

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setActive(Z)V

    return-void
.end method

.method private static formatTime(I)Ljava/lang/String;
    .locals 7

    add-int/lit16 p0, p0, 0x3e7

    div-int/lit16 p0, p0, 0x3e8

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    div-int/lit16 v1, p0, 0xe10

    rem-int/lit16 v2, p0, 0xe10

    div-int/lit8 v2, v2, 0x3c

    rem-int/lit8 p0, p0, 0x3c

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-lez v1, :cond_0

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v6, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v6, v3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v6, v4

    const-string p0, "%d:%02d:%02d"

    invoke-static {v5, p0, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v4, v3

    const-string p0, "%d:%02d"

    invoke-static {v1, p0, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static nonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move-object p0, p1

    :cond_1
    return-object p0
.end method

.method private placeholderArtwork()Landroid/graphics/Bitmap;
    .locals 6

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sPlaceholderArtwork:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_create

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_create

    return-object v0

    :cond_create
    :try_start_0
    const/16 v1, 0x200

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const v2, -0xf0b3b4

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 v3, 0x43800000    # 256.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string v3, "\u266a"

    const/high16 v4, 0x43800000    # 256.0f

    const v5, 0x43aa0000    # 340.0f

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sput-object v0, Ljp/melodyfiles/app/PlaybackService;->sPlaceholderArtwork:Landroid/graphics/Bitmap;

    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v1

    const/4 v0, 0x0

    return-object v0
.end method

.method private applyPromotedOngoing(Landroid/app/Notification$Builder;)V
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x24

    if-ge v0, v1, :cond_mf632_promoted_try

    return-void

    :cond_mf632_promoted_try
    :try_start_mf632_promoted
    const-class v0, Landroid/app/Notification$Builder;

    const-string v1, "setRequestPromotedOngoing"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v1, 0x0

    aput-object v3, v2, v1

    const-string v1, "setRequestPromotedOngoing"

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_mf632_promoted
    .catch Ljava/lang/Throwable; {:try_start_mf632_promoted .. :try_end_mf632_promoted} :catch_mf632_promoted

    goto :goto_mf632_promoted_done

    :catch_mf632_promoted
    move-exception v0

    :goto_mf632_promoted_done
    return-void
.end method


.method private applyForegroundServiceBehaviorImmediate(Landroid/app/Notification$Builder;)V
    .locals 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_mf637_fgs_try

    return-void

    :cond_mf637_fgs_try
    :try_start_mf637_fgs
    const-class v0, Landroid/app/Notification$Builder;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v1, 0x0

    aput-object v3, v2, v1

    const-string v1, "setForegroundServiceBehavior"

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_mf637_fgs
    .catch Ljava/lang/Throwable; {:try_start_mf637_fgs .. :try_end_mf637_fgs} :catch_mf637_fgs

    return-void

    :catch_mf637_fgs
    move-exception v0

    return-void
.end method


.method public static diagEvent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 10

    if-nez p0, :cond_mf635_diag_ctx

    return-void

    :cond_mf635_diag_ctx
    if-nez p1, :cond_mf635_diag_msg

    return-void

    :cond_mf635_diag_msg
    :try_start_mf635_diag
    const-string v0, "mf_diag"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "log"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "HH:mm:ss"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v3, " "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_mf635_diag_append

    move-object v2, v3

    goto :goto_mf635_diag_trim

    :cond_mf635_diag_append
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v2, "\n"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_mf635_diag_trim
    const-string v3, "\n"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/16 v5, 0x28

    if-le v4, v5, :cond_mf635_diag_save

    sub-int v6, v4, v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    :goto_mf635_diag_loop
    if-ge v6, v4, :cond_mf635_diag_loop_done

    aget-object v8, v3, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    if-ge v6, v4, :cond_mf635_diag_loop

    const-string v8, "\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    :cond_mf635_diag_loop
    goto :goto_mf635_diag_loop

    :cond_mf635_diag_loop_done
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_mf635_diag_save
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "log"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_mf635_diag
    .catch Ljava/lang/Exception; {:try_start_mf635_diag .. :try_end_mf635_diag} :catch_mf635_diag

    return-void

    :catch_mf635_diag
    move-exception v0

    return-void
.end method

.method public static diagClear(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_mf635_clear_ctx

    return-void

    :cond_mf635_clear_ctx
    :try_start_mf635_clear
    const-string v0, "mf_diag"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "log"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_mf635_clear
    .catch Ljava/lang/Exception; {:try_start_mf635_clear .. :try_end_mf635_clear} :catch_mf635_clear

    return-void

    :catch_mf635_clear
    move-exception v0

    return-void
.end method

.method public static diagText(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v2, "\u8a18\u9332\u306a\u3057"

    if-nez p0, :cond_mf635_text_ctx

    return-object v2

    :cond_mf635_text_ctx
    :try_start_mf635_text
    const-string v0, "mf_diag"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "log"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_mf635_text_have

    return-object v2

    :cond_mf635_text_have
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_mf635_text_ok

    return-object v2

    :cond_mf635_text_ok
    return-object v0
    :try_end_mf635_text
    .catch Ljava/lang/Exception; {:try_start_mf635_text .. :try_end_mf635_text} :catch_mf635_text

    :catch_mf635_text
    move-exception v0

    return-object v2
.end method

.method private diag(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Ljp/melodyfiles/app/PlaybackService;->diagEvent(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private diagInt(Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    return-void
.end method

.method public static normalizeAudioOutput(Landroid/content/Context;)V
    .locals 4

    if-nez p0, :cond_mf635_norm_ctx

    return-void

    :cond_mf635_norm_ctx
    :try_start_mf635_norm
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_mf635_norm_have

    return-void

    :cond_mf635_norm_have
    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v1

    if-eqz v1, :cond_mf635_norm_mode_done

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->setMode(I)V

    const-string v2, "MODE_RESET from="

    invoke-static {p0, v2, v1}, Ljp/melodyfiles/app/PlaybackService;->diagEventInt(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_mf635_norm_mode_done
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v2

    if-eqz v2, :cond_mf635_norm_done

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->adjustStreamVolume(III)V

    const-string v1, "UNMUTE_MUSIC"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->diagEvent(Landroid/content/Context;Ljava/lang/String;)V

    :cond_mf635_norm_done
    :try_end_mf635_norm
    .catch Ljava/lang/Exception; {:try_start_mf635_norm .. :try_end_mf635_norm} :catch_mf635_norm

    return-void

    :catch_mf635_norm
    move-exception v0

    return-void
.end method

.method public static diagEventInt(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->diagEvent(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private diagTick()V
    .locals 8

    :try_start_mf635_tick
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TICK pos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Ljp/melodyfiles/app/PlaybackService;->sPositionMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " playing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " fg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " focus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " duck="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " route="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardPlayer()Landroid/media/MediaPlayer;

    move-result-object v2

    const/4 v3, -0x1

    if-eqz v2, :cond_mf636_tick_route_done

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getRoutedDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v2

    if-eqz v2, :cond_mf636_tick_route_done

    invoke-virtual {v2}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v3

    :cond_mf636_tick_route_done
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    if-nez v1, :cond_mf635_tick_am

    goto :goto_mf635_tick_save

    :cond_mf635_tick_am
    const-string v2, " vol="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mute="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->isStreamMute(I)Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " mode="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Landroid/media/AudioManager;->getMode()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " dev="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v2

    if-nez v2, :cond_mf635_tick_devs

    goto :goto_mf635_tick_save

    :cond_mf635_tick_devs
    array-length v3, v2

    const/4 v4, 0x0

    :goto_mf635_tick_dev_loop
    if-ge v4, v3, :goto_mf635_tick_save

    aget-object v5, v2, v4

    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->isSink()Z

    move-result v6

    if-eqz v6, :cond_mf635_tick_dev_next

    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ","

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :cond_mf635_tick_dev_next
    add-int/lit8 v4, v4, 0x1

    goto :goto_mf635_tick_dev_loop

    :goto_mf635_tick_save
    const-string v1, " notif="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "notification"

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-nez v1, :cond_mf637_tick_nm

    const-string v2, "null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_mf637_tick_notif_done

    :cond_mf637_tick_nm
    invoke-virtual {v1}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " chan="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "playback_live"

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    const/4 v3, -0x1

    if-eqz v2, :cond_mf637_tick_chan_done

    invoke-virtual {v2}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v3

    :cond_mf637_tick_chan_done
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " fgnotif="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Landroid/app/NotificationManager;->getActiveNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_mf637_tick_fg_done

    array-length v7, v2

    const/4 v4, 0x0

    :goto_mf637_tick_fg_loop
    if-ge v4, v7, :cond_mf637_tick_fg_done

    aget-object v6, v2, v4

    if-eqz v6, :cond_mf637_tick_fg_next

    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getId()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_mf637_tick_fg_next

    const/4 v3, 0x1

    goto :cond_mf637_tick_fg_done

    :cond_mf637_tick_fg_next
    add-int/lit8 v4, v4, 0x1

    goto :goto_mf637_tick_fg_loop

    :cond_mf637_tick_fg_done
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_mf637_tick_notif_done
    const-string v1, " batt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    if-nez v1, :cond_mf639_tick_pm

    const-string v2, "null"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_mf639_tick_batt_done

    :cond_mf639_tick_pm
    invoke-virtual {p0}, Ljp/melodyfiles/app/PlaybackService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_mf639_tick_batt_done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V
    :try_end_mf635_tick
    .catch Ljava/lang/Exception; {:try_start_mf635_tick .. :try_end_mf635_tick} :catch_mf635_tick

    return-void

    :catch_mf635_tick
    move-exception v0

    return-void
.end method

.method private ensureForeground()Z
    .locals 6

    iget-boolean v4, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    :try_start_mf632_fg
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureChannel()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->buildNotification()Landroid/app/Notification;

    move-result-object v0

    const/4 v1, 0x1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_mf632_fg_legacy

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_mf632_fg_ok

    :cond_mf632_fg_legacy
    invoke-virtual {p0, v1, v0}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;)V

    :goto_mf632_fg_ok
    iput-boolean v1, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    if-nez v4, :cond_mf635_fg_logged

    const-string v5, "FG_OK"

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    :cond_mf635_fg_logged
    return v1
    :try_end_mf632_fg
    .catch Ljava/lang/Throwable; {:try_start_mf632_fg .. :try_end_mf632_fg} :catch_mf632_fg

    goto :goto_mf632_fg_retry

    :catch_mf632_fg
    move-exception v0

    :goto_mf632_fg_retry
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    :try_start_mf632_fg_retry
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureChannel()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "playback_live"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    sget-object v1, Ljp/melodyfiles/app/PlaybackService;->sTitle:Ljava/lang/String;

    const-string v2, "MelodyFiles"

    invoke-static {v1, v2}, Ljp/melodyfiles/app/PlaybackService;->nonEmpty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    sget-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v1, :cond_mf632_fg_retry_paused

    const-string v1, "再生中"

    goto :goto_mf632_fg_retry_text

    :cond_mf632_fg_retry_paused
    const-string v1, "一時停止中"

    :goto_mf632_fg_retry_text
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setDefaults(I)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setPriority(I)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSound(Landroid/net/Uri;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setVibrate([J)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v2, "transport"

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->applyPromotedOngoing(Landroid/app/Notification$Builder;)V

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->applyForegroundServiceBehaviorImmediate(Landroid/app/Notification$Builder;)V

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_mf632_fg_retry_legacy

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_mf632_fg_retry_ok

    :cond_mf632_fg_retry_legacy
    invoke-virtual {p0, v1, v0}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;)V

    :goto_mf632_fg_retry_ok
    iput-boolean v1, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    const-string v5, "FG_OK_RETRY"

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    return v1
    :try_end_mf632_fg_retry
    .catch Ljava/lang/Throwable; {:try_start_mf632_fg_retry .. :try_end_mf632_fg_retry} :catch_mf632_fg_retry

    goto :goto_mf632_fg_fail

    :catch_mf632_fg_retry
    move-exception v0

    :goto_mf632_fg_fail
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    const-string v5, "FG_FAIL"

    invoke-direct {p0, v5}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    return v0
.end method


.method private syncActualPosition()V
    .locals 3

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardPlayer()Landroid/media/MediaPlayer;

    move-result-object v0

    if-nez v0, :cond_mf633_sync_have

    return-void

    :cond_mf633_sync_have
    :try_start_mf633_sync
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v1

    if-nez v1, :cond_mf633_sync_playing

    return-void

    :cond_mf633_sync_playing
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    if-ltz v1, :cond_mf633_sync_pos_done

    sput v1, Ljp/melodyfiles/app/PlaybackService;->sPositionMs:I

    :cond_mf633_sync_pos_done
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    if-lez v2, :cond_mf633_sync_dur_done

    sput v2, Ljp/melodyfiles/app/PlaybackService;->sDurationMs:I

    :cond_mf633_sync_dur_done
    const/4 v1, 0x1

    sput-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z
    :try_end_mf633_sync
    .catch Ljava/lang/Exception; {:try_start_mf633_sync .. :try_end_mf633_sync} :catch_mf633_sync

    return-void

    :catch_mf633_sync
    move-exception v0

    return-void
.end method

.method private ensureForegroundIfNeeded()Z
    .locals 1

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    if-eqz v0, :cond_mf633_fg_needed

    const/4 v0, 0x1

    return v0

    :cond_mf633_fg_needed
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncActualPosition()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForeground()Z

    move-result v0

    return v0
.end method

.method public static isForegroundActive()Z
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_mf633_fg_instance

    const/4 v0, 0x0

    return v0

    :cond_mf633_fg_instance
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    if-nez v0, :cond_mf633_fg_have

    const/4 v0, 0x0

    return v0

    :cond_mf633_fg_have
    iget-boolean v0, v0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    return v0
.end method

.method public static foregroundReady()Z
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_mf633_ready_instance

    const/4 v0, 0x0

    return v0

    :cond_mf633_ready_instance
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    if-nez v0, :cond_mf633_ready_have

    const/4 v0, 0x0

    return v0

    :cond_mf633_ready_have
    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    move-result v0

    return v0
.end method

.method private postNotification()V
    .locals 1

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForeground()Z

    return-void
.end method

.method public static refreshNotification()Z
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    :goto_0
    if-nez v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->ensureForeground()Z

    move-result v0

    return v0
.end method

.method public static refreshPlaybackStateOnly()Z
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_mf630_state_instance

    const/4 v0, 0x0

    goto :goto_mf630_state_instance

    :cond_mf630_state_instance
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    :goto_mf630_state_instance
    if-nez v0, :cond_mf630_state_have

    const/4 v0, 0x0

    return v0

    :cond_mf630_state_have
    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->updatePlaybackStateOnly()V

    const/4 v0, 0x1

    return v0
.end method

.method public static registerActivity(Ljp/melodyfiles/app/MainActivity;)V
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    move-object p0, v0

    :goto_0
    sput-object p0, Ljp/melodyfiles/app/PlaybackService;->sActivityRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private scaledArtwork()Landroid/graphics/Bitmap;
    .locals 5

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sArtwork:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v1, Ljp/melodyfiles/app/PlaybackService;->sScaledArtworkSource:Landroid/graphics/Bitmap;

    if-ne v0, v1, :cond_1

    sget-object v1, Ljp/melodyfiles/app/PlaybackService;->sScaledArtwork:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sScaledArtwork:Landroid/graphics/Bitmap;

    return-object v0

    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v3

    nop

    const/16 v4, 0x200

    if-le v3, v4, :cond_2

    const/high16 v4, 0x44000000    # 512.0f

    int-to-float v3, v3

    div-float/2addr v4, v3

    int-to-float v1, v1

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v3, 0x1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v2, v2

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    sput-object v0, Ljp/melodyfiles/app/PlaybackService;->sScaledArtworkSource:Landroid/graphics/Bitmap;

    sput-object v1, Ljp/melodyfiles/app/PlaybackService;->sScaledArtwork:Landroid/graphics/Bitmap;

    return-object v1

    :cond_3
    :goto_1
    const/4 v0, 0x0

    sput-object v0, Ljp/melodyfiles/app/PlaybackService;->sScaledArtworkSource:Landroid/graphics/Bitmap;

    sput-object v0, Ljp/melodyfiles/app/PlaybackService;->sScaledArtwork:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->placeholderArtwork()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private servicePendingIntent(Ljava/lang/String;I)Landroid/app/PendingIntent;
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/melodyfiles/app/PlaybackService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0xc000000

    invoke-static {p0, p2, v0, p1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    return-object p1
.end method

.method public static unregisterActivity(Ljp/melodyfiles/app/MainActivity;)V
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->activity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Ljp/melodyfiles/app/PlaybackService;->sActivityRef:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method private updatePlaybackStateOnly()V
    .locals 11

    :try_start_mf630_state_only
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncActualPosition()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    if-nez v0, :cond_mf630_state_only_session

    return-void

    :cond_mf630_state_only_session
    const-wide/32 v1, 0x2c0137

    new-instance v0, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v0}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object v0

    sget-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v1, :cond_mf630_state_only_paused

    const/4 v1, 0x3

    goto :goto_mf630_state_only_state

    :cond_mf630_state_only_paused
    const/4 v1, 0x2

    :goto_mf630_state_only_state
    sget v2, Ljp/melodyfiles/app/PlaybackService;->sPositionMs:I

    if-gez v2, :cond_mf630_state_only_position_low_done

    const/4 v2, 0x0

    :cond_mf630_state_only_position_low_done
    sget v9, Ljp/melodyfiles/app/PlaybackService;->sDurationMs:I

    if-lez v9, :cond_mf630_state_only_position_done

    if-le v2, v9, :cond_mf630_state_only_position_done

    move v2, v9

    :cond_mf630_state_only_position_done
    int-to-long v2, v2

    sget-boolean v4, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v4, :cond_mf630_state_only_speed_zero

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_mf630_state_only_speed

    :cond_mf630_state_only_speed_zero
    const/4 v4, 0x0

    :goto_mf630_state_only_speed
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object v0

    new-instance v5, Landroid/media/session/PlaybackState$CustomAction$Builder;

    const-string v6, "jp.melodyfiles.app.action.SHUFFLE_TRACK"

    sget-boolean v8, Ljp/melodyfiles/app/PlaybackService;->sShuffle:Z

    if-eqz v8, :cond_mf630_state_only_shuffle_off

    const-string v7, "\u30b7\u30e3\u30c3\u30d5\u30eb ON"

    const v8, 0x7f02002d

    goto :goto_mf630_state_only_shuffle

    :cond_mf630_state_only_shuffle_off
    const-string v7, "\u30b7\u30e3\u30c3\u30d5\u30eb OFF"

    const v8, 0x7f02002e

    :goto_mf630_state_only_shuffle
    invoke-direct {v5, v6, v7, v8}, Landroid/media/session/PlaybackState$CustomAction$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v5}, Landroid/media/session/PlaybackState$CustomAction$Builder;->build()Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/media/session/PlaybackState$Builder;->addCustomAction(Landroid/media/session/PlaybackState$CustomAction;)Landroid/media/session/PlaybackState$Builder;

    move-result-object v0

    new-instance v5, Landroid/media/session/PlaybackState$CustomAction$Builder;

    const-string v6, "jp.melodyfiles.app.action.REPEAT_TRACK"

    sget v8, Ljp/melodyfiles/app/PlaybackService;->sRepeat:I

    const/4 v9, 0x1

    if-ne v8, v9, :cond_mf630_state_only_repeat_not_all

    const-string v7, "\u30eb\u30fc\u30d7 \u5168\u3066"

    const v8, 0x7f020030

    goto :goto_mf630_state_only_repeat

    :cond_mf630_state_only_repeat_not_all
    const/4 v9, 0x2

    if-ne v8, v9, :cond_mf630_state_only_repeat_off

    const-string v7, "\u30eb\u30fc\u30d7 1\u66f2"

    const v8, 0x7f020031

    goto :goto_mf630_state_only_repeat

    :cond_mf630_state_only_repeat_off
    const-string v7, "\u30eb\u30fc\u30d7 OFF"

    const v8, 0x7f02002f

    :goto_mf630_state_only_repeat
    invoke-direct {v5, v6, v7, v8}, Landroid/media/session/PlaybackState$CustomAction$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v5}, Landroid/media/session/PlaybackState$CustomAction$Builder;->build()Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/media/session/PlaybackState$Builder;->addCustomAction(Landroid/media/session/PlaybackState$CustomAction;)Landroid/media/session/PlaybackState$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v10

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {v0, v10}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_mf630_state_only_modes_done

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    sget-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sShuffle:Z

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setShuffleMode(I)V

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    sget v1, Ljp/melodyfiles/app/PlaybackService;->sRepeat:I

    const/4 v9, 0x1

    if-ne v1, v9, :cond_mf630_state_only_repeat_mode_not_all

    const/4 v1, 0x2

    goto :goto_mf630_state_only_repeat_mode

    :cond_mf630_state_only_repeat_mode_not_all
    const/4 v9, 0x2

    if-ne v1, v9, :cond_mf630_state_only_repeat_mode_none

    const/4 v1, 0x1

    goto :goto_mf630_state_only_repeat_mode

    :cond_mf630_state_only_repeat_mode_none
    const/4 v1, 0x0

    :goto_mf630_state_only_repeat_mode
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setRepeatMode(I)V

    :cond_mf630_state_only_modes_done
    :try_end_mf630_state_only
    .catch Ljava/lang/Throwable; {:try_start_mf630_state_only .. :try_end_mf630_state_only} :catch_mf630_state_only

    return-void

    :catch_mf630_state_only
    move-exception v0

    return-void
.end method

.method private updateMediaSession(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncActualPosition()V

    sget-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v0, :cond_mf633_session_pos_done

    sget p4, Ljp/melodyfiles/app/PlaybackService;->sPositionMs:I

    sget v0, Ljp/melodyfiles/app/PlaybackService;->sDurationMs:I

    if-lez v0, :cond_mf633_session_pos_done

    move p5, v0

    :cond_mf633_session_pos_done
    :try_start_0
    new-instance v0, Landroid/media/MediaMetadata$Builder;

    invoke-direct {v0}, Landroid/media/MediaMetadata$Builder;-><init>()V

    const-string v1, "android.media.metadata.TITLE"

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object v0

    const-string v1, "android.media.metadata.DISPLAY_TITLE"

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    const-string v0, "android.media.metadata.ARTIST"

    invoke-virtual {p1, v0, p2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    const-string v0, "android.media.metadata.DISPLAY_SUBTITLE"

    invoke-virtual {p1, v0, p2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    const-string v0, "android.media.metadata.ALBUM_ARTIST"

    invoke-virtual {p1, v0, p2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    const-string p2, "android.media.metadata.ALBUM"

    invoke-virtual {p1, p2, p3}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    const-string p2, "android.media.metadata.DURATION"

    int-to-long v0, p5

    invoke-virtual {p1, p2, v0, v1}, Landroid/media/MediaMetadata$Builder;->putLong(Ljava/lang/String;J)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    const-string p2, "android.media.metadata.DISPLAY_DESCRIPTION"

    invoke-virtual {p1, p2, p3}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    sget-object p2, Ljp/melodyfiles/app/PlaybackService;->sMediaId:Ljava/lang/String;

    if-eqz p2, :cond_mf627_media_id_done

    const-string p3, "android.media.metadata.MEDIA_ID"

    invoke-virtual {p1, p3, p2}, Landroid/media/MediaMetadata$Builder;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/media/MediaMetadata$Builder;

    move-result-object p1

    :cond_mf627_media_id_done
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->scaledArtwork()Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_1

    const-string p3, "android.media.metadata.ALBUM_ART"

    invoke-virtual {p1, p3, p2}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    const-string p3, "android.media.metadata.ART"

    invoke-virtual {p1, p3, p2}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    :cond_1
    iget-object p2, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {p1}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V

    const-wide/32 p1, 0x2c0137

    new-instance p3, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {p3}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    invoke-virtual {p3, p1, p2}, Landroid/media/session/PlaybackState$Builder;->setActions(J)Landroid/media/session/PlaybackState$Builder;

    move-result-object p1

    sget-boolean p2, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz p2, :cond_2

    const/4 p2, 0x3

    goto :goto_0

    :cond_2
    const/4 p2, 0x2

    :goto_0
    int-to-long p3, p4

    sget-boolean p5, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz p5, :cond_3

    const/high16 p5, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    const/4 p5, 0x0

    :goto_1
    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object p1

    new-instance v0, Landroid/media/session/PlaybackState$CustomAction$Builder;

    const-string v1, "jp.melodyfiles.app.action.SHUFFLE_TRACK"

    sget-boolean p2, Ljp/melodyfiles/app/PlaybackService;->sShuffle:Z

    if-eqz p2, :cond_ca_shuffle_off

    const-string p3, "\u30b7\u30e3\u30c3\u30d5\u30eb ON"

    const p2, 0x7f02002d

    goto :goto_ca_shuffle

    :cond_ca_shuffle_off
    const-string p3, "\u30b7\u30e3\u30c3\u30d5\u30eb OFF"

    const p2, 0x7f02002e

    :goto_ca_shuffle
    invoke-direct {v0, v1, p3, p2}, Landroid/media/session/PlaybackState$CustomAction$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0}, Landroid/media/session/PlaybackState$CustomAction$Builder;->build()Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/session/PlaybackState$Builder;->addCustomAction(Landroid/media/session/PlaybackState$CustomAction;)Landroid/media/session/PlaybackState$Builder;

    move-result-object p1

    new-instance v0, Landroid/media/session/PlaybackState$CustomAction$Builder;

    const-string v1, "jp.melodyfiles.app.action.REPEAT_TRACK"

    sget p2, Ljp/melodyfiles/app/PlaybackService;->sRepeat:I

    const/4 p3, 0x1

    if-ne p2, p3, :cond_ca_repeat_not_all

    const-string p3, "\u30eb\u30fc\u30d7 \u5168\u3066"

    const p2, 0x7f020030

    goto :goto_ca_repeat

    :cond_ca_repeat_not_all
    const/4 p3, 0x2

    if-ne p2, p3, :cond_ca_repeat_off

    const-string p3, "\u30eb\u30fc\u30d7 1\u66f2"

    const p2, 0x7f020031

    goto :goto_ca_repeat

    :cond_ca_repeat_off
    const-string p3, "\u30eb\u30fc\u30d7 OFF"

    const p2, 0x7f02002f

    :goto_ca_repeat
    invoke-direct {v0, v1, p3, p2}, Landroid/media/session/PlaybackState$CustomAction$Builder;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0}, Landroid/media/session/PlaybackState$CustomAction$Builder;->build()Landroid/media/session/PlaybackState$CustomAction;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/session/PlaybackState$Builder;->addCustomAction(Landroid/media/session/PlaybackState$CustomAction;)Landroid/media/session/PlaybackState$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object p1

    iget-object p2, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {p2, p1}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1c

    if-lt p2, p3, :cond_modes_done

    iget-object p1, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    sget-boolean p2, Ljp/melodyfiles/app/PlaybackService;->sShuffle:Z

    invoke-virtual {p1, p2}, Landroid/media/session/MediaSession;->setShuffleMode(I)V

    iget-object p1, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    sget p2, Ljp/melodyfiles/app/PlaybackService;->sRepeat:I

    const/4 p3, 0x1

    if-ne p2, p3, :cond_repeat_not_all

    const/4 p2, 0x2

    goto :goto_repeat_done

    :cond_repeat_not_all
    const/4 p3, 0x2

    if-ne p2, p3, :cond_repeat_none

    const/4 p2, 0x1

    goto :goto_repeat_done

    :cond_repeat_none
    const/4 p2, 0x0

    :goto_repeat_done
    invoke-virtual {p1, p2}, Landroid/media/session/MediaSession;->setRepeatMode(I)V

    :cond_modes_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    :goto_2
    return-void
.end method


.method private ensureGuardHandler()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardHandler:Landroid/os/Handler;

    if-nez v0, :cond_mf631_handler_done

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardHandler:Landroid/os/Handler;

    new-instance v0, Ljp/melodyfiles/app/PlaybackService$4;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/PlaybackService$4;-><init>(Ljp/melodyfiles/app/PlaybackService;)V

    iput-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardRunnable:Ljava/lang/Runnable;

    :cond_mf631_handler_done
    return-void
.end method

.method private guardPlayer()Landroid/media/MediaPlayer;
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->activity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-nez v0, :cond_mf631_player_activity

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sRetainedActivity:Ljp/melodyfiles/app/MainActivity;

    :cond_mf631_player_activity
    if-nez v0, :cond_mf631_player_have

    const/4 v0, 0x0

    return-object v0

    :cond_mf631_player_have
    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->getPlaybackPlayer()Landroid/media/MediaPlayer;

    move-result-object v0

    return-object v0
.end method

.method private guardActivity()Ljp/melodyfiles/app/MainActivity;
    .locals 1

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->activity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-nez v0, :cond_mf631_activity_done

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sRetainedActivity:Ljp/melodyfiles/app/MainActivity;

    :cond_mf631_activity_done
    return-object v0
.end method

.method private applyGuardVolume(F)V
    .locals 1

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardPlayer()Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_mf631_volume_done

    :try_start_mf631_volume
    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_mf631_volume
    .catch Ljava/lang/Exception; {:try_start_mf631_volume .. :try_end_mf631_volume} :catch_mf631_volume

    goto :cond_mf631_volume_done

    :catch_mf631_volume
    move-exception v0

    :cond_mf631_volume_done
    return-void
.end method

.method private acquireGuardWakeLock()V
    .locals 5

    :try_start_mf631_wake
    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardWakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_mf631_wake_have

    const-string v0, "power"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    if-eqz v0, :cond_mf631_wake_done

    const/4 v1, 0x1

    const-string v2, "MelodyFiles:playback"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardWakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    :cond_mf631_wake_have
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-nez v1, :cond_mf631_wake_done

    const-wide/32 v3, 0x1499700

    invoke-virtual {v0, v3, v4}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_mf631_wake
    .catch Ljava/lang/Exception; {:try_start_mf631_wake .. :try_end_mf631_wake} :catch_mf631_wake

    goto :cond_mf631_wake_done

    :catch_mf631_wake
    move-exception v0

    :cond_mf631_wake_done
    return-void
.end method

.method private releaseGuardWakeLock()V
    .locals 2

    :try_start_mf631_wake_release
    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_mf631_wake_release_done

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_mf631_wake_release_done

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_mf631_wake_release
    .catch Ljava/lang/Exception; {:try_start_mf631_wake_release .. :try_end_mf631_wake_release} :catch_mf631_wake_release

    goto :cond_mf631_wake_release_done

    :catch_mf631_wake_release
    move-exception v0

    :cond_mf631_wake_release_done
    return-void
.end method

.method private requestGuardFocus()Z
    .locals 7

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureGuardHandler()V

    :try_start_mf631_focus_req
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-nez v0, :cond_mf631_focus_manager

    const/4 v0, 0x1

    return v0

    :cond_mf631_focus_manager
    iget-object v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusRequest:Landroid/media/AudioFocusRequest;

    if-nez v1, :cond_mf631_focus_have

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    new-instance v3, Landroid/media/AudioFocusRequest$Builder;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    invoke-virtual {v3, v2}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v3

    iget-object v4, p0, Ljp/melodyfiles/app/PlaybackService;->guardHandler:Landroid/os/Handler;

    invoke-virtual {v3, p0, v4}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;Landroid/os/Handler;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/media/AudioFocusRequest$Builder;->setWillPauseWhenDucked(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/media/AudioFocusRequest$Builder;->setAcceptsDelayedFocusGain(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusRequest:Landroid/media/AudioFocusRequest;

    :cond_mf631_focus_have
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    move-result v4

    const-string v5, "FOCUS_REQ="

    invoke-direct {p0, v5, v4}, Ljp/melodyfiles/app/PlaybackService;->diagInt(Ljava/lang/String;I)V

    const/4 v5, 0x1

    if-ne v4, v5, :cond_mf631_focus_not_granted

    iput-boolean v5, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    const/4 v4, 0x0

    iput-boolean v4, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {p0, v6}, Ljp/melodyfiles/app/PlaybackService;->applyGuardVolume(F)V

    return v5

    :cond_mf631_focus_not_granted
    const/4 v5, 0x2

    if-ne v4, v5, :cond_mf631_focus_denied

    const/4 v4, 0x1

    iput-boolean v4, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    const/4 v4, 0x0

    iput-boolean v4, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    return v4

    :cond_mf631_focus_denied
    const/4 v4, 0x0

    iput-boolean v4, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    return v4
    :try_end_mf631_focus_req
    .catch Ljava/lang/Exception; {:try_start_mf631_focus_req .. :try_end_mf631_focus_req} :catch_mf631_focus_req

    :catch_mf631_focus_req
    move-exception v0

    const/4 v0, 0x1

    return v0
.end method

.method private abandonGuardFocus()V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    :try_start_mf631_focus_abandon
    iget-object v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusRequest:Landroid/media/AudioFocusRequest;

    if-eqz v1, :cond_mf631_focus_abandon_done

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    if-eqz v0, :cond_mf631_focus_abandon_done

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I
    :try_end_mf631_focus_abandon
    .catch Ljava/lang/Exception; {:try_start_mf631_focus_abandon .. :try_end_mf631_focus_abandon} :catch_mf631_focus_abandon

    goto :cond_mf631_focus_abandon_done

    :catch_mf631_focus_abandon
    move-exception v0

    :cond_mf631_focus_abandon_done
    return-void
.end method

.method private scheduleGuardWatchdog()V
    .locals 4

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureGuardHandler()V

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardHandler:Landroid/os/Handler;

    iget-object v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_mf631_schedule_done

    if-eqz v1, :cond_mf631_schedule_done

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_mf631_schedule_done
    return-void
.end method

.method private cancelGuardWatchdog()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardHandler:Landroid/os/Handler;

    iget-object v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_mf631_cancel_done

    if-eqz v1, :cond_mf631_cancel_done

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_mf631_cancel_done
    return-void
.end method

.method private syncGuard()Z
    .locals 2

    sget-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-eqz v0, :cond_mf631_sync_paused

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->acquireGuardWakeLock()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    if-eqz v0, :cond_mf631_sync_request

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->scheduleGuardWatchdog()V

    const/4 v0, 0x1

    return v0

    :cond_mf631_sync_request
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->requestGuardFocus()Z

    move-result v0

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->scheduleGuardWatchdog()V

    return v0

    :cond_mf631_sync_paused
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->releaseGuardWakeLock()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->cancelGuardWatchdog()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    if-nez v0, :cond_mf631_sync_keep_focus

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->abandonGuardFocus()V

    :cond_mf631_sync_keep_focus
    const/4 v0, 0x0

    return v0
.end method

.method private releaseGuard()V
    .locals 1

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->releaseGuardWakeLock()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->cancelGuardWatchdog()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->abandonGuardFocus()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPosition:I

    return-void
.end method

.method public static requestPlaybackFocus()Z
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_mf634_focus_instance

    const/4 v0, 0x0

    return v0

    :cond_mf634_focus_instance
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    if-nez v0, :cond_mf634_focus_have

    const/4 v0, 0x0

    return v0

    :cond_mf634_focus_have
    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    move-result v0

    if-nez v0, :cond_mf634_focus_fg

    return v0

    :cond_mf634_focus_fg
    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    if-nez v0, :cond_mf634_focus_service

    const/4 v0, 0x0

    return v0

    :cond_mf634_focus_service
    iget-boolean v0, v0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    if-eqz v0, :cond_mf634_focus_request

    const/4 v0, 0x1

    return v0

    :cond_mf634_focus_request
    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->requestGuardFocus()Z

    move-result v0

    return v0
.end method

.method public static isPlaybackDucked()Z
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_mf634_duck_instance

    const/4 v0, 0x0

    return v0

    :cond_mf634_duck_instance
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    if-nez v0, :cond_mf634_duck_have

    const/4 v0, 0x0

    return v0

    :cond_mf634_duck_have
    iget-boolean v0, v0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    return v0
.end method

.method public static syncPlaybackGuard()Z
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_mf631_sync_instance

    const/4 v0, 0x0

    return v0

    :cond_mf631_sync_instance
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    if-nez v0, :cond_mf631_sync_have

    const/4 v0, 0x0

    return v0

    :cond_mf631_sync_have
    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->syncGuard()Z

    move-result v0

    return v0
.end method

.method public static releasePlaybackGuard()V
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_mf631_release_instance

    return-void

    :cond_mf631_release_instance
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/melodyfiles/app/PlaybackService;

    if-eqz v0, :cond_mf631_release_done

    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->releaseGuard()V

    :cond_mf631_release_done
    return-void
.end method

.method private maybeKeepAliveOutput(Landroid/media/MediaPlayer;II)V
    .locals 4

    sget-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sActivityResumed:Z

    if-eqz v0, :cond_mf636_keep_background

    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardKeepAliveCount:I

    return-void

    :cond_mf636_keep_background
    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    if-eqz v0, :cond_mf636_keep_not_ducked

    return-void

    :cond_mf636_keep_not_ducked
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardActivity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_mf636_keep_activity_done

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->isPlaybackTransition()Z

    move-result v0

    if-eqz v0, :cond_mf636_keep_activity_done

    return-void

    :cond_mf636_keep_activity_done
    if-lez p3, :cond_mf636_keep_done

    if-ltz p2, :cond_mf636_keep_done

    add-int/lit16 v0, p3, -0x1388

    if-lt p2, v0, :cond_mf636_keep_count

    :cond_mf636_keep_done
    return-void

    :cond_mf636_keep_count
    iget v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardKeepAliveCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardKeepAliveCount:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_mf636_keep_run

    return-void

    :cond_mf636_keep_run
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardKeepAliveCount:I

    :try_start_mf636_keep
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Ljp/melodyfiles/app/PlaybackService;->applyGuardVolume(F)V

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->seekTo(I)V

    const-string v3, "KEEPALIVE pos="

    invoke-direct {p0, v3, p2}, Ljp/melodyfiles/app/PlaybackService;->diagInt(Ljava/lang/String;I)V
    :try_end_mf636_keep
    .catch Ljava/lang/Exception; {:try_start_mf636_keep .. :try_end_mf636_keep} :catch_mf636_keep

    return-void

    :catch_mf636_keep
    move-exception v0

    return-void
.end method

.method public guardTick()V
    .locals 9

    sget-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    if-nez v0, :cond_mf631_tick_playing

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->releaseGuardWakeLock()V

    return-void

    :cond_mf631_tick_playing
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->acquireGuardWakeLock()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    if-eqz v0, :cond_mf631_tick_not_ducked

    iget-wide v4, p0, Ljp/melodyfiles/app/PlaybackService;->guardDuckedSince:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long v4, v6, v4

    const-wide/16 v6, 0xfa0

    cmp-long v0, v4, v6

    if-lez v0, :cond_mf631_tick_player

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {p0, v8}, Ljp/melodyfiles/app/PlaybackService;->applyGuardVolume(F)V

    goto :cond_mf631_tick_player

    :cond_mf631_tick_not_ducked
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {p0, v8}, Ljp/melodyfiles/app/PlaybackService;->applyGuardVolume(F)V

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    if-nez v0, :cond_mf631_tick_player

    sget-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sActivityResumed:Z

    if-eqz v0, :cond_mf631_tick_player

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->requestGuardFocus()Z

    :cond_mf631_tick_player
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardPlayer()Landroid/media/MediaPlayer;

    move-result-object v7

    if-nez v7, :cond_mf631_tick_have_player

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->scheduleGuardWatchdog()V

    return-void

    :cond_mf631_tick_have_player
    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPlayer:Landroid/media/MediaPlayer;

    if-eq v0, v7, :cond_mf631_tick_same_player

    iput-object v7, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPlayer:Landroid/media/MediaPlayer;

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPosition:I

    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    :cond_mf631_tick_same_player
    :try_start_mf631_tick
    invoke-virtual {v7}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    invoke-virtual {v7}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v7}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    sput v1, Ljp/melodyfiles/app/PlaybackService;->sPositionMs:I

    if-eqz v0, :cond_mf631_tick_not_playing

    iget v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPosition:I

    if-ltz v0, :cond_mf631_tick_advancing

    add-int/lit16 v3, v0, 0xfa

    if-gt v1, v3, :cond_mf631_tick_advancing

    if-lez v2, :cond_mf631_tick_stall

    add-int/lit16 v3, v2, -0x5dc

    if-ge v1, v3, :cond_mf631_tick_advancing

    :cond_mf631_tick_stall
    iget v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    const/4 v3, 0x2

    if-lt v0, v3, :cond_mf631_tick_store_position

    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    goto :cond_mf631_tick_store_position

    :cond_mf631_tick_advancing
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    :cond_mf631_tick_store_position
    iput v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPosition:I

    invoke-direct {p0, v7, v1, v2}, Ljp/melodyfiles/app/PlaybackService;->maybeKeepAliveOutput(Landroid/media/MediaPlayer;II)V

    goto :cond_mf631_tick_schedule

    :cond_mf631_tick_not_playing
    if-lez v2, :cond_mf631_tick_stopped_stall

    add-int/lit16 v3, v2, -0x3e8

    if-lt v1, v3, :cond_mf631_tick_stopped_stall

    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    iput v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPosition:I

    goto :cond_mf631_tick_schedule

    :cond_mf631_tick_stopped_stall
    iget v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    iput v1, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPosition:I

    const/4 v3, 0x2

    if-lt v0, v3, :cond_mf631_tick_schedule

    :cond_mf631_tick_recover
    const/4 v0, 0x0

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardStallCount:I

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardLastPosition:I

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    move-result v0

    if-nez v0, :cond_mf633_tick_recover_fg

    goto :cond_mf631_tick_schedule

    :cond_mf633_tick_recover_fg
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->acquireGuardWakeLock()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    if-nez v0, :cond_mf633_tick_recover_start

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->requestGuardFocus()Z

    move-result v0

    if-nez v0, :cond_mf633_tick_recover_start

    goto :cond_mf631_tick_schedule

    :cond_mf633_tick_recover_start
    invoke-static {p0}, Ljp/melodyfiles/app/PlaybackService;->normalizeAudioOutput(Landroid/content/Context;)V

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v7, v8, v8}, Landroid/media/MediaPlayer;->setVolume(FF)V

    invoke-virtual {v7}, Landroid/media/MediaPlayer;->start()V

    const/4 v0, 0x1

    sput-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->updatePlaybackStateOnly()V
    :try_end_mf631_tick
    .catch Ljava/lang/Exception; {:try_start_mf631_tick .. :try_end_mf631_tick} :catch_mf631_tick

    goto :cond_mf631_tick_schedule

    :catch_mf631_tick
    move-exception v0

    :cond_mf631_tick_schedule
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->diagTick()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->updatePlaybackStateOnly()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->scheduleGuardWatchdog()V

    return-void
.end method

.method public onAudioFocusChange(I)V
    .locals 5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_mf635_fc_not_gain

    const-string v0, "FOCUS_GAIN"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    goto :goto_mf635_fc_orig

    :cond_mf635_fc_not_gain
    const/4 v0, -0x3

    if-ne p1, v0, :cond_mf635_fc_not_duck

    const-string v0, "FOCUS_DUCK"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    goto :goto_mf635_fc_orig

    :cond_mf635_fc_not_duck
    const/4 v0, -0x2

    if-ne p1, v0, :cond_mf635_fc_not_transient

    const-string v0, "FOCUS_LOSS_TRANSIENT"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    goto :goto_mf635_fc_orig

    :cond_mf635_fc_not_transient
    const/4 v0, -0x1

    if-ne p1, v0, :cond_mf635_fc_other

    const-string v0, "FOCUS_LOSS"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    goto :goto_mf635_fc_orig

    :cond_mf635_fc_other
    const-string v0, "FOCUS_OTHER="

    invoke-direct {p0, v0, p1}, Ljp/melodyfiles/app/PlaybackService;->diagInt(Ljava/lang/String;I)V

    :goto_mf635_fc_orig
    const/4 v0, 0x1

    if-ne p1, v0, :cond_mf631_focus_not_gain

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/PlaybackService;->applyGuardVolume(F)V

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    if-eqz v0, :cond_mf631_focus_gain_sync

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardPlayer()Landroid/media/MediaPlayer;

    move-result-object v1

    if-eqz v1, :cond_mf631_focus_gain_sync

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    move-result v0

    if-nez v0, :cond_mf633_focus_fg

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    goto :cond_mf631_focus_gain_sync

    :cond_mf633_focus_fg
    invoke-static {p0}, Ljp/melodyfiles/app/PlaybackService;->normalizeAudioOutput(Landroid/content/Context;)V

    :try_start_mf631_focus_resume
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    const/4 v0, 0x1

    sput-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z
    :try_end_mf631_focus_resume
    .catch Ljava/lang/Exception; {:try_start_mf631_focus_resume .. :try_end_mf631_focus_resume} :catch_mf631_focus_resume

    goto :cond_mf631_focus_gain_sync

    :catch_mf631_focus_resume
    move-exception v0

    :cond_mf631_focus_gain_sync
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncGuard()Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->postNotification()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardActivity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v1

    if-eqz v1, :cond_mf631_focus_gain_done

    sget-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    invoke-virtual {v1, v0}, Ljp/melodyfiles/app/MainActivity;->onServicePlaybackStateChanged(Z)V

    :cond_mf631_focus_gain_done
    return-void

    :cond_mf631_focus_not_gain
    const/4 v0, -0x3

    if-ne p1, v0, :cond_mf631_focus_not_duck

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Ljp/melodyfiles/app/PlaybackService;->guardDuckedSince:J

    const v4, 0x3e4ccccd    # 0.2f

    invoke-direct {p0, v4}, Ljp/melodyfiles/app/PlaybackService;->applyGuardVolume(F)V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->scheduleGuardWatchdog()V

    return-void

    :cond_mf631_focus_not_duck
    const/4 v0, -0x2

    if-ne p1, v0, :cond_mf631_focus_loss

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    goto :cond_mf631_focus_pause

    :cond_mf631_focus_loss
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardFocusHeld:Z

    :cond_mf631_focus_pause
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardDucked:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardPlayer()Landroid/media/MediaPlayer;

    move-result-object v1

    if-eqz v1, :cond_mf631_focus_pause_state

    :try_start_mf631_focus_pause
    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    sput v0, Ljp/melodyfiles/app/PlaybackService;->sPositionMs:I

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_mf631_focus_pause_state

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->pause()V
    :try_end_mf631_focus_pause
    .catch Ljava/lang/Exception; {:try_start_mf631_focus_pause .. :try_end_mf631_focus_pause} :catch_mf631_focus_pause

    goto :cond_mf631_focus_pause_state

    :catch_mf631_focus_pause
    move-exception v0

    :cond_mf631_focus_pause_state
    const/4 v0, 0x0

    sput-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sPlaying:Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->releaseGuardWakeLock()V

    iget-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->guardResume:Z

    if-nez v0, :cond_mf631_focus_pause_notify

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->cancelGuardWatchdog()V

    :cond_mf631_focus_pause_notify
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->postNotification()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->guardActivity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v1

    if-eqz v1, :cond_mf631_focus_pause_done

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljp/melodyfiles/app/MainActivity;->onServicePlaybackStateChanged(Z)V

    :cond_mf631_focus_pause_done
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    const-string v0, "SVC_CREATE"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureChannel()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureGuardHandler()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncGuard()Z

    :try_start_mf628_noisy_reg
    new-instance v0, Ljp/melodyfiles/app/PlaybackService$2;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/PlaybackService$2;-><init>(Ljp/melodyfiles/app/PlaybackService;)V

    iput-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->noisyReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.media.AUDIO_BECOMING_NOISY"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljp/melodyfiles/app/PlaybackService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_mf628_noisy_reg
    .catch Ljava/lang/Exception; {:try_start_mf628_noisy_reg .. :try_end_mf628_noisy_reg} :catch_mf628_noisy_reg

    goto :cond_mf628_noisy_reg_done

    :catch_mf628_noisy_reg
    move-exception v0

    :cond_mf628_noisy_reg_done
    return-void
.end method

.method public onDestroy()V
    .locals 3

    const-string v0, "SVC_DESTROY"

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->diag(Ljava/lang/String;)V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->releaseGuard()V

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->noisyReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_mf628_noisy_unreg_done

    :try_start_mf628_noisy_unreg
    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_mf628_noisy_unreg
    .catch Ljava/lang/Exception; {:try_start_mf628_noisy_unreg .. :try_end_mf628_noisy_unreg} :catch_mf628_noisy_unreg

    goto :cond_mf628_noisy_unreg_clear

    :catch_mf628_noisy_unreg
    move-exception v0

    :cond_mf628_noisy_unreg_clear
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->noisyReceiver:Landroid/content/BroadcastReceiver;

    :cond_mf628_noisy_unreg_done
    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_0

    sput-object v1, Ljp/melodyfiles/app/PlaybackService;->sInstanceRef:Ljava/lang/ref/WeakReference;

    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v0, v2}, Landroid/media/session/MediaSession;->setActive(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    :try_start_1
    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    :goto_1
    iput-object v1, p0, Ljp/melodyfiles/app/PlaybackService;->mediaSession:Landroid/media/session/MediaSession;

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/PlaybackService;->foregroundActive:Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljp/melodyfiles/app/PlaybackService;->stopForeground(Z)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 1

    sget-object v0, Ljp/melodyfiles/app/PlaybackService;->sTitle:Ljava/lang/String;

    if-eqz v0, :cond_mf585_task_stop

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->activity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_mf585_task_post

    sput-object v0, Ljp/melodyfiles/app/PlaybackService;->sRetainedActivity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->ensureAudioFocusDuckWatchdog()V

    :cond_mf585_task_post
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncGuard()Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->postNotification()V

    goto :cond_mf585_task_done

    :cond_mf585_task_stop
    invoke-virtual {p0}, Ljp/melodyfiles/app/PlaybackService;->stopSelf()V

    :cond_mf585_task_done
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureChannel()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

    const/4 v0, 0x0

    if-eqz p1, :cond_mf632_action_done

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    :cond_mf632_action_done
    const-string v1, "jp.melodyfiles.app.action.NOTIFICATION_DISMISSED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_mf632_not_dismissed

    const/4 v1, 0x1

    sput-boolean v1, Ljp/melodyfiles/app/PlaybackService;->sDismissed:Z

    return v2

    :cond_mf632_not_dismissed
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncGuard()Z

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->activity()Ljp/melodyfiles/app/MainActivity;

    move-result-object v1

    const-string p1, "jp.melodyfiles.app.action.STOP_PLAYBACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_mf632_not_stop

    if-eqz v1, :cond_mf632_stop_self

    invoke-virtual {v1}, Ljp/melodyfiles/app/MainActivity;->notificationStop()V

    goto :goto_mf632_stop_done

    :cond_mf632_stop_self
    invoke-virtual {p0}, Ljp/melodyfiles/app/PlaybackService;->stopSelf()V

    :goto_mf632_stop_done
    return v2

    :cond_mf632_not_stop
    if-nez v1, :cond_mf632_have_activity

    if-eqz v0, :cond_mf632_finish

    const-string p1, "jp.melodyfiles.app.action.UPDATE_PLAYBACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_mf632_finish

    invoke-virtual {p0}, Ljp/melodyfiles/app/PlaybackService;->stopSelf()V

    return v2

    :cond_mf632_have_activity
    const-string p1, "jp.melodyfiles.app.action.TOGGLE_PLAYBACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_mf632_not_toggle

    invoke-virtual {v1}, Ljp/melodyfiles/app/MainActivity;->notificationTogglePlay()V

    goto :goto_mf632_finish

    :cond_mf632_not_toggle
    const-string p1, "jp.melodyfiles.app.action.NEXT_TRACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_mf632_not_next

    invoke-virtual {v1}, Ljp/melodyfiles/app/MainActivity;->notificationNext()V

    goto :goto_mf632_finish

    :cond_mf632_not_next
    const-string p1, "jp.melodyfiles.app.action.PREVIOUS_TRACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_mf632_not_previous

    invoke-virtual {v1}, Ljp/melodyfiles/app/MainActivity;->notificationPrevious()V

    goto :goto_mf632_finish

    :cond_mf632_not_previous
    const-string p1, "jp.melodyfiles.app.action.SHUFFLE_TRACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_mf632_not_shuffle

    invoke-virtual {v1}, Ljp/melodyfiles/app/MainActivity;->notificationToggleShuffle()V

    goto :goto_mf632_finish

    :cond_mf632_not_shuffle
    const-string p1, "jp.melodyfiles.app.action.REPEAT_TRACK"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_mf632_finish

    invoke-virtual {v1}, Ljp/melodyfiles/app/MainActivity;->notificationCycleRepeat()V

    :cond_mf632_finish
    :goto_mf632_finish
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureForegroundIfNeeded()Z

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->syncGuard()Z

    return v2
.end method

