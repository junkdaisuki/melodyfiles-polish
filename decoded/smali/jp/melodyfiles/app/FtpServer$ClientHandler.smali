.class Ljp/melodyfiles/app/FtpServer$ClientHandler;
.super Ljava/lang/Object;
.source "FtpServer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/FtpServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClientHandler"
.end annotation


# instance fields
.field private activeDataSocket:Ljava/net/Socket;

.field private binary:Z

.field private final control:Ljava/net/Socket;

.field private cwd:Ljava/io/File;

.field private loggedIn:Z

.field private pasvSocket:Ljava/net/ServerSocket;

.field private pendingUser:Ljava/lang/String;

.field private portHost:Ljava/lang/String;

.field private portPort:I

.field private renameFrom:Ljava/io/File;

.field final synthetic this$0:Ljp/melodyfiles/app/FtpServer;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/FtpServer;Ljava/net/Socket;)V
    .locals 1

    .line 77
    iput-object p1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->this$0:Ljp/melodyfiles/app/FtpServer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->pendingUser:Ljava/lang/String;

    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->loggedIn:Z

    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->binary:Z

    .line 74
    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portPort:I

    .line 78
    iput-object p2, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    .line 79
    :try_start_0
    invoke-static {p1}, Ljp/melodyfiles/app/FtpServer;->access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p2

    iput-object p2, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    invoke-static {p1}, Ljp/melodyfiles/app/FtpServer;->access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    .line 80
    :goto_0
    return-void
.end method

.method private closePasv()V
    .locals 1

    .line 151
    iget-object v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->pasvSocket:Ljava/net/ServerSocket;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->pasvSocket:Ljava/net/ServerSocket;

    .line 152
    :cond_0
    return-void
.end method

