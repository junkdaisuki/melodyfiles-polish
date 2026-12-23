.class Ljp/melodyfiles/app/PluginTrashSupport$4;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChrome(Landroid/app/Activity;Landroid/app/AlertDialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 714
    iput-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$4;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/PluginTrashSupport$4;->val$d:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 715
    iget-object v0, p0, Ljp/melodyfiles/app/PluginTrashSupport$4;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Ljp/melodyfiles/app/PluginTrashSupport$4;->val$d:Landroid/app/AlertDialog;

    invoke-static {v0, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->access$100(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method
