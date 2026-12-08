.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:Ljp/melodyfiles/app/AudioInfo;

.field public final synthetic f$2:Ljp/melodyfiles/app/Lyrics;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljp/melodyfiles/app/AudioInfo;Ljp/melodyfiles/app/Lyrics;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;->f$1:Ljp/melodyfiles/app/AudioInfo;

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;->f$2:Ljp/melodyfiles/app/Lyrics;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;->f$1:Ljp/melodyfiles/app/AudioInfo;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda61;->f$2:Ljp/melodyfiles/app/Lyrics;

    invoke-virtual {v0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->lambda$playAt$85$jp-melodyfiles-app-MainActivity(Ljp/melodyfiles/app/AudioInfo;Ljp/melodyfiles/app/Lyrics;)V

    return-void
.end method
