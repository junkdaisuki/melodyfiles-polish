.class public Ljp/melodyfiles/app/AiffParser;
.super Ljava/lang/Object;
.source "AiffParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z
    .locals 13

    .line 14
    const-string v0, "AIFF"

    const-string v1, "US-ASCII"

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    const/16 p0, 0xc

    :try_start_1
    new-array v4, p0, [B

    .line 16
    invoke-static {v3, v4, v2, p0}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ge v5, p0, :cond_0

    .line 43
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 16
    return v2

    .line 17
    :cond_0
    :try_start_3
    aget-byte p0, v4, v2

    const/16 v5, 0x46

    if-ne p0, v5, :cond_9

    const/4 p0, 0x1

    aget-byte v5, v4, p0

    const/16 v6, 0x4f

    if-ne v5, v6, :cond_9

    const/4 v5, 0x2

    aget-byte v6, v4, v5

    const/16 v7, 0x52

    if-ne v6, v7, :cond_9

    const/4 v6, 0x3

    aget-byte v6, v4, v6

    const/16 v7, 0x4d

    if-eq v6, v7, :cond_1

    goto/16 :goto_2

    .line 18
    :cond_1
    new-instance v6, Ljava/lang/String;

    const/4 v7, 0x4

    const/16 v8, 0x8

    invoke-direct {v6, v4, v8, v7, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 19
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "AIFC"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v4, :cond_2

    .line 43
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 19
    return v2

    .line 21
    :cond_2
    :try_start_5
    new-array v4, v8, [B

    .line 22
    :goto_0
    invoke-static {v3, v4, v2, v8}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v6

    if-ne v6, v8, :cond_8

    .line 23
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4, v2, v7, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 24
    invoke-static {v4, v7}, Ljp/melodyfiles/app/DsdParser;->u32be([BI)J

    move-result-wide v9

    .line 25
    const-string v11, "COMM"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 26
    const-wide/16 v6, 0x12

    invoke-static {v9, v10, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    long-to-int v1, v6

    .line 27
    const/16 v4, 0x12

    if-ge v1, v4, :cond_3

    .line 43
    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 27
    return v2

    .line 28
    :cond_3
    :try_start_7
    new-array v4, v1, [B

    .line 29
    invoke-static {v3, v4, v2, v1}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v6
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-ge v6, v1, :cond_4

    .line 43
    :try_start_8
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 29
    return v2

    .line 30
    :cond_4
    :try_start_9
    invoke-static {v4, v2}, Ljp/melodyfiles/app/DsdParser;->u16be([BI)I

    move-result v1

    iput v1, p1, Ljp/melodyfiles/app/AudioInfo;->channels:I

    .line 31
    invoke-static {v4, v5}, Ljp/melodyfiles/app/DsdParser;->u32be([BI)J

    move-result-wide v5

    .line 32
    const/4 v1, 0x6

    invoke-static {v4, v1}, Ljp/melodyfiles/app/DsdParser;->u16be([BI)I

    move-result v1

    iput v1, p1, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    .line 33
    invoke-static {v4, v8}, Ljp/melodyfiles/app/AiffParser;->parseExtended80([BI)D

    move-result-wide v7

    .line 34
    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    long-to-int v1, v9

    iput v1, p1, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    .line 35
    iput-object v0, p1, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 36
    const-wide/16 v0, 0x0

    cmpl-double v0, v7, v0

    if-lez v0, :cond_5

    const-wide/16 v0, 0x0

    cmp-long v0, v5, v0

    if-lez v0, :cond_5

    long-to-double v0, v5

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v4

    div-double/2addr v0, v7

    double-to-long v0, v0

    iput-wide v0, p1, Ljp/melodyfiles/app/AudioInfo;->durationMs:J

    .line 37
    :cond_5
    iget p1, p1, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-lez p1, :cond_6

    goto :goto_1

    :cond_6
    move p0, v2

    .line 43
    :goto_1
    :try_start_a
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0

    .line 37
    return p0

    .line 39
    :cond_7
    const-wide/16 v11, 0x2

    :try_start_b
    rem-long v11, v9, v11

    add-long/2addr v9, v11

    invoke-static {v3, v9, v10}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 41
    goto :goto_0

    .line 42
    :cond_8
    nop

    .line 43
    :try_start_c
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 42
    return v2

    .line 43
    :cond_9
    :goto_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_0

    .line 17
    return v2

    .line 14
    :catchall_0
    move-exception p0

    :try_start_d
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_e
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_0

    .line 43
    :catch_0
    move-exception p0

    .line 44
    return v2
.end method

.method static parseExtended80([BI)D
    .locals 13

    .line 50
    aget-byte v0, p0, p1

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    move v1, v2

    .line 51
    :goto_0
    and-int/lit8 v0, v0, 0x7f

    const/16 v3, 0x8

    shl-int/2addr v0, v3

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v0, v4

    .line 52
    nop

    .line 53
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-wide v7, v4

    :goto_1
    if-ge v6, v3, :cond_1

    shl-long/2addr v7, v3

    add-int/lit8 v9, p1, 0x2

    add-int/2addr v9, v6

    aget-byte v9, p0, v9

    int-to-long v9, v9

    const-wide/16 v11, 0xff

    and-long/2addr v9, v11

    or-long/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 54
    :cond_1
    if-nez v0, :cond_2

    cmp-long p0, v7, v4

    if-nez p0, :cond_2

    const-wide/16 p0, 0x0

    return-wide p0

    .line 56
    :cond_2
    ushr-long p0, v7, v2

    long-to-double p0, p0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v2

    const-wide/16 v4, 0x1

    and-long/2addr v4, v7

    long-to-double v4, v4

    add-double/2addr p0, v4

    .line 57
    const-wide/high16 v4, 0x43e0000000000000L    # 9.223372036854776E18

    div-double/2addr p0, v4

    .line 58
    int-to-double v4, v1

    mul-double/2addr v4, p0

    add-int/lit16 v0, v0, -0x3fff

    int-to-double p0, v0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    mul-double/2addr v4, p0

    return-wide v4
.end method
