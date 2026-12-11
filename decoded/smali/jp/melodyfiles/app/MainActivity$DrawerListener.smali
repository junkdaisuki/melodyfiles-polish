.class public final Ljp/melodyfiles/app/MainActivity$DrawerListener;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Ljp/melodyfiles/app/MainActivity;

.field private final code:I

.field private final gen:I

.field private downX:F

.field private downY:F

.field private moved:Z


# direct methods
.method public constructor <init>(Ljp/melodyfiles/app/MainActivity;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    iput p2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    iput p3, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->gen:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->closeDrawer()V

    return-void

    :cond_0
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_hist

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    add-int/lit16 v2, v0, -0xc8

    invoke-virtual {v1, v2}, Ljp/melodyfiles/app/MainActivity;->drawerHistoryOpen(I)V

    return-void

    :cond_hist
    const/16 v1, 0x6e

    if-lt v0, v1, :cond_1

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    add-int/lit8 v2, v0, -0x6e

    invoke-virtual {v1, v2}, Ljp/melodyfiles/app/MainActivity;->drawerFavOpen(I)V

    return-void

    :cond_1
    const/16 v1, 0x64

    if-lt v0, v1, :cond_2

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    add-int/lit8 v2, v0, -0x64

    invoke-virtual {v1, v2}, Ljp/melodyfiles/app/MainActivity;->drawerTabSelect(I)V

    return-void

    :cond_2
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v1, v0}, Ljp/melodyfiles/app/MainActivity;->drawerNav(I)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_guard

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_nav

    const/4 v1, 0x4

    if-ne v0, v1, :cond_pass

    :cond_nav
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v2, v0, v1}, Ljp/melodyfiles/app/MainActivity;->overflowNavTap(FF)Z

    move-result v0

    return v0

    :cond_pass
    const/4 v0, 0x0

    return v0

    :cond_guard
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_move

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    return v0

    :cond_move
    const/4 v1, 0x2

    if-ne v0, v1, :cond_up

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    if-eqz v0, :cond_check

    const/4 v0, 0x1

    return v0

    :cond_check
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    sub-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v3, v1, v0

    if-gtz v3, :cond_moved

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    sub-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v3, v1, v0

    if-lez v3, :cond_stay

    :cond_moved
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    return v0

    :cond_stay
    const/4 v0, 0x0

    return v0

    :cond_up
    const/4 v1, 0x1

    if-eq v0, v1, :cond_end

    const/4 v1, 0x3

    if-ne v0, v1, :cond_other

    :cond_end
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    if-eqz v0, :cond_other

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0

    :cond_other
    const/4 v0, 0x0

    return v0
.end method

.method public run()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->gen:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->drawerHide(I)V

    return-void
.end method
