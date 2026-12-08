.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;ZLjava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-boolean p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;->f$1:Z

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-boolean v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;->f$1:Z

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda63;->f$2:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->lambda$compressToZip$77$jp-melodyfiles-app-MainActivity(ZLjava/io/File;)V

    return-void
.end method
