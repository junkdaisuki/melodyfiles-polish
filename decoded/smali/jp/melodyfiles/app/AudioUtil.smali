.class public Ljp/melodyfiles/app/AudioUtil;
.super Ljava/lang/Object;
.source "AudioUtil.java"


# static fields
.field public static final EXTENSIONS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 9
    const-string v0, "flac"

    const-string v1, "wav"

    const-string v2, "mp3"

    const-string v3, "m4a"

    const-string v4, "aac"

    const-string v5, "ogg"

    const-string v6, "opus"

    const-string v7, "aif"

    const-string v8, "aiff"

    const-string v9, "alac"

    const-string v10, "mka"

    const-string v11, "wma"

    const-string v12, "dsf"

    const-string v13, "dff"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/melodyfiles/app/AudioUtil;->EXTENSIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static analyze(Ljava/io/File;)Ljp/melodyfiles/app/AudioInfo;
    .locals 7

    .line 29
    new-instance v0, Ljp/melodyfiles/app/AudioInfo;

    invoke-direct {v0}, Ljp/melodyfiles/app/AudioInfo;-><init>()V

    .line 30
    iput-object p0, v0, Ljp/melodyfiles/app/AudioInfo;->file:Ljava/io/File;

    .line 31
    invoke-static {p0}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 32
    nop

    .line 33
    const-string v2, "wav"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "aiff"

    const-string v4, "aif"

    if-eqz v2, :cond_0

    invoke-static {p0, v0}, Ljp/melodyfiles/app/WavParser;->parse(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z

    move-result v2

    goto :goto_1

    .line 34
    :cond_0
    const-string v2, "flac"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FlacParser;->parse(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z

    move-result v2

    goto :goto_1

    .line 35
    :cond_1
    const-string v2, "dsf"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0, v0}, Ljp/melodyfiles/app/DsdParser;->parseDsf(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z

    move-result v2

    goto :goto_1

    .line 36
    :cond_2
    const-string v2, "dff"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {p0, v0}, Ljp/melodyfiles/app/DsdParser;->parseDff(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z

    move-result v2

    goto :goto_1

    .line 37
    :cond_3
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    goto :goto_1

    :cond_5
    :goto_0
    invoke-static {p0, v0}, Ljp/melodyfiles/app/AiffParser;->parse(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z

    move-result v2

    .line 38
    :goto_1
    if-nez v2, :cond_8

    .line 39
    iget-object v5, v0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    if-eqz v5, :cond_6

    iget-object v5, v0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 40
    :cond_6
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 41
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_7
    const-string v1, "AIFF"

    iput-object v1, v0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 44
    :cond_8
    new-instance v1, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v1}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 46
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/lang/String;)V

    .line 47
    const/16 p0, 0x9

    invoke-virtual {v1, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0

    .line 48
    const-wide/16 v3, 0x0

    if-eqz p0, :cond_9

    iget-wide v5, v0, Ljp/melodyfiles/app/AudioInfo;->durationMs:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v5, v5, v3

    if-gez v5, :cond_9

    .line 49
    :try_start_1
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    iput-wide v5, v0, Ljp/melodyfiles/app/AudioInfo;->durationMs:J
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 51
    :cond_9
    :goto_2
    const/16 p0, 0x14

    :try_start_2
    invoke-virtual {v1, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 52
    if-eqz p0, :cond_a

    :try_start_3
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, v0, Ljp/melodyfiles/app/AudioInfo;->bitrate:I
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_3

    :catch_1
    move-exception p0

    .line 53
    :cond_a
    :goto_3
    const/16 p0, 0x29

    :try_start_4
    invoke-virtual {v1, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    .line 55
    const/4 p0, 0x7

    invoke-virtual {v1, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljp/melodyfiles/app/AudioUtil;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Ljp/melodyfiles/app/AudioInfo;->title:Ljava/lang/String;

    .line 56
    const/4 p0, 0x2

    invoke-virtual {v1, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljp/melodyfiles/app/AudioUtil;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Ljp/melodyfiles/app/AudioInfo;->artist:Ljava/lang/String;

    .line 57
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljp/melodyfiles/app/AudioUtil;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Ljp/melodyfiles/app/AudioInfo;->album:Ljava/lang/String;

    .line 59
    iget-wide v5, v0, Ljp/melodyfiles/app/AudioInfo;->durationMs:J

    cmp-long p0, v5, v3

    if-gez p0, :cond_b

    if-eqz v2, :cond_b

    const-string p0, "FLAC"

    iget-object v2, v0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 64
    :cond_b
    :try_start_5
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_5

    :catchall_0
    move-exception p0

    :try_start_6
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_4

    :catch_2
    move-exception v0

    .line 65
    :goto_4
    throw p0

    .line 62
    :catch_3
    move-exception p0

    .line 64
    :try_start_7
    invoke-virtual {v1}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_4

    goto :goto_5

    :catch_4
    move-exception p0

    .line 65
    nop

    .line 66
    :goto_5
    return-object v0
.end method

.method public static extOf(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 22
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 23
    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 24
    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s*[\\(\uff08]\\d+[\\)\uff09]$"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static formatDuration(J)Ljava/lang/String;
    .locals 8

    .line 72
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    const-string p0, "--:--"

    return-object p0

    .line 73
    :cond_0
    const-wide/16 v2, 0x3e8

    div-long/2addr p0, v2

    .line 74
    const-wide/16 v2, 0xe10

    div-long v4, p0, v2

    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    rem-long/2addr p0, v6

    .line 75
    cmp-long v0, v4, v0

    if-lez v0, :cond_1

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 76
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static formatSize(J)Ljava/lang/String;
    .locals 4

    .line 80
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 81
    :cond_0
    const-string v0, "GB"

    const-string v1, "TB"

    const-string v2, "KB"

    const-string v3, "MB"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 82
    long-to-double p0, p0

    .line 83
    const/4 v1, -0x1

    .line 84
    :cond_1
    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v2

    add-int/lit8 v1, v1, 0x1

    cmpl-double v2, p0, v2

    if-ltz v2, :cond_2

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1

    .line 85
    :cond_2
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    aget-object p1, v0, v1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f %s"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isAudio(Ljava/io/File;)Z
    .locals 5

    .line 15
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 16
    :cond_0
    invoke-static {p0}, Ljp/melodyfiles/app/AudioUtil;->extOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    .line 17
    sget-object v0, Ljp/melodyfiles/app/AudioUtil;->EXTENSIONS:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 18
    :cond_2
    return v1
.end method

.method private static nz(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 69
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method
