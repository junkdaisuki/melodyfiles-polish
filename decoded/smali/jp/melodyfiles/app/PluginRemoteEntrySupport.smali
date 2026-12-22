.class public final Ljp/melodyfiles/app/PluginRemoteEntrySupport;
.super Ljava/lang/Object;
.source "PluginRemoteEntrySupport.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 37
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->open(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$100(Landroid/view/View;)V
    .locals 0

    .line 37
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlow(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->showKindChooser(Landroid/app/Activity;[Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 37
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-static {p0, p1, p2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->openAdd(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroid/view/View;)V
    .locals 0

    .line 37
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlowTree(Landroid/view/View;)V

    return-void
.end method

.method public static addEntry(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 14

    .line 196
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

    .line 197
    if-nez v11, :cond_0

    return-void

    .line 201
    :cond_0
    :try_start_1
    const-string v2, "ftpsftp_plugin"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "connections"

    .line 202
    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 203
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

    .line 204
    const/4 v13, 0x0

    :goto_1
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v13, v1, :cond_5

    .line 205
    invoke-virtual {v12, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 206
    if-nez v1, :cond_3

    goto :goto_3

    .line 207
    :cond_3
    nop

    .line 208
    const-string v2, "proto"

    const-string v3, "ftp"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 209
    const-string v3, "name"

    invoke-virtual {v1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 210
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    invoke-virtual {v1, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 212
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

    .line 213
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

    .line 204
    :goto_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 221
    :catch_0
    move-exception v0

    :cond_5
    goto :goto_4

    .line 223
    :catchall_0
    move-exception v0

    :goto_4
    nop

    .line 224
    return-void
.end method

.method private static addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 20

    .line 233
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    const-string v4, "darkMode"

    invoke-static {v0, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 234
    instance-of v5, v4, Ljava/lang/Boolean;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v5, :cond_0

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 235
    :goto_0
    if-eqz v4, :cond_1

    const v5, -0xd0d0e

    goto :goto_1

    :cond_1
    const v5, -0xdededf

    .line 236
    :goto_1
    if-eqz v4, :cond_2

    const v8, -0x424243

    goto :goto_2

    :cond_2
    const v8, -0x8a8a8b

    .line 237
    :goto_2
    if-eqz v4, :cond_3

    const v9, -0xb3b3b4

    goto :goto_3

    :cond_3
    const v9, -0x1f1f20

    .line 239
    :goto_3
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 240
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 241
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 242
    const/16 v11, 0xa

    invoke-static {v0, v11}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v12

    const/4 v13, 0x6

    invoke-static {v0, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v11}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-virtual {v10, v12, v14, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 243
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 244
    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v0, v4, v11}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pressedGlow(Landroid/app/Activity;ZF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 245
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 247
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 248
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 249
    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 250
    new-array v12, v7, [Ljava/lang/Class;

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v6

    new-array v13, v7, [Ljava/lang/Object;

    const-string v14, "ic_file_folder"

    aput-object v14, v13, v6

    const-string v14, "remoteDrawable"

    invoke-static {v0, v14, v12, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 252
    instance-of v13, v12, Landroid/graphics/drawable/Drawable;

    if-eqz v13, :cond_4

    check-cast v12, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 253
    :cond_4
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 257
    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 258
    new-array v12, v7, [Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    aput-object v15, v12, v6

    new-array v15, v7, [Ljava/lang/Object;

    const-string v16, "ic_tile_pc"

    aput-object v16, v15, v6

    invoke-static {v0, v14, v12, v15}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 260
    instance-of v14, v12, Landroid/graphics/drawable/Drawable;

    if-eqz v14, :cond_5

    check-cast v12, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 261
    :cond_5
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v14, 0x12

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 262
    const/16 v14, 0x53

    iput v14, v12, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 263
    invoke-virtual {v4, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 264
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 267
    const/16 v14, 0x28

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 268
    const/16 v14, 0x22

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 269
    invoke-virtual {v10, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 272
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 273
    const/16 v11, 0xc

    invoke-static {v0, v11}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-virtual {v4, v11, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 274
    const/high16 v11, 0x41880000    # 17.0f

    move-object/from16 v14, p2

    invoke-static {v0, v14, v11, v5}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 275
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 276
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 277
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 278
    if-eqz v2, :cond_6

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6

    .line 279
    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v0, v2, v5, v8}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 280
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 281
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 282
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 284
    :cond_6
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    invoke-static/range {p0 .. p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v18

    .line 288
    const/4 v2, 0x2

    new-array v15, v2, [F

    .line 289
    new-array v2, v7, [Z

    .line 290
    new-array v4, v7, [Z

    .line 291
    new-instance v5, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;

    move-object v14, v5

    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move-object/from16 v19, p4

    invoke-direct/range {v14 .. v19}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;-><init>([F[Z[ZILjava/lang/Runnable;)V

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 319
    if-eqz v3, :cond_7

    .line 320
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setLongClickable(Z)V

    .line 321
    new-instance v5, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;

    invoke-direct {v5, v2, v4, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;-><init>([Z[ZLjava/lang/Runnable;)V

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 332
    :cond_7
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 334
    invoke-virtual {v2, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 335
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 336
    invoke-static {v0, v7}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-direct {v3, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 335
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 338
    return-void
.end method

.method private static applyCenterAnim(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 3

    .line 496
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "MF_PopupCenterAnim"

    const-string v2, "style"

    .line 497
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 496
    invoke-virtual {v0, v1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 498
    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 499
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setWindowAnimations(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 501
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 502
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

    .line 42
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 43
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 44
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 45
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static clearGlow(Landroid/view/View;)V
    .locals 3

    .line 87
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->cancelPendingInputEvents()V

    .line 88
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setPressed(Z)V

    .line 89
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    new-array v2, v0, [I

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 90
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    new-array v0, v0, [I

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 91
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->jumpDrawablesToCurrentState()V

    .line 92
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 93
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 94
    return-void
.end method

.method private static clearGlowTree(Landroid/view/View;)V
    .locals 2

    .line 96
    if-nez p0, :cond_0

    return-void

    .line 97
    :cond_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlow(Landroid/view/View;)V

    .line 98
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 99
    check-cast p0, Landroid/view/ViewGroup;

    .line 100
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlowTree(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 102
    :cond_1
    return-void
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 4

    .line 55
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

    .line 56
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

    .line 49
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 50
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 51
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 52
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static hookAddRow(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 344
    :try_start_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pluginModule(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object v0

    .line 345
    if-nez v0, :cond_0

    return-void

    .line 346
    :cond_0
    new-instance v1, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;

    invoke-direct {v1, p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;-><init>(Landroid/app/Activity;[Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 349
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 350
    return-void
.end method

.method private static isDark(Landroid/app/Activity;)Z
    .locals 1

    .line 104
    const-string v0, "darkMode"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 105
    instance-of v0, p0, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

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

.method private static label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 6

    .line 59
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

    .line 60
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v5

    .line 59
    const-string v2, "label"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 61
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 62
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 64
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 65
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 66
    return-object v0
.end method

.method private static measureCaption(Landroid/widget/TextView;)I
    .locals 1

    .line 188
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 190
    invoke-virtual {p0, v0, v0}, Landroid/widget/TextView;->measure(II)V

    .line 191
    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result p0

    return p0
.end method

.method private static open(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6

    .line 521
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

    .line 523
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_1

    .line 524
    const/4 v1, 0x0

    if-ltz p3, :cond_0

    .line 525
    check-cast p1, Ljava/lang/Class;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    aput-object v5, v3, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v0

    invoke-virtual {p1, p2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 526
    new-array p2, v2, [Ljava/lang/Object;

    aput-object p0, p2, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p2, v0

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    goto :goto_0

    .line 528
    :cond_0
    check-cast p1, Ljava/lang/Class;

    new-array p3, v0, [Ljava/lang/Class;

    const-class v2, Landroid/app/Activity;

    aput-object v2, p3, v4

    invoke-virtual {p1, p2, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 529
    new-array p2, v0, [Ljava/lang/Object;

    aput-object p0, p2, v4

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 534
    :goto_0
    goto :goto_1

    .line 523
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "load"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 531
    :catchall_0
    move-exception p1

    .line 532
    nop

    .line 533
    const-string p1, "FTP/SFTP\u30d7\u30e9\u30b0\u30a4\u30f3\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u8a2d\u5b9a\u2192\u62e1\u5f35\u6a5f\u80fd\u2192\u300c\u30d5\u30a1\u30a4\u30eb\u304b\u3089\u8ffd\u52a0\u300d\u3067 FtpSftp\u30d7\u30e9\u30b0\u30a4\u30f3\u306ejar\u3092\u8ffd\u52a0\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 535
    :goto_1
    return-void
.end method

.method private static openAdd(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 506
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

    .line 508
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_0

    .line 509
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

    .line 511
    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v4

    aput-object p2, v2, v0

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 516
    goto :goto_0

    .line 508
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "load"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 512
    :catchall_0
    move-exception p1

    .line 513
    const-string p1, "FTP/SFTP\u30d7\u30e9\u30b0\u30a4\u30f3\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u8a2d\u5b9a\u2192\u62e1\u5f35\u6a5f\u80fd\u2192\u300c\u30d5\u30a1\u30a4\u30eb\u304b\u3089\u8ffd\u52a0\u300d\u3067 FtpSftp\u30d7\u30e9\u30b0\u30a4\u30f3\u306ejar\u3092\u8ffd\u52a0\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 515
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 517
    :goto_0
    return-void
.end method

.method private static pluginInstalled(Landroid/app/Activity;)[Ljava/lang/String;
    .locals 5

    .line 116
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "buildExtModules"

    invoke-static {p0, v3, v1, v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 117
    instance-of v1, p0, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 118
    :cond_0
    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 119
    instance-of v3, v1, [Ljava/lang/String;

    if-nez v3, :cond_1

    goto :goto_0

    .line 120
    :cond_1
    check-cast v1, [Ljava/lang/String;

    .line 121
    array-length v3, v1

    const/4 v4, 0x4

    if-lt v3, v4, :cond_2

    aget-object v3, v1, v0

    const-string v4, "ftpsftp"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x3

    aget-object v3, v1, v3

    const-string v4, "plugin"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 122
    return-object v1

    .line 124
    :cond_2
    goto :goto_0

    .line 125
    :cond_3
    return-object v2
.end method

.method private static pluginModule(Landroid/app/Activity;)[Ljava/lang/String;
    .locals 6

    .line 109
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pluginInstalled(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object v0

    .line 110
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 111
    :cond_0
    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, "ftpsftp"

    aput-object v4, v2, v5

    const-string v4, "extOn"

    invoke-static {p0, v4, v3, v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 112
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v2, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method private static pressedGlow(Landroid/app/Activity;ZF)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    .line 72
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 73
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 74
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 75
    if-eqz p1, :cond_0

    const p1, 0x33ffffff

    goto :goto_0

    :cond_0
    const/high16 p1, 0x22000000

    :goto_0
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 76
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p2

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 77
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 78
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 79
    invoke-virtual {p1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 80
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p2, p2, p0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 81
    const/4 p0, 0x1

    new-array p0, p0, [I

    const p2, 0x10100a7

    aput p2, p0, v2

    invoke-virtual {v0, p0, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 82
    new-array p0, v2, [I

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 83
    return-object v0
.end method

.method public static refreshHomeCaption(Landroid/app/Activity;)V
    .locals 8

    .line 141
    const-string v0, "SMB\nFTP / SFTP"

    :try_start_0
    const-string v1, "tileCaptions"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 142
    instance-of v2, v1, Ljava/util/Map;

    if-nez v2, :cond_0

    return-void

    .line 143
    :cond_0
    check-cast v1, Ljava/util/Map;

    const-string v2, "\u30ea\u30e2\u30fc\u30c8"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 144
    instance-of v2, v1, Landroid/widget/TextView;

    if-nez v2, :cond_1

    return-void

    .line 145
    :cond_1
    check-cast v1, Landroid/widget/TextView;

    .line 146
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pluginModule(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    .line 147
    :goto_0
    nop

    .line 148
    const-string v4, "SMB"

    const/high16 v5, 0x41200000    # 10.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    if-eqz p0, :cond_3

    .line 149
    :try_start_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 150
    const p0, 0x3f666666    # 0.9f

    invoke-virtual {v1, v7, p0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 151
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 152
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 153
    invoke-static {v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->measureCaption(Landroid/widget/TextView;)I

    move-result v5

    .line 154
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 155
    invoke-virtual {v1, v7, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 156
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    invoke-static {v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->measureCaption(Landroid/widget/TextView;)I

    move-result v2

    .line 158
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 159
    invoke-virtual {v1, v7, p0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 160
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 161
    sub-int/2addr v5, v2

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 162
    goto :goto_1

    .line 163
    :cond_3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 164
    invoke-virtual {v1, v7, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 165
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 166
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x0

    .line 168
    :goto_1
    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    .line 169
    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 170
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-lez v1, :cond_4

    .line 171
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 172
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_4

    .line 174
    nop

    .line 176
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    .line 177
    iget v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-eq v2, p0, :cond_4

    .line 178
    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 179
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 184
    :catchall_0
    move-exception p0

    :cond_4
    :goto_2
    nop

    .line 185
    return-void
.end method

.method private static showKindChooser(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 27

    .line 354
    move-object/from16 v10, p0

    const-string v11, "materialDialog"

    :try_start_0
    const-string v0, "darkMode"

    invoke-static {v10, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 355
    instance-of v1, v0, Ljava/lang/Boolean;

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v14, 0x1

    goto :goto_0

    :cond_0
    const/4 v14, 0x0

    .line 356
    :goto_0
    const-string v0, "materialMode"

    invoke-static {v10, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 357
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v15, 0x1

    goto :goto_1

    :cond_1
    const/4 v15, 0x0

    .line 358
    :goto_1
    if-eqz v14, :cond_2

    const v1, -0xe0e0e1

    const v9, -0xe0e0e1

    goto :goto_2

    :cond_2
    const/4 v9, -0x1

    .line 359
    :goto_2
    if-eqz v14, :cond_3

    const v1, -0x111112

    const v8, -0x111112

    goto :goto_3

    :cond_3
    const v1, -0xdededf

    const v8, -0xdededf

    .line 360
    :goto_3
    if-eqz v14, :cond_4

    const v1, -0xb2b2b3

    const v7, -0xb2b2b3

    goto :goto_4

    :cond_4
    const v1, -0x1f1f20

    const v7, -0x1f1f20

    .line 361
    :goto_4
    if-eqz v14, :cond_5

    const v1, -0xb24954

    const v6, -0xb24954

    goto :goto_5

    :cond_5
    const v1, -0xff8695

    const v6, -0xff8695

    .line 365
    :goto_5
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 366
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    invoke-virtual {v5, v13, v13, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 368
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v10}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 369
    const-string v2, "\u30ea\u30e2\u30fc\u30c8\u30ed\u30b1\u30fc\u30b7\u30e7\u30f3\u3092\u8ffd\u52a0\u3059\u308b"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 370
    invoke-virtual {v1, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 371
    const-string v2, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 372
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    .line 373
    invoke-static {v10, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->applyCenterAnim(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 374
    const/4 v2, 0x3

    new-array v1, v2, [[Ljava/lang/String;

    const/4 v0, 0x2

    new-array v2, v0, [Ljava/lang/String;

    const-string v17, "SMB"

    aput-object v17, v2, v13

    aput-object v4, v2, v12

    aput-object v2, v1, v13

    new-array v2, v0, [Ljava/lang/String;

    const-string v17, "FTP"

    aput-object v17, v2, v13

    const-string v17, "ftp"

    aput-object v17, v2, v12

    aput-object v2, v1, v12

    new-array v2, v0, [Ljava/lang/String;

    const-string v17, "SFTP"

    aput-object v17, v2, v13

    const-string v17, "sftp"

    aput-object v17, v2, v12

    aput-object v2, v1, v0

    .line 375
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 377
    const/4 v0, 0x0

    :goto_6
    const/4 v12, 0x3

    if-ge v0, v12, :cond_6

    .line 378
    aget-object v16, v1, v0

    .line 379
    aget-object v12, v16, v13

    const/high16 v13, 0x41700000    # 15.0f

    invoke-static {v10, v12, v13, v8}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v12

    .line 380
    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 382
    const/16 v13, 0x10

    invoke-static {v10, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v13, 0xc

    move-object/from16 v22, v1

    invoke-static {v10, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v1

    const/16 v13, 0x10

    invoke-static {v10, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v13

    move-object/from16 v21, v2

    const/16 v2, 0xc

    invoke-static {v10, v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-virtual {v12, v4, v1, v13, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 383
    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 384
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v14, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pressedGlow(Landroid/app/Activity;ZF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 385
    invoke-static/range {p0 .. p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v4

    .line 386
    const/4 v13, 0x2

    new-array v2, v13, [F

    .line 387
    const/4 v1, 0x1

    new-array v13, v1, [Z

    .line 388
    new-instance v1, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

    move-object/from16 v20, v22

    move-object/from16 v22, v1

    const/16 v19, 0x3

    move-object/from16 v23, v3

    move-object v3, v13

    const/4 v13, 0x0

    move-object/from16 v18, v5

    move-object/from16 v5, v16

    move v13, v6

    move-object/from16 v6, v23

    move/from16 v24, v13

    move v13, v7

    move-object/from16 v7, p0

    move/from16 v25, v8

    move-object/from16 v8, p1

    move/from16 v26, v14

    move v14, v9

    move-object/from16 v9, v18

    invoke-direct/range {v1 .. v9}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;-><init>([F[ZI[Ljava/lang/String;Landroid/app/AlertDialog;Landroid/app/Activity;[Ljava/lang/String;Landroid/widget/LinearLayout;)V

    move-object/from16 v1, v22

    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 432
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v18

    invoke-virtual {v2, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    # No divider below the last row: the host materialDialog pass
    # adds the 1dp divider above the cancel button, and stacking
    # this one under it made that line twice as thick as the
    # title and between-row dividers (same 1dp, same colour).
    const/4 v1, 0x2

    if-ge v0, v1, :mf661_no_last_divider

    .line 435
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 436
    invoke-virtual {v1, v13}, Landroid/view/View;->setBackgroundColor(I)V

    .line 437
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 438
    const/4 v4, 0x1

    invoke-static {v10, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/4 v4, -0x1

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 437
    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 439
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :mf661_no_last_divider
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 377
    add-int/lit8 v0, v0, 0x1

    move-object v5, v2

    move v7, v13

    move v9, v14

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    move-object/from16 v3, v23

    move/from16 v6, v24

    move/from16 v8, v25

    move/from16 v14, v26

    const/4 v4, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    goto/16 :goto_6

    .line 444
    :cond_6
    move-object/from16 v21, v2

    move-object/from16 v23, v3

    move-object v2, v5

    move/from16 v24, v6

    move/from16 v25, v8

    move/from16 v26, v14

    move v14, v9

    const/4 v1, 0x0

    :try_start_1
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 445
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 446
    invoke-virtual {v0, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 447
    if-eqz v15, :cond_7

    const/high16 v3, 0x41e00000    # 28.0f

    goto :goto_7

    :cond_7
    const/4 v3, 0x0

    .line 448
    :goto_7
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float v3, v3, v4

    .line 447
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 449
    invoke-virtual/range {v23 .. v23}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 450
    invoke-virtual/range {v23 .. v23}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 451
    invoke-virtual/range {v23 .. v23}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/view/Window;->setGravity(I)V

    .line 452
    invoke-virtual/range {v23 .. v23}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    .line 453
    if-eqz v3, :cond_8

    .line 454
    invoke-virtual {v3, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 455
    if-eqz v15, :cond_8

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/view/View;->setClipToOutline(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_8

    .line 458
    :catchall_0
    move-exception v0

    :cond_8
    :goto_8
    nop

    .line 459
    const/4 v3, 0x1

    :try_start_2
    new-array v0, v3, [Ljava/lang/Class;

    const-class v4, Landroid/app/AlertDialog;

    const/4 v5, 0x0

    aput-object v4, v0, v5

    new-array v4, v3, [Ljava/lang/Object;

    move-object/from16 v3, v23

    aput-object v3, v4, v5

    invoke-static {v10, v11, v0, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    invoke-static {v10, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->applyCenterAnim(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 461
    new-instance v0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$7;

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$7;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {v3, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 464
    invoke-virtual {v3}, Landroid/app/AlertDialog;->show()V

    .line 473
    const/4 v4, 0x1

    new-array v0, v4, [Ljava/lang/Class;

    const-class v5, Landroid/app/AlertDialog;

    const/4 v6, 0x0

    aput-object v5, v0, v6

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v6

    invoke-static {v10, v11, v0, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    invoke-static {v10, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->applyCenterAnim(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 475
    invoke-interface/range {v21 .. v21}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 476
    move/from16 v12, v26

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v10, v12, v5}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pressedGlow(Landroid/app/Activity;ZF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 477
    invoke-static {v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlow(Landroid/view/View;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 478
    move/from16 v26, v12

    goto :goto_9

    .line 480
    :cond_9
    move/from16 v12, v26

    :try_start_3
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v4, "alertTitle"

    const-string v5, "id"

    const-string v6, "android"

    invoke-virtual {v0, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 481
    if-nez v0, :cond_a

    const/4 v4, 0x0

    goto :goto_a

    :cond_a
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 482
    :goto_a
    instance-of v0, v4, Landroid/widget/TextView;

    if-eqz v0, :cond_b

    check-cast v4, Landroid/widget/TextView;

    move/from16 v5, v25

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 483
    :cond_b
    const/4 v4, -0x2

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 484
    if-eqz v0, :cond_d

    .line 485
    move/from16 v3, v24

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 486
    # Single glow layer: host foreground glow only, transparent
    # background (no doubled pressed glow on the button).
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 487
    invoke-static {v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlow(Landroid/view/View;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_b

    .line 489
    :catchall_1
    move-exception v0

    :cond_d
    :goto_b
    nop

    .line 490
    :try_start_4
    invoke-static {v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlowTree(Landroid/view/View;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_c

    .line 491
    :catchall_2
    move-exception v0

    :goto_c
    nop

    .line 492
    return-void
.end method
