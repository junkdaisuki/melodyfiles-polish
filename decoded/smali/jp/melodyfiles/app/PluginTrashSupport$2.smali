.class Ljp/melodyfiles/app/PluginTrashSupport$2;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginTrashSupport;->showPermanentDelete(Landroid/app/Activity;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 268
    iput-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/PluginTrashSupport$2;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 270
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$2;->val$a:Landroid/app/Activity;

    const/4 p2, 0x1

    new-array v0, p2, [Ljava/lang/Class;

    const-class v1, Ljava/io/File;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-array p2, p2, [Ljava/lang/Object;

    iget-object v1, p0, Ljp/melodyfiles/app/PluginTrashSupport$2;->val$f:Ljava/io/File;

    aput-object v1, p2, v2

    const-string v1, "trashPubDelete"

    invoke-static {p1, v1, v0, p2}, Ljp/melodyfiles/app/PluginTrashSupport;->access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$2;->val$a:Landroid/app/Activity;

    new-array p2, v2, [Ljava/lang/Class;

    new-array v0, v2, [Ljava/lang/Object;

    const-string v1, "trashPubRefresh"

    invoke-static {p1, v1, p2, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$2;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->refreshHomeTile(Landroid/app/Activity;)V

    .line 273
    return-void
.end method
