.class Ljp/melodyfiles/app/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/MainActivity;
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

    .line 233
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 235
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$100(Ljp/melodyfiles/app/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 237
    :try_start_0
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 238
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$200(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 239
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$300(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$400(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/SeekBar;

    move-result-object v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 241
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljp/melodyfiles/app/AudioUtil;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    .line 242
    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Ljp/melodyfiles/app/AudioUtil;->formatDuration(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 243
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$500(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 244
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$600(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 245
    :catch_0
    move-exception v0

    :goto_0
    nop

    .line 247
    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$700(Ljp/melodyfiles/app/MainActivity;)Ljp/melodyfiles/app/Lyrics;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 249
    :try_start_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$700(Ljp/melodyfiles/app/MainActivity;)Ljp/melodyfiles/app/Lyrics;

    move-result-object v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$000(Ljp/melodyfiles/app/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ljp/melodyfiles/app/Lyrics;->indexAt(J)I

    move-result v0

    .line 250
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$800(Ljp/melodyfiles/app/MainActivity;)I

    move-result v1

    if-eq v0, v1, :cond_4

    .line 251
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1, v0}, Ljp/melodyfiles/app/MainActivity;->access$802(Ljp/melodyfiles/app/MainActivity;I)I

    .line 252
    if-ltz v0, :cond_2

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$700(Ljp/melodyfiles/app/MainActivity;)Ljp/melodyfiles/app/Lyrics;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/melodyfiles/app/Lyrics;->lineAt(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    .line 253
    :goto_1
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$900(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$900(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    :cond_3
    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$1000(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v1}, Ljp/melodyfiles/app/MainActivity;->access$1000(Ljp/melodyfiles/app/MainActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 256
    :catch_1
    move-exception v0

    :cond_4
    :goto_2
    nop

    .line 258
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 259
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v2}, Ljp/melodyfiles/app/MainActivity;->access$1100(Ljp/melodyfiles/app/MainActivity;)Ljp/melodyfiles/app/AudioInfo;

    move-result-object v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v2}, Ljp/melodyfiles/app/MainActivity;->access$1200(Ljp/melodyfiles/app/MainActivity;)J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-lez v2, :cond_6

    .line 260
    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v2, v0, v1}, Ljp/melodyfiles/app/MainActivity;->access$1202(Ljp/melodyfiles/app/MainActivity;J)J

    .line 261
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$1300(Ljp/melodyfiles/app/MainActivity;)V

    .line 263
    :cond_6
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$1;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {v0}, Ljp/melodyfiles/app/MainActivity;->access$1400(Ljp/melodyfiles/app/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 264
    return-void
.end method
