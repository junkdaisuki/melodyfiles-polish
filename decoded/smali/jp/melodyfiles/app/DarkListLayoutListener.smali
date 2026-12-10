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
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/DarkListLayoutListener;->listView:Landroid/widget/ListView;

    if-eqz v0, :cond_dll2_done

    invoke-static {v0}, Ljp/melodyfiles/app/DarkListLayoutListener;->recolor(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/ListView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_dll2_done
    return-void
.end method
