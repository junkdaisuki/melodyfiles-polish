.class public Ljp/melodyfiles/app/DapHeaderTouchListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private final activity:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method public constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/DapHeaderTouchListener;->activity:Ljp/melodyfiles/app/MainActivity;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    iget-object v0, p0, Ljp/melodyfiles/app/DapHeaderTouchListener;->activity:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0, p2}, Ljp/melodyfiles/app/MainActivity;->handleDapSwipeTouch(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
