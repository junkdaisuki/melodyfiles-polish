.class public final Ljp/melodyfiles/app/PluginTrashSupport;
.super Ljava/lang/Object;
.source "PluginTrashSupport.java"


# static fields
.field public static final CHROME_BUTTON_SP_CURRENT:F = 14.0f

.field public static final CHROME_BUTTON_SP_MATERIAL:F = 16.0f

.field public static final CHROME_DIVIDER_DP:F = 1.0f

.field public static final CHROME_ROW_DP:F = 44.0f

.field public static final CHROME_SIDE_DP:F = 16.0f

.field public static final CHROME_TITLE_SP_CURRENT:F = 20.0f

.field public static final CHROME_TITLE_SP_MATERIAL:F = 18.0f

.field private static navBackdropGen:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 46
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 46
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 46
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic access$300()I
    .locals 1

    .line 46
    sget v0, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    return v0
.end method

.method static synthetic access$400(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 46
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static alignDialogChrome(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 4

    .line 724
    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 725
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 726
    if-nez v0, :cond_1

    return-void

    .line 727
    :cond_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v2, 0x6d663634

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 728
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 729
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$4;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$4;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 735
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$5;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$5;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 739
    :cond_2
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 741
    goto :goto_0

    .line 740
    :catchall_0
    move-exception p0

    .line 742
    :goto_0
    return-void

    .line 724
    :cond_3
    :goto_1
    return-void
.end method

.method private static alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 19

    .line 1138
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "alertTitle"

    const-string v3, "buttonPanel"

    const-string v4, "topPanel"

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    if-nez v5, :cond_0

    return-void

    .line 1139
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    .line 1140
    if-nez v5, :cond_1

    return-void

    .line 1143
    :cond_1
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->pinButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1144
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "darkMode"

    invoke-static {v0, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 1150
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v8, "materialMode"

    .line 1151
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 1150
    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 1152
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    .line 1153
    const/high16 v9, 0x42300000    # 44.0f

    mul-float v10, v8, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 1154
    const/high16 v11, 0x41800000    # 16.0f

    mul-float v12, v8, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 1155
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result v13

    .line 1156
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result v14

    .line 1157
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v15

    .line 1158
    instance-of v9, v15, Landroid/widget/TextView;

    const/16 v16, 0x0

    if-eqz v9, :cond_a

    .line 1159
    check-cast v15, Landroid/widget/TextView;

    .line 1160
    invoke-static {v15, v7, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogTitle(Landroid/widget/TextView;ZZ)V

    .line 1161
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_2

    .line 1162
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object/from16 v9, v16

    .line 1163
    :goto_0
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v17

    if-eqz v17, :cond_6

    .line 1164
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v10, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1165
    instance-of v11, v9, Landroid/widget/LinearLayout;

    if-eqz v11, :cond_5

    move-object v11, v9

    check-cast v11, Landroid/widget/LinearLayout;

    .line 1167
    invoke-virtual {v11}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v11

    if-nez v11, :cond_4

    .line 1169
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v11, :cond_3

    .line 1177
    nop

    .line 1179
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout$LayoutParams;

    .line 1180
    move/from16 v18, v6

    const/4 v6, 0x0

    iput v6, v11, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 1181
    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1182
    const/4 v6, 0x0

    iput v6, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1183
    iput v6, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1184
    goto :goto_2

    .line 1169
    :cond_3
    move/from16 v18, v6

    goto :goto_1

    .line 1167
    :cond_4
    move/from16 v18, v6

    goto :goto_1

    .line 1165
    :cond_5
    move/from16 v18, v6

    .line 1185
    :goto_1
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    const/4 v11, -0x1

    iput v11, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1188
    :goto_2
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {v15, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 1163
    :cond_6
    move/from16 v18, v6

    .line 1191
    :goto_3
    const-string v6, "icon"

    invoke-static {v0, v1, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 1192
    if-eqz v6, :cond_8

    .line 1193
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v11

    if-eqz v11, :cond_8

    .line 1194
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :cond_8

    .line 1195
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    const/4 v15, 0x0

    iput v15, v11, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1196
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_7

    .line 1198
    nop

    .line 1200
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1201
    const/4 v15, 0x0

    iput v15, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1202
    iput v15, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1204
    :cond_7
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1205
    const/4 v11, 0x0

    invoke-virtual {v6, v11, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 1211
    :cond_8
    invoke-static {v9, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1212
    if-eqz v9, :cond_9

    const/4 v6, 0x0

    invoke-virtual {v9, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 1213
    :cond_9
    if-eqz v9, :cond_b

    .line 1214
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/View;

    if-eqz v6, :cond_b

    .line 1215
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 1216
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1217
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_b

    .line 1218
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v9, v10, :cond_b

    .line 1220
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v11, -0x2

    iput v11, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1222
    nop

    .line 1223
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1222
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 1158
    :cond_a
    move/from16 v18, v6

    .line 1227
    :cond_b
    :goto_4
    const-string v6, "message"

    invoke-static {v0, v1, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 1228
    instance-of v9, v6, Landroid/widget/TextView;

    const/4 v11, 0x2

    if-eqz v9, :cond_13

    .line 1229
    check-cast v6, Landroid/widget/TextView;

    .line 1230
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 1231
    const v15, 0x800013

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1232
    const/4 v15, 0x0

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1233
    invoke-virtual {v6, v12, v15, v12, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1234
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1235
    if-eqz v7, :cond_c

    const/high16 v13, 0x41600000    # 14.0f

    goto :goto_5

    :cond_c
    const/high16 v13, 0x41800000    # 16.0f

    :goto_5
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1236
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 1237
    invoke-static {v0, v1, v6, v12}, Ljp/melodyfiles/app/PluginTrashSupport;->wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I

    move-result v13

    .line 1244
    if-gt v13, v11, :cond_12

    if-eqz v9, :cond_d

    .line 1245
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    const/16 v15, 0x50

    if-le v9, v15, :cond_d

    goto/16 :goto_9

    .line 1249
    :cond_d
    const/4 v9, 0x1

    if-gt v13, v9, :cond_e

    const/high16 v9, 0x42300000    # 44.0f

    goto :goto_6

    :cond_e
    int-to-float v9, v13

    const/high16 v12, 0x41a00000    # 20.0f

    mul-float v9, v9, v12

    const/high16 v12, 0x41800000    # 16.0f

    add-float/2addr v9, v12

    :goto_6
    mul-float v9, v9, v8

    .line 1248
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 1251
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setHeight(I)V

    .line 1252
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    if-eqz v12, :cond_f

    .line 1253
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v9, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1254
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1256
    :cond_f
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v12

    instance-of v12, v12, Landroid/view/View;

    if-eqz v12, :cond_10

    .line 1257
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_7

    :cond_10
    move-object/from16 v6, v16

    .line 1258
    :goto_7
    if-eqz v6, :cond_13

    .line 1259
    const/4 v12, 0x0

    invoke-virtual {v6, v12, v12, v12, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 1260
    invoke-virtual {v6, v12}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1261
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    if-eqz v12, :cond_13

    .line 1262
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v9, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1263
    nop

    .line 1264
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1263
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1265
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_11

    .line 1266
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_8

    :cond_11
    move-object/from16 v6, v16

    .line 1267
    :goto_8
    if-eqz v6, :cond_13

    .line 1268
    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 1269
    invoke-virtual {v6, v9}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1270
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_13

    .line 1271
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v12, -0x2

    iput v12, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1273
    nop

    .line 1274
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1273
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a

    .line 1246
    :cond_12
    :goto_9
    invoke-static {v0, v6, v12, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V

    .line 1281
    :cond_13
    :goto_a
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v6

    .line 1282
    if-eqz v6, :cond_14

    .line 1283
    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 1284
    invoke-virtual {v6, v9}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 1287
    new-instance v9, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v9, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v6, v9}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1289
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/4 v12, 0x1

    invoke-static {v12, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 1295
    :cond_14
    const/4 v6, 0x3

    new-array v9, v6, [Ljava/lang/String;

    const/4 v12, 0x0

    aput-object v4, v9, v12

    const-string v12, "contentPanel"

    const/4 v13, 0x1

    aput-object v12, v9, v13

    aput-object v3, v9, v11

    .line 1297
    const/4 v12, 0x0

    :goto_b
    if-ge v12, v6, :cond_1b

    aget-object v13, v9, v12

    .line 1298
    invoke-static {v0, v1, v13}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v15

    .line 1299
    if-nez v15, :cond_15

    goto :goto_c

    .line 1300
    :cond_15
    const/4 v11, 0x0

    invoke-virtual {v15, v11, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 1301
    invoke-virtual {v15}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_18

    .line 1303
    nop

    .line 1305
    invoke-virtual {v15}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1306
    const/4 v6, 0x0

    iput v6, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1307
    iput v6, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1308
    iput v6, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1309
    iput v6, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1310
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_16

    .line 1311
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_17

    .line 1312
    :cond_16
    iput v10, v11, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1313
    :cond_17
    invoke-virtual {v15, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1315
    :cond_18
    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_19

    .line 1316
    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1a

    .line 1317
    :cond_19
    invoke-virtual {v15, v10}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1297
    :cond_1a
    :goto_c
    add-int/lit8 v12, v12, 0x1

    const/4 v6, 0x3

    const/4 v11, 0x2

    goto :goto_b

    .line 1321
    :cond_1b
    const-string v3, "parentPanel"

    invoke-static {v0, v1, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1322
    if-eqz v3, :cond_1c

    .line 1323
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1324
    invoke-virtual {v3, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1325
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_1c

    .line 1327
    nop

    .line 1329
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1330
    const/4 v6, 0x0

    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1331
    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1332
    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1333
    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1334
    const/4 v6, -0x2

    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1335
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1342
    :cond_1c
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1d

    .line 1343
    const-string v2, "customPanel"

    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1344
    if-eqz v2, :cond_1d

    .line 1345
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1346
    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1347
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_1d

    .line 1349
    nop

    .line 1351
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1352
    const/4 v4, 0x0

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1353
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1354
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1355
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1356
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1360
    :cond_1d
    const/4 v2, 0x3

    new-array v3, v2, [I

    const/4 v2, -0x1

    const/4 v4, 0x0

    aput v2, v3, v4

    const/4 v2, -0x3

    const/4 v4, 0x1

    aput v2, v3, v4

    const/4 v2, 0x2

    const/4 v4, -0x2

    aput v4, v3, v2

    .line 1363
    nop

    .line 1364
    move-object/from16 v2, v16

    const/4 v6, 0x0

    :goto_d
    const/4 v4, 0x3

    if-ge v6, v4, :cond_21

    aget v4, v3, v6

    .line 1365
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    .line 1366
    if-nez v4, :cond_1e

    goto :goto_e

    .line 1367
    :cond_1e
    if-nez v2, :cond_1f

    move-object v2, v4

    .line 1368
    :cond_1f
    invoke-static {v4, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogButton(Landroid/widget/Button;Z)V

    .line 1372
    invoke-virtual {v4}, Landroid/widget/Button;->getPaddingLeft()I

    move-result v9

    .line 1373
    invoke-virtual {v4}, Landroid/widget/Button;->getPaddingRight()I

    move-result v11

    .line 1372
    const/4 v12, 0x0

    invoke-virtual {v4, v9, v12, v11, v12}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1374
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 1375
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setMinWidth(I)V

    .line 1376
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 1377
    invoke-virtual {v4, v10}, Landroid/widget/Button;->setHeight(I)V

    .line 1378
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_20

    .line 1379
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1380
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v9}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1364
    :cond_20
    :goto_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_d

    .line 1387
    :cond_21
    if-eqz v2, :cond_25

    .line 1388
    invoke-virtual {v2}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_22

    .line 1389
    invoke-virtual {v2}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/view/View;

    goto :goto_f

    :cond_22
    nop

    :goto_f
    move-object/from16 v2, v16

    .line 1390
    invoke-static {v2, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1391
    if-eqz v2, :cond_24

    .line 1392
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_23

    .line 1393
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 1394
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1395
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_26

    .line 1396
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iget v6, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v6, v10, :cond_26

    .line 1398
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    const/4 v9, -0x2

    iput v9, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1400
    nop

    .line 1401
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 1400
    invoke-virtual {v2, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_10

    .line 1392
    :cond_23
    const/4 v4, 0x0

    goto :goto_10

    .line 1391
    :cond_24
    const/4 v4, 0x0

    goto :goto_10

    .line 1387
    :cond_25
    const/4 v4, 0x0

    .line 1405
    :cond_26
    :goto_10
    const-string v2, "materialTitleDivider"

    invoke-static {v0, v5, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1407
    const-string v2, "materialButtonDivider"

    invoke-static {v0, v5, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1412
    nop

    .line 1413
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1414
    if-eqz v2, :cond_27

    iget v6, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v9, -0x2

    if-eq v6, v9, :cond_27

    .line 1417
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v6

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {v6, v2, v9}, Landroid/view/Window;->setLayout(II)V

    .line 1420
    :cond_27
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->compensateButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1421
    invoke-static {v0, v1, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->capDialogContent(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/view/View;)V

    .line 1422
    move/from16 v0, v18

    invoke-static {v5, v0, v7, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->applyModalGlow(Landroid/view/View;ZZF)V

    .line 1426
    const/4 v11, 0x0

    :goto_11
    const/4 v2, 0x3

    if-ge v11, v2, :cond_29

    aget v4, v3, v11

    .line 1427
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    .line 1428
    if-eqz v4, :cond_28

    invoke-static {v4, v0, v7, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->applyModalGlow(Landroid/view/View;ZZF)V

    .line 1426
    :cond_28
    add-int/lit8 v11, v11, 0x1

    goto :goto_11

    .line 1430
    :cond_29
    invoke-virtual {v5}, Landroid/view/View;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1432
    goto :goto_12

    .line 1431
    :catchall_0
    move-exception v0

    .line 1433
    :goto_12
    return-void
.end method

.method private static alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 10

    .line 500
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 501
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 502
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "message"

    const-string v5, "id"

    const-string v6, "android"

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 504
    const/4 v4, 0x0

    if-nez v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 505
    :goto_0
    instance-of v5, v3, Landroid/widget/TextView;

    if-nez v5, :cond_1

    return-void

    .line 506
    :cond_1
    check-cast v3, Landroid/widget/TextView;

    .line 507
    invoke-static {p0, p1, v3, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I

    move-result v5

    .line 508
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 509
    const/4 v7, 0x2

    const/high16 v8, 0x42300000    # 44.0f

    const/4 v9, -0x2

    if-gt v5, v7, :cond_a

    if-eqz v6, :cond_2

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/16 v7, 0x50

    if-le v6, v7, :cond_2

    goto/16 :goto_3

    .line 524
    :cond_2
    const/4 p0, 0x1

    if-gt v5, p0, :cond_3

    goto :goto_1

    :cond_3
    int-to-float p0, v5

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float p0, p0, v5

    add-float v8, p0, v1

    :goto_1
    mul-float v8, v8, v0

    .line 523
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 525
    const v0, 0x800013

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 526
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 527
    invoke-virtual {v3, v2, v0, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 528
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setHeight(I)V

    .line 529
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 530
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 531
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 532
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    :cond_4
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_5

    .line 535
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_2

    :cond_5
    move-object v1, v4

    .line 536
    :goto_2
    if-eqz v1, :cond_8

    .line 537
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 538
    invoke-virtual {v1, p0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 539
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 540
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 541
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 543
    :cond_6
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    if-eqz p0, :cond_7

    .line 544
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move-object v4, p0

    check-cast v4, Landroid/view/View;

    :cond_7
    nop

    .line 545
    if-eqz v4, :cond_8

    .line 546
    invoke-virtual {v4, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 547
    invoke-virtual {v4, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 548
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 549
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput v9, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 551
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 555
    :cond_8
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 556
    nop

    .line 557
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 558
    if-eqz p0, :cond_9

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_9

    .line 559
    iput v9, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 560
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 563
    :cond_9
    invoke-virtual {v3}, Landroid/widget/TextView;->requestLayout()V

    .line 565
    goto :goto_4

    .line 510
    :cond_a
    :goto_3
    mul-float v0, v0, v8

    .line 511
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 510
    invoke-static {p0, v3, v2, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V

    .line 512
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 513
    nop

    .line 514
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 515
    if-eqz p0, :cond_b

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_b

    .line 516
    iput v9, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 518
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 521
    :cond_b
    return-void

    .line 564
    :catchall_0
    move-exception p0

    .line 566
    :goto_4
    return-void
.end method

.method public static alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 4

    .line 1639
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChrome(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1641
    :try_start_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1644
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 1645
    if-eqz v0, :cond_0

    .line 1646
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$6;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$6;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 1650
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1652
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1653
    :goto_0
    if-eqz v0, :cond_2

    .line 1654
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$7;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$7;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1660
    :cond_2
    :goto_1
    goto :goto_2

    .line 1659
    :catchall_0
    move-exception p0

    .line 1661
    :goto_2
    return-void
.end method

.method private static alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 15

    .line 570
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 571
    if-nez v0, :cond_0

    .line 572
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 573
    return-void

    .line 575
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 576
    const/high16 v2, 0x41800000    # 16.0f

    mul-float v3, v1, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 577
    const/high16 v4, 0x41200000    # 10.0f

    mul-float v4, v4, v1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 578
    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 579
    nop

    .line 580
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v9

    if-ge v7, v9, :cond_7

    .line 581
    invoke-virtual {v0, v7}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    .line 582
    instance-of v10, v9, Landroid/widget/TextView;

    if-nez v10, :cond_1

    goto :goto_3

    .line 583
    :cond_1
    check-cast v9, Landroid/widget/TextView;

    .line 584
    invoke-virtual {v9}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v10

    .line 585
    nop

    .line 586
    const/16 v11, 0xa

    if-eqz v10, :cond_3

    .line 587
    const/4 v12, 0x0

    const/4 v13, 0x1

    :goto_1
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v14

    if-ge v12, v14, :cond_4

    .line 588
    invoke-interface {v10, v12}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    if-ne v14, v11, :cond_2

    add-int/lit8 v13, v13, 0x1

    .line 587
    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    .line 586
    :cond_3
    const/4 v13, 0x1

    .line 595
    :cond_4
    if-gt v13, v5, :cond_5

    const/high16 v10, 0x42300000    # 44.0f

    goto :goto_2

    :cond_5
    const/high16 v10, 0x41c00000    # 24.0f

    int-to-float v12, v13

    const/high16 v13, 0x41a00000    # 20.0f

    mul-float v12, v12, v13

    add-float/2addr v10, v12

    .line 596
    :goto_2
    mul-float v10, v10, v1

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 597
    add-int/lit8 v12, v10, 0x1

    add-int/2addr v8, v12

    .line 598
    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 599
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 600
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 601
    const/4 v11, 0x0

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 602
    const v11, 0x800013

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 603
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 607
    const/4 v11, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v9, v11, v12}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 608
    invoke-virtual {v9, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 609
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 610
    invoke-virtual {v9}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    .line 611
    if-eqz v11, :cond_6

    .line 612
    iput v10, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 613
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 580
    :cond_6
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 624
    :cond_7
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v3, 0x42f00000    # 120.0f

    mul-float v1, v1, v3

    .line 625
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v2, v1

    .line 626
    if-lez v2, :cond_8

    if-le v8, v2, :cond_8

    .line 627
    move v8, v2

    .line 628
    :cond_8
    if-lez v8, :cond_9

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_9

    .line 629
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v8, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 630
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 632
    :cond_9
    invoke-virtual {v0}, Landroid/widget/ListView;->requestLayout()V

    .line 633
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 634
    nop

    .line 635
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 636
    if-eqz v0, :cond_a

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v1, :cond_a

    .line 637
    const/4 v1, -0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 638
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 642
    :cond_a
    goto :goto_4

    .line 641
    :catchall_0
    move-exception v0

    .line 643
    :goto_4
    return-void
.end method

.method private static applyModalGlow(Landroid/view/View;ZZF)V
    .locals 8

    .line 1498
    if-nez p0, :cond_0

    return-void

    .line 1500
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    instance-of v1, p0, Landroid/widget/Button;

    const v2, 0x6d663635

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_3

    .line 1501
    move-object v1, p0

    check-cast v1, Landroid/widget/Button;

    .line 1502
    invoke-virtual {v1, v4}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 1503
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setElevation(F)V

    .line 1514
    const v5, 0x6d663636

    invoke-virtual {v1, v5}, Landroid/widget/Button;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    .line 1515
    if-eqz v6, :cond_1

    invoke-virtual {v1}, Landroid/widget/Button;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eq v6, v7, :cond_2

    .line 1516
    :cond_1
    nop

    .line 1517
    invoke-static {p1, p2, v3, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->modalGlow(ZZFF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    .line 1518
    invoke-virtual {v1, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1519
    invoke-virtual {v1, v5, v3}, Landroid/widget/Button;->setTag(ILjava/lang/Object;)V

    .line 1521
    :cond_2
    invoke-virtual {v1, v4}, Landroid/widget/Button;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1522
    invoke-virtual {v1, v2, v4}, Landroid/widget/Button;->setTag(ILjava/lang/Object;)V

    .line 1523
    invoke-virtual {v1}, Landroid/widget/Button;->refreshDrawableState()V

    .line 1524
    return-void

    .line 1526
    :cond_3
    instance-of v1, p0, Landroid/widget/EditText;

    if-eqz v1, :cond_4

    .line 1530
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->setModalGlow(Landroid/view/View;ZZF)V

    .line 1531
    return-void

    .line 1533
    :cond_4
    instance-of v1, p0, Landroid/widget/CompoundButton;

    if-nez v1, :cond_c

    instance-of v1, p0, Landroid/widget/CheckedTextView;

    if-eqz v1, :cond_5

    goto :goto_1

    .line 1536
    :cond_5
    instance-of v1, p0, Landroid/widget/AbsListView;

    const/4 v5, 0x1

    if-eqz v1, :cond_7

    .line 1537
    move-object v1, p0

    check-cast v1, Landroid/widget/AbsListView;

    .line 1539
    invoke-virtual {v1}, Landroid/widget/AbsListView;->getSelector()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v2, v2, Landroid/graphics/drawable/StateListDrawable;

    if-nez v2, :cond_6

    .line 1541
    invoke-static {p1, p2, v3, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->modalGlow(ZZFF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/AbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 1543
    :cond_6
    invoke-virtual {v1, v5}, Landroid/widget/AbsListView;->setDrawSelectorOnTop(Z)V

    .line 1544
    return-void

    .line 1545
    :cond_7
    instance-of v1, p0, Landroid/widget/SeekBar;

    if-nez v1, :cond_d

    instance-of v1, p0, Landroid/widget/ProgressBar;

    if-nez v1, :cond_d

    instance-of v1, p0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_8

    goto :goto_2

    .line 1550
    :cond_8
    invoke-virtual {p0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->isClickable()Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1551
    :cond_9
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_a

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    .line 1552
    invoke-static {v1}, Ljp/melodyfiles/app/PluginTrashSupport;->hasClickableChild(Landroid/view/ViewGroup;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_0

    :cond_a
    const/4 v5, 0x0

    .line 1553
    :goto_0
    if-nez v5, :cond_d

    .line 1554
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v1, v1, Landroid/graphics/drawable/StateListDrawable;

    if-eqz v1, :cond_b

    .line 1560
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, p2, v1, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->modalGlow(ZZFF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1562
    invoke-virtual {p0, v4}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1563
    invoke-virtual {p0, v2, v4}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1564
    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    goto :goto_2

    .line 1566
    :cond_b
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->setModalGlow(Landroid/view/View;ZZF)V

    goto :goto_2

    .line 1535
    :cond_c
    :goto_1
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->setModalGlow(Landroid/view/View;ZZF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1571
    :cond_d
    :goto_2
    goto :goto_3

    .line 1570
    :catchall_0
    move-exception v1

    .line 1572
    :goto_3
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_e

    instance-of v1, p0, Landroid/widget/AbsListView;

    if-nez v1, :cond_e

    .line 1574
    check-cast p0, Landroid/view/ViewGroup;

    .line 1575
    nop

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_e

    .line 1576
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->applyModalGlow(Landroid/view/View;ZZF)V

    .line 1575
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1579
    :cond_e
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

    .line 51
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 52
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 53
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 54
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static capDialogContent(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 3

    .line 1590
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1591
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v2, 0x42f00000    # 120.0f

    mul-float v0, v0, v2

    .line 1592
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr v1, v0

    .line 1593
    if-gtz v1, :cond_0

    return-void

    .line 1594
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 1595
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 1596
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-le v2, v1, :cond_1

    .line 1597
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1598
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1600
    :cond_1
    invoke-static {p2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->capScrollAreas(Landroid/view/View;I)V

    .line 1601
    const-string p2, "message"

    invoke-static {p0, p1, p2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    .line 1602
    instance-of p1, p0, Landroid/widget/TextView;

    if-eqz p1, :cond_4

    .line 1603
    check-cast p0, Landroid/widget/TextView;

    .line 1604
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1605
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-le p1, v1, :cond_2

    .line 1606
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1607
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1609
    :cond_2
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMaxHeight(I)V

    .line 1610
    invoke-virtual {p0}, Landroid/widget/TextView;->getHeight()I

    move-result p1

    if-gt p1, v1, :cond_3

    invoke-virtual {p0}, Landroid/widget/TextView;->getLineCount()I

    move-result p1

    const/16 p2, 0xc

    if-le p1, p2, :cond_4

    .line 1611
    :cond_3
    nop

    .line 1612
    invoke-static {}, Landroid/text/method/ScrollingMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object p1

    .line 1611
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1616
    :cond_4
    goto :goto_0

    .line 1615
    :catchall_0
    move-exception p0

    .line 1617
    :goto_0
    return-void
.end method

.method private static capScrollAreas(Landroid/view/View;I)V
    .locals 2

    .line 1620
    if-nez p0, :cond_0

    return-void

    .line 1621
    :cond_0
    instance-of v0, p0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_1

    .line 1622
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1623
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-le v0, p1, :cond_1

    .line 1624
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1625
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1627
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    instance-of v0, p0, Landroid/widget/AbsListView;

    if-nez v0, :cond_2

    .line 1629
    check-cast p0, Landroid/view/ViewGroup;

    .line 1630
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 1631
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->capScrollAreas(Landroid/view/View;I)V

    .line 1630
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1634
    :cond_2
    return-void
.end method

.method private static caption(Landroid/app/Activity;)Ljava/lang/String;
    .locals 7

    .line 236
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    .line 237
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 238
    :goto_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    array-length v0, v0

    .line 239
    :goto_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->sizeOf(Ljava/io/File;)J

    move-result-wide v2

    .line 241
    const-wide/32 v4, 0x40000000

    const/4 p0, 0x1

    cmp-long v6, v2, v4

    if-ltz v6, :cond_2

    .line 242
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array p0, p0, [Ljava/lang/Object;

    long-to-double v2, v2

    const-wide/high16 v5, 0x41d0000000000000L    # 1.073741824E9

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, p0, v1

    const-string v1, "%.1f GB"

    invoke-static {v4, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 243
    :cond_2
    const-wide/32 v4, 0x100000

    cmp-long v6, v2, v4

    if-ltz v6, :cond_3

    .line 244
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array p0, p0, [Ljava/lang/Object;

    long-to-double v2, v2

    const-wide/high16 v5, 0x4130000000000000L    # 1048576.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, p0, v1

    const-string v1, "%.1f MB"

    invoke-static {v4, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 245
    :cond_3
    const-wide/16 v4, 0x400

    cmp-long v6, v2, v4

    if-ltz v6, :cond_4

    .line 246
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array p0, p0, [Ljava/lang/Object;

    long-to-double v2, v2

    const-wide/high16 v5, 0x4090000000000000L    # 1024.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, p0, v1

    const-string v1, "%.1f KB"

    invoke-static {v4, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 247
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " B"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 248
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\u4ef6 \u30fb "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static chromeDivider(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/view/View;
    .locals 1

    .line 711
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 712
    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 713
    invoke-static {p2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 714
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 715
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p0, p0, p2

    .line 717
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p2, 0x1

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p2, -0x1

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 715
    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 718
    return-object v0
.end method

.method public static chromeDividerColor(Z)I
    .locals 0

    .line 672
    if-eqz p0, :cond_0

    const p0, -0xb2b2b3

    goto :goto_0

    :cond_0
    const p0, -0x1f1f20

    :goto_0
    return p0
.end method

.method public static chromeTextColor(Z)I
    .locals 0

    .line 676
    if-eqz p0, :cond_0

    const p0, -0x111112

    goto :goto_0

    :cond_0
    const p0, -0xdededf

    :goto_0
    return p0
.end method

.method private static compensateButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 8

    .line 1079
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1080
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 1081
    const-string v1, "buttonPanel"

    invoke-static {p0, p1, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1082
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    .line 1083
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 1085
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 1086
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 1087
    const/high16 v2, 0x42300000    # 44.0f

    mul-float p0, p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1088
    const v2, 0x6d663635

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 1090
    instance-of v4, v3, Ljava/lang/Integer;

    const/4 v5, 0x3

    if-eqz v4, :cond_2

    .line 1091
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 1093
    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 1094
    if-gt v3, p0, :cond_3

    return-void

    .line 1095
    :cond_3
    sub-int/2addr v3, p0

    sub-int v3, p0, v3

    .line 1100
    mul-int/lit8 p0, p0, 0x3

    div-int/lit8 p0, p0, 0x4

    if-ge v3, p0, :cond_4

    return-void

    .line 1101
    :cond_4
    nop

    .line 1102
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 1101
    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move p0, v3

    .line 1107
    :goto_0
    nop

    .line 1108
    new-array v0, v5, [I

    const/4 v2, -0x1

    const/4 v3, 0x0

    aput v2, v0, v3

    const/4 v2, -0x3

    const/4 v4, 0x1

    aput v2, v0, v4

    const/4 v2, 0x2

    const/4 v4, -0x2

    aput v4, v0, v2

    .line 1111
    const/4 v2, 0x0

    :goto_1
    const/4 v4, 0x0

    if-ge v2, v5, :cond_6

    aget v6, v0, v2

    .line 1112
    invoke-virtual {p1, v6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v6

    .line 1113
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v7, v7, Landroid/view/View;

    if-eqz v7, :cond_5

    .line 1114
    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 1115
    goto :goto_2

    .line 1111
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    move-object p1, v4

    .line 1118
    :goto_2
    if-nez p1, :cond_7

    move-object p1, v1

    .line 1119
    :cond_7
    :goto_3
    if-eqz p1, :cond_b

    .line 1120
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 1121
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 1120
    invoke-virtual {p1, v0, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1122
    invoke-virtual {p1, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1123
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 1124
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1125
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1127
    :cond_8
    if-ne p1, v1, :cond_9

    goto :goto_4

    .line 1128
    :cond_9
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_a

    .line 1129
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_a
    move-object p1, v4

    goto :goto_3

    .line 1132
    :cond_b
    :goto_4
    goto :goto_6

    .line 1084
    :cond_c
    :goto_5
    return-void

    .line 1131
    :catchall_0
    move-exception p0

    .line 1133
    :goto_6
    return-void
.end method

.method private static copyTree(Ljava/io/File;Ljava/io/File;)Z
    .locals 7

    .line 133
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 134
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 135
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 136
    if-eqz p0, :cond_2

    .line 137
    array-length v1, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 138
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->copyTree(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_1

    return v0

    .line 137
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 141
    :cond_2
    return v2

    .line 143
    :cond_3
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 145
    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 147
    const/high16 v4, 0x10000

    :try_start_2
    new-array v4, v4, [B

    .line 149
    :goto_1
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 150
    :cond_4
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 151
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 152
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 153
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/io/File;->setLastModified(J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 154
    return v2

    .line 151
    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 152
    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 155
    :catchall_2
    move-exception p0

    .line 156
    return v0
.end method

.method public static deleteToTrash(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 1

    .line 186
    :try_start_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteToTrashInner(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 187
    :catchall_0
    move-exception p1

    .line 188
    const/4 p1, 0x1

    const-string v0, "\u30b4\u30df\u7bb1\u3078\u79fb\u305b\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u5143\u306e\u30d5\u30a1\u30a4\u30eb\u306f\u6d88\u3057\u3066\u3044\u307e\u305b\u3093"

    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 189
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 190
    const/4 p0, 0x0

    return p0
.end method

.method private static deleteToTrashInner(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 195
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 196
    :cond_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->insideTrash(Landroid/app/Activity;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 197
    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    move-result p0

    .line 198
    return p0

    .line 200
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v1

    .line 201
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "mkdirs"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 202
    :cond_3
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 203
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_4

    const-string v2, ""

    goto :goto_1

    .line 204
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 205
    :goto_1
    invoke-static {p1, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->moveTree(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 206
    nop

    .line 207
    const-string p1, "trash_meta"

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 208
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 209
    const/4 p0, 0x1

    return p0

    .line 205
    :cond_5
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "move"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 195
    :cond_6
    :goto_2
    return v0
.end method

.method private static deleteTree(Ljava/io/File;)Z
    .locals 4

    .line 161
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 162
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 163
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 164
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 166
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    .line 161
    :cond_2
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 4

    .line 82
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

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 83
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

.method public static enabled(Landroid/app/Activity;)Z
    .locals 0

    .line 98
    const/4 p0, 0x1

    return p0
.end method

.method private static ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    .locals 11

    .line 752
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 753
    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 758
    invoke-virtual {v0, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 759
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 760
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 761
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 762
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 763
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 765
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p0, p0, p2

    .line 766
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 765
    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 767
    nop

    .line 768
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 767
    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 770
    :cond_0
    return-void

    .line 774
    :cond_1
    const/4 v0, 0x0

    .line 775
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    .line 777
    invoke-virtual {v4, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 778
    :goto_0
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    const-string v5, "buttonPanel"

    const-string v6, "topPanel"

    const-string v7, "android"

    const-string v8, "id"

    if-nez p1, :cond_4

    .line 779
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 780
    instance-of v9, p1, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_2

    move-object v9, p1

    check-cast v9, Landroid/widget/LinearLayout;

    .line 781
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v10

    if-ne v10, v3, :cond_2

    .line 783
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    .line 784
    invoke-virtual {v10, v6, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 783
    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 786
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    .line 787
    invoke-virtual {v10, v5, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 786
    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 789
    nop

    .line 790
    move-object v0, v9

    goto :goto_2

    .line 792
    :cond_2
    instance-of v5, p1, Landroid/view/ViewGroup;

    if-eqz v5, :cond_3

    .line 793
    check-cast p1, Landroid/view/ViewGroup;

    .line 794
    const/4 v5, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_3

    .line 795
    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 794
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 797
    :cond_3
    goto :goto_0

    .line 798
    :cond_4
    :goto_2
    if-nez v0, :cond_5

    return-void

    .line 799
    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v6, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 801
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 803
    nop

    .line 804
    const/4 v5, 0x0

    :goto_3
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_8

    .line 805
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 806
    const-string v7, "materialTitleDivider"

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 807
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v7

    if-ne v7, p1, :cond_6

    add-int/lit8 v1, v5, 0x1

    .line 808
    :cond_6
    const-string v7, "materialButtonDivider"

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 809
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v6

    if-ne v6, v4, :cond_7

    move v1, v5

    .line 804
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 811
    :cond_8
    if-gez v1, :cond_9

    return-void

    .line 812
    :cond_9
    invoke-static {v3}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result p1

    if-ne p3, p1, :cond_a

    const/4 v2, 0x1

    .line 813
    :cond_a
    invoke-static {p0, p2, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDivider(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 814
    return-void
.end method

.method private static findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 746
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "id"

    const-string v1, "android"

    invoke-virtual {p0, p2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 747
    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 58
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 59
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 60
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 61
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static hasClickableChild(Landroid/view/ViewGroup;)Z
    .locals 5

    .line 1487
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1488
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1489
    invoke-virtual {v2}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->isClickable()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 1490
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    check-cast v2, Landroid/view/ViewGroup;

    .line 1491
    invoke-static {v2}, Ljp/melodyfiles/app/PluginTrashSupport;->hasClickableChild(Landroid/view/ViewGroup;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v4

    .line 1487
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1489
    :cond_2
    :goto_1
    return v4

    .line 1493
    :cond_3
    return v0
.end method

.method private static insideTrash(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 2

    .line 109
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 110
    :cond_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 111
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 6

    .line 86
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

    .line 87
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v5

    .line 86
    const-string v2, "label"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 88
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 89
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 90
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 92
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    return-object v0
.end method

.method private static modalGlow(ZZFF)Landroid/graphics/drawable/StateListDrawable;
    .locals 2

    .line 1449
    if-eqz p0, :cond_0

    const p0, 0x66ffffff

    goto :goto_0

    :cond_0
    const/high16 p0, 0x2e000000

    .line 1454
    :goto_0
    const/4 p1, 0x0

    .line 1455
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1456
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1457
    invoke-virtual {p2, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1458
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1459
    new-instance p0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1460
    invoke-virtual {p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1461
    invoke-virtual {p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1462
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1463
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 1464
    const/4 v0, 0x1

    new-array v0, v0, [I

    const v1, 0x10100a7

    aput v1, v0, p3

    invoke-virtual {p1, v0, p2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 1465
    new-array p2, p3, [I

    invoke-virtual {p1, p2, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 1466
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/StateListDrawable;->setEnterFadeDuration(I)V

    .line 1467
    const/16 p0, 0x96

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/StateListDrawable;->setExitFadeDuration(I)V

    .line 1468
    return-object p1
.end method

.method private static moveTree(Ljava/io/File;Ljava/io/File;)Z
    .locals 1

    .line 170
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 171
    :cond_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->copyTree(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 172
    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    .line 173
    const/4 p0, 0x0

    return p0

    .line 175
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static navBackdrop(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 1676
    :try_start_0
    const-string v0, "browseRoot"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1677
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 1678
    :cond_0
    check-cast v0, Landroid/view/View;

    .line 1680
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1681
    instance-of v1, p1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_1

    .line 1682
    check-cast p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p1

    goto :goto_0

    .line 1684
    :cond_1
    const-string p1, "darkMode"

    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1685
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1686
    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 1688
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1689
    sget p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    .line 1690
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$8;

    invoke-direct {v1, p1, p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport$8;-><init>(ILandroid/app/Activity;Landroid/view/View;)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1699
    goto :goto_2

    .line 1677
    :cond_3
    :goto_1
    return-void

    .line 1698
    :catchall_0
    move-exception p0

    .line 1700
    :goto_2
    return-void
.end method

.method public static openCategory(Landroid/app/Activity;)V
    .locals 6

    .line 214
    :try_start_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    .line 215
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 218
    :cond_0
    const-string v1, "homeEntryDir"

    invoke-static {p0, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 221
    const-string v1, "pendingNavAnim"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p0, v1, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 222
    const-string v1, "openDir"

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/io/File;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    invoke-static {p0, v1, v3, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    const-string v0, "\u3054\u307f\u7bb1"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 224
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 225
    return-void
.end method

.method private static pinButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 22

    .line 875
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "parentPanel"

    const-string v0, "android"

    const-string v4, "id"

    const-string v5, "buttonPanel"

    :try_start_0
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "materialMode"

    .line 876
    invoke-static {v1, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 875
    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 877
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    .line 878
    const/high16 v8, 0x42300000    # 44.0f

    mul-float v8, v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 879
    const/high16 v9, 0x41800000    # 16.0f

    mul-float v9, v9, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 880
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v5, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 882
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v3, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 884
    const/4 v11, 0x3

    new-array v12, v11, [I

    const/4 v0, -0x1

    const/4 v13, 0x0

    aput v0, v12, v13

    const/4 v0, -0x3

    const/4 v14, 0x1

    aput v0, v12, v14

    const/4 v0, 0x2

    const/4 v15, -0x2

    aput v15, v12, v0

    .line 896
    nop

    .line 897
    nop

    .line 898
    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v0, v11, :cond_2

    aget v14, v12, v0

    .line 899
    invoke-virtual {v2, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v14

    .line 900
    if-eqz v14, :cond_1

    .line 901
    invoke-virtual {v14}, Landroid/widget/Button;->getVisibility()I

    move-result v17

    if-eqz v17, :cond_0

    .line 902
    goto :goto_1

    .line 903
    :cond_0
    add-int/lit8 v15, v15, 0x1

    .line 904
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v17

    if-eqz v17, :cond_1

    .line 905
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-interface {v14}, Ljava/lang/CharSequence;->length()I

    .line 898
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    const/4 v14, 0x1

    goto :goto_0

    .line 911
    :cond_2
    nop

    .line 912
    if-lt v15, v11, :cond_3

    .line 913
    const/high16 v0, 0x40800000    # 4.0f

    mul-float v7, v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 914
    :cond_3
    const/4 v7, 0x0

    :goto_2
    const/4 v0, 0x0

    if-ge v7, v11, :cond_f

    aget v14, v12, v7

    .line 915
    invoke-virtual {v2, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v14

    .line 916
    if-nez v14, :cond_4

    move/from16 v20, v4

    move/from16 v21, v6

    const/4 v4, 0x1

    goto/16 :goto_a

    .line 917
    :cond_4
    invoke-static {v14, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogButton(Landroid/widget/Button;Z)V

    .line 918
    invoke-virtual {v14, v9, v13, v9, v13}, Landroid/widget/Button;->setPadding(IIII)V

    .line 919
    invoke-virtual {v14, v13}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 920
    invoke-virtual {v14, v13}, Landroid/widget/Button;->setMinWidth(I)V

    .line 921
    invoke-virtual {v14, v13}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 922
    invoke-virtual {v14, v8}, Landroid/widget/Button;->setHeight(I)V

    .line 923
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v18

    if-eqz v18, :cond_8

    .line 924
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v8, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 925
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_5

    .line 927
    nop

    .line 929
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 930
    iput v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 931
    iput v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 933
    :cond_5
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v11, :cond_7

    .line 935
    nop

    .line 937
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout$LayoutParams;

    .line 938
    const/4 v13, 0x3

    if-lt v15, v13, :cond_6

    .line 946
    const/4 v13, 0x0

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 947
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 948
    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 949
    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_3

    .line 951
    :cond_6
    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 953
    :goto_3
    const/16 v13, 0x10

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 955
    :cond_7
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 957
    :cond_8
    invoke-virtual {v14}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_9

    .line 958
    invoke-virtual {v14}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_4

    :cond_9
    const/4 v0, 0x0

    :goto_4
    move-object v11, v0

    .line 959
    :goto_5
    if-eqz v11, :cond_e

    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v0

    if-eq v0, v4, :cond_e

    .line 960
    invoke-static {v11, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 961
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/view/View;->setMinimumHeight(I)V

    .line 964
    instance-of v0, v11, Landroid/view/ViewGroup;

    if-eqz v0, :cond_a

    .line 965
    move-object v0, v11

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v13}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 966
    move-object v0, v11

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v13}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 968
    :cond_a
    instance-of v0, v11, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_b

    .line 969
    move-object v13, v11

    check-cast v13, Landroid/widget/LinearLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 973
    nop

    .line 974
    :try_start_1
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v14, "setAllowStacking"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move/from16 v20, v4

    move/from16 v21, v6

    const/4 v4, 0x1

    :try_start_2
    new-array v6, v4, [Ljava/lang/Class;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v19, 0x0

    aput-object v4, v6, v19

    invoke-virtual {v0, v14, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 977
    const/4 v4, 0x1

    :try_start_4
    new-array v6, v4, [Ljava/lang/Object;

    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v16, 0x0

    aput-object v14, v6, v16

    invoke-virtual {v0, v13, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 979
    goto :goto_7

    .line 978
    :catchall_0
    move-exception v0

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_7

    :catchall_2
    move-exception v0

    move/from16 v20, v4

    move/from16 v21, v6

    :goto_6
    const/4 v4, 0x1

    .line 980
    :goto_7
    const/4 v6, 0x0

    :try_start_5
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 982
    nop

    .line 983
    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getGravity()I

    move-result v0

    and-int/lit8 v0, v0, 0x7

    const/16 v6, 0x10

    or-int/2addr v0, v6

    .line 982
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_8

    .line 968
    :cond_b
    move/from16 v20, v4

    move/from16 v21, v6

    const/4 v4, 0x1

    const/16 v6, 0x10

    .line 986
    :goto_8
    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, v10, :cond_c

    goto :goto_a

    .line 987
    :cond_c
    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_d

    .line 988
    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    move-object v11, v0

    goto :goto_9

    :cond_d
    const/4 v11, 0x0

    :goto_9
    move/from16 v4, v20

    move/from16 v6, v21

    goto/16 :goto_5

    .line 959
    :cond_e
    move/from16 v20, v4

    move/from16 v21, v6

    const/4 v4, 0x1

    .line 914
    :goto_a
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v20

    move/from16 v6, v21

    const/4 v11, 0x3

    const/4 v13, 0x0

    goto/16 :goto_2

    .line 991
    :cond_f
    const/4 v4, 0x3

    if-lt v15, v4, :cond_16

    .line 994
    const/4 v6, 0x0

    :goto_b
    if-ge v6, v4, :cond_16

    aget v7, v12, v6

    .line 995
    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v7

    .line 996
    if-eqz v7, :cond_15

    .line 997
    invoke-virtual {v7}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/ViewGroup;

    if-nez v9, :cond_10

    .line 998
    goto :goto_e

    .line 999
    :cond_10
    invoke-virtual {v7}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 1000
    const/4 v6, 0x0

    :goto_c
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-ge v6, v7, :cond_14

    .line 1001
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 1002
    instance-of v9, v7, Landroid/widget/Button;

    if-eqz v9, :cond_11

    .line 1003
    goto :goto_d

    .line 1004
    :cond_11
    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    .line 1005
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_13

    .line 1006
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v10, 0x0

    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1007
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v9, v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v9, :cond_12

    .line 1009
    nop

    .line 1010
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1013
    :cond_12
    nop

    .line 1014
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1013
    invoke-virtual {v7, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1000
    :cond_13
    :goto_d
    add-int/lit8 v6, v6, 0x1

    goto :goto_c

    .line 1017
    :cond_14
    goto :goto_f

    .line 994
    :cond_15
    :goto_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    .line 1020
    :cond_16
    :goto_f
    invoke-static {v1, v2, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1021
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1022
    if-eqz v0, :cond_17

    .line 1023
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1027
    :cond_17
    move-object v4, v0

    .line 1028
    :goto_10
    if-eqz v4, :cond_1b

    .line 1029
    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    .line 1030
    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    .line 1029
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 1031
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_19

    .line 1033
    nop

    .line 1035
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1036
    if-eq v4, v0, :cond_18

    .line 1037
    const/4 v6, 0x0

    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1038
    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1040
    :cond_18
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1042
    :cond_19
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_1a

    .line 1043
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_10

    :cond_1a
    const/4 v4, 0x0

    goto :goto_10

    .line 1045
    :cond_1b
    invoke-static {v1, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1046
    if-eqz v0, :cond_1c

    .line 1047
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 1048
    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1049
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 1050
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v3, -0x2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1052
    nop

    .line 1053
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1052
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1056
    :cond_1c
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 1057
    nop

    .line 1058
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1059
    if-eqz v0, :cond_1d

    .line 1060
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    invoke-virtual {v1, v0, v2}, Landroid/view/Window;->setLayout(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1065
    :cond_1d
    goto :goto_11

    .line 1064
    :catchall_3
    move-exception v0

    .line 1066
    :goto_11
    return-void
.end method

.method private static pinRow(Landroid/view/View;I)V
    .locals 3

    .line 820
    if-nez p0, :cond_0

    return-void

    .line 821
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 822
    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 823
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 824
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 825
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_1

    .line 827
    nop

    .line 829
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 830
    iput v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 831
    iput v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 837
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p1, :cond_2

    .line 839
    nop

    .line 840
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 842
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 844
    :cond_3
    return-void
.end method

.method public static refreshHomeTile(Landroid/app/Activity;)V
    .locals 13

    .line 257
    const-string v0, "\u3054\u307f\u7bb1"

    :try_start_0
    const-string v1, "tileCaptions"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 258
    instance-of v2, v1, Ljava/util/Map;

    if-nez v2, :cond_0

    return-void

    .line 259
    :cond_0
    check-cast v1, Ljava/util/Map;

    .line 260
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 261
    instance-of v3, v2, Landroid/widget/TextView;

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 262
    move-object v3, v2

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 263
    if-eqz v3, :cond_2

    invoke-static {p0, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->underHomePanel(Landroid/app/Activity;Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 264
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 265
    check-cast v2, Landroid/widget/TextView;

    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->caption(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/widget/LinearLayout;

    if-eqz p0, :cond_1

    .line 268
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    .line 269
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 270
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 271
    invoke-virtual {p0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 274
    :cond_1
    return-void

    .line 278
    :cond_2
    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    :cond_3
    const-string v2, "\u30ea\u30e2\u30fc\u30c8"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 281
    instance-of v3, v2, Landroid/widget/TextView;

    if-nez v3, :cond_4

    return-void

    .line 282
    :cond_4
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 283
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-nez v3, :cond_5

    return-void

    .line 284
    :cond_5
    check-cast v2, Landroid/widget/LinearLayout;

    .line 285
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/LinearLayout;

    if-nez v3, :cond_6

    return-void

    .line 286
    :cond_6
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 288
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 289
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 290
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getGravity()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 291
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v7

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v8

    .line 292
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v9

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v10

    .line 291
    invoke-virtual {v5, v7, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 293
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 294
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 295
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 297
    :cond_7
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 298
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const-string v9, "ic_tile_trash"

    const-string v10, "drawable"

    .line 299
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 298
    invoke-virtual {v8, v9, v10, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 300
    if-eqz v8, :cond_8

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 301
    :cond_8
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2a

    invoke-static {p0, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {p0, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 303
    nop

    .line 304
    const v7, -0x555556

    .line 305
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/4 v9, -0x1

    if-le v8, v6, :cond_9

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/TextView;

    if-eqz v8, :cond_9

    .line 306
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v8

    goto :goto_0

    .line 307
    :cond_9
    const/4 v8, -0x1

    :goto_0
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v10

    const/4 v11, 0x2

    if-le v10, v11, :cond_a

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    instance-of v10, v10, Landroid/widget/TextView;

    if-eqz v10, :cond_a

    .line 308
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v7

    .line 309
    :cond_a
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v0, v2, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 310
    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 311
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 314
    const/4 v12, 0x5

    invoke-static {p0, v12}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 315
    invoke-virtual {v5, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->caption(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {p0, v2, v10, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 317
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 318
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 319
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 321
    new-instance v0, Ljp/melodyfiles/app/PluginTrashSupport$1;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/PluginTrashSupport$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 327
    const/4 v0, 0x3

    :try_start_1
    const-string v1, "jp.melodyfiles.app.MainActivity$DrawerListener"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 329
    new-array v2, v0, [Ljava/lang/Class;

    .line 330
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v2, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v2, v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v2, v11

    .line 329
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 331
    invoke-virtual {v1, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 332
    new-array v2, v0, [Ljava/lang/Object;

    aput-object p0, v2, v4

    const/4 v7, -0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v2, v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v11

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 333
    instance-of v2, v1, Landroid/view/View$OnTouchListener;

    if-eqz v2, :cond_b

    .line 334
    check-cast v1, Landroid/view/View$OnTouchListener;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 335
    :catchall_0
    move-exception v1

    :cond_b
    :goto_1
    nop

    .line 337
    :try_start_2
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 339
    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result p0

    .line 340
    invoke-virtual {v1, p0, p0, p0, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 341
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 342
    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 343
    :catchall_1
    move-exception p0

    :goto_2
    nop

    .line 344
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 65
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 66
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 67
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 68
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 69
    return-void
.end method

.method private static setModalGlow(Landroid/view/View;ZZF)V
    .locals 3

    .line 1476
    const v0, 0x6d663635

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    .line 1477
    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-ne v1, v2, :cond_0

    return-void

    .line 1478
    :cond_0
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, p2, v1, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->modalGlow(ZZFF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    .line 1479
    invoke-virtual {p0, p1}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 1480
    const/16 p2, 0x77

    invoke-virtual {p0, p2}, Landroid/view/View;->setForegroundGravity(I)V

    .line 1481
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/View;->setClipToOutline(Z)V

    .line 1482
    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 1483
    invoke-virtual {p0}, Landroid/view/View;->refreshDrawableState()V

    .line 1484
    return-void
.end method

.method public static showPermanentDelete(Landroid/app/Activity;Ljava/io/File;)V
    .locals 5

    .line 350
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 351
    const-string v1, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 352
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d\u3092\u5b8c\u5168\u306b\u524a\u9664\u3057\u307e\u3059\u304b\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 353
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\n\u30d5\u30a9\u30eb\u30c0\u5185\u306e\u30d5\u30a1\u30a4\u30eb\u3082\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 352
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 354
    const-string v1, "\u524a\u9664"

    new-instance v2, Ljp/melodyfiles/app/PluginTrashSupport$2;

    invoke-direct {v2, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$2;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 361
    const-string p1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 362
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 363
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 367
    const-string v0, "trashPubShape"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    const-string v0, "applyDarkDialogFrame"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p0, v0, v2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 370
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 371
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 372
    return-void
.end method

.method public static showPermanentDeleteList(Landroid/app/Activity;Ljava/util/List;)V
    .locals 5

    .line 376
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 377
    const-string v1, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 378
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\u4ef6\u3092\u5b8c\u5168\u306b\u524a\u9664\u3057\u307e\u3059\u304b\uff1f\n\u30d5\u30a9\u30eb\u30c0\u306e\u5834\u5408\u306f\u4e2d\u8eab\u3082\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 379
    const-string v1, "\u524a\u9664"

    new-instance v2, Ljp/melodyfiles/app/PluginTrashSupport$3;

    invoke-direct {v2, p1, p0}, Ljp/melodyfiles/app/PluginTrashSupport$3;-><init>(Ljava/util/List;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 390
    const-string p1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 391
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 392
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 396
    const-string v0, "trashPubShape"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    const-string v0, "applyDarkDialogFrame"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p0, v0, v2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 399
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 400
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 401
    return-void
.end method

.method private static sizeOf(Ljava/io/File;)J
    .locals 6

    .line 228
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 229
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 230
    :cond_1
    nop

    .line 231
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 232
    if-eqz p0, :cond_2

    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    invoke-static {v4}, Ljp/melodyfiles/app/PluginTrashSupport;->sizeOf(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 233
    :cond_2
    return-wide v0

    .line 228
    :cond_3
    :goto_1
    return-wide v0
.end method

.method private static styleDialogButton(Landroid/widget/Button;Z)V
    .locals 3

    .line 852
    if-eqz p1, :cond_0

    const/high16 v0, 0x41800000    # 16.0f

    goto :goto_0

    .line 853
    :cond_0
    const/high16 v0, 0x41600000    # 14.0f

    .line 854
    :goto_0
    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 855
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 856
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 857
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 858
    const/4 v1, 0x1

    xor-int/2addr p1, v1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 859
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    .line 860
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setMaxLines(I)V

    .line 861
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 862
    const/16 p1, 0xa

    .line 863
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x2

    .line 862
    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/widget/Button;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 865
    return-void
.end method

.method public static styleDialogTitle(Landroid/widget/TextView;ZZ)V
    .locals 4

    .line 686
    if-nez p0, :cond_0

    return-void

    .line 687
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 688
    const/high16 v1, 0x42300000    # 44.0f

    mul-float v1, v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 689
    const/high16 v2, 0x41800000    # 16.0f

    mul-float v0, v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 690
    const v2, 0x800013

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 691
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 696
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 697
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 698
    invoke-virtual {p0, v0, v2, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 699
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setHeight(I)V

    .line 700
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 701
    invoke-static {p2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 702
    if-eqz p1, :cond_1

    const/high16 p2, 0x41900000    # 18.0f

    goto :goto_0

    .line 703
    :cond_1
    const/high16 p2, 0x41a00000    # 20.0f

    .line 702
    :goto_0
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 704
    if-eqz p1, :cond_2

    .line 705
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_1

    .line 706
    :cond_2
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 704
    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 707
    return-void
.end method

.method public static trashDir(Landroid/app/Activity;)Ljava/io/File;
    .locals 3

    .line 102
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "trashRoot"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 103
    instance-of v0, p0, Ljava/io/File;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/io/File;

    goto :goto_0

    .line 104
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p0

    .line 105
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v1, ".MelodyFilesTrash"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static underHomePanel(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 2

    .line 71
    const-string v0, "homePanel"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 72
    instance-of v0, p0, Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    .line 73
    :cond_0
    nop

    .line 74
    :goto_0
    if-eqz p1, :cond_3

    .line 75
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 76
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 77
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/view/View;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 78
    :goto_1
    goto :goto_0

    .line 79
    :cond_3
    return v1

    .line 72
    :cond_4
    :goto_2
    return v1
.end method

.method private static unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 116
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 117
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 118
    :cond_0
    nop

    .line 119
    nop

    .line 120
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 121
    if-lez v0, :cond_1

    .line 122
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    move-object p1, v1

    goto :goto_0

    .line 121
    :cond_1
    const-string v0, ""

    .line 125
    :goto_0
    const/4 v1, 0x1

    .line 126
    :goto_1
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 127
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 125
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public static usePermanentDialog(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 0

    .line 404
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->insideTrash(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method private static wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V
    .locals 4

    .line 465
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 466
    const/high16 v0, 0x41000000    # 8.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 467
    const v0, 0x800013

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 468
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 469
    invoke-virtual {p1, p2, p0, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 470
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 471
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const/4 p2, -0x2

    if-eqz p0, :cond_0

    .line 472
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 474
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    const/4 p3, 0x0

    if-eqz p0, :cond_1

    .line 477
    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object p0, p3

    .line 478
    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-eqz p0, :cond_5

    const/4 v2, 0x3

    if-ge v1, v2, :cond_5

    .line 479
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 480
    invoke-virtual {p0, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 481
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 482
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 484
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_2

    .line 486
    nop

    .line 487
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 489
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_4

    .line 492
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_2

    :cond_4
    move-object p0, p3

    .line 478
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 494
    :cond_5
    invoke-virtual {p1}, Landroid/widget/TextView;->requestLayout()V

    .line 495
    return-void
.end method

.method private static wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I
    .locals 5

    .line 434
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 435
    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 436
    :cond_0
    nop

    .line 438
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 439
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 440
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 443
    :cond_1
    const/4 p1, 0x0

    :goto_0
    goto :goto_1

    .line 442
    :catchall_0
    move-exception p1

    const/4 p1, 0x0

    .line 444
    :goto_1
    if-gtz p1, :cond_2

    .line 445
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 446
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const p1, 0x3f666666    # 0.9f

    mul-float p0, p0, p1

    .line 445
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 448
    :cond_2
    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p1, p3

    .line 449
    if-gtz p1, :cond_3

    return v1

    .line 450
    :cond_3
    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    .line 451
    nop

    .line 452
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, -0x1

    const-string v0, "\n"

    invoke-virtual {p2, v0, p3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p2

    array-length p3, p2

    const/4 v0, 0x0

    :goto_2
    if-ge v2, p3, :cond_4

    aget-object v3, p2, v2

    .line 453
    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 454
    int-to-float v4, p1

    div-float/2addr v3, v4

    float-to-double v3, v3

    .line 455
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 454
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v0, v3

    .line 452
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 457
    :cond_4
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 435
    :cond_5
    :goto_3
    return v1
.end method
