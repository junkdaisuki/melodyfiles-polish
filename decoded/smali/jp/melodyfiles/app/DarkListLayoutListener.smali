.class public Ljp/melodyfiles/app/DarkListLayoutListener;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field private final listView:Landroid/widget/ListView;


# direct methods
.method public constructor <init>(Landroid/widget/ListView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/DarkListLayoutListener;->listView:Landroid/widget/ListView;

    return-void
.end method

.method private static recolor(Landroid/view/View;)V
    .locals 3

    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_dll_group

    instance-of v0, p0, Landroid/widget/CheckedTextView;

    if-eqz v0, :cond_dll_text

    move-object v0, p0

    check-cast v0, Landroid/widget/CheckedTextView;

    invoke-static {v0}, Ljp/melodyfiles/app/DarkListLayoutListener;->applyRadioMark(Landroid/widget/CheckedTextView;)V

    :cond_dll_text
    check-cast p0, Landroid/widget/TextView;

    const v0, -0x111112

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_dll_group
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_dll_done

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    :goto_dll_loop
    if-ge v0, v1, :cond_dll_done

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Ljp/melodyfiles/app/DarkListLayoutListener;->recolor(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_dll_loop

    :cond_dll_done
    return-void
.end method


.method private static applyRadioMark(Landroid/widget/CheckedTextView;)V
    .locals 10

    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :arm_from_check

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    if-lez v3, :arm_from_check

    if-lez v4, :arm_from_check

    goto :arm_create

    :arm_from_check
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getCheckMarkDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :arm_fallback

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    if-lez v3, :arm_fallback

    if-lez v4, :arm_fallback

    goto :arm_create

    :arm_fallback
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x42000000

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000

    add-float/2addr v2, v3

    float-to-int v3, v2

    move v4, v3

    :arm_create
    new-instance v5, Ljp/melodyfiles/app/RadioMarkDrawable;

    const v6, -0xff6978

    const v7, -0x424243

    invoke-direct {v5, v6, v7, v3, v4}, Ljp/melodyfiles/app/RadioMarkDrawable;-><init>(IIII)V

    const/4 v6, 0x1

    aget-object v6, v0, v6

    const/4 v7, 0x2

    aget-object v7, v0, v7

    const/4 v8, 0x3

    aget-object v8, v0, v8

    invoke-virtual {p0, v5, v6, v7, v8}, Landroid/widget/CheckedTextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/4 v6, 0x0

    invoke-virtual {p0, v6}, Landroid/widget/CheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getDrawableState()[I

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 12

    iget-object v0, p0, Ljp/melodyfiles/app/DarkListLayoutListener;->listView:Landroid/widget/ListView;

    if-eqz v0, :cond_dll2_done

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_dll2_recolor

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "mfMaterialDark"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_dll2_shrink_dark

    const-string v2, "mfMaterialLight"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_dll2_recolor

    const/4 v9, 0x0

    goto :goto_dll2_shrink

    :cond_dll2_shrink_dark
    const/4 v9, 0x1

    :goto_dll2_shrink
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-nez v6, :cond_dll2_has_children

    return-void

    :cond_dll2_has_children
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42300000

    mul-float/2addr v2, v1

    const/high16 v3, 0x3f000000

    add-float/2addr v2, v3

    float-to-int v3, v2

    const/high16 v2, 0x41800000

    mul-float/2addr v2, v1

    const/high16 v4, 0x3f000000

    add-float/2addr v2, v4

    float-to-int v4, v2

    const/4 v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v5, 0x3f000000

    add-float/2addr v2, v5

    float-to-int v5, v2

    invoke-virtual {v0}, Landroid/widget/ListView;->getDividerHeight()I

    move-result v1

    const/4 v10, 0x1

    if-eq v1, v10, :cond_dll2_div_done

    invoke-virtual {v0, v10}, Landroid/widget/ListView;->setDividerHeight(I)V

    :cond_dll2_div_done
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    if-nez v1, :cond_dll2_pad_set

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    if-eqz v1, :cond_dll2_pad_done

    :cond_dll2_pad_set
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    :cond_dll2_pad_done
    invoke-virtual {v0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_dll2_fg_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_dll2_fg_done
    invoke-virtual {v0}, Landroid/view/View;->isClipToOutline()Z

    move-result v1

    if-eqz v1, :cond_dll2_clip_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClipToOutline(Z)V

    :cond_dll2_clip_done
    invoke-virtual {v0}, Landroid/widget/ListView;->getItemsCanFocus()Z

    move-result v1

    if-eqz v1, :cond_dll2_focus_done

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setItemsCanFocus(Z)V

    :cond_dll2_focus_done

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    const/4 v7, 0x0

    :goto_dll2_loop
    if-ge v7, v6, :cond_dll2_shrunk

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_dll2_row_click_done

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_dll2_row_click_done
    invoke-virtual {v8}, Landroid/view/View;->isFocusable()Z

    move-result v1

    if-eqz v1, :cond_dll2_row_focus_done

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/view/View;->setFocusable(Z)V

    :cond_dll2_row_focus_done
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v1

    if-eq v1, v3, :cond_dll2_next

    invoke-virtual {v8, v3}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    if-eqz v10, :cond_dll2_lp_done

    iget v1, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v1, v3, :cond_dll2_lp_done

    iput v3, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v8, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_dll2_lp_done
    invoke-virtual {v8, v4, v5, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    instance-of v1, v8, Landroid/widget/TextView;

    if-eqz v1, :cond_dll2_wrap

    move-object v11, v8

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setHeight(I)V

    goto :cond_dll2_text

    :cond_dll2_wrap
    instance-of v1, v8, Landroid/view/ViewGroup;

    if-eqz v1, :cond_dll2_next

    move-object v10, v8

    check-cast v10, Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-eqz v1, :cond_dll2_next

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    instance-of v1, v11, Landroid/widget/TextView;

    if-eqz v1, :cond_dll2_next

    check-cast v11, Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v11, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    :cond_dll2_text
    const/high16 v1, 0x41800000

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, 0x800013

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    if-eqz v9, :cond_dll2_next

    const v1, -0x111112

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_dll2_next
    add-int/lit8 v7, v7, 0x1

    goto :goto_dll2_loop

    :cond_dll2_shrunk
    goto :cond_dll2_done

    :cond_dll2_recolor
    invoke-static {v0}, Ljp/melodyfiles/app/DarkListLayoutListener;->recolor(Landroid/view/View;)V

    :cond_dll2_remove

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_dll2_done
    return-void
.end method
