.class Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginRemoteEntrySupport;->hookAddRow(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$module:[Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 228
    iput-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;->val$module:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 229
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;->val$module:[Ljava/lang/String;

    invoke-static {p1, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$100(Landroid/app/Activity;[Ljava/lang/String;)V

    return-void
.end method
