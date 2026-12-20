.class Ljp/melodyfiles/app/PlaybackService$2;
.super Landroid/content/BroadcastReceiver;
.source "PlaybackService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PlaybackService;->onCreate()V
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

    iput-object p1, p0, Ljp/melodyfiles/app/PlaybackService$2;->this$0:Ljp/melodyfiles/app/PlaybackService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    if-eqz p2, :cond_mf628_noisy_done

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_mf628_noisy_done

    invoke-static {}, Ljp/melodyfiles/app/PlaybackService;->access$000()Ljp/melodyfiles/app/MainActivity;

    move-result-object v0

    if-eqz v0, :cond_mf628_noisy_done

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->notificationPauseForNoisy()V

    :cond_mf628_noisy_done
    return-void
.end method
