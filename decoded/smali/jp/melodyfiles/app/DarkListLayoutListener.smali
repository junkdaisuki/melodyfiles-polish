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
    .locals 8

    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v6, -0x1989b8

    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const v3, 0x1010420

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v2

    if-eqz v2, :arm_size

    iget v2, v1, Landroid/util/TypedValue;->type:I

    const/16 v3, 0x1c

    if-lt v2, v3, :arm_res

    const/16 v3, 0x1f

    if-gt v2, v3, :arm_res

    iget v6, v1, Landroid/util/TypedValue;->data:I

    goto :arm_size

    :arm_res
    iget v2, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz v2, :arm_size

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v1, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v6

    :arm_size
    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getCheckMarkDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :arm_fallback

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    if-lez v2, :arm_fallback

    if-lez v3, :arm_fallback

    goto :arm_create

    :arm_fallback
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x42000000

    mul-float/2addr v1, v2

    const/high16 v2, 0x3f000000

    add-float/2addr v1, v2

    float-to-int v2, v1

    move v3, v2

    :arm_create
    new-instance v1, Ljp/melodyfiles/app/RadioMarkDrawable;

    const v4, -0x424242

    invoke-direct {v1, v6, v4, v2, v3}, Ljp/melodyfiles/app/RadioMarkDrawable;-><init>(IIII)V

    invoke-virtual {p0, v1}, Landroid/widget/CheckedTextView;->setCheckMarkDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/widget/CheckedTextView;->getDrawableState()[I

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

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
