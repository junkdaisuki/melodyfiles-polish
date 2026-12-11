.class public final Ljp/melodyfiles/app/MainActivity$DrawerListener;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final activity:Ljp/melodyfiles/app/MainActivity;

.field private final code:I

.field private final gen:I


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

.method public run()V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->activity:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$DrawerListener;->gen:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->drawerHide(I)V

    return-void
.end method
