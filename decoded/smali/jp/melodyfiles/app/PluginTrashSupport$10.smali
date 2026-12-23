.class Ljp/melodyfiles/app/PluginTrashSupport$10;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginTrashSupport;->navBackdrop(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$browseRoot:Landroid/view/View;

.field final synthetic val$gen:I


# direct methods
.method constructor <init>(ILandroid/app/Activity;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1720
    iput p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$10;->val$gen:I

    iput-object p2, p0, Ljp/melodyfiles/app/PluginTrashSupport$10;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Ljp/melodyfiles/app/PluginTrashSupport$10;->val$browseRoot:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1722
    iget v0, p0, Ljp/melodyfiles/app/PluginTrashSupport$10;->val$gen:I

    invoke-static {}, Ljp/melodyfiles/app/PluginTrashSupport;->access$400()I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 1723
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/PluginTrashSupport$10;->val$a:Landroid/app/Activity;

    const-string v1, "darkMode"

    invoke-static {v0, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->access$500(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1724
    iget-object v1, p0, Ljp/melodyfiles/app/PluginTrashSupport$10;->val$browseRoot:Landroid/view/View;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1725
    const v0, -0xededee

    goto :goto_0

    :cond_1
    const v0, -0x80807

    .line 1724
    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1726
    return-void
.end method
