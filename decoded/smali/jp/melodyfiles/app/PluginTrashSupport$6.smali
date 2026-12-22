.class Ljp/melodyfiles/app/PluginTrashSupport$6;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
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

    .line 1096
    iput-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$6;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/PluginTrashSupport$6;->val$d:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1097
    iget-object v0, p0, Ljp/melodyfiles/app/PluginTrashSupport$6;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Ljp/melodyfiles/app/PluginTrashSupport$6;->val$d:Landroid/app/AlertDialog;

    invoke-static {v0, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->access$200(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method
