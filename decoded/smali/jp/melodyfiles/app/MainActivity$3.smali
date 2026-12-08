.class Ljp/melodyfiles/app/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/MainActivity;->buildPlayerPanel()Landroid/widget/LinearLayout;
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

    .line 1037
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 1039
    if-eqz p3, :cond_0

    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1040
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1}, Ljp/melodyfiles/app/MainActivity;->access$500(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    int-to-long v0, p2

    invoke-static {v0, v1}, Ljp/melodyfiles/app/AudioUtil;->formatDuration(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " / "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    .line 1041
    invoke-static {p3}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object p3

    invoke-virtual {p3}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p3

    int-to-long v0, p3

    invoke-static {v0, v1}, Ljp/melodyfiles/app/AudioUtil;->formatDuration(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1040
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1043
    :cond_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 1044
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Ljp/melodyfiles/app/MainActivity;->access$102(Ljp/melodyfiles/app/MainActivity;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 2

    .line 1046
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$102(Ljp/melodyfiles/app/MainActivity;Z)Z

    .line 1047
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$3;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 1048
    :cond_0
    return-void
.end method
