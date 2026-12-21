.class Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginRemoteEntrySupport;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$down:[F

.field final synthetic val$longFired:[Z

.field final synthetic val$moved:[Z

.field final synthetic val$slop:I

.field final synthetic val$tap:Ljava/lang/Runnable;


# direct methods
.method constructor <init>([F[Z[ZILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$down:[F

    iput-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$moved:[Z

    iput-object p3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$longFired:[Z

    iput p4, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$slop:I

    iput-object p5, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$tap:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 180
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    if-eq v0, v1, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 p2, 0x3

    if-eq v0, p2, :cond_0

    goto :goto_0

    .line 197
    :cond_0
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 198
    return v1

    .line 186
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$down:[F

    aget v3, v3, v2

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$slop:I

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_2

    .line 187
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$down:[F

    aget v0, v0, v1

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$slop:I

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_6

    .line 188
    :cond_2
    iget-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$moved:[Z

    aput-boolean v1, p2, v2

    .line 189
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    goto :goto_0

    .line 193
    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 194
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$moved:[Z

    aget-boolean p1, p1, v2

    if-nez p1, :cond_4

    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$longFired:[Z

    aget-boolean p1, p1, v2

    if-nez p1, :cond_4

    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$tap:Ljava/lang/Runnable;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 195
    :cond_4
    return v1

    .line 182
    :cond_5
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$down:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    aput v0, p1, v2

    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$down:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    aput p2, p1, v1

    .line 183
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$moved:[Z

    aput-boolean v2, p1, v2

    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;->val$longFired:[Z

    aput-boolean v2, p1, v2

    .line 184
    nop

    .line 200
    :cond_6
    :goto_0
    return v2
.end method
