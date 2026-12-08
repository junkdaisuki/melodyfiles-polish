.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljava/util/List;Ljava/io/File;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$2:Ljava/io/File;

    iput-boolean p4, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$1:Ljava/util/List;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$2:Ljava/io/File;

    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda22;->f$3:Z

    invoke-virtual {v0, v1, v2, v3}, Ljp/melodyfiles/app/MainActivity;->lambda$doPaste$71$jp-melodyfiles-app-MainActivity(Ljava/util/List;Ljava/io/File;Z)V

    return-void
.end method
