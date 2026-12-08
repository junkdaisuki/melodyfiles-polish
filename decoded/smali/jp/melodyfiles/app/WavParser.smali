.class public Ljp/melodyfiles/app/WavParser;
.super Ljava/lang/Object;
.source "WavParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z
    .locals 18

    .line 14
    move-object/from16 v0, p1

    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    const/16 v3, 0xc

    :try_start_1
    new-array v4, v3, [B

    .line 16
    invoke-static {v2, v4, v1, v3}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ge v5, v3, :cond_0

    .line 65
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 16
    return v1

    .line 17
    :cond_0
    :try_start_3
    aget-byte v3, v4, v1

    const/16 v5, 0x52

    if-ne v3, v5, :cond_11

    const/4 v3, 0x1

    aget-byte v5, v4, v3

    const/16 v6, 0x49

    if-ne v5, v6, :cond_11

    const/4 v5, 0x2

    aget-byte v6, v4, v5

    const/16 v7, 0x46

    if-ne v6, v7, :cond_11

    const/4 v6, 0x3

    aget-byte v8, v4, v6

    if-eq v8, v7, :cond_1

    goto/16 :goto_6

    .line 19
    :cond_1
    const/16 v7, 0x8

    aget-byte v8, v4, v7

    const/16 v9, 0x57

    if-ne v8, v9, :cond_10

    const/16 v8, 0x9

    aget-byte v8, v4, v8

    const/16 v9, 0x41

    if-ne v8, v9, :cond_10

    const/16 v8, 0xa

    aget-byte v8, v4, v8

    const/16 v9, 0x56

    if-ne v8, v9, :cond_10

    const/16 v8, 0xb

    aget-byte v4, v4, v8

    const/16 v8, 0x45

    if-eq v4, v8, :cond_2

    goto/16 :goto_5

    .line 21
    :cond_2
    new-array v4, v7, [B

    .line 22
    nop

    .line 23
    const-wide/16 v8, -0x1

    move v10, v1

    .line 24
    :goto_0
    invoke-static {v2, v4, v1, v7}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v11

    if-ne v11, v7, :cond_d

    .line 25
    new-instance v11, Ljava/lang/String;

    const-string v12, "US-ASCII"

    const/4 v13, 0x4

    invoke-direct {v11, v4, v1, v13, v12}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 26
    invoke-static {v4, v13}, Ljp/melodyfiles/app/WavParser;->u32le([BI)J

    move-result-wide v14

    .line 27
    const-string v12, "fmt "

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-wide/16 v16, 0x2

    if-eqz v12, :cond_b

    .line 28
    const-wide/16 v10, 0x28

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v10, v10

    new-array v11, v10, [B

    .line 29
    invoke-static {v2, v11, v1, v10}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v12
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-ge v12, v10, :cond_3

    .line 65
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 29
    return v1

    .line 30
    :cond_3
    :try_start_5
    invoke-static {v11, v1}, Ljp/melodyfiles/app/WavParser;->u16le([BI)I

    move-result v12

    .line 31
    invoke-static {v11, v5}, Ljp/melodyfiles/app/WavParser;->u16le([BI)I

    move-result v1

    iput v1, v0, Ljp/melodyfiles/app/AudioInfo;->channels:I

    .line 32
    move-object v1, v4

    invoke-static {v11, v13}, Ljp/melodyfiles/app/WavParser;->u32le([BI)J

    move-result-wide v3

    long-to-int v3, v3

    iput v3, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    .line 33
    invoke-static {v11, v7}, Ljp/melodyfiles/app/WavParser;->u32le([BI)J

    move-result-wide v3

    long-to-int v3, v3

    .line 34
    const/16 v4, 0xe

    invoke-static {v11, v4}, Ljp/melodyfiles/app/WavParser;->u16le([BI)I

    move-result v4

    iput v4, v0, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 35
    const-string v4, "IEEE float"

    if-ne v12, v6, :cond_4

    .line 36
    :try_start_6
    iput-object v4, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    const/4 v4, 0x1

    goto :goto_2

    .line 37
    :cond_4
    const-string v13, "PCM"

    const/4 v5, 0x1

    if-ne v12, v5, :cond_5

    .line 38
    :try_start_7
    iput-object v13, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    const/4 v4, 0x1

    goto :goto_2

    .line 39
    :cond_5
    const v5, 0xfffe

    if-ne v12, v5, :cond_8

    const/16 v5, 0x28

    if-lt v10, v5, :cond_8

    .line 41
    const/16 v5, 0x18

    invoke-static {v11, v5}, Ljp/melodyfiles/app/WavParser;->u16le([BI)I

    move-result v5

    .line 42
    if-ne v5, v6, :cond_6

    iput-object v4, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    const/4 v4, 0x1

    goto :goto_1

    .line 43
    :cond_6
    const/4 v4, 0x1

    if-ne v5, v4, :cond_7

    iput-object v13, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    goto :goto_1

    .line 44
    :cond_7
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Extensible("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, ")"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    .line 45
    :goto_1
    goto :goto_2

    .line 39
    :cond_8
    const/4 v4, 0x1

    .line 45
    const/4 v5, 0x6

    if-ne v12, v5, :cond_9

    .line 46
    const-string v5, "A-law"

    iput-object v5, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    goto :goto_2

    .line 47
    :cond_9
    const/4 v5, 0x7

    if-ne v12, v5, :cond_a

    .line 48
    const-string v5, "\u03bc-law"

    iput-object v5, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    goto :goto_2

    .line 50
    :cond_a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Format "

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Ljp/melodyfiles/app/AudioInfo;->wavEncoding:Ljava/lang/String;

    .line 52
    :goto_2
    int-to-long v10, v10

    sub-long v10, v14, v10

    rem-long v14, v14, v16

    add-long/2addr v10, v14

    invoke-static {v2, v10, v11}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V

    .line 53
    move v10, v3

    goto :goto_3

    :cond_b
    move-object v1, v4

    move v4, v3

    const-string v3, "data"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 54
    nop

    .line 55
    rem-long v8, v14, v16

    add-long/2addr v8, v14

    invoke-static {v2, v8, v9}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V

    move-wide v8, v14

    goto :goto_3

    .line 57
    :cond_c
    rem-long v11, v14, v16

    add-long/2addr v14, v11

    invoke-static {v2, v14, v15}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V

    .line 59
    :goto_3
    move v3, v4

    const/4 v5, 0x2

    move-object v4, v1

    const/4 v1, 0x0

    goto/16 :goto_0

    .line 60
    :cond_d
    move v4, v3

    iget v1, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    if-lez v1, :cond_e

    const-wide/16 v5, 0x0

    cmp-long v1, v8, v5

    if-lez v1, :cond_e

    if-lez v10, :cond_e

    .line 61
    const-wide/16 v5, 0x3e8

    mul-long/2addr v8, v5

    int-to-long v5, v10

    div-long/2addr v8, v5

    iput-wide v8, v0, Ljp/melodyfiles/app/AudioInfo;->durationMs:J

    .line 63
    :cond_e
    const-string v1, "WAV"

    iput-object v1, v0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 64
    iget v0, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-lez v0, :cond_f

    move v3, v4

    goto :goto_4

    :cond_f
    const/4 v3, 0x0

    .line 65
    :goto_4
    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 64
    return v3

    .line 65
    :cond_10
    :goto_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 19
    const/4 v1, 0x0

    return v1

    .line 65
    :cond_11
    :goto_6
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 17
    const/4 v1, 0x0

    return v1

    .line 14
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_9
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_a
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0

    .line 65
    :catch_0
    move-exception v0

    .line 66
    const/4 v1, 0x0

    return v1
.end method

.method static readFully(Ljava/io/FileInputStream;[BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    const/4 v0, 0x0

    .line 72
    :goto_0
    if-ge v0, p3, :cond_1

    .line 73
    add-int v1, p2, v0

    sub-int v2, p3, v0

    invoke-virtual {p0, p1, v1, v2}, Ljava/io/FileInputStream;->read([BII)I

    move-result v1

    .line 74
    if-gez v1, :cond_0

    goto :goto_1

    .line 75
    :cond_0
    add-int/2addr v0, v1

    .line 76
    goto :goto_0

    .line 77
    :cond_1
    :goto_1
    return v0
.end method

.method static skipFully(Ljava/io/FileInputStream;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 81
    nop

    .line 82
    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_2

    .line 83
    invoke-virtual {p0, p1, p2}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v2

    .line 84
    cmp-long v0, v2, v0

    if-gtz v0, :cond_1

    .line 85
    invoke-virtual {p0}, Ljava/io/FileInputStream;->read()I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_1

    .line 86
    :cond_0
    const-wide/16 v2, 0x1

    .line 88
    :cond_1
    sub-long/2addr p1, v2

    .line 89
    goto :goto_0

    .line 90
    :cond_2
    :goto_1
    return-void
.end method

.method static u16le([BI)I
    .locals 1

    .line 92
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static u32le([BI)J
    .locals 7

    .line 94
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
