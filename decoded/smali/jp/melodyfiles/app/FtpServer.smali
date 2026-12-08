.class public Ljp/melodyfiles/app/FtpServer;
.super Ljava/lang/Object;
.source "FtpServer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljp/melodyfiles/app/FtpServer$ClientHandler;
    }
.end annotation


# instance fields
.field private acceptThread:Ljava/lang/Thread;

.field private final port:I

.field private final root:Ljava/io/File;

.field private volatile running:Z

.field private serverSocket:Ljava/net/ServerSocket;


# direct methods
.method public constructor <init>(Ljava/io/File;I)V
    .locals 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/FtpServer;->running:Z

    .line 30
    iput-object p1, p0, Ljp/melodyfiles/app/FtpServer;->root:Ljava/io/File;

    .line 31
    iput p2, p0, Ljp/melodyfiles/app/FtpServer;->port:I

    .line 32
    return-void
.end method

.method static synthetic access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;
    .locals 0

    .line 22
    iget-object p0, p0, Ljp/melodyfiles/app/FtpServer;->root:Ljava/io/File;

    return-object p0
.end method


# virtual methods
.method public getPort()I
    .locals 1

    .line 63
    iget v0, p0, Ljp/melodyfiles/app/FtpServer;->port:I

    return v0
.end method

.method public isRunning()Z
    .locals 1

    .line 62
    iget-boolean v0, p0, Ljp/melodyfiles/app/FtpServer;->running:Z

    return v0
.end method

.method synthetic lambda$start$0$jp-melodyfiles-app-FtpServer()V
    .locals 3

    .line 39
    nop

    :goto_0
    iget-boolean v0, p0, Ljp/melodyfiles/app/FtpServer;->running:Z

    if-eqz v0, :cond_1

    .line 41
    :try_start_0
    iget-object v0, p0, Ljp/melodyfiles/app/FtpServer;->serverSocket:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 42
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ljp/melodyfiles/app/FtpServer$ClientHandler;

    invoke-direct {v2, p0, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;-><init>(Ljp/melodyfiles/app/FtpServer;Ljava/net/Socket;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 43
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 44
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 45
    :catch_0
    move-exception v0

    .line 46
    iget-boolean v0, p0, Ljp/melodyfiles/app/FtpServer;->running:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 47
    :cond_0
    :goto_1
    goto :goto_0

    .line 49
    :cond_1
    :goto_2
    return-void
.end method

.method public declared-synchronized start()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 35
    :try_start_0
    iget-boolean v0, p0, Ljp/melodyfiles/app/FtpServer;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 36
    :cond_0
    :try_start_1
    new-instance v0, Ljava/net/ServerSocket;

    iget v1, p0, Ljp/melodyfiles/app/FtpServer;->port:I

    invoke-direct {v0, v1}, Ljava/net/ServerSocket;-><init>(I)V

    iput-object v0, p0, Ljp/melodyfiles/app/FtpServer;->serverSocket:Ljava/net/ServerSocket;

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/FtpServer;->running:Z

    .line 38
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ljp/melodyfiles/app/FtpServer$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Ljp/melodyfiles/app/FtpServer$$ExternalSyntheticLambda0;-><init>(Ljp/melodyfiles/app/FtpServer;)V

    const-string v3, "ftp-accept"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Ljp/melodyfiles/app/FtpServer;->acceptThread:Ljava/lang/Thread;

    .line 50
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 51
    iget-object v0, p0, Ljp/melodyfiles/app/FtpServer;->acceptThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    monitor-exit p0

    return-void

    .line 34
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stop()V
    .locals 1

    monitor-enter p0

    .line 55
    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Ljp/melodyfiles/app/FtpServer;->running:Z

    .line 56
    iget-object v0, p0, Ljp/melodyfiles/app/FtpServer;->serverSocket:Ljava/net/ServerSocket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 57
    :try_start_1
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 58
    :goto_0
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Ljp/melodyfiles/app/FtpServer;->serverSocket:Ljava/net/ServerSocket;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 60
    :cond_0
    monitor-exit p0

    return-void

    .line 54
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
