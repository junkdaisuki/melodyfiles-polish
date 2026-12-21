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

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$slop:I


# direct methods
.method constructor <init>([F[ZI[Ljava/lang/String;Landroid/app/AlertDialog;Landroid/app/Activity;[Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 388
    iput-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    iput-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    iput p3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$slop:I

    iput-object p4, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$kind:[Ljava/lang/String;

    iput-object p5, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$dlg:Landroid/app/AlertDialog;

    iput-object p6, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$a:Landroid/app/Activity;

    iput-object p7, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$module:[Ljava/lang/String;

    iput-object p8, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$root:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 390
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_5

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 p2, 0x3

    if-eq v0, p2, :cond_0

    const/4 p2, 0x4

    if-eq v0, p2, :cond_0

    goto :goto_0

    .line 426
    :cond_0
    invoke-static {p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$100(Landroid/view/View;)V

    .line 427
    return v2

    .line 396
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    aget v3, v3, v1

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$slop:I

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_2

    .line 397
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    aget v0, v0, v2

    sub-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$slop:I

    int-to-float v0, v0

    cmpl-float p2, p2, v0

    if-lez p2, :cond_6

    .line 398
    :cond_2
    iget-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    aput-boolean v2, p2, v1

    .line 399
    invoke-static {p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$100(Landroid/view/View;)V

    goto :goto_0

    .line 403
    :cond_3
    invoke-static {p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$100(Landroid/view/View;)V

    .line 404
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    aget-boolean p1, p1, v1

    if-nez p1, :cond_4

    .line 408
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$kind:[Ljava/lang/String;

    aget-object p1, p1, v2

    .line 409
    iget-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$dlg:Landroid/app/AlertDialog;

    new-instance v0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;

    invoke-direct {v0, p0, p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6$1;-><init>(Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 420
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$root:Landroid/widget/LinearLayout;

    invoke-static {p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->access$500(Landroid/view/View;)V

    .line 421
    iget-object p1, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 423
    :cond_4
    return v2

    .line 392
    :cond_5
    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    aput v3, v0, v1

    iget-object v0, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$down:[F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    aput p2, v0, v2

    iget-object p2, p0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;->val$moved:[Z

    aput-boolean v1, p2, v1

    .line 393
    invoke-virtual {p1, v2}, Landroid/view/View;->setPressed(Z)V

    .line 394
    nop

    .line 429
    :cond_6
    :goto_0
    return v1
.end method
