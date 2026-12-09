.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda224;->f$1:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->lambda$onConfigurationChanged$224$jp-melodyfiles-app-MainActivity(I)V

    return-void
.end method
