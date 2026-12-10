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
