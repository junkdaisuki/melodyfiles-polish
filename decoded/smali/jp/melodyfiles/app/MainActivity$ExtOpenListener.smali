.class Ljp/melodyfiles/app/MainActivity$ExtOpenListener;
.super Ljava/lang/Object;
.source "MainActivity.java"


# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ExtOpenListener"
.end annotation


# instance fields
.field private final index:I

.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;I)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$ExtOpenListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iput p2, p0, Ljp/melodyfiles/app/MainActivity$ExtOpenListener;->index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtOpenListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtOpenListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->extOpenByIndex(I)V

    return-void
.end method
