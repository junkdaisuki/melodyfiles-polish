.class Ljp/melodyfiles/app/PluginTrashSupport$3;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginTrashSupport;->showPermanentDeleteList(Landroid/app/Activity;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$list:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 381
    iput-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$3;->val$list:Ljava/util/List;

    iput-object p2, p0, Ljp/melodyfiles/app/PluginTrashSupport$3;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    .line 383
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$3;->val$list:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 384
    instance-of v1, p2, Ljava/io/File;

    if-eqz v1, :cond_0

    .line 385
    iget-object v1, p0, Ljp/melodyfiles/app/PluginTrashSupport$3;->val$a:Landroid/app/Activity;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/io/File;

    aput-object v4, v3, v0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p2, v2, v0

    const-string p2, "trashPubDelete"

    invoke-static {v1, p2, v3, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    :cond_0
    goto :goto_0

    .line 387
    :cond_1
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$3;->val$a:Landroid/app/Activity;

    new-array p2, v0, [Ljava/lang/Class;

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "trashPubExitSel"

    invoke-static {p1, v2, p2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$3;->val$a:Landroid/app/Activity;

    new-array p2, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "trashPubRefresh"

    invoke-static {p1, v1, p2, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$3;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->refreshHomeTile(Landroid/app/Activity;)V

    .line 390
    return-void
.end method
