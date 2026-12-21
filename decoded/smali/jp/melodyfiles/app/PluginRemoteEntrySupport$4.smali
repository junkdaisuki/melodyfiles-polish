.class Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginRemoteEntrySupport;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$longFired:[Z

.field final synthetic val$longTap:Ljava/lang/Runnable;

.field final synthetic val$moved:[Z


# direct methods
.method constructor <init>([Z[ZLjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 205
    iput-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;->val$moved:[Z

    iput-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;->val$longFired:[Z

    iput-object p3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;->val$longTap:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 207
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;->val$moved:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_0

    return v0

    .line 208
    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;->val$longFired:[Z

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 209
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;->val$longTap:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 210
    return v1
.end method
