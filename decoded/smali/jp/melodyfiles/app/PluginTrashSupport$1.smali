.class Ljp/melodyfiles/app/PluginTrashSupport$1;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginTrashSupport;->refreshHomeTile(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 319
    iput-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 320
    iget-object p1, p0, Ljp/melodyfiles/app/PluginTrashSupport$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->openCategory(Landroid/app/Activity;)V

    return-void
.end method
