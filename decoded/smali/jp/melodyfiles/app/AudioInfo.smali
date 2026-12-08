.class public Ljp/melodyfiles/app/AudioInfo;
.super Ljava/lang/Object;
.source "AudioInfo.java"


# instance fields
.field public album:Ljava/lang/String;

.field public artist:Ljava/lang/String;

.field public bitrate:I

.field public bitsPerSample:I

.field public channels:I

.field public dsdName:Ljava/lang/String;

.field public durationMs:J

.field public file:Ljava/io/File;

.field public format:Ljava/lang/String;

.field public sampleRate:I

.field public title:Ljava/lang/String;

.field public totalSamples:J

.field public wavEncoding:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const-string v0, ""

    iput-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 9
    const/4 v1, 0x0

    iput v1, p0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    .line 10
    iput v1, p0, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    .line 11
    iput v1, p0, Ljp/melodyfiles/app/AudioInfo;->channels:I

    .line 12
    iput-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    .line 13
    iput-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    .line 14
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Ljp/melodyfiles/app/AudioInfo;->totalSamples:J

    .line 15
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Ljp/melodyfiles/app/AudioInfo;->durationMs:J

    .line 16
    iput v1, p0, Ljp/melodyfiles/app/AudioInfo;->bitrate:I

    .line 17
    iput-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->title:Ljava/lang/String;

    iput-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    iput-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public displayTitle()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->title:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->title:Ljava/lang/String;

    return-object v0

    .line 49
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isHiRes()Z
    .locals 2

    .line 20
    iget-object v0, p0, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iget v0, p0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    const v1, 0x17700

    if-ge v0, v1, :cond_2

    iget v0, p0, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public specLine()Ljava/lang/String;
    .locals 11

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 27
    iget-object v1, p0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    iget-object v1, p0, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    const-string v2, "ch"

    const-string v3, " / "

    const/16 v4, 0x20

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 29
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    iget v1, p0, Ljp/melodyfiles/app/AudioInfo;->channels:I

    if-lez v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Ljp/melodyfiles/app/AudioInfo;->channels:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 33
    :cond_1
    iget v1, p0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    if-lez v1, :cond_4

    .line 34
    rem-int/lit16 v5, v1, 0x3e8

    const-string v6, "kHz"

    const/16 v7, 0x3e8

    if-nez v5, :cond_2

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    div-int/2addr v4, v7

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 35
    :cond_2
    if-lt v1, v7, :cond_3

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v5, p0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    int-to-double v7, v5

    const-wide v9, 0x408f400000000000L    # 1000.0

    div-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "%.1f"

    invoke-static {v4, v7, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 36
    :cond_3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "Hz"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    :cond_4
    :goto_0
    iget v1, p0, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    if-lez v1, :cond_6

    .line 39
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v4, p0, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "bit"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    const-string v1, "IEEE float"

    iget-object v4, p0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, " float"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 41
    :cond_5
    const-string v1, "PCM"

    iget-object v4, p0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    :cond_6
    :goto_1
    iget v1, p0, Ljp/melodyfiles/app/AudioInfo;->channels:I

    if-lez v1, :cond_7

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Ljp/melodyfiles/app/AudioInfo;->channels:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
