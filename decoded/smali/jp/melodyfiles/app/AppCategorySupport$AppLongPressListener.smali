.class final Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/AppCategorySupport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AppLongPressListener"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private downX:F

.field private downY:F

.field private fired:Z

.field private final handler:Landroid/os/Handler;

.field private final list:Landroid/widget/ListView;

.field private final longPress:Ljava/lang/Runnable;

.field private position:I


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/widget/ListView;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->handler:Landroid/os/Handler;

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->position:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->fired:Z

    new-instance v0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;-><init>(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)V

    iput-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->longPress:Ljava/lang/Runnable;

    iput-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->activity:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->list:Landroid/widget/ListView;

    return-void
.end method

.method static synthetic access$1100(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)I
    .locals 0

    iget p0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->position:I

    return p0
.end method

.method static synthetic access$1200(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Z
    .locals 0

    iget-boolean p0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->fired:Z

    return p0
.end method

.method static synthetic access$1202(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;Z)Z
    .locals 0

    iput-boolean p1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->fired:Z

    return p1
.end method

.method static synthetic access$1300(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$1500(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/widget/ListView;
    .locals 0

    iget-object p0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->list:Landroid/widget/ListView;

    return-object p0
.end method

.method private cancel()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->handler:Landroid/os/Handler;

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    if-eqz p2, :cond_0

    invoke-direct {p0}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->cancel()V

    :cond_0
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->activity:Landroid/app/Activity;

    const-string v4, "onTouch"

    new-array v5, v0, [Ljava/lang/Class;

    const-class v6, Landroid/view/View;

    aput-object v6, v5, v2

    const-class v6, Landroid/view/MotionEvent;

    aput-object v6, v5, v1

    new-array v6, v0, [Ljava/lang/Object;

    aput-object p1, v6, v2

    aput-object p2, v6, v1

    invoke-static {v3, v4, v5, v6}, Ljp/melodyfiles/app/AppCategorySupport;->access$1600(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v3, p1, Ljava/lang/Boolean;

    if-eqz v3, :cond_0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    move p1, v1

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_0
    move p1, v2

    :goto_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-nez v3, :cond_1

    invoke-direct {p0}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->cancel()V

    iput-boolean v2, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->fired:Z

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->downY:F

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->list:Landroid/widget/ListView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v0, v1, p2}, Landroid/widget/ListView;->pointToPosition(II)I

    move-result p2

    iput p2, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->position:I

    if-nez p1, :cond_6

    if-ltz p2, :cond_6

    iget-object p2, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->handler:Landroid/os/Handler;

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->longPress:Ljava/lang/Runnable;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3

    :cond_1
    if-ne v3, v0, :cond_2

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->activity:Landroid/app/Activity;

    const/4 v1, 0x4

    invoke-static {v0, v1}, Ljp/melodyfiles/app/AppCategorySupport;->access$1800(Landroid/app/Activity;I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->downX:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v1, v0

    if-gtz v1, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    iget v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->downY:F

    sub-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p2, p2, v0

    if-lez p2, :cond_6

    goto :goto_1

    :cond_2
    if-eq v3, v1, :cond_5

    const/4 p2, 0x3

    if-ne v3, p2, :cond_3

    goto :goto_2

    :cond_3
    const/4 p2, 0x5

    if-ne v3, p2, :cond_6

    :cond_4
    :goto_1
    invoke-direct {p0}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->cancel()V

    goto :goto_3

    :cond_5
    :goto_2
    invoke-direct {p0}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->cancel()V

    iget-boolean p2, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->fired:Z

    if-eqz p2, :cond_6

    :try_start_1
    iget-object p2, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->activity:Landroid/app/Activity;

    const-string v0, "listGuardMoved"

    invoke-static {p2, v0, v1}, Ljp/melodyfiles/app/AppCategorySupport;->access$1700(Ljava/lang/Object;Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p2

    :cond_6
    :goto_3
    if-eqz p1, :cond_7

    invoke-direct {p0}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->cancel()V

    :cond_7
    return p1
.end method
