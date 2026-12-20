.class public Ljp/melodyfiles/app/PlaybackService;
.super Landroid/app/Service;
.source "PlaybackService.java"


# static fields
.field public static final ACTION_DISMISSED:Ljava/lang/String; = "jp.melodyfiles.app.action.NOTIFICATION_DISMISSED"

.field public static final ACTION_NEXT:Ljava/lang/String; = "jp.melodyfiles.app.action.NEXT_TRACK"

.field public static final ACTION_REPEAT:Ljava/lang/String; = "jp.melodyfiles.app.action.REPEAT_TRACK"

.field public static final ACTION_PREVIOUS:Ljava/lang/String; = "jp.melodyfiles.app.action.PREVIOUS_TRACK"

.field public static final ACTION_SHUFFLE:Ljava/lang/String; = "jp.melodyfiles.app.action.SHUFFLE_TRACK"

.field public static final ACTION_STOP:Ljava/lang/String; = "jp.melodyfiles.app.action.STOP_PLAYBACK"

.field public static final ACTION_TOGGLE:Ljava/lang/String; = "jp.melodyfiles.app.action.TOGGLE_PLAYBACK"

.field public static final ACTION_UPDATE:Ljava/lang/String; = "jp.melodyfiles.app.action.UPDATE_PLAYBACK"

.field private static final CHANNEL_ID:Ljava/lang/String; = "playback_silent"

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

    const-string v5, "playback_silent"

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

    const/4 v2, 0x2

    const-string v3, "playback_silent"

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

.method private postNotification()V
    .locals 4

    :try_start_0
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureChannel()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->buildNotification()Landroid/app/Notification;

    move-result-object v0

    const/4 v2, 0x1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v1, v3, :cond_legacy

    const/4 v3, 0x2

    invoke-virtual {p0, v2, v0, v3}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;I)V

    goto :cond_mf627_notify_update

    :cond_legacy
    invoke-virtual {p0, v2, v0}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;)V

    :cond_mf627_notify_update
    goto :goto_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_done

    :catch_0
    move-exception v1

    :try_start_1
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-eqz v1, :cond_fallback_done

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->buildNotification()Landroid/app/Notification;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_fallback_done
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_done

    :catch_1
    move-exception v1

    :goto_done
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
    invoke-direct {v0}, Ljp/melodyfiles/app/PlaybackService;->postNotification()V

    const/4 v0, 0x1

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

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureChannel()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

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
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->postNotification()V

    goto :cond_mf585_task_done

    :cond_mf585_task_stop
    invoke-virtual {p0}, Ljp/melodyfiles/app/PlaybackService;->stopSelf()V

    :cond_mf585_task_done
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureChannel()V

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->ensureMediaSession()V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->activity()Ljp/melodyfiles/app/MainActivity;

    move-result-object p2

    const-string p3, "jp.melodyfiles.app.action.NOTIFICATION_DISMISSED"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x1

    if-eqz p3, :cond_1

    sput-boolean v0, Ljp/melodyfiles/app/PlaybackService;->sDismissed:Z

    const/4 v0, 0x2

    return v0

    :cond_1
    const-string p3, "jp.melodyfiles.app.action.STOP_PLAYBACK"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    const/4 v1, 0x2

    if-eqz p3, :cond_3

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljp/melodyfiles/app/MainActivity;->notificationStop()V

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljp/melodyfiles/app/PlaybackService;->stopSelf()V

    :goto_1
    return v1

    :cond_3
    if-nez p2, :cond_activity

    if-eqz p1, :cond_6

    const-string p3, "jp.melodyfiles.app.action.UPDATE_PLAYBACK"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_6

    invoke-virtual {p0}, Ljp/melodyfiles/app/PlaybackService;->stopSelf()V

    return v1

    :cond_activity
    const-string p3, "jp.melodyfiles.app.action.TOGGLE_PLAYBACK"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-virtual {p2}, Ljp/melodyfiles/app/MainActivity;->notificationTogglePlay()V

    return v1

    :cond_4
    const-string p3, "jp.melodyfiles.app.action.NEXT_TRACK"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-virtual {p2}, Ljp/melodyfiles/app/MainActivity;->notificationNext()V

    return v1

    :cond_5
    const-string p3, "jp.melodyfiles.app.action.PREVIOUS_TRACK"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_shuffle_check

    invoke-virtual {p2}, Ljp/melodyfiles/app/MainActivity;->notificationPrevious()V

    return v1

    :cond_shuffle_check
    const-string p3, "jp.melodyfiles.app.action.SHUFFLE_TRACK"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_repeat_check

    invoke-virtual {p2}, Ljp/melodyfiles/app/MainActivity;->notificationToggleShuffle()V

    return v1

    :cond_repeat_check
    const-string p3, "jp.melodyfiles.app.action.REPEAT_TRACK"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    invoke-virtual {p2}, Ljp/melodyfiles/app/MainActivity;->notificationCycleRepeat()V

    return v1

    :cond_6
    :try_start_fg
    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->buildNotification()Landroid/app/Notification;

    move-result-object p1

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1d

    if-lt p2, p3, :cond_7

    invoke-virtual {p0, v0, p1, v1}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;I)V

    goto :cond_mf627_start_notify_update

    :cond_7
    invoke-virtual {p0, v0, p1}, Ljp/melodyfiles/app/PlaybackService;->startForeground(ILandroid/app/Notification;)V

    :cond_mf627_start_notify_update
    goto :goto_2
    :try_end_fg
    .catch Ljava/lang/Throwable; {:try_start_fg .. :try_end_fg} :catch_fg

    goto :goto_2

    :catch_fg
    move-exception p1

    :try_start_notify
    const-string p1, "notification"

    invoke-virtual {p0, p1}, Ljp/melodyfiles/app/PlaybackService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    if-eqz p1, :cond_notify_done

    invoke-direct {p0}, Ljp/melodyfiles/app/PlaybackService;->buildNotification()Landroid/app/Notification;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_notify_done
    :try_end_notify
    .catch Ljava/lang/Throwable; {:try_start_notify .. :try_end_notify} :catch_notify

    goto :goto_2

    :catch_notify
    move-exception p1

    :goto_2
    return v1
.end method

