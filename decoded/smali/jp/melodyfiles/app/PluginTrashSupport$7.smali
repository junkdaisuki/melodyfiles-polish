.class Ljp/melodyfiles/app/PluginTrashSupport$7;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginTrashSupport;->polishDialogControls(Landroid/view/View;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dark:Z

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$material:Z

.field final synthetic val$prev:Landroid/view/View$OnFocusChangeListener;


# direct methods
.method constructor <init>(Landroid/widget/EditText;ZZLandroid/view/View$OnFocusChangeListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1033
    iput-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$et:Landroid/widget/EditText;

    iput-boolean p2, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$dark:Z

    iput-boolean p3, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$material:Z

    iput-object p4, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$prev:Landroid/view/View$OnFocusChangeListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 3

    .line 1036
    iget-object v0, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$et:Landroid/widget/EditText;

    iget-boolean v1, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$dark:Z

    iget-boolean v2, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$material:Z

    invoke-static {v0, p2, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->access$200(Landroid/widget/EditText;ZZZ)V

    .line 1038
    iget-object v0, p0, Ljp/melodyfiles/app/PluginTrashSupport$7;->val$prev:Landroid/view/View$OnFocusChangeListener;

    if-eqz v0, :cond_0

    .line 1039
    invoke-interface {v0, p1, p2}, Landroid/view/View$OnFocusChangeListener;->onFocusChange(Landroid/view/View;Z)V

    .line 1040
    :cond_0
    return-void
.end method
