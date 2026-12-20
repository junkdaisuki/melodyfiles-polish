.class Ljp/melodyfiles/app/PlaybackService$4;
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
.field private final service:Ljp/melodyfiles/app/PlaybackService;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/PlaybackService;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/PlaybackService$4;->service:Ljp/melodyfiles/app/PlaybackService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/PlaybackService$4;->service:Ljp/melodyfiles/app/PlaybackService;

    if-eqz v0, :cond_mf631_guard_done

    invoke-virtual {v0}, Ljp/melodyfiles/app/PlaybackService;->guardTick()V

    :cond_mf631_guard_done
    return-void
.end method
