.class Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginRemoteEntrySupport;->addEntry(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$idx:I

.field final synthetic val$module:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;[Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 217
    iput-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;->val$module:[Ljava/lang/String;

    iput p3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;->val$idx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 218
    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;->val$module:[Ljava/lang/String;

    iget v2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;->val$idx:I

    const-string v3, "onMenuConnection"

    invoke-static {v0, v1, v3, v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$000(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V

    .line 219
    return-void
.end method
