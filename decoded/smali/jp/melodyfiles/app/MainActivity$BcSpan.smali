.class public Ljp/melodyfiles/app/MainActivity$BcSpan;
.super Landroid/text/style/ClickableSpan;
.source "BcSpan"


# instance fields
.field public final f$0:Ljp/melodyfiles/app/MainActivity;

.field public final f$1:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$BcSpan;->f$0:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$BcSpan;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$BcSpan;->f$1:Ljava/io/File;

    if-eqz v0, :cond_home

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$BcSpan;->f$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$BcSpan;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->bcSpanOpen(Ljava/io/File;)V

    return-void

    :cond_home
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$BcSpan;->f$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->bcSpanHome()V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .locals 0

    return-void
.end method