.method private deleteRecursive(Ljava/io/File;)Z
    .locals 4

    .line 336
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 337
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 338
    if-eqz v0, :cond_0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    invoke-direct {p0, v3}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->deleteRecursive(Ljava/io/File;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 340
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    return p1
.end method

.method private handle(Ljava/lang/String;Ljava/io/OutputStream;)Z
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 155
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "."

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    return v5

    .line 156
    :cond_0
    nop

    .line 157
    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 158
    const/4 v6, 0x0

    if-ltz v4, :cond_1

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    add-int/2addr v4, v5

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 159
    :cond_1
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v0, ""

    .line 161
    :goto_0
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v4

    const-string v13, "LIST"

    sparse-switch v4, :sswitch_data_0

    :cond_2
    goto/16 :goto_1

    :sswitch_0
    const-string v4, "XRMD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x18

    goto/16 :goto_2

    :sswitch_1
    const-string v4, "XPWD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x9

    goto/16 :goto_2

    :sswitch_2
    const-string v4, "XMKD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x16

    goto/16 :goto_2

    :sswitch_3
    const-string v4, "XCWD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0xb

    goto/16 :goto_2

    :sswitch_4
    const-string v4, "XCUP"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0xd

    goto/16 :goto_2

    :sswitch_5
    const-string v4, "USER"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v6

    goto/16 :goto_2

    :sswitch_6
    const-string v4, "TYPE"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x5

    goto/16 :goto_2

    :sswitch_7
    const-string v4, "SYST"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x2

    goto/16 :goto_2

    :sswitch_8
    const-string v4, "STOR"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x13

    goto/16 :goto_2

    :sswitch_9
    const-string v4, "SIZE"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x1b

    goto/16 :goto_2

    :sswitch_a
    const-string v4, "RNTO"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x1a

    goto/16 :goto_2

    :sswitch_b
    const-string v4, "RNFR"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x19

    goto/16 :goto_2

    :sswitch_c
    const-string v4, "RETR"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x12

    goto/16 :goto_2

    :sswitch_d
    const-string v4, "QUIT"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x7

    goto/16 :goto_2

    :sswitch_e
    const-string v4, "PORT"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0xf

    goto/16 :goto_2

    :sswitch_f
    const-string v4, "PASV"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0xe

    goto/16 :goto_2

    :sswitch_10
    const-string v4, "PASS"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto/16 :goto_2

    :sswitch_11
    const-string v4, "OPTS"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x4

    goto/16 :goto_2

    :sswitch_12
    const-string v4, "NOOP"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x6

    goto/16 :goto_2

    :sswitch_13
    const-string v4, "NLST"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x11

    goto :goto_2

    :sswitch_14
    const-string v4, "MDTM"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x1c

    goto :goto_2

    :sswitch_15
    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x10

    goto :goto_2

    :sswitch_16
    const-string v4, "FEAT"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x3

    goto :goto_2

    :sswitch_17
    const-string v4, "DELE"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x14

    goto :goto_2

    :sswitch_18
    const-string v4, "CDUP"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0xc

    goto :goto_2

    :sswitch_19
    const-string v4, "RMD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x17

    goto :goto_2

    :sswitch_1a
    const-string v4, "PWD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x8

    goto :goto_2

    :sswitch_1b
    const-string v4, "MKD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x15

    goto :goto_2

    :sswitch_1c
    const-string v4, "CWD"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0xa

    goto :goto_2

    :goto_1
    const/4 v4, -0x1

    :goto_2
    const-string v14, "550 Permission denied"

    const-string v15, "257 \""

    const-string v8, "200 OK"

    const-string v12, "226 Transfer complete"

    const-string v11, "425 Can\'t open data connection"

    const-string v10, "150 Opening data connection"

    const-string v9, "250 Directory changed"

    const-string v6, "550 File not found"

    const-string v5, "UTF-8"

    move-object/from16 v16, v8

    const-string v8, ","

    packed-switch v4, :pswitch_data_0

    .line 322
    const/4 v3, 0x1

    const-string v0, "502 Command not implemented"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 323
    return v3

    .line 313
    :pswitch_0
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 314
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 315
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyyMMddHHmmss"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 316
    const-string v4, "UTC"

    invoke-static {v4}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 317
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "213 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    new-instance v5, Ljava/util/Date;

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v3, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 318
    goto :goto_3

    :cond_3
    invoke-direct {v1, v2, v6}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 319
    :goto_3
    const/4 v2, 0x1

    return v2

    .line 307
    :pswitch_1
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 308
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "213 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_4

    .line 309
    :cond_4
    invoke-direct {v1, v2, v6}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 310
    :goto_4
    const/4 v2, 0x1

    return v2

    .line 300
    :pswitch_2
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 301
    iget-object v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->renameFrom:Ljava/io/File;

    if-eqz v3, :cond_5

    if-eqz v0, :cond_5

    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "250 Renamed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_5

    .line 302
    :cond_5
    const-string v0, "550 Rename failed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 303
    :goto_5
    const/4 v0, 0x0

    iput-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->renameFrom:Ljava/io/File;

    .line 304
    const/4 v2, 0x1

    return v2

    .line 294
    :pswitch_3
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 295
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_6

    iput-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->renameFrom:Ljava/io/File;

    const-string v0, "350 Ready for RNTO"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_6

    .line 296
    :cond_6
    const-string v0, "550 Not found"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 297
    :goto_6
    const/4 v2, 0x1

    return v2

    .line 288
    :pswitch_4
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 289
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->deleteRecursive(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "250 Removed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_7

    .line 290
    :cond_7
    const-string v0, "550 Remove failed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 291
    :goto_7
    const/4 v2, 0x1

    return v2

    .line 282
    :pswitch_5
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 283
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_8

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->virtualPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\" created"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_8

    .line 284
    :cond_8
    const-string v0, "550 Create failed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 285
    :goto_8
    const/4 v2, 0x1

    return v2

    .line 276
    :pswitch_6
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 277
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "250 Deleted"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_9

    .line 278
    :cond_9
    const-string v0, "550 Delete failed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 279
    :goto_9
    const/4 v3, 0x1

    return v3

    .line 260
    :pswitch_7
    const/4 v3, 0x1

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 261
    if-nez v0, :cond_a

    invoke-direct {v1, v2, v14}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    return v3

    .line 262
    :cond_a
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_b

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 263
    :cond_b
    invoke-direct {v1, v2, v10}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 264
    invoke-direct {v1, v2}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->openData(Ljava/io/OutputStream;)Ljava/net/Socket;

    move-result-object v3

    .line 265
    if-nez v3, :cond_d

    :try_start_0
    invoke-direct {v1, v2, v11}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 271
    if-eqz v3, :cond_c

    invoke-virtual {v3}, Ljava/net/Socket;->close()V

    .line 265
    :cond_c
    const/4 v2, 0x1

    return v2

    .line 266
    :cond_d
    :try_start_1
    new-instance v4, Ljava/io/BufferedInputStream;

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 267
    :try_start_2
    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 268
    const/high16 v0, 0x10000

    :try_start_3
    new-array v0, v0, [B

    .line 269
    :goto_a
    invoke-virtual {v4, v0}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_e

    const/4 v7, 0x0

    invoke-virtual {v5, v0, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_a

    .line 270
    :cond_e
    :try_start_4
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 271
    if-eqz v3, :cond_f

    invoke-virtual {v3}, Ljava/net/Socket;->close()V

    .line 272
    :cond_f
    invoke-direct {v1, v2, v12}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 273
    const/4 v2, 0x1

    return v2

    .line 266
    :catchall_0
    move-exception v0

    move-object v2, v0

    :try_start_6
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object v5, v0

    :try_start_7
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    :try_start_8
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_c

    :catchall_3
    move-exception v0

    move-object v4, v0

    :try_start_9
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 264
    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_10

    :try_start_a
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_d

    :catchall_5
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10
    :goto_d
    throw v2

    .line 245
    :pswitch_8
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 246
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_12

    .line 247
    :cond_11
    invoke-direct {v1, v2, v10}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 248
    invoke-direct {v1, v2}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->openData(Ljava/io/OutputStream;)Ljava/net/Socket;

    move-result-object v3

    .line 249
    if-nez v3, :cond_13

    :try_start_b
    invoke-direct {v1, v2, v11}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    .line 255
    if-eqz v3, :cond_12

    invoke-virtual {v3}, Ljava/net/Socket;->close()V

    .line 249
    :cond_12
    const/4 v2, 0x1

    return v2

    .line 250
    :cond_13
    :try_start_c
    new-instance v4, Ljava/io/BufferedInputStream;

    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    .line 251
    :try_start_d
    new-instance v5, Ljava/io/BufferedOutputStream;

    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 252
    const/high16 v0, 0x10000

    :try_start_e
    new-array v0, v0, [B

    .line 253
    :goto_e
    invoke-virtual {v4, v0}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_14

    const/4 v7, 0x0

    invoke-virtual {v5, v0, v7, v6}, Ljava/io/OutputStream;->write([BII)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_e

    .line 254
    :cond_14
    :try_start_f
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    :try_start_10
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    .line 255
    if-eqz v3, :cond_15

    invoke-virtual {v3}, Ljava/net/Socket;->close()V

    .line 256
    :cond_15
    invoke-direct {v1, v2, v12}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 257
    const/4 v2, 0x1

    return v2

    .line 250
    :catchall_6
    move-exception v0

    move-object v2, v0

    :try_start_11
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    goto :goto_f

    :catchall_7
    move-exception v0

    move-object v5, v0

    :try_start_12
    invoke-virtual {v2, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    :catchall_8
    move-exception v0

    move-object v2, v0

    :try_start_13
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    goto :goto_10

    :catchall_9
    move-exception v0

    move-object v4, v0

    :try_start_14
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v2
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    .line 248
    :catchall_a
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_16

    :try_start_15
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    goto :goto_11

    :catchall_b
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_16
    :goto_11
    throw v2

    .line 246
    :cond_17
    :goto_12
    invoke-direct {v1, v2, v6}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v2, 0x1

    return v2

    .line 219
    :pswitch_9
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_18

    iget-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    goto :goto_13

    :cond_18
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 220
    :goto_13
    if-nez v0, :cond_19

    invoke-direct {v1, v2, v14}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v2, 0x1

    return v2

    .line 222
    :cond_19
    invoke-direct {v1, v2, v10}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 223
    :try_start_16
    invoke-direct {v1, v2}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->openData(Ljava/io/OutputStream;)Ljava/net/Socket;

    move-result-object v3
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_0

    .line 224
    if-nez v3, :cond_1b

    :try_start_17
    invoke-direct {v1, v2, v11}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    .line 240
    if-eqz v3, :cond_1a

    :try_start_18
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_18} :catch_0

    .line 224
    :cond_1a
    const/4 v2, 0x1

    return v2

    .line 225
    :cond_1b
    :try_start_19
    invoke-virtual {v3}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .line 226
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_1d

    .line 227
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-direct {v1, v4, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->writeListLine(Ljava/io/OutputStream;Ljava/io/File;)V

    goto :goto_16

    .line 228
    :cond_1c
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\r\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/OutputStream;->write([B)V

    goto :goto_16

    .line 229
    :cond_1d
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_1f

    .line 230
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 231
    if-eqz v0, :cond_1f

    .line 232
    new-instance v6, Ljp/melodyfiles/app/FtpServer$ClientHandler$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Ljp/melodyfiles/app/FtpServer$ClientHandler$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 233
    array-length v6, v0

    const/4 v8, 0x0

    :goto_14
    if-ge v8, v6, :cond_1f

    aget-object v9, v0, v8

    .line 234
    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1e

    invoke-direct {v1, v4, v9}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->writeListLine(Ljava/io/OutputStream;Ljava/io/File;)V

    goto :goto_15

    .line 235
    :cond_1e
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\r\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/io/OutputStream;->write([B)V

    .line 233
    :goto_15
    add-int/lit8 v8, v8, 0x1

    goto :goto_14

    .line 239
    :cond_1f
    :goto_16
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_c

    .line 240
    if-eqz v3, :cond_21

    :try_start_1a
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1a} :catch_0

    goto :goto_18

    .line 223
    :catchall_c
    move-exception v0

    move-object v4, v0

    if-eqz v3, :cond_20

    :try_start_1b
    invoke-virtual {v3}, Ljava/net/Socket;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_d

    goto :goto_17

    :catchall_d
    move-exception v0

    move-object v3, v0

    :try_start_1c
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_20
    :goto_17
    throw v4
    :try_end_1c
    .catch Ljava/io/IOException; {:try_start_1c .. :try_end_1c} :catch_0

    .line 240
    :catch_0
    move-exception v0

    .line 241
    :cond_21
    :goto_18
    invoke-direct {v1, v2, v12}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 242
    const/4 v2, 0x1

    return v2

    .line 208
    :pswitch_a
    invoke-virtual {v0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 209
    array-length v4, v0

    const-string v5, "501 Bad PORT"

    const/4 v6, 0x6

    if-ne v4, v6, :cond_22

    .line 211
    :try_start_1d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    aget-object v6, v0, v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v6, 0x1

    aget-object v7, v0, v6

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v6, 0x2

    aget-object v6, v0, v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x3

    aget-object v4, v0, v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portHost:Ljava/lang/String;

    .line 212
    const/4 v3, 0x4

    aget-object v3, v0, v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    mul-int/lit16 v3, v3, 0x100

    const/4 v4, 0x5

    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v3, v0

    iput v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portPort:I

    .line 213
    const-string v0, "200 PORT command successful"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_1

    .line 214
    goto :goto_19

    :catch_1
    move-exception v0

    invoke-direct {v1, v2, v5}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_19

    .line 215
    :cond_22
    invoke-direct {v1, v2, v5}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 216
    :goto_19
    const/4 v3, 0x1

    return v3

    .line 197
    :pswitch_b
    const/4 v3, 0x1

    invoke-direct/range {p0 .. p0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->closePasv()V

    .line 198
    new-instance v0, Ljava/net/ServerSocket;

    iget-object v4, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    invoke-virtual {v4}, Ljava/net/Socket;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v0, v5, v3, v4}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->pasvSocket:Ljava/net/ServerSocket;

    .line 199
    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0

    .line 200
    iget-object v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object v3

    .line 201
    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    .line 202
    const-string v4, "\\."

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 203
    array-length v4, v3

    const/4 v5, 0x4

    if-eq v4, v5, :cond_23

    const-string v3, "127"

    const-string v4, "1"

    const-string v5, "0"

    filled-new-array {v3, v5, v5, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 204
    :cond_23
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "227 Entering Passive Mode ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x0

    aget-object v5, v3, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v6, v3, v5

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x2

    aget-object v5, v3, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x3

    aget-object v3, v3, v5

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    div-int/lit16 v4, v0, 0x100

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    rem-int/lit16 v0, v0, 0x100

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 205
    const/4 v2, 0x1

    return v2

    .line 186
    :pswitch_c
    iget-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 187
    const-string v0, ".."

    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 190
    :try_start_1e
    iget-object v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->this$0:Ljp/melodyfiles/app/FtpServer;

    invoke-static {v4}, Ljp/melodyfiles/app/FtpServer;->access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-direct {v1, v2, v9}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_1a

    .line 191
    :cond_24
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_25

    iput-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    invoke-direct {v1, v2, v9}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_1a

    .line 192
    :cond_25
    const-string v0, "550 Failed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_1e} :catch_2

    .line 193
    :goto_1a
    goto :goto_1b

    :catch_2
    move-exception v0

    const-string v0, "550 Failed"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 194
    :goto_1b
    const/4 v2, 0x1

    return v2

    .line 180
    :pswitch_d
    invoke-direct {v1, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->resolve(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 181
    if-eqz v0, :cond_26

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_26

    iput-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    invoke-direct {v1, v2, v9}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_1c

    .line 182
    :cond_26
    const-string v0, "550 Failed to change directory"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 183
    :goto_1c
    const/4 v2, 0x1

    return v2

    .line 178
    :pswitch_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    invoke-direct {v1, v3}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->virtualPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v3, 0x1

    return v3

    .line 177
    :pswitch_f
    const-string v0, "221 Goodbye"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 176
    :pswitch_10
    const/4 v3, 0x1

    move-object/from16 v0, v16

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    return v3

    .line 175
    :pswitch_11
    const/4 v3, 0x1

    const-string v4, "A"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    xor-int/2addr v0, v3

    iput-boolean v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->binary:Z

    const-string v0, "200 Type set"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    return v3

    .line 174
    :pswitch_12
    move-object/from16 v0, v16

    const/4 v3, 0x1

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    return v3

    .line 173
    :pswitch_13
    const/4 v3, 0x1

    const-string v0, "211-Features:\r\n UTF8\r\n211 End\r\n"

    invoke-virtual {v0, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual/range {p2 .. p2}, Ljava/io/OutputStream;->flush()V

    return v3

    .line 171
    :pswitch_14
    const/4 v3, 0x1

    const-string v0, "215 UNIX Type: L8"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    return v3

    .line 168
    :pswitch_15
    const/4 v3, 0x1

    iput-boolean v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->loggedIn:Z

    .line 169
    const-string v0, "230 Login successful"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 170
    return v3

    .line 163
    :pswitch_16
    const/4 v3, 0x1

    iput-object v0, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->pendingUser:Ljava/lang/String;

    .line 164
    const-string v4, "anonymous"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    iput-boolean v3, v1, Ljp/melodyfiles/app/FtpServer$ClientHandler;->loggedIn:Z

    const-string v0, "230 Anonymous login ok"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_1d

    .line 165
    :cond_27
    const-string v0, "331 Password required"

    invoke-direct {v1, v2, v0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 166
    :goto_1d
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        0x10650 -> :sswitch_1c
        0x12a66 -> :sswitch_1b
        0x1371d -> :sswitch_1a
        0x13d69 -> :sswitch_19
        0x1f7ebc -> :sswitch_18
        0x1ff5ba -> :sswitch_17
        0x20dd32 -> :sswitch_16
        0x23a89e -> :sswitch_15
        0x240a50 -> :sswitch_14
        0x249c9f -> :sswitch_13
        0x24a762 -> :sswitch_12
        0x252020 -> :sswitch_11
        0x255c11 -> :sswitch_10
        0x255c14 -> :sswitch_f
        0x259081 -> :sswitch_e
        0x261a4f -> :sswitch_d
        0x2653f1 -> :sswitch_c
        0x267408 -> :sswitch_b
        0x2675b7 -> :sswitch_a
        0x26d801 -> :sswitch_9
        0x270004 -> :sswitch_8
        0x271347 -> :sswitch_7
        0x27873a -> :sswitch_6
        0x27e3cb -> :sswitch_5
        0x2906c6 -> :sswitch_4
        0x2906f8 -> :sswitch_3
        0x292b0e -> :sswitch_2
        0x2937c5 -> :sswitch_1
        0x293e11 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_e
        :pswitch_d
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static synthetic lambda$handle$0(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 232
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private openData(Ljava/io/OutputStream;)Ljava/net/Socket;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    iget-object p1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->pasvSocket:Ljava/net/ServerSocket;

    if-eqz p1, :cond_0

    .line 138
    invoke-virtual {p1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object p1

    .line 139
    invoke-direct {p0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->closePasv()V

    .line 140
    return-object p1

    .line 142
    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portHost:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget p1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portPort:I

    if-lez p1, :cond_1

    .line 143
    new-instance p1, Ljava/net/Socket;

    iget-object v1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portHost:Ljava/lang/String;

    iget v2, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portPort:I

    invoke-direct {p1, v1, v2}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V

    .line 144
    iput-object v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portHost:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->portPort:I

    .line 145
    return-object p1

    .line 147
    :cond_1
    return-object v0
.end method

.method private resolve(Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 119
    const/4 v0, 0x0

    if-nez p1, :cond_0

    :try_start_0
    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 120
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    goto :goto_2

    .line 121
    :cond_1
    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 123
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 124
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object p1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->this$0:Ljp/melodyfiles/app/FtpServer;

    invoke-static {p1}, Ljp/melodyfiles/app/FtpServer;->access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->this$0:Ljp/melodyfiles/app/FtpServer;

    invoke-static {v2}, Ljp/melodyfiles/app/FtpServer;->access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p1, v1

    .line 125
    :goto_1
    goto :goto_2

    .line 126
    :cond_3
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->cwd:Ljava/io/File;

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p1, v1

    .line 128
    :goto_2
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 129
    iget-object v1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->this$0:Ljp/melodyfiles/app/FtpServer;

    invoke-static {v1}, Ljp/melodyfiles/app/FtpServer;->access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 130
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 131
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_4

    return-object v0

    .line 132
    :cond_4
    return-object p1

    .line 133
    :catch_0
    move-exception p1

    return-object v0
.end method

.method private send(Ljava/io/OutputStream;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\r\n"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 100
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 101
    return-void
.end method

.method private virtualPath(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 105
    const-string v0, "/"

    :try_start_0
    iget-object v1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->this$0:Ljp/melodyfiles/app/FtpServer;

    invoke-static {v1}, Ljp/melodyfiles/app/FtpServer;->access$000(Ljp/melodyfiles/app/FtpServer;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    .line 106
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    .line 107
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v0

    .line 108
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 109
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    sget-char v1, Ljava/io/File;->separatorChar:C

    const/16 v3, 0x2f

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 111
    :catch_0
    move-exception p1

    :cond_1
    nop

    .line 112
    return-object v0
.end method

.method private writeListLine(Ljava/io/OutputStream;Ljava/io/File;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "drwxr-xr-x"

    goto :goto_0

    :cond_0
    const-string v0, "-rw-r--r--"

    .line 329
    :goto_0
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "MMM dd HH:mm"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 330
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 331
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v4, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v4

    :goto_1
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v3, v4

    new-instance v0, Ljava/util/Date;

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-direct {v0, v4, v5}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v3, v1

    const/4 v0, 0x3

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v3, v0

    .line 330
    const-string p2, "%s 1 owner group %d %s %s\r\n"

    invoke-static {v2, p2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 332
    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V

    .line 333
    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 84
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    iget-object v2, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 85
    iget-object v1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 86
    const-string v2, "220 Melody Files FTP Server ready"

    invoke-direct {p0, v1, v2}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->send(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 88
    :cond_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 89
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v1}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->handle(Ljava/lang/String;Ljava/io/OutputStream;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    .line 93
    :cond_1
    invoke-direct {p0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->closePasv()V

    .line 94
    :try_start_1
    iget-object v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    .line 93
    :catchall_0
    move-exception v0

    invoke-direct {p0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->closePasv()V

    .line 94
    :try_start_2
    iget-object v1, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 95
    :goto_0
    throw v0

    .line 91
    :catch_1
    move-exception v0

    .line 93
    invoke-direct {p0}, Ljp/melodyfiles/app/FtpServer$ClientHandler;->closePasv()V

    .line 94
    :try_start_3
    iget-object v0, p0, Ljp/melodyfiles/app/FtpServer$ClientHandler;->control:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_1

    :catch_2
    move-exception v0

    .line 95
    nop

    .line 96
    :goto_1
    return-void
.end method
