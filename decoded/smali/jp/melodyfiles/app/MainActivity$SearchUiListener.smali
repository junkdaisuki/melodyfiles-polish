.class Ljp/melodyfiles/app/MainActivity$SearchUiListener;
.super Ljava/lang/Object;
.source "MainActivity.java"


# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SearchUiListener"
.end annotation


# instance fields
.field private final action:I

.field private final query:Ljava/lang/String;

.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;ILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iput p2, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->action:I

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->query:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->action:I

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->query:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ljp/melodyfiles/app/MainActivity;->searchUiAction(ILjava/lang/String;)V

    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x3

    if-eq p2, v0, :cond_submit

    if-eqz p3, :cond_no

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x42

    if-ne v0, v1, :cond_no

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_no

    :cond_submit
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x3

    const/4 p1, 0x0

    invoke-virtual {v0, v1, p1}, Ljp/melodyfiles/app/MainActivity;->searchUiAction(ILjava/lang/String;)V

    const/4 v0, 0x1

    return v0

    :cond_no
    const/4 v0, 0x0

    return v0
.end method

.method public run()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->action:I

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$SearchUiListener;->query:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Ljp/melodyfiles/app/MainActivity;->searchUiAction(ILjava/lang/String;)V

    return-void
.end method
