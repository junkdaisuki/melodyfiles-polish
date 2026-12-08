.class Ljp/melodyfiles/app/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/MainActivity;->buildDapPanel()Landroid/widget/FrameLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    .line 1184
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$4;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 1185
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1186
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$4;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ljp/melodyfiles/app/MainActivity;->access$102(Ljp/melodyfiles/app/MainActivity;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 1188
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$4;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$102(Ljp/melodyfiles/app/MainActivity;Z)Z

    .line 1189
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$4;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$4;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 1190
    :cond_0
    return-void
.end method
