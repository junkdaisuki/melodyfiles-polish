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

    .line 156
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

    .line 157
    if-nez v11, :cond_0

    return-void

    .line 161
    :cond_0
    :try_start_1
    const-string v2, "ftpsftp_plugin"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v4, "connections"

    .line 162
    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 163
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

    .line 164
    move v13, v3

    :goto_1
    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v13, v1, :cond_5

    .line 165
    invoke-virtual {v12, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 166
    if-nez v1, :cond_3

    goto :goto_3

    .line 167
    :cond_3
    nop

    .line 168
    const-string v2, "proto"

    const-string v3, "ftp"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 169
    const-string v3, "name"

    invoke-virtual {v1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 170
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    invoke-virtual {v1, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    .line 172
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

    .line 173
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

    .line 164
    :goto_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    .line 181
    :catch_0
    move-exception v0

    :cond_5
    goto :goto_4

    .line 183
    :catchall_0
    move-exception v0

    :goto_4
    nop

    .line 184
    return-void
.end method

.method private static addRow(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 20

    .line 193
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-object/from16 v3, p5

    const-string v4, "darkMode"

    invoke-static {v0, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 194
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

    .line 195
    :goto_0
    if-eqz v4, :cond_1

    const v5, -0xd0d0e

    goto :goto_1

    :cond_1
    const v5, -0xdededf

    .line 196
    :goto_1
    if-eqz v4, :cond_2

    const v8, -0x424243

    goto :goto_2

    :cond_2
    const v8, -0x8a8a8b

    .line 197
    :goto_2
    if-eqz v4, :cond_3

    const v9, -0xb3b3b4

    goto :goto_3

    :cond_3
    const v9, -0x1f1f20

    .line 199
    :goto_3
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 200
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 201
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 202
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

    .line 203
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 204
    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v0, v4, v11}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pressedGlow(Landroid/app/Activity;ZF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 205
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 207
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 208
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 209
    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 210
    new-array v12, v7, [Ljava/lang/Class;

    const-class v13, Ljava/lang/String;

    aput-object v13, v12, v6

    new-array v13, v7, [Ljava/lang/Object;

    const-string v14, "ic_file_folder"

    aput-object v14, v13, v6

    const-string v14, "remoteDrawable"

    invoke-static {v0, v14, v12, v13}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 212
    instance-of v13, v12, Landroid/graphics/drawable/Drawable;

    if-eqz v13, :cond_4

    check-cast v12, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 213
    :cond_4
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 217
    sget-object v12, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 218
    new-array v12, v7, [Ljava/lang/Class;

    const-class v15, Ljava/lang/String;

    aput-object v15, v12, v6

    new-array v15, v7, [Ljava/lang/Object;

    const-string v16, "ic_tile_pc"

    aput-object v16, v15, v6

    invoke-static {v0, v14, v12, v15}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    .line 220
    instance-of v14, v12, Landroid/graphics/drawable/Drawable;

    if-eqz v14, :cond_5

    check-cast v12, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 221
    :cond_5
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v14, 0x12

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 222
    const/16 v14, 0x53

    iput v14, v12, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 223
    invoke-virtual {v4, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 227
    const/16 v14, 0x28

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 228
    const/16 v14, 0x22

    invoke-static {v0, v14}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->height:I

    .line 229
    invoke-virtual {v10, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 232
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 233
    const/16 v11, 0xc

    invoke-static {v0, v11}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-virtual {v4, v11, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 234
    const/high16 v11, 0x41880000    # 17.0f

    move-object/from16 v14, p2

    invoke-static {v0, v14, v11, v5}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 235
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 236
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 237
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    if-eqz v2, :cond_6

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_6

    .line 239
    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v0, v2, v5, v8}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 240
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 241
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 242
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    :cond_6
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    invoke-static/range {p0 .. p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v18

    .line 248
    const/4 v2, 0x2

    new-array v15, v2, [F

    .line 249
    new-array v2, v7, [Z

    .line 250
    new-array v4, v7, [Z

    .line 251
    new-instance v5, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;

    move-object v14, v5

    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move-object/from16 v19, p4

    invoke-direct/range {v14 .. v19}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$3;-><init>([F[Z[ZILjava/lang/Runnable;)V

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 279
    if-eqz v3, :cond_7

    .line 280
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setLongClickable(Z)V

    .line 281
    new-instance v5, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;

    invoke-direct {v5, v2, v4, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$4;-><init>([Z[ZLjava/lang/Runnable;)V

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 292
    :cond_7
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 293
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 294
    invoke-virtual {v2, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 295
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 296
    invoke-static {v0, v7}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-direct {v3, v13, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 295
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 298
    return-void
.end method

.method private static applyCenterAnim(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 3

    .line 439
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "MF_PopupCenterAnim"

    const-string v2, "style"

    .line 440
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 439
    invoke-virtual {v0, v1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 441
    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 442
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setWindowAnimations(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 444
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 445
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

    .line 304
    :try_start_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pluginModule(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object v0

    .line 305
    if-nez v0, :cond_0

    return-void

    .line 306
    :cond_0
    new-instance v1, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;

    invoke-direct {v1, p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$5;-><init>(Landroid/app/Activity;[Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 309
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 310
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

.method private static open(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6

    .line 464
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

    .line 466
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_1

    .line 467
    const/4 v1, 0x0

    if-ltz p3, :cond_0

    .line 468
    check-cast p1, Ljava/lang/Class;

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v5, Landroid/app/Activity;

    aput-object v5, v3, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v0

    invoke-virtual {p1, p2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 469
    new-array p2, v2, [Ljava/lang/Object;

    aput-object p0, p2, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    aput-object p3, p2, v0

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 470
    goto :goto_0

    .line 471
    :cond_0
    check-cast p1, Ljava/lang/Class;

    new-array p3, v0, [Ljava/lang/Class;

    const-class v2, Landroid/app/Activity;

    aput-object v2, p3, v4

    invoke-virtual {p1, p2, p3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 472
    new-array p2, v0, [Ljava/lang/Object;

    aput-object p0, p2, v4

    invoke-virtual {p1, v1, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 477
    :goto_0
    goto :goto_1

    .line 466
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "load"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 474
    :catchall_0
    move-exception p1

    .line 475
    nop

    .line 476
    const-string p1, "FTP/SFTP\u30d7\u30e9\u30b0\u30a4\u30f3\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u8a2d\u5b9a\u2192\u62e1\u5f35\u6a5f\u80fd\u2192\u300c\u30d5\u30a1\u30a4\u30eb\u304b\u3089\u8ffd\u52a0\u300d\u3067 FtpSftp\u30d7\u30e9\u30b0\u30a4\u30f3\u306ejar\u3092\u8ffd\u52a0\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 478
    :goto_1
    return-void
.end method

.method private static openAdd(Landroid/app/Activity;[Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 449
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

    .line 451
    instance-of v1, p1, Ljava/lang/Class;

    if-eqz v1, :cond_0

    .line 452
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

    .line 454
    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v4

    aput-object p2, v2, v0

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    goto :goto_0

    .line 451
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "load"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 455
    :catchall_0
    move-exception p1

    .line 456
    const-string p1, "FTP/SFTP\u30d7\u30e9\u30b0\u30a4\u30f3\u3092\u958b\u3051\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u8a2d\u5b9a\u2192\u62e1\u5f35\u6a5f\u80fd\u2192\u300c\u30d5\u30a1\u30a4\u30eb\u304b\u3089\u8ffd\u52a0\u300d\u3067 FtpSftp\u30d7\u30e9\u30b0\u30a4\u30f3\u306ejar\u3092\u8ffd\u52a0\u3057\u76f4\u3057\u3066\u304f\u3060\u3055\u3044"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 458
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 460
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

    mul-float/2addr p1, p2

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

    mul-float/2addr p2, p0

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
    .locals 3

    .line 135
    :try_start_0
    const-string v0, "tileCaptions"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 136
    instance-of v1, v0, Ljava/util/Map;

    if-nez v1, :cond_0

    return-void

    .line 137
    :cond_0
    check-cast v0, Ljava/util/Map;

    const-string v1, "\u30ea\u30e2\u30fc\u30c8"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 138
    instance-of v1, v0, Landroid/widget/TextView;

    if-nez v1, :cond_1

    return-void

    .line 139
    :cond_1
    check-cast v0, Landroid/widget/TextView;

    .line 140
    invoke-static {p0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pluginModule(Landroid/app/Activity;)[Ljava/lang/String;

    move-result-object p0

    const/high16 v1, 0x41200000    # 10.0f

    const/4 v2, 0x0

    if-eqz p0, :cond_2

    .line 141
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 142
    const p0, 0x3f666666    # 0.9f

    invoke-virtual {v0, v2, p0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 143
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 144
    const-string p0, "SMB\nFTP / SFTP"

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 146
    :cond_2
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 147
    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2, p0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 148
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 149
    const-string p0, "SMB"

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 151
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 152
    return-void
.end method

.method private static showKindChooser(Landroid/app/Activity;[Ljava/lang/String;)V
    .locals 26

    move-object/from16 v10, p0

    .line 314
    :try_start_0
    const-string v0, "darkMode"

    invoke-static {v10, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 315
    instance-of v1, v0, Ljava/lang/Boolean;

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    move v13, v11

    goto :goto_0

    :cond_0
    move v13, v12

    .line 316
    :goto_0
    const-string v0, "materialMode"

    invoke-static {v10, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 317
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    move v14, v11

    goto :goto_1

    :cond_1
    move v14, v12

    .line 318
    :goto_1
    if-eqz v13, :cond_2

    const v1, -0xe0e0e1

    move v15, v1

    goto :goto_2

    :cond_2
    const/4 v15, -0x1

    .line 319
    :goto_2
    if-eqz v13, :cond_3

    const v1, -0x111112

    goto :goto_3

    :cond_3
    const v1, -0xdededf

    :goto_3
    move v9, v1

    .line 320
    if-eqz v13, :cond_4

    const v1, -0xb2b2b3

    goto :goto_4

    :cond_4
    const v1, -0x1f1f20

    :goto_4
    move v8, v1

    .line 321
    if-eqz v13, :cond_5

    const v1, -0xb24954

    goto :goto_5

    :cond_5
    const v1, -0xff8695

    :goto_5
    move v7, v1

    .line 325
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 326
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 327
    invoke-virtual {v6, v12, v12, v12, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 328
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v10}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 329
    const-string v2, "\u30ea\u30e2\u30fc\u30c8\u30ed\u30b1\u30fc\u30b7\u30e7\u30f3\u3092\u8ffd\u52a0\u3059\u308b"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 330
    invoke-virtual {v1, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 331
    const-string v2, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 332
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 333
    invoke-static {v10, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->applyCenterAnim(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 334
    const/4 v3, 0x3

    new-array v2, v3, [[Ljava/lang/String;

    const-string v1, "SMB"

    filled-new-array {v1, v5}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v12

    const-string v1, "FTP"

    const-string v5, "ftp"

    filled-new-array {v1, v5}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v11

    const-string v1, "SFTP"

    const-string v5, "sftp"

    filled-new-array {v1, v5}, [Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x2

    aput-object v1, v2, v5

    .line 335
    move v1, v12

    :goto_6
    if-ge v1, v3, :cond_6

    .line 336
    aget-object v18, v2, v1

    .line 337
    aget-object v3, v18, v12

    const/high16 v5, 0x41700000    # 15.0f

    invoke-static {v10, v3, v5, v9}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    .line 338
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 339
    const/16 v3, 0x10

    invoke-static {v10, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v12

    const/16 v0, 0xc

    invoke-static {v10, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v10, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-static {v10, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v0

    invoke-virtual {v5, v12, v11, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 340
    const/4 v3, 0x1

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 341
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v10, v13, v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pressedGlow(Landroid/app/Activity;ZF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 342
    invoke-static/range {p0 .. p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    .line 343
    const/4 v11, 0x2

    new-array v3, v11, [F

    .line 344
    const/4 v12, 0x1

    new-array v11, v12, [Z

    .line 345
    new-instance v12, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;

    move/from16 v21, v1

    move-object v1, v12

    move-object/from16 v22, v2

    move-object v2, v3

    const/16 v19, 0x3

    move-object v3, v11

    move-object v11, v4

    move v4, v0

    move-object v0, v5

    move/from16 v17, v13

    const/4 v13, -0x2

    const/16 v16, 0x0

    const/16 v20, 0x2

    move-object/from16 v5, v18

    move-object/from16 v18, v6

    move-object v6, v11

    move/from16 v23, v7

    move-object/from16 v7, p0

    move/from16 v24, v8

    move-object/from16 v8, p1

    move/from16 v25, v9

    move-object/from16 v9, v18

    invoke-direct/range {v1 .. v9}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$6;-><init>([F[ZI[Ljava/lang/String;Landroid/app/AlertDialog;Landroid/app/Activity;[Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 389
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v2, v18

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 393
    move/from16 v1, v24

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 394
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 395
    const/4 v4, 0x1

    invoke-static {v10, v4}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->dp(Landroid/app/Activity;I)I

    move-result v5

    const/4 v4, -0x1

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 394
    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 396
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 335
    add-int/lit8 v0, v21, 0x1

    move v8, v1

    move-object v6, v2

    move-object v4, v11

    move/from16 v13, v17

    move/from16 v3, v19

    move/from16 v5, v20

    move-object/from16 v2, v22

    move/from16 v7, v23

    move/from16 v9, v25

    const/4 v11, 0x1

    const/4 v12, 0x0

    move v1, v0

    goto/16 :goto_6

    .line 401
    :cond_6
    move-object v11, v4

    move-object v2, v6

    move/from16 v23, v7

    move/from16 v25, v9

    move/from16 v17, v13

    const/4 v13, -0x2

    const/16 v16, 0x0

    const/4 v1, 0x0

    :try_start_1
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 402
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 403
    invoke-virtual {v0, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 404
    if-eqz v14, :cond_7

    const/high16 v3, 0x41e00000    # 28.0f

    goto :goto_7

    :cond_7
    move v3, v1

    .line 405
    :goto_7
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v3, v4

    .line 404
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 406
    invoke-virtual {v11}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 407
    invoke-virtual {v11}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 408
    invoke-virtual {v11}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/view/Window;->setGravity(I)V

    .line 409
    invoke-virtual {v11}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    .line 410
    if-eqz v3, :cond_8

    .line 411
    invoke-virtual {v3, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 412
    if-eqz v14, :cond_8

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/view/View;->setClipToOutline(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_8

    .line 415
    :catchall_0
    move-exception v0

    :cond_8
    :goto_8
    nop

    .line 416
    :try_start_2
    const-string v0, "materialDialog"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    const-class v5, Landroid/app/AlertDialog;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v11, v3, v6

    invoke-static {v10, v0, v4, v3}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    invoke-static {v10, v11}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->applyCenterAnim(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 418
    new-instance v0, Ljp/melodyfiles/app/PluginRemoteEntrySupport$7;

    invoke-direct {v0, v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport$7;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {v11, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 421
    invoke-virtual {v11}, Landroid/app/AlertDialog;->show()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 423
    :try_start_3
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v3, "alertTitle"

    const-string v4, "id"

    const-string v5, "android"

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 424
    if-nez v0, :cond_9

    move-object/from16 v5, v16

    goto :goto_9

    :cond_9
    invoke-virtual {v11, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 425
    :goto_9
    instance-of v0, v5, Landroid/widget/TextView;

    if-eqz v0, :cond_a

    check-cast v5, Landroid/widget/TextView;

    move/from16 v3, v25

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 426
    :cond_a
    invoke-virtual {v11, v13}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 427
    if-eqz v0, :cond_c

    .line 428
    move/from16 v3, v23

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 429
    if-eqz v14, :cond_b

    const/high16 v1, 0x41a00000    # 20.0f

    :cond_b
    move/from16 v11, v17

    invoke-static {v10, v11, v1}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->pressedGlow(Landroid/app/Activity;ZF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 430
    invoke-static {v0}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlow(Landroid/view/View;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_a

    .line 432
    :catchall_1
    move-exception v0

    :cond_c
    :goto_a
    nop

    .line 433
    :try_start_4
    invoke-static {v2}, Ljp/melodyfiles/app/PluginRemoteEntrySupport;->clearGlowTree(Landroid/view/View;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_b

    .line 434
    :catchall_2
    move-exception v0

    :goto_b
    nop

    .line 435
    return-void
.end method
