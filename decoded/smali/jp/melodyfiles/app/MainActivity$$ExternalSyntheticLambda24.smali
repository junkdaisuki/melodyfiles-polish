.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda24;->f$0:Ljp/melodyfiles/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda24;->f$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0, p1}, Ljp/melodyfiles/app/MainActivity;->lambda$playAt$88$jp-melodyfiles-app-MainActivity(Landroid/media/MediaPlayer;)V

    return-void
.end method
