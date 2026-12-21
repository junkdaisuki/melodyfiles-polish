.class public final Ljp/melodyfiles/app/PluginRemoteEntrySupport;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->open(Landroid/app/Activity;[Ljava/lang/String;)V

    return-void
.end method

.method public static addEntry(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 11

    .line 44
    :try_start_0
    const-string v0, "buildExtModules"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 45
    instance-of v2, v0, Ljava/util/List;

    if-nez v2, :cond_0

    return-void

    .line 46
    :cond_0
    const/4 v2, 0x0

    .line 47
    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "ftpsftp"

    if-eqz v3, :cond_3

    :try_start_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 48
    instance-of v5, v3, [Ljava/lang/String;

    if-nez v5, :cond_1

    goto :goto_0

    .line 49
    :cond_1
    check-cast v3, [Ljava/lang/String;

    .line 50
    array-length v5, v3

    const/4 v6, 0x4

    if-lt v5, v6, :cond_2

    aget-object v5, v3, v1

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "plugin"

    const/4 v6, 0x3

    aget-object v6, v3, v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 51
    nop

    .line 52
    move-object v5, v3

    goto :goto_1

    .line 54
    :cond_2
    goto :goto_0

    .line 47
    :cond_3
    move-object v5, v2

    .line 55
    :goto_1
    if-nez v5, :cond_4

    return-void

    .line 56
    :cond_4
    const-string v0, "extOn"

    const/4 v6, 0x1

    new-array v2, v6, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v1

    new-array v3, v6, [Ljava/lang/Object;

    aput-object v4, v3, v1

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 57
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    return-void

    .line 58
    :cond_5
    nop

    .line 60
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 62
    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v2

    const/16 v3, 0xa

    invoke-static {p0, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-static {p0, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {v7, v2, v4, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 63
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 64
    const-string v0, "materialRipple"

    const/4 v8, 0x2

    new-array v2, v8, [Ljava/lang/Class;

    const-class v3, Landroid/view/View;

    aput-object v3, v2, v1

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v6

    new-array v3, v8, [Ljava/lang/Object;

    aput-object v7, v3, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v6

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    const-string v0, "darkMode"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 66
    instance-of v2, v0, Ljava/lang/Boolean;

    if-eqz v2, :cond_6

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_6

    move v9, v6

    goto :goto_2

    :cond_6
    move v9, v1

    .line 67
    :goto_2
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    const-string v1, "FTP/SFTP"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    const/high16 v1, 0x41880000    # 17.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    if-eqz v9, :cond_7

    const v1, -0x212121

    goto :goto_3

    :cond_7
    const v1, -0xe0e0e0

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 71
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 72
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 74
    const-string v1, "\u62e1\u5f35\u6a5f\u80fd\u306e\u63a5\u7d9a\u5148\u3092\u958b\u304f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 76
    if-eqz v9, :cond_8

    const v1, -0x4c4c4c

    goto :goto_4

    :cond_8
    const v1, -0x757575

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 77
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 78
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v3

    .line 81
    new-array v1, v8, [F

    .line 82
    new-array v2, v6, [Z

    .line 83
    new-instance v10, Ljp/melodyfiles/app/PluginRemoteEntrySupport$1;

    move-object v0, v10

    move-object v4, p0

    invoke-direct/range {v0 .. v5}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$1;-><init>([F[ZILandroid/app/Activity;[Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 107
    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 109
    if-eqz v9, :cond_9

    const v1, -0xbdbdbd

    goto :goto_5

    :cond_9
    const v1, -0x222223

    :goto_5
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 110
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    .line 111
    invoke-static {p0, v6}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result p0

    div-int/2addr p0, v8

    invoke-static {v6, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 110
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_6

    .line 113
    :catchall_0
    move-exception p0

    :goto_6
    nop

    .line 114
    return-void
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

    .line 25
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 26
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 27
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 28
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 4

    .line 38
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

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 39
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

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 32
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 33
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 34
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 35
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static open(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 5

    .line 118
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "loadPluginClass"

    new-array v2, v0, [Ljava/lang/Class;

    const-class v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v0, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-static {p0, v1, v2, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 120
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_0

    .line 121
    check-cast p1, Ljava/lang/Class;

    const-string v1, "onOpen"

    new-array v2, v0, [Ljava/lang/Class;

    const-class v3, Landroid/app/Activity;

    aput-object v3, v2, v4

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 122
    const/4 v1, 0x0

    new-array v2, v0, [Ljava/lang/Object;

    aput-object p0, v2, v4

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    goto :goto_0

    .line 120
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v1, "load"

    invoke-direct {p1, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    :catchall_0
    move-exception p1

    .line 124
    nop

    .line 125
    const-string v1, "FTP/SFTP\u30d7\u30e9\u30b0\u30a4\u30f3\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u8a2d\u5b9a\u2192\u62e1\u5f35\u6a5f\u80fd\u2192\u300c\u30d5\u30a1\u30a4\u30eb\u304b\u3089\u8ffd\u52a0\u300d\u3067 FtpSftp-plugin jar \u3092\u8ffd\u52a0\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 127
    :goto_0
    return-void
.end method
