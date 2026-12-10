.class Ljp/melodyfiles/app/MainActivity$SearchEditorAction;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$SearchEditorAction;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$SearchEditorAction;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->searchSubmit()Z

    move-result v0

    return v0
.end method
