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

.field private downX:F

.field private downY:F

.field private final gen:I

.field private moved:Z

.field private glowView:Landroid/view/View;

.field private glowStage:I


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
.method private clearGlow(Landroid/view/View;)V
    .locals 2

    if-eqz p1, :cond_mf548_done

    invoke-virtual {p1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_mf548_invalidate

    const/4 v1, 0x0

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_mf548_invalidate

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->hasGlow(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-eqz v1, :cond_mf548_invalidate

    const/4 v1, 0x0

    new-array v1, v1, [I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_mf548_invalidate
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    :cond_mf548_done
    return-void
.end method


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

    if-lt v0, v1, :cond_1

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    add-int/lit16 v2, v0, -0xc8

    invoke-virtual {v1, v2}, Ljp/melodyfiles/app/MainActivity;->drawerHistoryOpen(I)V

    return-void

    :cond_1
    const/16 v1, 0x6e

    if-lt v0, v1, :cond_2

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    add-int/lit8 v2, v0, -0x6e

    invoke-virtual {v1, v2}, Ljp/melodyfiles/app/MainActivity;->drawerFavOpen(I)V

    return-void

    :cond_2
    const/16 v1, 0x64

    if-lt v0, v1, :cond_3

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    add-int/lit8 v2, v0, -0x64

    invoke-virtual {v1, v2}, Ljp/melodyfiles/app/MainActivity;->drawerTabSelect(I)V

    return-void

    :cond_3
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v1, v0}, Ljp/melodyfiles/app/MainActivity;->drawerNav(I)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    const/4 v1, -0x4

    if-ne v0, v1, :cond_mf379_normal

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_mf379_notdown

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    invoke-virtual {p1, v1, v2}, Landroid/view/View;->drawableHotspotChanged(FF)V

    return v0

    :cond_mf379_notdown
    const/4 v1, 0x2

    if-ne v0, v1, :cond_mf379_notmove

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    if-eqz v0, :cond_mf379_check

    const/4 v0, 0x1

    return v0

    :cond_mf379_check
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    const/4 v3, 0x2

    div-int/2addr v0, v3

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    sub-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v3, v1, v0

    if-gtz v3, :cond_mf379_moved

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    sub-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v3, v1, v0

    if-lez v3, :cond_mf379_consume

    :cond_mf379_moved
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    invoke-virtual {p1}, Landroid/view/View;->cancelPendingInputEvents()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    :cond_mf379_consume
    const/4 v0, 0x1

    return v0

    :cond_mf379_notmove
    const/4 v1, 0x1

    if-ne v0, v1, :cond_mf379_cancel

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    if-eqz v0, :cond_mf379_focus

    invoke-virtual {p1}, Landroid/view/View;->cancelPendingInputEvents()V

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0

    :cond_mf379_focus
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_mf379_done

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    const/4 v4, 0x0

    invoke-virtual {v2, p1, v4}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_mf379_done
    const/4 v0, 0x1

    return v0

    :cond_mf379_cancel
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    invoke-virtual {p1}, Landroid/view/View;->cancelPendingInputEvents()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0

    :cond_mf379_normal
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    const/4 v1, -0x2

    if-ne v0, v1, :cond_2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v2, v0, v1}, Ljp/melodyfiles/app/MainActivity;->overflowNavTap(FF)Z

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0

    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    invoke-virtual {p1, v1, v2}, Landroid/view/View;->drawableHotspotChanged(FF)V

    invoke-virtual {p1}, Landroid/view/View;->refreshDrawableState()V

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_mf563_bg_done

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_mf563_bg_done
    invoke-virtual {p1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_mf563_fg_done

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_mf563_fg_done
    invoke-virtual {p1, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v4, 0x0

    iput v4, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowStage:I

    invoke-virtual {p1}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_mf566_bounds_done

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v3, v4, v4, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a7

    aput v2, v1, v4

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    instance-of v4, v3, Landroid/graphics/drawable/InsetDrawable;

    if-eqz v4, :mf570_down_fg_not_inset

    move-object v1, v3

    check-cast v1, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/InsetDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :mf570_down_fg_unwrapped

    :mf570_down_fg_not_inset
    move-object v1, v3

    :mf570_down_fg_unwrapped
    if-eqz v1, :mf570_down_fg_alpha_done

    instance-of v4, v1, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v4, :mf570_down_fg_alpha_done

    check-cast v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/StateListDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :mf570_down_fg_alpha_done

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :mf570_down_fg_alpha_done
    const/4 v4, 0x0

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_mf566_bounds_done
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_mf569_bg_done

    invoke-static {v3}, Ljp/melodyfiles/app/MainActivity;->hasGlow(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-eqz v1, :cond_mf569_bg_done

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v3, v4, v4, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a7

    aput v2, v1, v4

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    instance-of v4, v3, Landroid/graphics/drawable/InsetDrawable;

    if-eqz v4, :mf570_down_bg_not_inset

    move-object v1, v3

    check-cast v1, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/InsetDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :mf570_down_bg_unwrapped

    :mf570_down_bg_not_inset
    move-object v1, v3

    :mf570_down_bg_unwrapped
    if-eqz v1, :mf570_down_bg_alpha_done

    instance-of v4, v1, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v4, :mf570_down_bg_alpha_done

    check-cast v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/StateListDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :mf570_down_bg_alpha_done

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :mf570_down_bg_alpha_done
    const/4 v4, 0x0

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    :cond_mf569_bg_done
    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    const/4 v0, 0x0

    return v0

    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iget v4, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    const/4 v3, -0x3

    if-ne v4, v3, :cond_mf376_slop

    const/4 v3, 0x2

    div-int/2addr v0, v3

    :cond_mf376_slop
    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downX:F

    sub-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    move v4, v1

    cmpg-float v3, v1, v0

    if-gtz v3, :cond_5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->downY:F

    sub-float v1, v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpg-float v3, v1, v0

    if-gtz v3, :cond_5

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v0, v2

    cmpg-float v3, v4, v2

    if-gtz v3, :cond_mf549_clear

    cmpg-float v3, v1, v2

    if-lez v3, :cond_6

    :cond_mf549_clear
    goto :cond_6

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    invoke-virtual {p1}, Landroid/view/View;->cancelPendingInputEvents()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0

    :cond_7
    const/4 v1, 0x5

    if-eq v0, v1, :cond_mf552_pointer

    const/4 v1, 0x6

    if-eq v0, v1, :cond_mf552_pointer

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    invoke-virtual {p1}, Landroid/view/View;->cancelPendingInputEvents()V

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0

    :cond_8
    iget-boolean v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    if-eqz v0, :cond_mf549_up

    invoke-virtual {p1}, Landroid/view/View;->cancelPendingInputEvents()V

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0

    :cond_mf549_up
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    const/4 v1, -0x3

    if-ne v0, v1, :cond_9

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowView:Landroid/view/View;

    const/4 v1, 0x1

    iput v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowStage:I

    const-wide/16 v0, 0x32

    invoke-virtual {p1, p0, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_9
    const/4 v0, 0x0

    return v0

    :cond_mf552_pointer
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->moved:Z

    invoke-virtual {p1}, Landroid/view/View;->cancelPendingInputEvents()V

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setPressed(Z)V

    const/4 v0, 0x1

    return v0
.end method

.method public run()V
    .locals 6

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->code:I

    const/4 v1, -0x3

    if-ne v0, v1, :cond_mf566_hide

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowView:Landroid/view/View;

    if-eqz v0, :cond_mf566_done

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowStage:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_mf566_clear

    const/4 v1, 0x2

    iput v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowStage:I

    invoke-virtual {v0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_mf569_bg_reshow

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v5, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a7

    aput v2, v1, v4

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    instance-of v4, v5, Landroid/graphics/drawable/InsetDrawable;

    if-eqz v4, :mf570_run_fg_not_inset

    move-object v1, v5

    check-cast v1, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/InsetDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :mf570_run_fg_unwrapped

    :mf570_run_fg_not_inset
    move-object v1, v5

    :mf570_run_fg_unwrapped
    if-eqz v1, :mf570_run_fg_alpha_done

    instance-of v4, v1, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v4, :mf570_run_fg_alpha_done

    check-cast v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/StateListDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :mf570_run_fg_alpha_done

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :mf570_run_fg_alpha_done
    const/4 v4, 0x0

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_mf569_bg_reshow
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_mf566_sched

    invoke-static {v5}, Ljp/melodyfiles/app/MainActivity;->hasGlow(Landroid/graphics/drawable/Drawable;)Z

    move-result v1

    if-eqz v1, :cond_mf566_sched

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v5, v4, v4, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v1, 0x1

    new-array v1, v1, [I

    const v2, 0x10100a7

    aput v2, v1, v4

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    instance-of v4, v5, Landroid/graphics/drawable/InsetDrawable;

    if-eqz v4, :mf570_run_bg_not_inset

    move-object v1, v5

    check-cast v1, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/InsetDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :mf570_run_bg_unwrapped

    :mf570_run_bg_not_inset
    move-object v1, v5

    :mf570_run_bg_unwrapped
    if-eqz v1, :mf570_run_bg_alpha_done

    instance-of v4, v1, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v4, :mf570_run_bg_alpha_done

    check-cast v1, Landroid/graphics/drawable/StateListDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/StateListDrawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :mf570_run_bg_alpha_done

    const/16 v4, 0xff

    invoke-virtual {v1, v4}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :mf570_run_bg_alpha_done
    const/4 v4, 0x0

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_mf566_sched
    const-wide/16 v2, 0x1c2

    invoke-virtual {v0, p0, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_mf566_done
    return-void

    :cond_mf566_clear
    invoke-direct {p0, v0}, Ljp/melodyfiles/app/MainActivity$DrawerListener;->clearGlow(Landroid/view/View;)V

    const/4 v1, 0x0

    iput-object v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowView:Landroid/view/View;

    iput v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->glowStage:I

    return-void

    :cond_mf566_hide
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->gen:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->drawerHide(I)V

    return-void
.end method
