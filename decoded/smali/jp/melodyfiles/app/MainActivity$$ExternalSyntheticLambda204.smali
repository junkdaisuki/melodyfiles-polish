.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;

.field public final synthetic f$1:Landroid/widget/PopupWindow;

.field public final synthetic f$2:Ljava/lang/Integer;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;Landroid/widget/PopupWindow;Ljava/lang/Integer;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$1:Landroid/widget/PopupWindow;

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$2:Ljava/lang/Integer;

    iput-object p4, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$1:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$2:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda204;->f$3:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->lambda$selectionMorePopup$204$jp-melodyfiles-app-MainActivity(ILjava/io/File;)V

    return-void
.end method
