.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:Landroid/widget/PopupWindow;

.field public final synthetic f$2:Ljava/lang/Integer;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/PopupWindow;Ljava/lang/Integer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;->f$1:Landroid/widget/PopupWindow;

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;->f$2:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;->f$1:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda213;->f$2:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->lambda$overflowPopup$213$jp-melodyfiles-app-MainActivity(I)V

    return-void
.end method
