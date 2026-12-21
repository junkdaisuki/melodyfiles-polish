.class Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

.field final synthetic val$proto:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 410
    iput-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;->this$0:Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

    iput-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;->val$proto:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 4

    .line 412
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;->val$proto:Ljava/lang/String;

    if-nez p1, :cond_0

    .line 413
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;->this$0:Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

    iget-object p1, p1, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$a:Landroid/app/Activity;

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, -0x1

    .line 414
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v3

    .line 413
    const-string v2, "remoteConnAction"

    invoke-static {p1, v2, v1, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$300(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 416
    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;->this$0:Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

    iget-object p1, p1, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;->this$0:Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

    iget-object v0, v0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$module:[Ljava/lang/String;

    iget-object v1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;->val$proto:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$400(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    :goto_0
    return-void
.end method
