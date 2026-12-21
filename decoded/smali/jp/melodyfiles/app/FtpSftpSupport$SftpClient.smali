.class final Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;
.super Ljp/melodyfiles/app/FtpSftpSupport$Client;
.source "FtpSftpSupport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/FtpSftpSupport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SftpClient"
.end annotation


# instance fields
.field private final act:Landroid/app/Activity;

.field private final auth:Ljava/lang/String;

.field private channel:Ljava/lang/Object;

.field private final host:Ljava/lang/String;

.field private final key:Ljava/lang/String;

.field private final pass:Ljava/lang/String;

.field private final phrase:Ljava/lang/String;

.field private final port:I

.field private session:Ljava/lang/Object;

.field private final user:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 608
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/melodyfiles/app/FtpSftpSupport$Client;-><init>(Ljp/melodyfiles/app/FtpSftpSupport$1;)V

    .line 609
    iput-object p1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->act:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->host:Ljava/lang/String;

    iput p3, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->port:I

    .line 610
    const-string p1, ""

    if-nez p4, :cond_0

    move-object p4, p1

    :cond_0
    iput-object p4, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->user:Ljava/lang/String;

    .line 611
    if-nez p5, :cond_1

    move-object p5, p1

    :cond_1
    iput-object p5, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->pass:Ljava/lang/String;

    .line 612
    if-nez p6, :cond_2

    const-string p6, "pass"

    :cond_2
    iput-object p6, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->auth:Ljava/lang/String;

    .line 613
    if-nez p7, :cond_3

    move-object p7, p1

    :cond_3
    iput-object p7, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->key:Ljava/lang/String;

    .line 614
    if-nez p8, :cond_4

    move-object p8, p1

    :cond_4
    iput-object p8, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->phrase:Ljava/lang/String;

    .line 615
    return-void
.end method

