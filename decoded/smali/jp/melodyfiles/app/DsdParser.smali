.class public Ljp/melodyfiles/app/DsdParser;
.super Ljava/lang/Object;
.source "DsdParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dsdName(I)Ljava/lang/String;
    .locals 3

    .line 22
    const-string v0, ""

    if-gtz p0, :cond_0

    return-object v0

    .line 23
    :cond_0
    nop

    .line 24
    const v1, 0xac44

    rem-int v2, p0, v1

    if-nez v2, :cond_1

    div-int/2addr p0, v1

    goto :goto_0

    .line 25
    :cond_1
    const v1, 0xbb80

    rem-int v2, p0, v1

    if-nez v2, :cond_2

    div-int/2addr p0, v1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 26
    :goto_0
    if-gtz p0, :cond_3

    return-object v0

    .line 27
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DSD"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseDff(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z
    .locals 19

    .line 63
    move-object/from16 v0, p1

    const-string v1, "US-ASCII"

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    move-object/from16 v4, p0

    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    const/16 v5, 0x10

    :try_start_1
    new-array v6, v5, [B

    .line 65
    invoke-static {v3, v6, v2, v5}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ge v7, v5, :cond_0

    .line 113
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 65
    return v2

    .line 66
    :cond_0
    :try_start_3
    aget-byte v5, v6, v2

    const/16 v7, 0x46

    if-ne v5, v7, :cond_10

    const/4 v5, 0x1

    aget-byte v7, v6, v5

    const/16 v8, 0x52

    if-ne v7, v8, :cond_10

    const/4 v7, 0x2

    aget-byte v8, v6, v7

    const/16 v9, 0x4d

    if-ne v8, v9, :cond_10

    const/4 v8, 0x3

    aget-byte v8, v6, v8

    const/16 v9, 0x38

    if-eq v8, v9, :cond_1

    goto/16 :goto_8

    .line 67
    :cond_1
    const/16 v8, 0xc

    aget-byte v9, v6, v8

    const/16 v10, 0x44

    if-ne v9, v10, :cond_f

    const/16 v9, 0xd

    aget-byte v9, v6, v9

    const/16 v11, 0x53

    if-ne v9, v11, :cond_f

    const/16 v9, 0xe

    aget-byte v9, v6, v9

    if-ne v9, v10, :cond_f

    const/16 v9, 0xf

    aget-byte v6, v6, v9

    const/16 v9, 0x20

    if-eq v6, v9, :cond_2

    goto/16 :goto_7

    .line 68
    :cond_2
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v9

    .line 69
    const-wide/16 v11, 0x10

    .line 70
    :goto_0
    const-wide/16 v13, 0xc

    add-long v15, v11, v13

    cmp-long v4, v15, v9

    if-gtz v4, :cond_e

    .line 71
    new-array v4, v8, [B

    .line 72
    invoke-static {v3, v4, v2, v8}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v6

    if-ge v6, v8, :cond_3

    goto/16 :goto_6

    .line 73
    :cond_3
    new-instance v6, Ljava/lang/String;

    const/4 v15, 0x4

    invoke-direct {v6, v4, v2, v15, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 74
    move-wide/from16 v17, v9

    invoke-static {v4, v15}, Ljp/melodyfiles/app/DsdParser;->u64be([BI)J

    move-result-wide v8

    .line 75
    const-string v4, "PROP"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 77
    nop

    .line 78
    new-array v4, v15, [B

    .line 79
    invoke-static {v3, v4, v2, v15}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-ge v4, v15, :cond_4

    .line 113
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 79
    return v2

    .line 80
    :cond_4
    move v4, v15

    .line 81
    :goto_1
    add-int/lit8 v6, v4, 0x8

    int-to-long v10, v6

    cmp-long v12, v10, v8

    if-gtz v12, :cond_a

    .line 82
    const/16 v12, 0x8

    :try_start_5
    new-array v13, v12, [B

    .line 83
    invoke-static {v3, v13, v2, v12}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v14

    if-ge v14, v12, :cond_5

    goto :goto_4

    .line 84
    :cond_5
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v13, v2, v15, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 85
    invoke-static {v13, v15}, Ljp/melodyfiles/app/DsdParser;->u32be([BI)J

    move-result-wide v12

    .line 86
    nop

    .line 87
    const-string v14, "FS  "

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_7

    const-wide/16 v16, 0x4

    cmp-long v14, v12, v16

    if-ltz v14, :cond_7

    .line 88
    new-array v4, v15, [B

    .line 89
    invoke-static {v3, v4, v2, v15}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v14

    if-ge v14, v15, :cond_6

    goto :goto_2

    .line 90
    :cond_6
    invoke-static {v4, v2}, Ljp/melodyfiles/app/DsdParser;->u32be([BI)J

    move-result-wide v5

    long-to-int v4, v5

    iput v4, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    .line 91
    sub-long v4, v12, v16

    invoke-static {v3, v4, v5}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V

    .line 92
    goto :goto_3

    :cond_7
    const-string v5, "CHNL"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    const-wide/16 v4, 0x2

    cmp-long v14, v12, v4

    if-ltz v14, :cond_9

    .line 93
    new-array v14, v7, [B

    .line 94
    invoke-static {v3, v14, v2, v7}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v15

    if-ge v15, v7, :cond_8

    .line 102
    :goto_2
    move v4, v6

    goto :goto_4

    .line 95
    :cond_8
    invoke-static {v14, v2}, Ljp/melodyfiles/app/DsdParser;->u16be([BI)I

    move-result v6

    iput v6, v0, Ljp/melodyfiles/app/AudioInfo;->channels:I

    .line 96
    sub-long v4, v12, v4

    invoke-static {v3, v4, v5}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V

    .line 97
    goto :goto_3

    .line 98
    :cond_9
    invoke-static {v3, v12, v13}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V

    .line 100
    :goto_3
    add-long/2addr v10, v12

    long-to-int v4, v10

    .line 101
    const/4 v5, 0x1

    const/4 v15, 0x4

    goto :goto_1

    .line 102
    :cond_a
    :goto_4
    int-to-long v4, v4

    cmp-long v1, v4, v8

    if-gez v1, :cond_b

    sub-long/2addr v8, v4

    invoke-static {v3, v8, v9}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V

    .line 103
    :cond_b
    const/4 v4, 0x1

    iput v4, v0, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    .line 104
    iget v1, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    invoke-static {v1}, Ljp/melodyfiles/app/DsdParser;->dsdName(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    .line 105
    const-string v1, "DFF"

    iput-object v1, v0, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 106
    iget v0, v0, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-lez v0, :cond_c

    move v5, v4

    goto :goto_5

    :cond_c
    move v5, v2

    .line 113
    :goto_5
    :try_start_6
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 106
    return v5

    .line 108
    :cond_d
    move v4, v5

    :try_start_7
    invoke-static {v3, v8, v9}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 110
    add-long/2addr v8, v13

    add-long/2addr v11, v8

    .line 111
    move v5, v4

    move-wide/from16 v9, v17

    const/16 v8, 0xc

    goto/16 :goto_0

    .line 112
    :cond_e
    :goto_6
    nop

    .line 113
    :try_start_8
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 112
    return v2

    .line 113
    :cond_f
    :goto_7
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 67
    return v2

    .line 113
    :cond_10
    :goto_8
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 66
    return v2

    .line 63
    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_9
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_a
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0

    .line 113
    :catch_0
    move-exception v0

    .line 114
    return v2
.end method

.method public static parseDsf(Ljava/io/File;Ljp/melodyfiles/app/AudioInfo;)Z
    .locals 12

    .line 31
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    const/16 p0, 0x1c

    :try_start_1
    new-array v2, p0, [B

    .line 33
    invoke-static {v1, v2, v0, p0}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ge v3, p0, :cond_0

    .line 57
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 33
    return v0

    .line 34
    :cond_0
    :try_start_3
    aget-byte v3, v2, v0

    const/16 v4, 0x44

    if-ne v3, v4, :cond_b

    const/4 v3, 0x1

    aget-byte v5, v2, v3

    const/16 v6, 0x53

    if-ne v5, v6, :cond_b

    const/4 v5, 0x2

    aget-byte v6, v2, v5

    if-ne v6, v4, :cond_b

    const/4 v4, 0x3

    aget-byte v6, v2, v4

    const/16 v7, 0x20

    if-eq v6, v7, :cond_1

    goto/16 :goto_3

    .line 35
    :cond_1
    const/4 v6, 0x4

    invoke-static {v2, v6}, Ljp/melodyfiles/app/DsdParser;->u64le([BI)J

    move-result-wide v8

    .line 36
    const-wide/16 v10, 0x1c

    cmp-long v2, v8, v10

    if-lez v2, :cond_2

    sub-long/2addr v8, v10

    invoke-static {v1, v8, v9}, Ljp/melodyfiles/app/WavParser;->skipFully(Ljava/io/FileInputStream;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 37
    :cond_2
    if-gez v2, :cond_3

    .line 57
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 37
    return v0

    .line 39
    :cond_3
    :goto_0
    const/16 v2, 0xc

    :try_start_5
    new-array v8, v2, [B

    .line 40
    invoke-static {v1, v8, v0, v2}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v9
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-ge v9, v2, :cond_4

    .line 57
    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    .line 40
    return v0

    .line 41
    :cond_4
    :try_start_7
    aget-byte v9, v8, v0

    const/16 v10, 0x66

    if-ne v9, v10, :cond_a

    aget-byte v9, v8, v3

    const/16 v10, 0x6d

    if-ne v9, v10, :cond_a

    aget-byte v5, v8, v5

    const/16 v9, 0x74

    if-ne v5, v9, :cond_a

    aget-byte v4, v8, v4

    if-eq v4, v7, :cond_5

    goto :goto_2

    .line 42
    :cond_5
    invoke-static {v8, v6}, Ljp/melodyfiles/app/DsdParser;->u64le([BI)J

    move-result-wide v4

    .line 43
    const-wide/16 v6, 0xc

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x28

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    long-to-int v4, v4

    .line 44
    if-ge v4, p0, :cond_6

    .line 57
    :try_start_8
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0

    .line 44
    return v0

    .line 45
    :cond_6
    :try_start_9
    new-array p0, v4, [B

    .line 46
    invoke-static {v1, p0, v0, v4}, Ljp/melodyfiles/app/WavParser;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-ge v5, v4, :cond_7

    .line 57
    :try_start_a
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0

    .line 46
    return v0

    .line 48
    :cond_7
    :try_start_b
    invoke-static {p0, v2}, Ljp/melodyfiles/app/DsdParser;->u32le([BI)J

    move-result-wide v4

    long-to-int v2, v4

    iput v2, p1, Ljp/melodyfiles/app/AudioInfo;->channels:I

    .line 49
    const/16 v2, 0x10

    invoke-static {p0, v2}, Ljp/melodyfiles/app/DsdParser;->u32le([BI)J

    move-result-wide v4

    long-to-int v2, v4

    .line 50
    const/16 v4, 0x18

    invoke-static {p0, v4}, Ljp/melodyfiles/app/DsdParser;->u64le([BI)J

    move-result-wide v4

    .line 51
    iput v2, p1, Ljp/melodyfiles/app/AudioInfo;->sampleRate:I

    .line 52
    iput v3, p1, Ljp/melodyfiles/app/AudioInfo;->bitsPerSample:I

    .line 53
    invoke-static {v2}, Ljp/melodyfiles/app/DsdParser;->dsdName(I)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Ljp/melodyfiles/app/AudioInfo;->dsdName:Ljava/lang/String;

    .line 54
    const-string p0, "DSF"

    iput-object p0, p1, Ljp/melodyfiles/app/AudioInfo;->format:Ljava/lang/String;

    .line 55
    if-lez v2, :cond_8

    const-wide/16 v6, 0x0

    cmp-long p0, v4, v6

    if-lez p0, :cond_8

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    int-to-long v6, v2

    div-long/2addr v4, v6

    iput-wide v4, p1, Ljp/melodyfiles/app/AudioInfo;->durationMs:J
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 56
    :cond_8
    if-lez v2, :cond_9

    goto :goto_1

    :cond_9
    move v3, v0

    .line 57
    :goto_1
    :try_start_c
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 56
    return v3

    .line 57
    :cond_a
    :goto_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 41
    return v0

    .line 57
    :cond_b
    :goto_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_0

    .line 34
    return v0

    .line 31
    :catchall_0
    move-exception p0

    :try_start_d
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    :try_start_e
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_0

    .line 57
    :catch_0
    move-exception p0

    .line 58
    return v0
.end method

.method static u16be([BI)I
    .locals 1

    .line 138
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method static u32be([BI)J
    .locals 7

    .line 135
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/16 v4, 0x18

    shl-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method static u32le([BI)J
    .locals 7

    .line 125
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

.method static u64be([BI)J
    .locals 7

    .line 129
    nop

    .line 130
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    shl-long/2addr v0, v3

    add-int v3, p1, v2

    aget-byte v3, p0, v3

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 131
    :cond_0
    return-wide v0
.end method

.method static u64le([BI)J
    .locals 7

    .line 119
    nop

    .line 120
    const-wide/16 v0, 0x0

    const/4 v2, 0x7

    :goto_0
    if-ltz v2, :cond_0

    const/16 v3, 0x8

    shl-long/2addr v0, v3

    add-int v3, p1, v2

    aget-byte v3, p0, v3

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 121
    :cond_0
    return-wide v0
.end method
