.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:S

.field public final synthetic f$2:Landroid/widget/Button;

.field public final synthetic f$3:S

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:[S


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;SLandroid/widget/Button;SLjava/util/List;[S)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-short p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$1:S

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$2:Landroid/widget/Button;

    iput-short p4, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$3:S

    iput-object p5, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$4:Ljava/util/List;

    iput-object p6, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$5:[S

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-short v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$1:S

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$2:Landroid/widget/Button;

    iget-short v3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$3:S

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$4:Ljava/util/List;

    iget-object v5, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda2;->f$5:[S

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Ljp/melodyfiles/app/MainActivity;->lambda$showEqualizerDialog$92$jp-melodyfiles-app-MainActivity(SLandroid/widget/Button;SLjava/util/List;[SLandroid/view/View;)V

    return-void
.end method
