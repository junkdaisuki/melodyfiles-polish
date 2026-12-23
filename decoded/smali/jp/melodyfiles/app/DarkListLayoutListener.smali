.class public Ljp/melodyfiles/app/DarkListLayoutListener;
.super Ljava/lang/Object;

# interfaces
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

.method private static applyRadioMark(Landroid/widget/CheckedTextView;)V
    .locals 10

    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    instance-of v3, v2, Ljp/melodyfiles/app/RadioMarkDrawable;

    if-nez v3, :cond_mf483_radio_already

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    if-lez v3, :cond_0

    if-lez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getCheckMarkDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    if-lez v3, :cond_1

    if-lez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x42000000    # 32.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v3, v2

    move v4, v3

    :goto_0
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

    :cond_mf483_radio_already
    return-void
.end method

.method private static recolor(Landroid/view/View;)V
    .locals 3

    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    instance-of v0, p0, Landroid/widget/CheckedTextView;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/widget/CheckedTextView;

    invoke-static {v0}, Ljp/melodyfiles/app/DarkListLayoutListener;->applyRadioMark(Landroid/widget/CheckedTextView;)V

    :cond_0
    check-cast p0, Landroid/widget/TextView;

    const v0, -0x111112

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Ljp/melodyfiles/app/DarkListLayoutListener;->recolor(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 14

    iget-object v0, p0, Ljp/melodyfiles/app/DarkListLayoutListener;->listView:Landroid/widget/ListView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "mfMaterialDark"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "mfMaterialLight"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v9, 0x0

    goto :goto_0

    :cond_0
    const/4 v9, 0x1

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-nez v6, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42300000    # 44.0f

    mul-float/2addr v2, v1

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v2, v3

    float-to-int v3, v2

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v2, v1

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v2, v4

    float-to-int v4, v2

    const/4 v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v2, v5

    float-to-int v5, v2

    invoke-virtual {v0}, Landroid/widget/ListView;->getDividerHeight()I

    move-result v1

    const/4 v10, 0x1

    if-eq v1, v10, :cond_divider_ok

    invoke-virtual {v0, v10}, Landroid/widget/ListView;->setDividerHeight(I)V

    :cond_divider_ok
    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    if-nez v1, :cond_padding_set

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    if-eqz v1, :cond_padding_ok

    :cond_padding_set
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    :cond_padding_ok
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    instance-of v10, v11, Landroid/view/View;

    if-eqz v10, :cond_parent_pad_ok

    check-cast v11, Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getPaddingTop()I

    move-result v10

    if-nez v10, :cond_parent_pad_set

    invoke-virtual {v11}, Landroid/view/View;->getPaddingBottom()I

    move-result v10

    if-eqz v10, :cond_parent_pad_ok

    :cond_parent_pad_set
    invoke-virtual {v11}, Landroid/view/View;->getPaddingLeft()I

    move-result v10

    const/4 v1, 0x0

    invoke-virtual {v11}, Landroid/view/View;->getPaddingRight()I

    move-result v11

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2, v10, v1, v11, v1}, Landroid/view/View;->setPadding(IIII)V

    :cond_parent_pad_ok
    invoke-virtual {v0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v11

    if-eqz v11, :cond_fg_ok

    const/4 v10, 0x0

    invoke-virtual {v0, v10}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v10}, Landroid/view/View;->setClipToOutline(Z)V

    :cond_fg_ok
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v7, 0x0

    invoke-virtual {v0}, Landroid/widget/AbsListView;->getSelector()Landroid/graphics/drawable/Drawable;

    move-result-object v11

    instance-of v10, v11, Landroid/graphics/drawable/StateListDrawable;

    if-nez v10, :cond_sel_ok

    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v10, -0x1

    invoke-virtual {v11, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v9, :cond_sel_light

    const v10, 0x29ffffff

    goto :goto_sel_color

    :cond_sel_light
    const v10, 0x1f000000

    :goto_sel_color
    invoke-static {v10}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    new-instance v7, Landroid/graphics/drawable/RippleDrawable;

    const/4 v10, 0x0

    invoke-direct {v7, v1, v10, v11}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v7}, Ljp/melodyfiles/app/MainActivity;->slowGlow(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/AbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    :cond_sel_ok
    const/4 v10, 0x1

    invoke-virtual {v0, v10}, Landroid/widget/AbsListView;->setDrawSelectorOnTop(Z)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_5

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    instance-of v1, v10, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v1, :mf558_child_bg_ok

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :mf558_child_bg_ok
    invoke-virtual {v8}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    instance-of v1, v10, Landroid/graphics/drawable/RippleDrawable;

    if-eqz v1, :mf558_child_fg_ok

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :mf558_child_fg_ok
    # Multi-line rows (trash popup: name / size / original place)
    # keep a row as tall as their actual line count (two lines
    # 64dp, three lines 84dp) with the text block centred
    # vertically, instead of one fixed tall row for every item.
    instance-of v1, v8, Landroid/widget/TextView;

    if-eqz v1, :mf656_not_multiline

    move-object v11, v8

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v11}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :mf656_not_multiline

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    # Count lines: v12 = line count, v13 = scan index.
    const/4 v12, 0x1

    const/4 v13, 0x0

    :mf660_count_loop
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v13, v10, :mf660_count_done

    invoke-virtual {v1, v13}, Ljava/lang/String;->charAt(I)C

    move-result v10

    const/16 v1, 0xa

    if-ne v10, v1, :mf660_count_next

    add-int/lit8 v12, v12, 0x1

    :mf660_count_next
    add-int/lit8 v13, v13, 0x1

    # Reload the string for the next length check.
    invoke-virtual {v11}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    goto :mf660_count_loop

    :mf660_count_done
    const/4 v10, 0x1

    if-le v12, v10, :mf656_not_multiline

    invoke-virtual {v8}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    # height dp = 24 + lines * 20 (two lines 64, three lines 84)
    mul-int/lit8 v12, v12, 0x14

    add-int/lit8 v12, v12, 0x18

    int-to-float v10, v12

    mul-float/2addr v10, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v10, v1

    float-to-int v10, v10

    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v1

    if-eq v1, v10, :cond_4

    const/4 v2, 0x1

    invoke-virtual {v8, v10}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :mf656_ml_pad

    iput v10, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v8, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :mf656_ml_pad
    invoke-virtual {v8}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v10, v1

    float-to-int v10, v10

    invoke-virtual {v8, v4, v10, v4, v10}, Landroid/view/View;->setPadding(IIII)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, 0x800013

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    if-eqz v9, :cond_4

    const v1, -0x111112

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :cond_4

    :mf656_not_multiline
    if-eqz v9, :cond_mf483_radio_done

    instance-of v1, v8, Landroid/widget/CheckedTextView;

    if-eqz v1, :cond_mf483_radio_done

    move-object v11, v8

    check-cast v11, Landroid/widget/CheckedTextView;

    invoke-static {v11}, Ljp/melodyfiles/app/DarkListLayoutListener;->applyRadioMark(Landroid/widget/CheckedTextView;)V

    :cond_mf483_radio_done
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    move-result v1

    if-eq v1, v3, :cond_4

    const/4 v2, 0x1

    invoke-virtual {v8, v3}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    if-eqz v10, :cond_2

    iget v1, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v1, v3, :cond_2

    iput v3, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v8, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    invoke-virtual {v8, v4, v5, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    instance-of v1, v8, Landroid/widget/TextView;

    if-eqz v1, :cond_3

    move-object v11, v8

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setHeight(I)V

    goto :goto_2

    :cond_3
    instance-of v1, v8, Landroid/view/ViewGroup;

    if-eqz v1, :cond_4

    move-object v10, v8

    check-cast v10, Landroid/view/ViewGroup;

    invoke-virtual {v10}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    instance-of v1, v11, Landroid/widget/TextView;

    if-eqz v1, :cond_4

    check-cast v11, Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v11, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    :goto_2
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, 0x800013

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    if-eqz v9, :cond_4

    const v1, -0x111112

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_5
    # Size the list to the rows it actually holds. Fixing it from
    # the single-line 44dp row clipped multi-line rows (trash
    # popup name / size / original place) at the divider.
    invoke-virtual {v0}, Landroid/widget/AdapterView;->getCount()I

    move-result v1

    if-ne v1, v6, :cond_mf483_alpha_restore

    if-eqz v6, :cond_mf483_alpha_restore

    const/4 v1, 0x0

    const/4 v7, 0x0

    :mf659_sum_loop
    if-ge v7, v6, :mf659_sum_done

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :mf659_sum_measured

    iget v11, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-gtz v11, :mf659_sum_add

    :mf659_sum_measured
    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v11

    if-gtz v11, :mf659_sum_add

    move v11, v3

    :mf659_sum_add
    add-int/2addr v1, v11

    add-int/lit8 v7, v7, 0x1

    goto :mf659_sum_loop

    :mf659_sum_done
    # Cap the list height at the screen height minus the title
    # row, the button row and the window margins, so a long
    # list scrolls inside the dialog and the button row stays
    # on screen instead of being pushed off the bottom.
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v10

    iget v11, v10, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v10, v10, Landroid/util/DisplayMetrics;->density:F

    const/high16 v12, 0x42f00000    # 120.0f

    mul-float/2addr v10, v12

    float-to-int v10, v10

    sub-int/2addr v11, v10

    if-lez v11, :mf691_cap_done

    if-le v1, v11, :mf691_cap_done

    move v1, v11

    :mf691_cap_done
    add-int/lit8 v7, v6, -0x1

    invoke-virtual {v0}, Landroid/widget/ListView;->getDividerHeight()I

    move-result v10

    mul-int/2addr v7, v10

    add-int/2addr v1, v7

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    if-eqz v7, :cond_mf483_alpha_restore

    iget v10, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v10, v1, :cond_mf483_alpha_check

    iput v1, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v7}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    :cond_mf483_alpha_check
    if-nez v2, :goto_3

    :cond_mf483_alpha_restore
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    goto :goto_3

    :cond_6
    invoke-static {v0}, Ljp/melodyfiles/app/DarkListLayoutListener;->recolor(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_7
    :goto_3
    return-void
.end method
