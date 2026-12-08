.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/Set;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;ILjava/util/Set;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$1:I

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$2:Ljava/util/Set;

    iput-boolean p4, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$3:Z

    iput-object p5, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$1:I

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$2:Ljava/util/Set;

    iget-boolean v3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$3:Z

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda75;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Ljp/melodyfiles/app/MainActivity;->lambda$enterCategory$55$jp-melodyfiles-app-MainActivity(ILjava/util/Set;ZLjava/lang/String;)V

    return-void
.end method
