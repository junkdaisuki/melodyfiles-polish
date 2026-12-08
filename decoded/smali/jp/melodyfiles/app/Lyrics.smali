.class public Ljp/melodyfiles/app/Lyrics;
.super Ljava/lang/Object;
.source "Lyrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/melodyfiles/app/Lyrics$Entry;
    }
.end annotation


# static fields
.field private static final TS:Ljava/util/regex/Pattern;


# instance fields
.field private final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljp/melodyfiles/app/Lyrics$Entry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-string v0, "\\[(\\d{1,2}):(\\d{2})(?:\\.(\\d{1,3}))?\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Ljp/melodyfiles/app/Lyrics;->TS:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljp/melodyfiles/app/Lyrics$Entry;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/Lyrics;->entries:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$load$0(Ljp/melodyfiles/app/Lyrics$Entry;Ljp/melodyfiles/app/Lyrics$Entry;)I
    .locals 2

    .line 96
    iget-wide v0, p0, Ljp/melodyfiles/app/Lyrics$Entry;->timeMs:J

    iget-wide p0, p1, Ljp/melodyfiles/app/Lyrics$Entry;->timeMs:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public static load(Ljava/io/File;)Ljp/melodyfiles/app/Lyrics;
    .locals 18

    .line 28
    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 29
    :cond_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 30
    if-nez v0, :cond_1

    return-object v1

    .line 31
    :cond_1
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 32
    const/16 v3, 0x2e

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    .line 33
    const/4 v5, 0x0

    if-lez v4, :cond_2

    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 34
    :cond_2
    nop

    .line 35
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 36
    if-eqz v0, :cond_6

    .line 37
    array-length v4, v0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_6

    aget-object v7, v0, v6

    .line 38
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_1

    .line 39
    :cond_3
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 40
    invoke-virtual {v8, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    .line 41
    if-gtz v9, :cond_4

    goto :goto_1

    .line 42
    :cond_4
    invoke-virtual {v8, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 43
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 44
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    const-string v9, "lrc"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_2

    .line 37
    :cond_5
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 47
    :cond_6
    move-object v7, v1

    :goto_2
    if-nez v7, :cond_7

    return-object v1

    .line 48
    :cond_7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 49
    :try_start_0
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v6, "UTF-8"

    invoke-direct {v0, v4, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v3, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 51
    :goto_3
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_14

    .line 52
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 53
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    goto :goto_3

    .line 54
    :cond_8
    sget-object v0, Ljp/melodyfiles/app/Lyrics;->TS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 55
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 56
    move v8, v5

    .line 57
    :cond_9
    :goto_4
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 59
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->start()I

    move-result v0

    if-eq v0, v8, :cond_a

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_a

    goto/16 :goto_7

    .line 62
    :cond_a
    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {v6, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    .line 63
    const/4 v11, 0x2

    invoke-virtual {v6, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 64
    nop

    .line 65
    const/4 v14, 0x3

    invoke-virtual {v6, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    .line 66
    if-eqz v14, :cond_d

    .line 67
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v15

    if-ne v15, v0, :cond_b

    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    const-wide/16 v16, 0x64

    mul-long v14, v14, v16

    goto :goto_5

    .line 68
    :cond_b
    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, v11, :cond_c

    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    const-wide/16 v16, 0xa

    mul-long v14, v14, v16

    goto :goto_5

    .line 69
    :cond_c
    invoke-static {v14}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    goto :goto_5

    .line 66
    :cond_d
    const-wide/16 v14, 0x0

    .line 71
    :goto_5
    const-wide/32 v16, 0xea60

    mul-long v9, v9, v16

    const-wide/16 v16, 0x3e8

    mul-long v12, v12, v16

    add-long/2addr v9, v12

    add-long/2addr v9, v14

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->end()I

    move-result v8
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_6

    .line 73
    :catch_0
    move-exception v0

    :goto_6
    nop

    .line 74
    :try_start_3
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->start()I

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 76
    :cond_e
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-eq v0, v9, :cond_9

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    goto/16 :goto_4

    .line 82
    :cond_f
    :goto_7
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_3

    .line 85
    :cond_10
    sget-object v0, Ljp/melodyfiles/app/Lyrics;->TS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 86
    nop

    .line 87
    move v6, v5

    move v8, v6

    .line 88
    :cond_11
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_12

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v9

    if-ge v6, v9, :cond_12

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v8

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v9

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    if-ge v9, v10, :cond_11

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x5b

    if-eq v9, v10, :cond_11

    .line 89
    :cond_12
    invoke-virtual {v4, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    new-instance v8, Ljp/melodyfiles/app/Lyrics$Entry;

    invoke-direct {v8, v6, v7, v0}, Ljp/melodyfiles/app/Lyrics$Entry;-><init>(JLjava/lang/String;)V

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_8

    .line 91
    :cond_13
    goto/16 :goto_3

    .line 92
    :cond_14
    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 94
    nop

    .line 95
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    return-object v1

    .line 96
    :cond_15
    new-instance v0, Ljp/melodyfiles/app/Lyrics$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ljp/melodyfiles/app/Lyrics$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 97
    new-instance v0, Ljp/melodyfiles/app/Lyrics;

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/Lyrics;-><init>(Ljava/util/List;)V

    return-object v0

    .line 49
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_6
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    .line 92
    :catch_1
    move-exception v0

    .line 93
    return-object v1
.end method


# virtual methods
.method public count()I
    .locals 1

    .line 100
    iget-object v0, p0, Ljp/melodyfiles/app/Lyrics;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public indexAt(J)I
    .locals 5

    .line 108
    nop

    .line 109
    const/4 v0, -0x1

    const/4 v1, 0x0

    :goto_0
    move v4, v1

    move v1, v0

    move v0, v4

    iget-object v2, p0, Ljp/melodyfiles/app/Lyrics;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 110
    iget-object v2, p0, Ljp/melodyfiles/app/Lyrics;->entries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/melodyfiles/app/Lyrics$Entry;

    iget-wide v2, v2, Ljp/melodyfiles/app/Lyrics$Entry;->timeMs:J

    cmp-long v2, v2, p1

    if-gtz v2, :cond_0

    .line 109
    add-int/lit8 v1, v0, 0x1

    goto :goto_0

    .line 113
    :cond_0
    return v1
.end method

.method public lineAt(I)Ljava/lang/String;
    .locals 1

    .line 103
    if-ltz p1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/Lyrics;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    iget-object v0, p0, Ljp/melodyfiles/app/Lyrics;->entries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljp/melodyfiles/app/Lyrics$Entry;

    iget-object p1, p1, Ljp/melodyfiles/app/Lyrics$Entry;->text:Ljava/lang/String;

    return-object p1

    .line 103
    :cond_1
    :goto_0
    const-string p1, ""

    return-object p1
.end method
