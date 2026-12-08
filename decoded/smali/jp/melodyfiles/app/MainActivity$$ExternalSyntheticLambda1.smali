.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:Ljp/melodyfiles/app/AudioInfo;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/AudioInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda1;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda1;->f$1:Ljp/melodyfiles/app/AudioInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda1;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda1;->f$1:Ljp/melodyfiles/app/AudioInfo;

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->lambda$playAt$86$jp-melodyfiles-app-MainActivity(Ljp/melodyfiles/app/AudioInfo;)V

    return-void
.end method