.method private varargs invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 619
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 620
    :try_start_0
    invoke-virtual {p2, p1, p4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 621
    :catch_0
    move-exception p1

    .line 622
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    .line 623
    instance-of p3, p2, Ljava/lang/Exception;

    if-eqz p3, :cond_0

    check-cast p2, Ljava/lang/Exception;

    throw p2

    .line 624
    :cond_0
    throw p1
.end method


# virtual methods
.method close()V
    .locals 5

    .line 660
    const-string v0, "disconnect"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    if-eqz v2, :cond_0

    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    new-array v3, v1, [Ljava/lang/Class;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-direct {p0, v2, v0, v3, v4}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 661
    :catch_0
    move-exception v2

    :cond_0
    :goto_0
    nop

    .line 662
    :try_start_1
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    if-eqz v2, :cond_1

    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    new-array v3, v1, [Ljava/lang/Class;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v2, v0, v3, v1}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 663
    :catch_1
    move-exception v0

    :cond_1
    :goto_1
    nop

    .line 664
    return-void
.end method

.method connect()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 629
    const-string v0, "connect"

    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->act:Landroid/app/Activity;

    invoke-static {v1}, Ljp/melodyfiles/app/FtpSftpSupport;->access$200(Landroid/app/Activity;)Ljava/lang/ClassLoader;

    move-result-object v1

    .line 630
    const-string v2, "com.jcraft.jsch.JSch"

    const/4 v3, 0x1

    invoke-static {v2, v3, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 631
    invoke-virtual {v1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v1

    .line 632
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->auth:Ljava/lang/String;

    const-string v4, "key"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz v2, :cond_2

    .line 633
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->key:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_1

    .line 634
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->phrase:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const-string v7, "addIdentity"

    if-lez v2, :cond_0

    .line 635
    new-array v2, v5, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v2, v6

    const-class v8, Ljava/lang/String;

    aput-object v8, v2, v3

    new-array v8, v5, [Ljava/lang/Object;

    iget-object v9, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->key:Ljava/lang/String;

    aput-object v9, v8, v6

    iget-object v9, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->phrase:Ljava/lang/String;

    aput-object v9, v8, v3

    invoke-direct {p0, v1, v7, v2, v8}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 638
    :cond_0
    new-array v2, v3, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v2, v6

    new-array v8, v3, [Ljava/lang/Object;

    iget-object v9, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->key:Ljava/lang/String;

    aput-object v9, v8, v6

    invoke-direct {p0, v1, v7, v2, v8}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 633
    :cond_1
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u79d8\u5bc6\u9375\u30d5\u30a1\u30a4\u30eb\u306e\u5834\u6240\u304c\u5165\u3063\u3066\u3044\u307e\u305b\u3093"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 641
    :cond_2
    :goto_0
    const/4 v2, 0x3

    new-array v7, v2, [Ljava/lang/Class;

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v6

    const-class v8, Ljava/lang/String;

    aput-object v8, v7, v3

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v5

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v8, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->user:Ljava/lang/String;

    aput-object v8, v2, v6

    iget-object v8, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->host:Ljava/lang/String;

    aput-object v8, v2, v3

    iget v8, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->port:I

    .line 642
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v2, v5

    .line 641
    const-string v8, "getSession"

    invoke-direct {p0, v1, v8, v7, v2}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    .line 643
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->auth:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 644
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v6

    new-array v4, v3, [Ljava/lang/Object;

    iget-object v7, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->pass:Ljava/lang/String;

    aput-object v7, v4, v6

    const-string v7, "setPassword"

    invoke-direct {p0, v1, v7, v2, v4}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    :cond_3
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    new-array v2, v5, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v6

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    new-array v4, v5, [Ljava/lang/Object;

    const-string v5, "StrictHostKeyChecking"

    aput-object v5, v4, v6

    const-string v5, "no"

    aput-object v5, v4, v3

    const-string v5, "setConfig"

    invoke-direct {p0, v1, v5, v2, v4}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v6

    new-array v4, v3, [Ljava/lang/Object;

    const/16 v5, 0x7530

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v6

    const-string v5, "setTimeout"

    invoke-direct {p0, v1, v5, v2, v4}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    :try_start_0
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v6

    new-array v4, v3, [Ljava/lang/Object;

    const/16 v5, 0x3a98

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v4, v6

    invoke-direct {p0, v1, v0, v2, v4}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 654
    nop

    .line 655
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->session:Ljava/lang/Object;

    new-array v2, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v6

    new-array v4, v3, [Ljava/lang/Object;

    const-string v7, "sftp"

    aput-object v7, v4, v6

    const-string v7, "openChannel"

    invoke-direct {p0, v1, v7, v2, v4}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    .line 656
    new-array v2, v3, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v6

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-direct {p0, v1, v0, v2, v3}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 657
    return-void

    .line 652
    :catch_0
    move-exception v0

    .line 653
    new-instance v1, Ljava/lang/Exception;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SFTP\u63a5\u7d9a\u306b\u5931\u6557\u3057\u307e\u3057\u305f: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method delete(Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 695
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    const-string v3, "rm"

    new-array v4, v1, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    aput-object v5, v4, v0

    new-array v5, v1, [Ljava/lang/Object;

    aput-object p1, v5, v0

    invoke-direct {p0, v2, v3, v4, v5}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 698
    goto :goto_0

    .line 696
    :catch_0
    move-exception v2

    .line 697
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    new-array v3, v1, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    aput-object v4, v3, v0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const-string p1, "rmdir"

    invoke-direct {p0, v2, p1, v3, v1}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    :goto_0
    return-void
.end method

.method finishRead()V
    .locals 0

    .line 685
    return-void
.end method

.method finishWrite()V
    .locals 0

    .line 689
    return-void
.end method

.method list(Ljava/lang/String;)[[Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 667
    iget-object v0, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    const-string p1, "ls"

    invoke-direct {p0, v0, p1, v2, v1}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 668
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 669
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 670
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 671
    check-cast p1, Ljava/util/Vector;

    invoke-virtual {p1}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 672
    new-array v5, v4, [Ljava/lang/Class;

    new-array v6, v4, [Ljava/lang/Object;

    const-string v7, "getFilename"

    invoke-direct {p0, v3, v7, v5, v6}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 673
    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    const-string v6, ".."

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_0

    .line 674
    :cond_1
    new-array v6, v4, [Ljava/lang/Class;

    new-array v7, v4, [Ljava/lang/Object;

    const-string v8, "getAttrs"

    invoke-direct {p0, v3, v8, v6, v7}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 675
    new-array v6, v4, [Ljava/lang/Class;

    new-array v7, v4, [Ljava/lang/Object;

    const-string v8, "isDir"

    invoke-direct {p0, v3, v8, v6, v7}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    .line 676
    new-array v7, v4, [Ljava/lang/Class;

    new-array v8, v4, [Ljava/lang/Object;

    const-string v9, "getSize"

    invoke-direct {p0, v3, v9, v7, v8}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    .line 677
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 678
    goto :goto_0

    .line 679
    :cond_2
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/FtpSftpSupport;->access$100(Ljava/util/List;Ljava/util/List;Ljava/util/List;)[[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method mkdir(Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 691
    iget-object v0, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    const-string p1, "mkdir"

    invoke-direct {p0, v0, p1, v2, v1}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 692
    return-void
.end method

.method openRead(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 683
    iget-object v0, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    const-string p1, "get"

    invoke-direct {p0, v0, p1, v2, v1}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/InputStream;

    return-object p1
.end method

.method openWrite(Ljava/lang/String;)Ljava/io/OutputStream;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 687
    iget-object v0, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    const-string p1, "put"

    invoke-direct {p0, v0, p1, v2, v1}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/OutputStream;

    return-object p1
.end method

.method rename(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 701
    iget-object v0, p0, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->channel:Ljava/lang/Object;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-class v3, Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    aput-object p2, v1, v5

    const-string p1, "rename"

    invoke-direct {p0, v0, p1, v2, v1}, Ljp/melodyfiles/app/FtpSftpSupport$SftpClient;->invoke(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 703
    return-void
.end method
