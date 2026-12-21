.class Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/PluginRemoteEntrySupport;->showKindChooser(Landroid/app/Activity;[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$down:[F

.field final synthetic val$kind:[Ljava/lang/String;

.field final synthetic val$module:[Ljava/lang/String;

.field final synthetic val$moved:[Z

.field final synthetic val$slop:I


# direct methods
.method constructor <init>([F[ZILandroid/app/AlertDialog;[Ljava/lang/String;Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 271
    iput-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    iput-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    iput p3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$slop:I

    iput-object p4, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$dlg:Landroid/app/AlertDialog;

    iput-object p5, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$kind:[Ljava/lang/String;

    iput-object p6, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$a:Landroid/app/Activity;

    iput-object p7, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$module:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 273
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    if-eq v0, v1, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 p2, 0x3

    if-eq v0, p2, :cond_0

    goto/16 :goto_1

    .line 297
    :cond_0
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 298
    return v1

    .line 278
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    aget v3, v3, v2

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$slop:I

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_2

    .line 279
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    aget v0, v0, v1

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$slop:I

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_7

    .line 280
    :cond_2
    iget-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    aput-boolean v1, p2, v2

    .line 281
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    goto :goto_1

    .line 285
    :cond_3
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 286
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    aget-boolean p1, p1, v2

    if-nez p1, :cond_5

    .line 287
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 288
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$kind:[Ljava/lang/String;

    aget-object p2, p1, v1

    if-nez p2, :cond_4

    .line 289
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$a:Landroid/app/Activity;

    new-array p2, v1, [Ljava/lang/Class;

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, p2, v2

    new-array v0, v1, [Ljava/lang/Object;

    const/4 v3, -0x1

    .line 290
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    .line 289
    const-string v2, "remoteConnAction"

    invoke-static {p1, v2, p2, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$200(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 292
    :cond_4
    iget-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$module:[Ljava/lang/String;

    aget-object p1, p1, v1

    invoke-static {p2, v0, p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$300(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    :cond_5
    :goto_0
    return v1

    .line 275
    :cond_6
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    aput v0, p1, v2

    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    aput p2, p1, v1

    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    aput-boolean v2, p1, v2

    .line 276
    nop

    .line 300
    :cond_7
    :goto_1
    return v2
.end method
