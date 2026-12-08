.class Ljp/melodyfiles/app/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/MainActivity;->showEqualizerDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;

.field final synthetic val$band:S

.field final synthetic val$range:[S


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;S[S)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2659
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$5;->this$0:Ljp/melodyfiles/app/MainActivity;

    iput-short p2, p0, Ljp/melodyfiles/app/MainActivity$5;->val$band:S

    iput-object p3, p0, Ljp/melodyfiles/app/MainActivity$5;->val$range:[S

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 2661
    :try_start_0
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$5;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1}, Ljp/melodyfiles/app/MainActivity;->access$1900(Ljp/melodyfiles/app/MainActivity;)Landroid/media/audiofx/Equalizer;

    move-result-object p1

    iget-short p3, p0, Ljp/melodyfiles/app/MainActivity$5;->val$band:S

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$5;->val$range:[S

    const/4 v1, 0x0

    aget-short v0, v0, v1

    add-int/2addr p2, v0

    int-to-short p2, p2

    invoke-virtual {p1, p3, p2}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2662
    :goto_0
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 2663
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 2664
    return-void
.end method
