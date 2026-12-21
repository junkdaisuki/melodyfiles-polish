.class public final Ljp/melodyfiles/app/PluginRemoteEntrySupport;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 35
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->open(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->showKindChooser(Landroid/app/Activity;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 35
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-static {p0, p1, p2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->openAdd(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static addEntry(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 14

    .line 83
    const-string v7, "share"

    const-string v8, "  "

    const-string v9, "host"

    const-string v1, "[]"

    const-string v10, ""

    :try_start_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pluginModule(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    if-nez v11, :cond_0

    return-void

    .line 88
    :cond_0
    :try_start_1
    const-string v2, "ftpsftp_plugin"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "connections"

    .line 89
    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 90
    new-instance v12, Lorg/json/JSONArray;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v2

    :cond_2
    :goto_0
    invoke-direct {v12, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 91
    move v13, v3

    :goto_1
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v13, v1, :cond_5

    .line 92
    invoke-virtual {v12, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 93
    if-nez v1, :cond_3

    goto :goto_3

    .line 94
    :cond_3
    nop

    .line 95
    const-string v2, "proto"

    const-string v3, "ftp"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 96
    const-string v3, "name"

    invoke-virtual {v1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 97
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    invoke-virtual {v1, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    move-object v1, v10

    :goto_2
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 100
    new-instance v5, Ljp/melodyfiles/app/PluginRemoteEntrySupport$1;

    invoke-direct {v5, p0, v11, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$1;-><init>(Landroid/app/Activity;[Ljava/lang/String;I)V

    new-instance v6, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;

    invoke-direct {v6, p0, v11, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$2;-><init>(Landroid/app/Activity;[Ljava/lang/String;I)V

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    :goto_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 108
    :catch_0
    move-exception v0

    :cond_5
    goto :goto_4

    .line 110
    :catchall_0
    move-exception v0

    :goto_4
    nop

    .line 111
    return-void
.end method

.method private static addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 23

    .line 120
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    const-string v4, "darkMode"

    invoke-static {v0, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 121
    instance-of v5, v4, Ljava/lang/Boolean;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_0

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v7

    goto :goto_0

    :cond_0
    move v4, v6

    .line 122
    :goto_0
    if-eqz v4, :cond_1

    const v5, -0xd0d0e

    goto :goto_1

    :cond_1
    const v5, -0xdededf

    .line 123
    :goto_1
    if-eqz v4, :cond_2

    const v8, -0x424243

    goto :goto_2

    :cond_2
    const v8, -0x8a8a8b

    .line 124
    :goto_2
    if-eqz v4, :cond_3

    const v4, -0xb3b3b4

    goto :goto_3

    :cond_3
    const v4, -0x1f1f20

    .line 126
    :goto_3
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 129
    const/16 v10, 0xa

    invoke-static {v0, v10}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v11

    const/4 v12, 0x6

    invoke-static {v0, v12}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-static {v0, v10}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v0, v12}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v9, v11, v13, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 130
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 131
    const/4 v10, 0x2

    new-array v11, v10, [Ljava/lang/Class;

    const-class v12, Landroid/view/View;

    aput-object v12, v11, v6

    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v12, v11, v7

    new-array v12, v10, [Ljava/lang/Object;

    aput-object v9, v12, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v12, v7

    const-string v13, "materialRipple"

    invoke-static {v0, v13, v11, v12}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 134
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 135
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 136
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 137
    new-array v13, v7, [Ljava/lang/Class;

    const-class v14, Ljava/lang/String;

    aput-object v14, v13, v6

    new-array v14, v7, [Ljava/lang/Object;

    const-string v15, "ic_file_folder"

    aput-object v15, v14, v6

    const-string v15, "remoteDrawable"

    invoke-static {v0, v15, v13, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 139
    instance-of v14, v13, Landroid/graphics/drawable/Drawable;

    if-eqz v14, :cond_4

    check-cast v13, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 140
    :cond_4
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v13, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 144
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 145
    new-array v13, v7, [Ljava/lang/Class;

    const-class v16, Ljava/lang/String;

    aput-object v16, v13, v6

    new-array v14, v7, [Ljava/lang/Object;

    const-string v17, "ic_tile_pc"

    aput-object v17, v14, v6

    invoke-static {v0, v15, v13, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    .line 147
    instance-of v14, v13, Landroid/graphics/drawable/Drawable;

    if-eqz v14, :cond_5

    check-cast v13, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 148
    :cond_5
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v14, 0x12

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 149
    const/16 v14, 0x53

    iput v14, v13, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 150
    invoke-virtual {v11, v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v12, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 154
    const/16 v14, 0x28

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 155
    const/16 v14, 0x22

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 156
    invoke-virtual {v9, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 160
    const/16 v12, 0xc

    invoke-static {v0, v12}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v11, v12, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 161
    const/high16 v12, 0x41880000    # 17.0f

    move-object/from16 v14, p2

    invoke-static {v0, v14, v12, v5}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 162
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 163
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 164
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    if-eqz v2, :cond_6

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6

    .line 166
    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v0, v2, v5, v8}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 167
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 168
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 169
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    :cond_6
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    invoke-static/range {p0 .. p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v21

    .line 175
    new-array v2, v10, [F

    .line 176
    new-array v5, v7, [Z

    .line 177
    new-array v6, v7, [Z

    .line 178
    new-instance v8, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;

    move-object/from16 v17, v8

    move-object/from16 v18, v2

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v22, p4

    invoke-direct/range {v17 .. v22}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;-><init>([F[Z[ZILjava/lang/Runnable;)V

    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 203
    if-eqz v3, :cond_7

    .line 204
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setLongClickable(Z)V

    .line 205
    new-instance v2, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;

    invoke-direct {v2, v5, v6, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;-><init>([Z[ZLjava/lang/Runnable;)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 214
    :cond_7
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 216
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 217
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 218
    invoke-static {v0, v7}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/4 v4, -0x1

    invoke-direct {v3, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 217
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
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

    .line 40
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 41
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 42
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 43
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 4

    .line 53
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

    .line 54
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

    .line 47
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 48
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 49
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 50
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static hookAddRow(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 226
    :try_start_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pluginModule(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object v0

    .line 227
    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    new-instance v1, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;

    invoke-direct {v1, p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;-><init>(Landroid/app/Activity;[Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 231
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 232
    return-void
.end method

.method private static label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 6

    .line 57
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

    aput-object p1, v0, v3

    .line 58
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v5

    .line 57
    const-string v2, "label"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 59
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 60
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 63
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 64
    return-object v0
.end method

.method private static open(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6

    .line 346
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

    .line 348
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_1

    .line 349
    const/4 v1, 0x0

    if-ltz p3, :cond_0

    .line 350
    check-cast p1, Ljava/lang/Class;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    aput-object v5, v3, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v0

    invoke-virtual {p1, p2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 351
    new-array p2, v2, [Ljava/lang/Object;

    aput-object p0, p2, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p2, v0

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    goto :goto_0

    .line 353
    :cond_0
    check-cast p1, Ljava/lang/Class;

    new-array p3, v0, [Ljava/lang/Class;

    const-class v2, Landroid/app/Activity;

    aput-object v2, p3, v4

    invoke-virtual {p1, p2, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 354
    new-array p2, v0, [Ljava/lang/Object;

    aput-object p0, p2, v4

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 359
    :goto_0
    goto :goto_1

    .line 348
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "load"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 356
    :catchall_0
    move-exception p1

    .line 357
    nop

    .line 358
    const-string p1, "FTP/SFTP\u30d7\u30e9\u30b0\u30a4\u30f3\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u8a2d\u5b9a\u2192\u62e1\u5f35\u6a5f\u80fd\u2192\u300c\u30d5\u30a1\u30a4\u30eb\u304b\u3089\u8ffd\u52a0\u300d\u3067 FtpSftp\u30d7\u30e9\u30b0\u30a4\u30f3\u306ejar\u3092\u8ffd\u52a0\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 360
    :goto_1
    return-void
.end method

.method private static openAdd(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 331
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

    .line 333
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_0

    .line 334
    check-cast p1, Ljava/lang/Class;

    const-string v1, "onAddConnection"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    aput-object v5, v3, v4

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v0

    invoke-virtual {p1, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 336
    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v4

    aput-object p2, v2, v0

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 341
    goto :goto_0

    .line 333
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "load"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    :catchall_0
    move-exception p1

    .line 338
    const-string p1, "FTP/SFTP\u30d7\u30e9\u30b0\u30a4\u30f3\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u8a2d\u5b9a\u2192\u62e1\u5f35\u6a5f\u80fd\u2192\u300c\u30d5\u30a1\u30a4\u30eb\u304b\u3089\u8ffd\u52a0\u300d\u3067 FtpSftp\u30d7\u30e9\u30b0\u30a4\u30f3\u306ejar\u3092\u8ffd\u52a0\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 340
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 342
    :goto_0
    return-void
.end method

.method private static pluginModule(Landroid/app/Activity;)[Ljava/lang/String;
    .locals 7

    .line 68
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "buildExtModules"

    invoke-static {p0, v3, v1, v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 69
    instance-of v2, v1, Ljava/util/List;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 70
    :cond_0
    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 71
    instance-of v4, v2, [Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    .line 72
    :cond_1
    check-cast v2, [Ljava/lang/String;

    .line 73
    array-length v4, v2

    const/4 v5, 0x4

    if-lt v4, v5, :cond_3

    aget-object v4, v2, v0

    const-string v5, "ftpsftp"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x3

    aget-object v4, v2, v4

    const-string v6, "plugin"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 74
    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v4, v0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v5, v1, v0

    const-string v0, "extOn"

    invoke-static {p0, v0, v4, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 75
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    move-object v3, v2

    :cond_2
    return-object v3

    .line 77
    :cond_3
    goto :goto_0

    .line 78
    :cond_4
    return-object v3
.end method

.method private static showKindChooser(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 21

    move-object/from16 v9, p0

    .line 236
    :try_start_0
    const-string v0, "darkMode"

    invoke-static {v9, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 237
    instance-of v1, v0, Ljava/lang/Boolean;

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v11

    goto :goto_0

    :cond_0
    move v0, v10

    .line 238
    :goto_0
    const-string v1, "materialMode"

    invoke-static {v9, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 239
    instance-of v2, v1, Ljava/lang/Boolean;

    if-eqz v2, :cond_1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    move v12, v11

    goto :goto_1

    :cond_1
    move v12, v10

    .line 240
    :goto_1
    if-eqz v0, :cond_2

    const v1, -0xe0e0e1

    goto :goto_2

    :cond_2
    const/4 v1, -0x1

    :goto_2
    move v13, v1

    .line 241
    if-eqz v0, :cond_3

    const v1, -0x111112

    goto :goto_3

    :cond_3
    const v1, -0xdededf

    :goto_3
    move v14, v1

    .line 242
    if-eqz v0, :cond_4

    const v0, -0xb24954

    goto :goto_4

    :cond_4
    const v0, -0xff8695

    :goto_4
    move v15, v0

    .line 243
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 244
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 245
    const/16 v0, 0x8

    invoke-static {v9, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {v9, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v9, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {v9, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-virtual {v8, v1, v2, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 246
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, v9}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 247
    const-string v1, "\u30ea\u30e2\u30fc\u30c8\u30ed\u30b1\u30fc\u30b7\u30e7\u30f3\u3092\u8ffd\u52a0\u3059\u308b"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 248
    invoke-virtual {v0, v8}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 249
    const-string v1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v7, 0x0

    invoke-virtual {v0, v1, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 250
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 252
    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "MF_PopupCenterAnim"

    const-string v2, "style"

    .line 253
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 252
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 254
    if-eqz v0, :cond_5

    invoke-virtual {v6}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 255
    invoke-virtual {v6}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setWindowAnimations(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    .line 257
    :catchall_0
    move-exception v0

    :cond_5
    :goto_5
    nop

    .line 258
    const/4 v0, 0x3

    :try_start_2
    new-array v5, v0, [[Ljava/lang/String;

    const-string v1, "SMB"

    filled-new-array {v1, v7}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v10

    const-string v1, "FTP"

    const-string v2, "ftp"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v11

    const-string v1, "SFTP"

    const-string v2, "sftp"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v5, v4

    .line 259
    move v3, v10

    :goto_6
    if-ge v3, v0, :cond_6

    aget-object v16, v5, v3

    .line 260
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 261
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 262
    const/16 v1, 0x10

    invoke-static {v9, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/16 v7, 0xc

    invoke-static {v9, v7}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {v9, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v1

    invoke-static {v9, v7}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v7

    invoke-virtual {v2, v0, v10, v1, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 263
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 264
    const-string v0, "materialRipple"

    new-array v1, v4, [Ljava/lang/Class;

    const-class v7, Landroid/view/View;

    const/4 v10, 0x0

    aput-object v7, v1, v10

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v1, v11

    new-array v7, v4, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v2, v7, v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    aput-object v18, v7, v11

    invoke-static {v9, v0, v1, v7}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    aget-object v0, v16, v10

    const/high16 v1, 0x41880000    # 17.0f

    invoke-static {v9, v0, v1, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 266
    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 267
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 268
    invoke-static/range {p0 .. p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    .line 269
    new-array v7, v4, [F

    .line 270
    new-array v10, v11, [Z

    .line 271
    new-instance v1, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

    move-object/from16 v19, v1

    move-object v11, v2

    move-object v2, v7

    move/from16 v20, v3

    move-object v3, v10

    move v10, v4

    move v4, v0

    move-object v0, v5

    move-object v5, v6

    move-object v7, v6

    move-object/from16 v6, v16

    move-object/from16 v17, v7

    const/16 v16, 0x0

    move-object/from16 v7, p0

    move-object v10, v8

    move-object/from16 v8, p1

    invoke-direct/range {v1 .. v8}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;-><init>([F[ZILandroid/app/AlertDialog;[Ljava/lang/String;Landroid/app/Activity;[Ljava/lang/String;)V

    move-object/from16 v1, v19

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 303
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 259
    add-int/lit8 v3, v20, 0x1

    move-object v5, v0

    move-object v8, v10

    move-object/from16 v7, v16

    move-object/from16 v6, v17

    const/4 v0, 0x3

    const/4 v4, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto/16 :goto_6

    .line 305
    :cond_6
    move-object/from16 v17, v6

    move-object/from16 v16, v7

    invoke-virtual/range {v17 .. v17}, Landroid/app/AlertDialog;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 307
    :try_start_3
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 308
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 309
    invoke-virtual {v0, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 310
    if-eqz v12, :cond_7

    const/high16 v1, 0x41e00000    # 28.0f

    goto :goto_7

    :cond_7
    const/4 v1, 0x0

    .line 311
    :goto_7
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    .line 310
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 312
    invoke-virtual/range {v17 .. v17}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 313
    invoke-virtual/range {v17 .. v17}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 314
    invoke-virtual/range {v17 .. v17}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 315
    if-eqz v1, :cond_8

    .line 316
    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 317
    if-eqz v12, :cond_8

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setClipToOutline(Z)V

    .line 320
    :cond_8
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "alertTitle"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 321
    if-nez v0, :cond_9

    move-object/from16 v7, v16

    move-object/from16 v1, v17

    goto :goto_8

    :cond_9
    move-object/from16 v1, v17

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 322
    :goto_8
    instance-of v0, v7, Landroid/widget/TextView;

    if-eqz v0, :cond_a

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 323
    :cond_a
    const/4 v0, -0x2

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 324
    if-eqz v0, :cond_b

    invoke-virtual {v0, v15}, Landroid/widget/Button;->setTextColor(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_9

    .line 325
    :catchall_1
    move-exception v0

    :cond_b
    :goto_9
    goto :goto_a

    .line 326
    :catchall_2
    move-exception v0

    :goto_a
    nop

    .line 327
    return-void
.end method
