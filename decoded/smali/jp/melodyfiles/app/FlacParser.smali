.class public Ljp/melodyfiles/app/FlacParser;
.super Ljava/lang/Object;
.source "FlacParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z
    .locals 14

    .line 14
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    const/4 p0, 0x4

    :try_start_1
    new-array v2, p0, [B

    .line 16
    invoke-static {v1, v2, v0, p0}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ge v3, p0, :cond_0

    .line 43
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 16
    return v0

    .line 17
    :cond_0
    :try_start_3
    aget-byte v3, v2, v0

    const/16 v4, 0x66

    if-ne v3, v4, :cond_8

    const/4 v3, 0x1

    aget-byte v4, v2, v3

    const/16 v5, 0x4c

    if-ne v4, v5, :cond_8

    const/4 v4, 0x2

    aget-byte v5, v2, v4

    const/16 v6, 0x61

    if-ne v5, v6, :cond_8

    const/4 v5, 0x3

    aget-byte v2, v2, v5

    const/16 v6, 0x43

    if-eq v2, v6, :cond_1

    goto/16 :goto_1

    .line 18
    :cond_1
    new-array v2, p0, [B

    .line 19
    invoke-static {v1, v2, v0, p0}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-ge v6, p0, :cond_2

    .line 43
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 19
    return v0

    .line 20
    :cond_2
    :try_start_5
    aget-byte v6, v2, v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    and-int/lit8 v6, v6, 0x7f

    .line 21
    if-eqz v6, :cond_3

    .line 43
    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 21
    return v0

    .line 22
    :cond_3
    :try_start_7
    aget-byte v6, v2, v3

    and-int/lit16 v6, v6, 0xff

    const/16 v7, 0x10

    shl-int/2addr v6, v7

    aget-byte v4, v2, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v8, 0x8

    shl-int/2addr v4, v8

    or-int/2addr v4, v6

    aget-byte v2, v2, v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    and-int/lit16 v2, v2, 0xff

    or-int/2addr v2, v4

    .line 23
    const/16 v4, 0x22

    if-ge v2, v4, :cond_4

    .line 43
    :try_start_8
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 23
    return v0

    .line 24
    :cond_4
    :try_start_9
    new-array v2, v4, [B

    .line 25
    invoke-static {v1, v2, v0, v4}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-ge v5, v4, :cond_5

    .line 43
    :try_start_a
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0

    .line 25
    return v0

    .line 30
    :cond_5
    const/16 v4, 0xa

    :try_start_b
    aget-byte v4, v2, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0xc

    shl-int/2addr v4, v5

    const/16 v6, 0xb

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, p0

    or-int/2addr v4, v6

    aget-byte v5, v2, v5

    and-int/lit16 v6, v5, 0xff

    shr-int/2addr v6, p0

    or-int/2addr v4, v6

    .line 31
    shr-int/lit8 v6, v5, 0x1

    and-int/lit8 v6, v6, 0x7

    add-int/2addr v6, v3

    .line 32
    and-int/2addr v5, v3

    shl-int/2addr v5, p0

    const/16 v9, 0xd

    aget-byte v9, v2, v9

    and-int/lit16 v10, v9, 0xff

    shr-int/lit8 p0, v10, 0x4

    or-int/2addr p0, v5

    add-int/2addr p0, v3

    .line 33
    const/16 v5, 0xf

    and-int/2addr v9, v5

    int-to-long v9, v9

    const/16 v11, 0x20

    shl-long/2addr v9, v11

    const/16 v11, 0xe

    aget-byte v11, v2, v11

    and-int/lit16 v11, v11, 0xff

    int-to-long v11, v11

    const/16 v13, 0x18

    shl-long/2addr v11, v13

    or-long/2addr v9, v11

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    int-to-long v11, v5

    shl-long/2addr v11, v7

    or-long/2addr v9, v11

    aget-byte v5, v2, v7

    and-int/lit16 v5, v5, 0xff

    int-to-long v11, v5

    shl-long v7, v11, v8

    or-long/2addr v7, v9

    const/16 v5, 0x11

    aget-byte v2, v2, v5

    and-int/lit16 v2, v2, 0xff

    int-to-long v9, v2

    or-long/2addr v7, v9

    .line 36
    iput v4, p1, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    .line 37
    iput v6, p1, Ljp/melodyfiles/app/AudioInfo;->channels:I

    .line 38
    iput p0, p1, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    .line 39
    iput-wide v7, p1, Ljp/melodyfiles/app/AudioInfo;->totalSamples:J

    .line 40
    const-string p0, "FLAC"

    iput-object p0, p1, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 41
    if-lez v4, :cond_6

    const-wide/16 v5, 0x0

    cmp-long p0, v7, v5

    if-lez p0, :cond_6

    const-wide/16 v5, 0x3e8

    mul-long/2addr v7, v5

    int-to-long v5, v4

    div-long/2addr v7, v5

    iput-wide v7, p1, Ljp/melodyfiles/app/AudioInfo;->durationMs:J
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 42
    :cond_6
    if-lez v4, :cond_7

    goto :goto_0

    :cond_7
    move v3, v0

    .line 43
    :goto_0
    :try_start_c
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 42
    return v3

    .line 43
    :cond_8
    :goto_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_0

    .line 17
    return v0

    .line 14
    :catchall_0
    move-exception p0

    :try_start_d
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_e
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_0

    .line 43
    :catch_0
    move-exception p0

    .line 44
    return v0
.end method
