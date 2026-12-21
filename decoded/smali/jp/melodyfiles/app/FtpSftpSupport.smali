.class public final Ljp/melodyfiles/app/FtpSftpSupport;
.super Ljava/lang/Object;
.source "FtpSftpSupport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/melodyfiles/app/FtpSftpSupport$FtpClient;,
        Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;,
        Ljp/melodyfiles/app/FtpSftpSupport$Client;
    }
.end annotation


# static fields
.field private static jschLoader:Ljava/lang/ClassLoader;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$100(Ljava/util/List;Ljava/util/List;Ljava/util/List;)[[Ljava/lang/String;
    .locals 0

    .line 50
    invoke-static {p0, p1, p2}, Ljp/melodyfiles/app/FtpSftpSupport;->toList(Ljava/util/List;Ljava/util/List;Ljava/util/List;)[[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Landroid/app/Activity;)Ljava/lang/ClassLoader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->jsch(Landroid/app/Activity;)Ljava/lang/ClassLoader;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/widget/RadioGroup;)I
    .locals 0

    .line 50
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->checkedIndex(Landroid/widget/RadioGroup;)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Landroid/widget/RadioGroup;IZ)V
    .locals 0

    .line 50
    invoke-static {p0, p1, p2}, Ljp/melodyfiles/app/FtpSftpSupport;->setRadioEnabled(Landroid/widget/RadioGroup;IZ)V

    return-void
.end method

.method static synthetic access$500(Landroid/widget/RadioGroup;I)V
    .locals 0

    .line 50
    invoke-static {p0, p1}, Ljp/melodyfiles/app/FtpSftpSupport;->checkRadio(Landroid/widget/RadioGroup;I)V

    return-void
.end method

.method static synthetic access$600(Landroid/app/Activity;ILorg/json/JSONObject;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 50
    invoke-static/range {p0 .. p12}, Ljp/melodyfiles/app/FtpSftpSupport;->save(Landroid/app/Activity;ILorg/json/JSONObject;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method

.method private static addDone(Landroid/app/Activity;J)V
    .locals 3

    .line 275
    const-string v0, "remotePasteDone"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v1

    add-long/2addr v1, p1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ljp/melodyfiles/app/FtpSftpSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 276
    const/4 p1, 0x0

    new-array p2, p1, [Ljava/lang/Class;

    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "postPasteProgress"

    invoke-static {p0, v0, p2, p1}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    return-void
.end method

.method private static box(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 1

    .line 879
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 880
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 881
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 882
    return-object v0
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 82
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 83
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 84
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 85
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static checkAbort(Landroid/app/Activity;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 175
    const-string v0, "remotePasteAbort"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "remoteDlAbort"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 178
    return-void

    .line 176
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string v0, "\u3084\u3081\u307e\u3057\u305f"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static checkRadio(Landroid/widget/RadioGroup;I)V
    .locals 1

    .line 931
    const v0, 0x6d6600

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/widget/RadioGroup;->check(I)V

    .line 932
    return-void
.end method

.method private static checkedIndex(Landroid/widget/RadioGroup;)I
    .locals 1

    .line 927
    invoke-virtual {p0}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p0

    .line 928
    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const v0, 0x6d6600

    sub-int/2addr p0, v0

    :goto_0
    return p0
.end method

.method private static copyRemote(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 322
    invoke-virtual {p1, p2}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->openRead(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2

    .line 323
    new-instance p4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 325
    const/high16 p5, 0x10000

    :try_start_0
    new-array p5, p5, [B

    .line 327
    :goto_0
    invoke-virtual {p2, p5}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-ltz v0, :cond_1

    .line 328
    if-nez v0, :cond_0

    goto :goto_0

    .line 329
    :cond_0
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->checkAbort(Landroid/app/Activity;)V

    .line 330
    const/4 v1, 0x0

    invoke-virtual {p4, p5, v1, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    goto :goto_0

    .line 332
    :cond_1
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 333
    invoke-virtual {p1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->finishRead()V

    .line 334
    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    .line 335
    invoke-virtual {p1, p3}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->openWrite(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p3

    .line 336
    :try_start_1
    invoke-virtual {p3, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 337
    invoke-virtual {p1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->finishWrite()V

    .line 338
    array-length p1, p2

    int-to-long p1, p1

    invoke-static {p0, p1, p2}, Ljp/melodyfiles/app/FtpSftpSupport;->addDone(Landroid/app/Activity;J)V

    .line 339
    return-void

    .line 336
    :catchall_0
    move-exception p0

    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    throw p0

    .line 332
    :catchall_1
    move-exception p0

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    throw p0
.end method

.method private static downloadEntry(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;Ljava/io/File;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 281
    invoke-virtual {p3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p4

    .line 282
    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/io/File;->mkdirs()Z

    .line 283
    :cond_0
    new-instance p4, Ljava/io/FileOutputStream;

    invoke-direct {p4, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 285
    :try_start_0
    invoke-virtual {p1, p2}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->openRead(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 287
    const/high16 p3, 0x10000

    :try_start_1
    new-array p3, p3, [B

    .line 289
    :goto_0
    invoke-virtual {p2, p3}, Ljava/io/InputStream;->read([B)I

    move-result p5

    if-ltz p5, :cond_2

    .line 290
    if-nez p5, :cond_1

    goto :goto_0

    .line 291
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->checkAbort(Landroid/app/Activity;)V

    .line 292
    const/4 v0, 0x0

    invoke-virtual {p4, p3, v0, p5}, Ljava/io/OutputStream;->write([BII)V

    .line 293
    int-to-long v0, p5

    invoke-static {p0, v0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->addDone(Landroid/app/Activity;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 295
    :cond_2
    :try_start_2
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 296
    invoke-virtual {p4}, Ljava/io/OutputStream;->close()V

    .line 297
    invoke-virtual {p1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->finishRead()V

    .line 298
    return-void

    .line 295
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 296
    :catchall_1
    move-exception p0

    invoke-virtual {p4}, Ljava/io/OutputStream;->close()V

    throw p0
.end method

.method private static downloadTo(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;Ljava/io/File;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    const-string v0, "remoteDlSize"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getLong(Ljava/lang/Object;Ljava/lang/String;)J

    move-result-wide v0

    .line 182
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 184
    :try_start_0
    invoke-virtual {p1, p2}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->openRead(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 186
    const/high16 p3, 0x10000

    :try_start_1
    new-array p3, p3, [B

    .line 187
    const-wide/16 v3, 0x0

    move-wide v5, v3

    .line 189
    :cond_0
    :goto_0
    invoke-virtual {p2, p3}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-ltz v7, :cond_2

    .line 190
    if-nez v7, :cond_1

    goto :goto_0

    .line 191
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->checkAbort(Landroid/app/Activity;)V

    .line 192
    const/4 v8, 0x0

    invoke-virtual {v2, p3, v8, v7}, Ljava/io/OutputStream;->write([BII)V

    .line 193
    int-to-long v7, v7

    add-long/2addr v5, v7

    .line 194
    const-string v7, "remoteDlDone"

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {p0, v7, v8}, Ljp/melodyfiles/app/FtpSftpSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 195
    cmp-long v7, v0, v3

    if-lez v7, :cond_0

    const-string v7, "remoteDlPct"

    const-wide/16 v8, 0x64

    mul-long v10, v5, v8

    div-long/2addr v10, v0

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {p0, v7, v8}, Ljp/melodyfiles/app/FtpSftpSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 197
    :cond_2
    :try_start_2
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 198
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 199
    invoke-virtual {p1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->finishRead()V

    .line 200
    return-void

    .line 197
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 198
    :catchall_1
    move-exception p0

    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    throw p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 4

    .line 874
    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v3

    const-string v2, "dp"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 875
    instance-of v0, p0, Ljava/lang/Integer;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    mul-int/lit8 p0, p1, 0x3

    :goto_0
    return p0
.end method

.method private static emptyList()[[Ljava/lang/String;
    .locals 4

    .line 160
    const/4 v0, 0x3

    new-array v0, v0, [[Ljava/lang/String;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    aput-object v2, v0, v1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x1

    aput-object v2, v0, v3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method private static extOn(Landroid/app/Activity;)Z
    .locals 2

    .line 89
    const-string v0, "prefs"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 90
    instance-of v0, p0, Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 91
    check-cast p0, Landroid/content/SharedPreferences;

    const-string v0, "ext_ftpsftp"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0

    .line 93
    :cond_0
    return v1
.end method

.method private static field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 9

    .line 887
    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-class v2, Ljava/lang/String;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-class v2, Ljava/lang/String;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-class v2, Ljava/lang/String;

    const/4 v6, 0x3

    aput-object v2, v1, v6

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v7, 0x4

    aput-object v2, v1, v7

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v8, 0x5

    aput-object v2, v1, v8

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    aput-object p2, v0, v4

    aput-object p4, v0, v5

    aput-object p3, v0, v6

    .line 890
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v8

    .line 887
    const-string v2, "remoteField"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 891
    instance-of v1, v0, Landroid/widget/EditText;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/EditText;

    return-object v0

    .line 893
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 894
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 895
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 896
    new-instance p2, Landroid/widget/EditText;

    invoke-direct {p2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 897
    invoke-virtual {p2, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 898
    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 899
    invoke-virtual {p2, p5}, Landroid/widget/EditText;->setInputType(I)V

    .line 900
    invoke-virtual {p2, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 901
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 902
    return-object p2
.end method

.method private static findConn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5

    .line 105
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->loadConns(Landroid/app/Activity;)Lorg/json/JSONArray;

    move-result-object v0

    .line 106
    const-string v1, "remoteBrowseIndex"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->getInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result p0

    .line 107
    const-string v1, "host"

    const-string v2, ""

    if-ltz p0, :cond_0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p0, v3, :cond_0

    .line 108
    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    .line 109
    if-eqz p0, :cond_0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object p0

    .line 111
    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p0, v3, :cond_3

    .line 112
    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 113
    if-nez v3, :cond_1

    goto :goto_1

    .line 114
    :cond_1
    invoke-virtual {v3, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 115
    const-string v4, "share"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 116
    const-string v4, "user"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    return-object v3

    .line 111
    :cond_2
    :goto_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 118
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 165
    const-string v0, ""

    const/16 v1, 0x2f

    const/16 v2, 0x5c

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 166
    :goto_0
    const-string v3, "/"

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    const/4 v3, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 167
    :cond_1
    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 168
    :goto_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 169
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_4

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 170
    :cond_4
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 171
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_6

    goto :goto_2

    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0
.end method

.method private static getBool(Ljava/lang/Object;Ljava/lang/String;)Z
    .locals 0

    .line 70
    invoke-static {p0, p1}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 71
    instance-of p1, p0, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 56
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 57
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 58
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 59
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getInt(Ljava/lang/Object;Ljava/lang/String;)I
    .locals 0

    .line 62
    invoke-static {p0, p1}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 63
    instance-of p1, p0, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static getLong(Ljava/lang/Object;Ljava/lang/String;)J
    .locals 0

    .line 66
    invoke-static {p0, p1}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 67
    instance-of p1, p0, Ljava/lang/Long;

    if-eqz p1, :cond_0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x0

    :goto_0
    return-wide p0
.end method

.method public static handle(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[[Ljava/lang/String;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 125
    move-object v0, p0

    invoke-static/range {p0 .. p3}, Ljp/melodyfiles/app/FtpSftpSupport;->findConn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 126
    const-string v2, "smb"

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v3, "proto"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 127
    :goto_0
    const-string v3, "ftp"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "sftp"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 128
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->extOn(Landroid/app/Activity;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 131
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/16 v5, 0x15

    const/16 v6, 0x16

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_1

    :cond_2
    move v4, v6

    :goto_1
    const-string v7, "port"

    invoke-virtual {v1, v7, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 132
    if-gtz v4, :cond_4

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    move v5, v6

    :goto_2
    move v8, v5

    goto :goto_3

    :cond_4
    move v8, v4

    .line 133
    :goto_3
    const-string v4, "auth"

    const-string v5, "pass"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 134
    const-string v4, "key"

    const-string v5, ""

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 135
    const-string v4, "phrase"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 136
    if-nez p2, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    :goto_4
    move-object v12, v5

    .line 137
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 138
    new-instance v1, Ljp/melodyfiles/app/FtpSftpSupport$FtpClient;

    move-object v6, v1

    move-object v7, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    invoke-direct/range {v6 .. v11}, Ljp/melodyfiles/app/FtpSftpSupport$FtpClient;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    .line 139
    :cond_6
    new-instance v13, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;

    move-object v1, v13

    move-object v2, p0

    move-object v3, p1

    move v4, v8

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object v7, v11

    move-object v8, v9

    move-object v9, v10

    invoke-direct/range {v1 .. v9}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;-><init>(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    nop

    .line 141
    :try_start_0
    invoke-virtual {v1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->connect()V

    .line 142
    const-string v2, "remoteDlOut"

    invoke-static {p0, v2}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 143
    const-string v3, "remoteOpKind"

    invoke-static {p0, v3}, Ljp/melodyfiles/app/FtpSftpSupport;->getInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v3

    .line 144
    instance-of v4, v2, Ljava/io/File;

    if-eqz v4, :cond_7

    .line 145
    const-string v3, "remoteDlPath"

    invoke-static {p0, v3}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 146
    invoke-static {v12, v3}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    check-cast v2, Ljava/io/File;

    invoke-static {p0, v1, v3, v2}, Ljp/melodyfiles/app/FtpSftpSupport;->downloadTo(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;Ljava/io/File;)V

    .line 147
    invoke-static {}, Ljp/melodyfiles/app/FtpSftpSupport;->emptyList()[[Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 155
    invoke-virtual {v1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->close()V

    .line 147
    return-object v0

    .line 149
    :cond_7
    if-eqz v3, :cond_8

    .line 150
    :try_start_1
    invoke-static {p0, v1, v12, v3}, Ljp/melodyfiles/app/FtpSftpSupport;->runOp(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;I)V

    .line 151
    invoke-static {}, Ljp/melodyfiles/app/FtpSftpSupport;->emptyList()[[Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 155
    invoke-virtual {v1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->close()V

    .line 151
    return-object v0

    .line 153
    :cond_8
    move-object/from16 v0, p5

    :try_start_2
    invoke-static {v12, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->list(Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 155
    invoke-virtual {v1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->close()V

    .line 153
    return-object v0

    .line 155
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->close()V

    .line 156
    throw v0

    .line 129
    :cond_9
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u62e1\u5f35\u6a5f\u80fd\u3067FTP/SFTP\u3092ON\u306b\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static declared-synchronized jsch(Landroid/app/Activity;)Ljava/lang/ClassLoader;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Ljp/melodyfiles/app/FtpSftpSupport;

    monitor-enter v0

    .line 585
    :try_start_0
    sget-object v1, Ljp/melodyfiles/app/FtpSftpSupport;->jschLoader:Ljava/lang/ClassLoader;

    if-eqz v1, :cond_0

    sget-object p0, Ljp/melodyfiles/app/FtpSftpSupport;->jschLoader:Ljava/lang/ClassLoader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    return-object p0

    .line 586
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "ftpsftp.jar"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 587
    invoke-virtual {p0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "ftpsftp.jar"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    .line 588
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 590
    const/high16 v4, 0x10000

    :try_start_2
    new-array v4, v4, [B

    .line 592
    :cond_1
    :goto_0
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-ltz v5, :cond_2

    if-lez v5, :cond_1

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 593
    :cond_2
    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 594
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "ftpsftp-opt"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 595
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 596
    new-instance p0, Ldalvik/system/DexClassLoader;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    .line 597
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-direct {p0, v1, v2, v3, v4}, Ldalvik/system/DexClassLoader;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V

    sput-object p0, Ljp/melodyfiles/app/FtpSftpSupport;->jschLoader:Ljava/lang/ClassLoader;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 598
    monitor-exit v0

    return-object p0

    .line 593
    :catchall_0
    move-exception p0

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 584
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static lines(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 231
    if-nez p0, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    const-string v1, "\n"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static loadConns(Landroid/app/Activity;)Lorg/json/JSONArray;
    .locals 3

    .line 98
    const-string v0, "[]"

    :try_start_0
    const-string v1, "remote_smb"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "connections"

    .line 99
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 100
    new-instance v1, Lorg/json/JSONArray;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, p0

    :cond_1
    :goto_0
    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 101
    :catch_0
    move-exception p0

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method private static radioGroup(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/RadioGroup;
    .locals 6

    .line 907
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p2, v0, v3

    .line 909
    const/high16 p2, 0x41500000    # 13.0f

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    aput-object p2, v0, v4

    const p2, -0x757575

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v0, v5

    .line 907
    const-string p2, "label"

    invoke-static {p0, p2, v1, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 910
    instance-of v0, p2, Landroid/view/View;

    if-eqz v0, :cond_0

    check-cast p2, Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 911
    :cond_0
    new-instance p2, Landroid/widget/RadioGroup;

    invoke-direct {p2, p0}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    .line 912
    invoke-virtual {p2, v3}, Landroid/widget/RadioGroup;->setOrientation(I)V

    .line 913
    nop

    :goto_0
    array-length v0, p3

    if-ge v3, v0, :cond_2

    .line 914
    new-instance v0, Landroid/widget/RadioButton;

    invoke-direct {v0, p0}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    .line 915
    aget-object v1, p3, v3

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    .line 916
    const v1, 0x6d6600

    add-int/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setId(I)V

    .line 917
    const-string v1, "darkMode"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 918
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    const v1, -0x212121

    invoke-virtual {v0, v1}, Landroid/widget/RadioButton;->setTextColor(I)V

    .line 919
    :cond_1
    invoke-virtual {p2, v0}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    .line 913
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 921
    :cond_2
    invoke-static {p2, p4}, Ljp/melodyfiles/app/FtpSftpSupport;->checkRadio(Landroid/widget/RadioGroup;I)V

    .line 922
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 923
    return-object p2
.end method

.method private static runEntries(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;I)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 235
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    const-string v0, "remotePasteEntries"

    invoke-static {v7, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 236
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 237
    :cond_0
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 238
    const-string v1, "\n"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v12, 0x0

    move v3, v12

    :goto_0
    const/4 v13, 0x4

    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    .line 239
    const-string v5, "\t"

    invoke-virtual {v4, v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 240
    array-length v5, v4

    if-lt v5, v13, :cond_1

    invoke-interface {v11, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 242
    :cond_2
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/4 v15, 0x1

    if-eqz v0, :cond_9

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, [Ljava/lang/String;

    .line 243
    invoke-static/range {p0 .. p0}, Ljp/melodyfiles/app/FtpSftpSupport;->checkAbort(Landroid/app/Activity;)V

    .line 244
    aget-object v0, v3, v12

    const-string v4, "D"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 245
    const-wide/16 v5, 0x0

    .line 246
    :try_start_0
    aget-object v0, v3, v15

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 247
    :goto_2
    aget-object v0, v3, v1

    aget-object v1, v3, v2

    .line 248
    const/4 v3, 0x7

    if-ne v10, v3, :cond_3

    .line 249
    invoke-static {v9, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->delete(Ljava/lang/String;)V

    goto :goto_3

    .line 250
    :cond_3
    if-eqz v4, :cond_5

    .line 251
    if-ne v10, v2, :cond_4

    .line 252
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    goto :goto_3

    .line 254
    :cond_4
    invoke-static {v9, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->mkdir(Ljava/lang/String;)V

    goto :goto_3

    .line 256
    :cond_5
    if-ne v10, v2, :cond_6

    .line 257
    invoke-static {v9, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v6}, Ljp/melodyfiles/app/FtpSftpSupport;->downloadEntry(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;Ljava/io/File;J)V

    goto :goto_3

    .line 258
    :cond_6
    if-ne v10, v13, :cond_7

    .line 259
    invoke-static {v9, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v6}, Ljp/melodyfiles/app/FtpSftpSupport;->copyRemote(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_3

    .line 260
    :cond_7
    const/4 v2, 0x5

    if-ne v10, v2, :cond_8

    .line 261
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v9, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v6}, Ljp/melodyfiles/app/FtpSftpSupport;->uploadEntry(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/io/File;Ljava/lang/String;J)V

    .line 263
    :cond_8
    :goto_3
    const-string v0, "remotePasteItemsDone"

    invoke-static {v7, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getInt(Ljava/lang/Object;Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v7, v0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 264
    new-array v0, v12, [Ljava/lang/Class;

    new-array v1, v12, [Ljava/lang/Object;

    const-string v2, "postPasteProgress"

    invoke-static {v7, v2, v0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    goto/16 :goto_1

    .line 266
    :cond_9
    if-ne v10, v2, :cond_a

    const-string v0, "remotePasteCut"

    invoke-static {v7, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getBool(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 267
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v15

    :goto_4
    if-ltz v0, :cond_a

    .line 268
    invoke-static/range {p0 .. p0}, Ljp/melodyfiles/app/FtpSftpSupport;->checkAbort(Landroid/app/Activity;)V

    .line 269
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-static {v9, v2}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->delete(Ljava/lang/String;)V

    .line 267
    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    .line 272
    :cond_a
    return-void

    .line 236
    :cond_b
    :goto_5
    return-void
.end method

.method private static runOp(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 203
    const-string v0, "remoteOpSrc"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 204
    const-string v1, "remoteOpDst"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 205
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p3, v3, :cond_2

    .line 206
    invoke-static {v0}, Ljp/melodyfiles/app/FtpSftpSupport;->lines(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {v1}, Ljp/melodyfiles/app/FtpSftpSupport;->lines(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 207
    nop

    :goto_0
    array-length v0, p0

    if-ge v2, v0, :cond_1

    array-length v0, p3

    if-ge v2, v0, :cond_1

    .line 208
    aget-object v0, p0, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 209
    :cond_0
    aget-object v0, p0, v2

    invoke-static {p2, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aget-object v1, p3, v2

    invoke-static {p2, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->rename(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 211
    :cond_1
    goto/16 :goto_5

    :cond_2
    const/4 v1, 0x2

    if-ne p3, v1, :cond_4

    .line 212
    invoke-static {v0}, Ljp/melodyfiles/app/FtpSftpSupport;->lines(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p3, p0

    :goto_2
    if-ge v2, p3, :cond_a

    aget-object v0, p0, v2

    .line 213
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_3

    .line 214
    :cond_3
    invoke-static {p2, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->delete(Ljava/lang/String;)V

    .line 212
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 216
    :cond_4
    const/16 v1, 0xa

    if-ne p3, v1, :cond_5

    .line 217
    invoke-static {p2, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->mkdir(Ljava/lang/String;)V

    goto :goto_5

    .line 218
    :cond_5
    const/16 v1, 0xb

    if-ne p3, v1, :cond_6

    .line 219
    invoke-static {p2, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-array p2, v2, [B

    invoke-virtual {p1, p0, p2}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->writeBytes(Ljava/lang/String;[B)V

    goto :goto_5

    .line 220
    :cond_6
    const/16 v0, 0xc

    if-ne p3, v0, :cond_8

    .line 221
    const-string p3, "remoteTextPath"

    invoke-static {p0, p3}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 222
    const-string v0, "remoteTextUploading"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 223
    invoke-static {p2, p3}, Ljp/melodyfiles/app/FtpSftpSupport;->full(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 224
    if-nez p0, :cond_7

    const-string p0, ""

    :cond_7
    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 223
    invoke-virtual {p1, p2, p0}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->writeBytes(Ljava/lang/String;[B)V

    goto :goto_4

    .line 225
    :cond_8
    const/4 v0, 0x3

    if-lt p3, v0, :cond_9

    const/16 v0, 0x9

    if-gt p3, v0, :cond_9

    .line 226
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/FtpSftpSupport;->runEntries(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/lang/String;I)V

    goto :goto_5

    .line 225
    :cond_9
    :goto_4
    nop

    .line 228
    :cond_a
    :goto_5
    return-void
.end method

.method private static save(Landroid/app/Activity;ILorg/json/JSONObject;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 16

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    .line 818
    const/4 v4, 0x1

    :try_start_0
    invoke-static/range {p4 .. p4}, Ljp/melodyfiles/app/FtpSftpSupport;->checkedIndex(Landroid/widget/RadioGroup;)I

    move-result v0

    .line 819
    invoke-static/range {p8 .. p8}, Ljp/melodyfiles/app/FtpSftpSupport;->checkedIndex(Landroid/widget/RadioGroup;)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 820
    const-string v6, "sftp"

    const-string v7, "ftp"

    const/4 v8, 0x2

    const-string v9, "smb"

    if-ne v0, v4, :cond_0

    move-object v10, v7

    goto :goto_0

    :cond_0
    if-ne v0, v8, :cond_1

    move-object v10, v6

    goto :goto_0

    :cond_1
    move-object v10, v9

    .line 821
    :goto_0
    const-string v11, "anon"

    const-string v12, "pass"

    const-string v13, "key"

    if-ne v5, v4, :cond_2

    move-object v5, v13

    goto :goto_1

    :cond_2
    if-ne v5, v8, :cond_3

    move-object v5, v11

    goto :goto_1

    :cond_3
    move-object v5, v12

    .line 822
    :goto_1
    :try_start_1
    invoke-static/range {p3 .. p3}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v8

    invoke-static/range {p5 .. p5}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v14

    invoke-static/range {p7 .. p7}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v15

    .line 823
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_8

    .line 829
    :cond_4
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static/range {p11 .. p11}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5

    .line 830
    const-string v0, "\u79d8\u5bc6\u9375\u30d5\u30a1\u30a4\u30eb\u306e\u5834\u6240\u3092\u5165\u308c\u3066\u304f\u3060\u3055\u3044"

    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 831
    return-void

    .line 833
    :cond_5
    nop

    .line 834
    invoke-static/range {p6 .. p6}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v0

    .line 835
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v4, 0x0

    if-lez v9, :cond_6

    .line 836
    :try_start_2
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    move v0, v4

    goto :goto_2

    .line 835
    :cond_6
    move v0, v4

    .line 838
    :goto_2
    if-gtz v0, :cond_9

    :try_start_3
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x15

    goto :goto_3

    :cond_7
    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x16

    goto :goto_3

    :cond_8
    move v0, v4

    .line 840
    :cond_9
    :goto_3
    invoke-static/range {p0 .. p0}, Ljp/melodyfiles/app/FtpSftpSupport;->loadConns(Landroid/app/Activity;)Lorg/json/JSONArray;

    move-result-object v6

    .line 841
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 842
    const-string v9, "name"

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 843
    const-string v8, "host"

    invoke-virtual {v7, v8, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 844
    const-string v8, "share"

    invoke-virtual {v7, v8, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 845
    const-string v8, "user"

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const-string v11, ""

    if-eqz v9, :cond_a

    move-object v9, v11

    goto :goto_4

    :cond_a
    :try_start_4
    invoke-static/range {p9 .. p9}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v9

    :goto_4
    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 846
    invoke-static/range {p10 .. p10}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v8

    .line 847
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_b

    if-eqz v3, :cond_b

    invoke-virtual {v3, v12, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 848
    :cond_b
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    goto :goto_5

    :cond_c
    move-object v8, v11

    :goto_5
    invoke-virtual {v7, v12, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 849
    const-string v8, "proto"

    invoke-virtual {v7, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 850
    const-string v8, "port"

    invoke-virtual {v7, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 851
    const-string v0, "auth"

    invoke-virtual {v7, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 852
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static/range {p11 .. p11}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_d
    move-object v0, v11

    :goto_6
    invoke-virtual {v7, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 853
    invoke-static/range {p12 .. p12}, Ljp/melodyfiles/app/FtpSftpSupport;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v0

    .line 854
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v8
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    const-string v9, "phrase"

    if-nez v8, :cond_e

    if-eqz v3, :cond_e

    :try_start_5
    invoke-virtual {v3, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 855
    :cond_e
    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    move-object v11, v0

    :cond_f
    invoke-virtual {v7, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 856
    if-ltz v2, :cond_10

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v2, v0, :cond_10

    .line 857
    invoke-virtual {v6, v2, v7}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_7

    .line 859
    :cond_10
    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 861
    :goto_7
    const-string v0, "remoteSave"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Lorg/json/JSONArray;

    aput-object v5, v3, v4

    new-array v5, v2, [Ljava/lang/Object;

    aput-object v6, v5, v4

    invoke-static {v1, v0, v3, v5}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 862
    const-string v0, "\u4fdd\u5b58\u3057\u307e\u3057\u305f"

    invoke-static {v1, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 863
    const-string v0, "remoteShowDialog"

    new-array v2, v4, [Ljava/lang/Class;

    new-array v3, v4, [Ljava/lang/Object;

    invoke-static {v1, v0, v2, v3}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 866
    goto :goto_a

    .line 824
    :cond_11
    :goto_8
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 825
    const-string v0, "\u540d\u524d\u3001\u30db\u30b9\u30c8\u3001\u5171\u6709\u540d\u3092\u5165\u308c\u3066\u304f\u3060\u3055\u3044"

    goto :goto_9

    .line 826
    :cond_12
    const-string v0, "\u540d\u524d\u3068\u30db\u30b9\u30c8\u3092\u5165\u308c\u3066\u304f\u3060\u3055\u3044"

    :goto_9
    nop

    .line 824
    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 826
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 827
    return-void

    .line 864
    :catch_1
    move-exception v0

    .line 865
    const-string v0, "\u4fdd\u5b58\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f"

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 867
    :goto_a
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 75
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 76
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 77
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 78
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 79
    return-void
.end method

.method private static setRadioEnabled(Landroid/widget/RadioGroup;IZ)V
    .locals 1

    .line 934
    const v0, 0x6d6600

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 935
    if-eqz p0, :cond_1

    .line 936
    invoke-virtual {p0, p2}, Landroid/view/View;->setEnabled(Z)V

    .line 937
    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const p1, 0x3eb33333    # 0.35f

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 939
    :cond_1
    return-void
.end method

.method public static showEdit(Landroid/app/Activity;I[Ljava/lang/String;)Z
    .locals 31

    .line 709
    move-object/from16 v14, p0

    move/from16 v6, p1

    move-object/from16 v7, p2

    invoke-static/range {p0 .. p0}, Ljp/melodyfiles/app/FtpSftpSupport;->loadConns(Landroid/app/Activity;)Lorg/json/JSONArray;

    move-result-object v0

    .line 710
    if-ltz v6, :cond_0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v6, v1, :cond_0

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    move-object v8, v0

    goto :goto_0

    :cond_0
    const/4 v8, 0x0

    .line 711
    :goto_0
    const-string v0, "smb"

    if-nez v8, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "proto"

    invoke-virtual {v8, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v9, v0

    .line 712
    invoke-static/range {p0 .. p0}, Ljp/melodyfiles/app/FtpSftpSupport;->extOn(Landroid/app/Activity;)Z

    move-result v0

    const-string v10, "sftp"

    const-string v11, "ftp"

    const/4 v13, 0x1

    const/4 v12, 0x0

    if-nez v0, :cond_4

    .line 713
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 717
    :cond_2
    return v12

    .line 714
    :cond_3
    :goto_2
    const-string v0, "\u62e1\u5f35\u6a5f\u80fd\u3067FTP/SFTP\u3092ON\u306b\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {v14, v0, v13}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 715
    return v13

    .line 719
    :cond_4
    nop

    .line 720
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 721
    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 722
    const/16 v0, 0x14

    invoke-static {v14, v0}, Ljp/melodyfiles/app/FtpSftpSupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    .line 723
    const-string v1, "materialMode"

    invoke-static {v14, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 724
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_5

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 725
    invoke-virtual {v5, v12, v12, v12, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    goto :goto_3

    .line 727
    :cond_5
    const/4 v1, 0x4

    invoke-static {v14, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v14, v2}, Ljp/melodyfiles/app/FtpSftpSupport;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-virtual {v5, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 730
    :goto_3
    nop

    .line 731
    const-string v4, ""

    if-eqz v7, :cond_6

    array-length v0, v7

    if-lez v0, :cond_6

    aget-object v0, v7, v12

    move-object/from16 v16, v0

    goto :goto_4

    .line 732
    :cond_6
    if-nez v8, :cond_7

    move-object/from16 v16, v4

    goto :goto_4

    :cond_7
    const-string v0, "name"

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    :goto_4
    const/16 v17, 0x1

    .line 730
    const-string v2, "\u540d\u524d"

    const-string v3, "\u4f8b: \u81ea\u5b85PC"

    move-object/from16 v0, p0

    move-object v1, v5

    move-object v15, v4

    move-object/from16 v4, v16

    move-object v12, v5

    move/from16 v5, v17

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v17

    .line 733
    const-string v0, "SMB"

    const-string v1, "FTP"

    const-string v2, "SFTP"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 735
    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v11, 0x2

    if-eqz v1, :cond_8

    move v1, v13

    goto :goto_5

    :cond_8
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    move v1, v11

    goto :goto_5

    :cond_9
    const/4 v1, 0x0

    .line 733
    :goto_5
    const-string v2, "\u7a2e\u985e"

    invoke-static {v14, v12, v2, v0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->radioGroup(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/RadioGroup;

    move-result-object v9

    .line 736
    nop

    .line 737
    if-eqz v7, :cond_a

    array-length v0, v7

    if-le v0, v13, :cond_a

    aget-object v0, v7, v13

    move-object v4, v0

    goto :goto_6

    .line 738
    :cond_a
    if-nez v8, :cond_b

    move-object v4, v15

    goto :goto_6

    :cond_b
    const-string v0, "host"

    invoke-virtual {v8, v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_6
    const/4 v5, 0x1

    .line 736
    const-string v2, "\u30db\u30b9\u30c8"

    const-string v3, "\u4f8b: 192.168.1.10"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v10

    .line 739
    invoke-static {v14, v12}, Ljp/melodyfiles/app/FtpSftpSupport;->box(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v21

    .line 740
    nop

    .line 741
    if-eqz v8, :cond_d

    const-string v0, "port"

    const/4 v5, 0x0

    invoke-virtual {v8, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-nez v1, :cond_c

    goto :goto_7

    .line 742
    :cond_c
    invoke-virtual {v8, v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_8

    .line 741
    :cond_d
    const/4 v5, 0x0

    :goto_7
    move-object v4, v15

    .line 742
    :goto_8
    const/16 v16, 0x2

    .line 740
    const-string v2, "\u30dd\u30fc\u30c8"

    const-string v3, "FTP\u306f21\u3001SFTP\u306f22"

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    move/from16 v27, v5

    move/from16 v5, v16

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v16

    .line 743
    nop

    .line 744
    if-eqz v7, :cond_e

    array-length v0, v7

    if-le v0, v11, :cond_e

    aget-object v0, v7, v11

    move-object v4, v0

    goto :goto_9

    .line 745
    :cond_e
    if-nez v8, :cond_f

    move-object v4, v15

    goto :goto_9

    :cond_f
    const-string v0, "share"

    invoke-virtual {v8, v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_9
    const/4 v5, 0x1

    .line 743
    const-string v2, "\u5171\u6709\u540d / \u958b\u59cb\u30d5\u30a9\u30eb\u30c0"

    const-string v3, "\u4f8b: \u5171\u6709\u30d5\u30a9\u30eb\u30c0"

    move-object/from16 v0, p0

    move-object v1, v12

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v28

    .line 746
    const-string v0, "\u30d1\u30b9\u30ef\u30fc\u30c9\u8a8d\u8a3c"

    const-string v1, "\u9375\u8a8d\u8a3c\uff08SFTP\uff09"

    const-string v2, "\u533f\u540d\uff08FTP\uff09"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 748
    const-string v1, "pass"

    const-string v2, "auth"

    const-string v5, "key"

    if-eqz v8, :cond_10

    invoke-virtual {v8, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    move v11, v13

    goto :goto_a

    .line 749
    :cond_10
    if-eqz v8, :cond_11

    invoke-virtual {v8, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "anon"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_a

    :cond_11
    move/from16 v11, v27

    .line 746
    :goto_a
    const-string v1, "\u8a8d\u8a3c\u65b9\u6cd5"

    invoke-static {v14, v12, v1, v0, v11}, Ljp/melodyfiles/app/FtpSftpSupport;->radioGroup(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/RadioGroup;

    move-result-object v11

    .line 750
    invoke-static {v14, v12}, Ljp/melodyfiles/app/FtpSftpSupport;->box(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v22

    .line 751
    nop

    .line 752
    if-eqz v7, :cond_12

    array-length v0, v7

    const/4 v1, 0x3

    if-le v0, v1, :cond_12

    aget-object v0, v7, v1

    move-object v4, v0

    goto :goto_b

    .line 753
    :cond_12
    if-nez v8, :cond_13

    move-object v4, v15

    goto :goto_b

    :cond_13
    const-string v0, "user"

    invoke-virtual {v8, v0, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_b
    const/4 v7, 0x1

    .line 751
    const-string v2, "\u30e6\u30fc\u30b6\u30fc\u540d"

    const-string v3, "\u7a7a\u6b04\u3067\u3082\u53ef"

    move-object/from16 v0, p0

    move-object/from16 v1, v22

    move-object v13, v5

    move v5, v7

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v29

    .line 754
    invoke-static {v14, v12}, Ljp/melodyfiles/app/FtpSftpSupport;->box(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v23

    .line 755
    nop

    .line 756
    if-nez v8, :cond_14

    const-string v0, "\u30a2\u30ab\u30a6\u30f3\u30c8\u306e\u30d1\u30b9\u30ef\u30fc\u30c9\uff08PIN\u4e0d\u53ef\uff09"

    goto :goto_c

    :cond_14
    const-string v0, "\u4fdd\u5b58\u6e08\u307f\u306f\u7a7a\u6b04\u3067\u7dad\u6301\uff08PIN\u4e0d\u53ef\uff09"

    :goto_c
    move-object v3, v0

    const/16 v5, 0x81

    .line 755
    const-string v2, "\u30d1\u30b9\u30ef\u30fc\u30c9"

    const-string v4, ""

    move-object/from16 v0, p0

    move-object/from16 v1, v23

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v30

    .line 758
    invoke-static {v14, v12}, Ljp/melodyfiles/app/FtpSftpSupport;->box(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v24

    .line 759
    nop

    .line 761
    if-nez v8, :cond_15

    move-object v4, v15

    goto :goto_d

    :cond_15
    invoke-virtual {v8, v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_d
    const/4 v5, 0x1

    .line 759
    const-string v2, "\u79d8\u5bc6\u9375\u30d5\u30a1\u30a4\u30eb\u306e\u5834\u6240"

    const-string v3, "\u4f8b: /storage/emulated/0/Download/id_ed25519"

    move-object/from16 v0, p0

    move-object/from16 v1, v24

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v13

    .line 762
    invoke-static {v14, v12}, Ljp/melodyfiles/app/FtpSftpSupport;->box(Landroid/app/Activity;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v25

    .line 763
    nop

    .line 764
    if-nez v8, :cond_16

    const-string v0, "\u5fc5\u8981\u306a\u5834\u5408\u3060\u3051"

    goto :goto_e

    :cond_16
    const-string v0, "\u4fdd\u5b58\u6e08\u307f\u306f\u7a7a\u6b04\u3067\u7dad\u6301"

    :goto_e
    move-object v3, v0

    const/16 v5, 0x81

    .line 763
    const-string v2, "\u30d1\u30b9\u30d5\u30ec\u30fc\u30ba"

    const-string v4, ""

    move-object/from16 v0, p0

    move-object/from16 v1, v25

    invoke-static/range {v0 .. v5}, Ljp/melodyfiles/app/FtpSftpSupport;->field(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v15

    .line 767
    new-instance v0, Ljp/melodyfiles/app/FtpSftpSupport$1;

    move-object/from16 v18, v0

    move-object/from16 v19, v9

    move-object/from16 v20, v11

    move-object/from16 v26, v16

    invoke-direct/range {v18 .. v26}, Ljp/melodyfiles/app/FtpSftpSupport$1;-><init>(Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V

    .line 788
    new-instance v1, Ljp/melodyfiles/app/FtpSftpSupport$2;

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpSftpSupport$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v9, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 791
    new-instance v1, Ljp/melodyfiles/app/FtpSftpSupport$3;

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpSftpSupport$3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v11, v1}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 794
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 796
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v14}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 797
    invoke-virtual {v0, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 798
    new-instance v12, Landroid/app/AlertDialog$Builder;

    invoke-direct {v12, v14}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 799
    if-ltz v6, :cond_17

    const-string v1, "\u63a5\u7d9a\u5148\u3092\u7de8\u96c6"

    goto :goto_f

    :cond_17
    const-string v1, "\u63a5\u7d9a\u5148\u3092\u8ffd\u52a0"

    :goto_f
    invoke-virtual {v12, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 800
    invoke-virtual {v12, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 801
    new-instance v7, Ljp/melodyfiles/app/FtpSftpSupport$4;

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object v3, v8

    move-object/from16 v4, v17

    move-object v5, v9

    move-object v6, v10

    move-object v10, v7

    move-object/from16 v7, v16

    move-object/from16 v8, v28

    move-object v9, v11

    move-object v11, v10

    move-object/from16 v10, v29

    move-object v14, v11

    move-object/from16 v11, v30

    move-object/from16 v16, v14

    move/from16 v17, v27

    move-object v14, v12

    move-object v12, v13

    move-object v13, v15

    invoke-direct/range {v0 .. v13}, Ljp/melodyfiles/app/FtpSftpSupport$4;-><init>(Landroid/app/Activity;ILorg/json/JSONObject;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    const-string v0, "\u4fdd\u5b58"

    move-object/from16 v1, v16

    invoke-virtual {v14, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 807
    const-string v0, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {v14, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 808
    invoke-virtual {v14}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 809
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    aput-object v3, v2, v17

    new-array v3, v1, [Ljava/lang/Object;

    aput-object v0, v3, v17

    const-string v0, "remoteStyle"

    move-object/from16 v4, p0

    invoke-static {v4, v0, v2, v3}, Ljp/melodyfiles/app/FtpSftpSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 810
    return v1
.end method

.method private static text(Landroid/widget/EditText;)Ljava/lang/String;
    .locals 1

    .line 870
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static toList(Ljava/util/List;Ljava/util/List;Ljava/util/List;)[[Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)[[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 361
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 362
    new-array v1, v0, [Ljava/lang/String;

    new-array v2, v0, [Ljava/lang/String;

    new-array v3, v0, [Ljava/lang/String;

    .line 363
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v0, :cond_1

    .line 364
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    aput-object v6, v1, v5

    .line 365
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v6, "1"

    goto :goto_1

    :cond_0
    const-string v6, "0"

    :goto_1
    aput-object v6, v2, v5

    .line 366
    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v5

    .line 363
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 368
    :cond_1
    const/4 p0, 0x3

    new-array p0, p0, [[Ljava/lang/String;

    aput-object v1, p0, v4

    const/4 p1, 0x1

    aput-object v2, p0, p1

    const/4 p1, 0x2

    aput-object v3, p0, p1

    return-object p0
.end method

.method private static uploadEntry(Landroid/app/Activity;Ljp/melodyfiles/app/FtpSftpSupport$Client;Ljava/io/File;Ljava/lang/String;J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 302
    new-instance p4, Ljava/io/FileInputStream;

    invoke-direct {p4, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 304
    :try_start_0
    invoke-virtual {p1, p3}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->openWrite(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 306
    const/high16 p3, 0x10000

    :try_start_1
    new-array p3, p3, [B

    .line 308
    :goto_0
    invoke-virtual {p4, p3}, Ljava/io/InputStream;->read([B)I

    move-result p5

    if-ltz p5, :cond_1

    .line 309
    if-nez p5, :cond_0

    goto :goto_0

    .line 310
    :cond_0
    invoke-static {p0}, Ljp/melodyfiles/app/FtpSftpSupport;->checkAbort(Landroid/app/Activity;)V

    .line 311
    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0, p5}, Ljava/io/OutputStream;->write([BII)V

    .line 312
    int-to-long v0, p5

    invoke-static {p0, v0, v1}, Ljp/melodyfiles/app/FtpSftpSupport;->addDone(Landroid/app/Activity;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 314
    :cond_1
    :try_start_2
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 315
    invoke-virtual {p4}, Ljava/io/InputStream;->close()V

    .line 316
    invoke-virtual {p1}, Ljp/melodyfiles/app/FtpSftpSupport$Client;->finishWrite()V

    .line 317
    return-void

    .line 314
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 315
    :catchall_1
    move-exception p0

    invoke-virtual {p4}, Ljava/io/InputStream;->close()V

    throw p0
.end method
