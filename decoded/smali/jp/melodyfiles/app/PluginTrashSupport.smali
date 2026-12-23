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

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 44
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic access$300()I
    .locals 1

    .line 44
    sget v0, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    return v0
.end method

.method static synthetic access$400(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 44
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static alignDialogChrome(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 4

    .line 710
    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 711
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 712
    if-nez v0, :cond_1

    return-void

    .line 713
    :cond_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v2, 0x6d663634

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 714
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 715
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$4;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$4;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 721
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$5;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$5;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 725
    :cond_2
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 727
    goto :goto_0

    .line 726
    :catchall_0
    move-exception p0

    .line 728
    :goto_0
    return-void

    .line 710
    :cond_3
    :goto_1
    return-void
.end method

.method private static alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 17

    .line 1130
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

    .line 1131
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    .line 1132
    if-nez v5, :cond_1

    return-void

    .line 1135
    :cond_1
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->pinButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1136
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "darkMode"

    invoke-static {v0, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 1142
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v8, "materialMode"

    .line 1143
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 1142
    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 1144
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    .line 1145
    const/high16 v9, 0x42300000    # 44.0f

    mul-float v10, v8, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 1146
    const/high16 v11, 0x41800000    # 16.0f

    mul-float v12, v8, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 1147
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result v13

    .line 1148
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result v14

    .line 1149
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v15

    .line 1150
    instance-of v9, v15, Landroid/widget/TextView;

    const/16 v16, 0x0

    const/4 v11, 0x0

    if-eqz v9, :cond_8

    .line 1151
    check-cast v15, Landroid/widget/TextView;

    .line 1152
    invoke-static {v15, v7, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogTitle(Landroid/widget/TextView;ZZ)V

    .line 1153
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/View;

    if-eqz v6, :cond_2

    .line 1154
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object/from16 v6, v16

    .line 1155
    :goto_0
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 1156
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1157
    instance-of v9, v6, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_3

    move-object v9, v6

    check-cast v9, Landroid/widget/LinearLayout;

    .line 1159
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v9

    if-nez v9, :cond_3

    .line 1161
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v9, v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v9, :cond_3

    .line 1169
    nop

    .line 1171
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1172
    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 1173
    const/high16 v11, 0x3f800000    # 1.0f

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1174
    const/4 v11, 0x0

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1175
    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1176
    goto :goto_1

    .line 1177
    :cond_3
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v11, -0x1

    iput v11, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1180
    :goto_1
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1183
    :cond_4
    const-string v9, "icon"

    invoke-static {v0, v1, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 1184
    if-eqz v9, :cond_6

    .line 1185
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v11

    if-eqz v11, :cond_6

    .line 1186
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :cond_6

    .line 1187
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    const/4 v15, 0x0

    iput v15, v11, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1188
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_5

    .line 1190
    nop

    .line 1192
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1193
    const/4 v15, 0x0

    iput v15, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1194
    iput v15, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1196
    :cond_5
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1197
    const/4 v11, 0x0

    invoke-virtual {v9, v11, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 1203
    :cond_6
    invoke-static {v6, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1204
    if-eqz v6, :cond_7

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 1205
    :cond_7
    if-eqz v6, :cond_8

    .line 1206
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_8

    .line 1207
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 1208
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1209
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_8

    .line 1210
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v9, v10, :cond_8

    .line 1212
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v11, -0x2

    iput v11, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1214
    nop

    .line 1215
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1214
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1219
    :cond_8
    const-string v6, "message"

    invoke-static {v0, v1, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 1220
    instance-of v9, v6, Landroid/widget/TextView;

    const/4 v11, 0x2

    if-eqz v9, :cond_10

    .line 1221
    check-cast v6, Landroid/widget/TextView;

    .line 1222
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 1223
    const v15, 0x800013

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1224
    const/4 v15, 0x0

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1225
    invoke-virtual {v6, v12, v15, v12, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1226
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1227
    if-eqz v7, :cond_9

    const/high16 v13, 0x41600000    # 14.0f

    goto :goto_2

    :cond_9
    const/high16 v13, 0x41800000    # 16.0f

    :goto_2
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1228
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 1229
    invoke-static {v0, v1, v6, v12}, Ljp/melodyfiles/app/PluginTrashSupport;->wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I

    move-result v13

    .line 1236
    if-gt v13, v11, :cond_f

    if-eqz v9, :cond_a

    .line 1237
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    const/16 v15, 0x50

    if-le v9, v15, :cond_a

    goto/16 :goto_6

    .line 1241
    :cond_a
    const/4 v9, 0x1

    if-gt v13, v9, :cond_b

    const/high16 v9, 0x42300000    # 44.0f

    goto :goto_3

    :cond_b
    int-to-float v9, v13

    const/high16 v12, 0x41a00000    # 20.0f

    mul-float v9, v9, v12

    const/high16 v12, 0x41800000    # 16.0f

    add-float/2addr v9, v12

    :goto_3
    mul-float v9, v9, v8

    .line 1240
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 1243
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setHeight(I)V

    .line 1244
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    if-eqz v12, :cond_c

    .line 1245
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v9, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1246
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1248
    :cond_c
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v12

    instance-of v12, v12, Landroid/view/View;

    if-eqz v12, :cond_d

    .line 1249
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_4

    :cond_d
    move-object/from16 v6, v16

    .line 1250
    :goto_4
    if-eqz v6, :cond_10

    .line 1251
    const/4 v12, 0x0

    invoke-virtual {v6, v12, v12, v12, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 1252
    invoke-virtual {v6, v12}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1253
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    if-eqz v12, :cond_10

    .line 1254
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v9, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1255
    nop

    .line 1256
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1255
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1257
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_e

    .line 1258
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_5

    :cond_e
    move-object/from16 v6, v16

    .line 1259
    :goto_5
    if-eqz v6, :cond_10

    .line 1260
    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 1261
    invoke-virtual {v6, v9}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1262
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_10

    .line 1263
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v12, -0x2

    iput v12, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1265
    nop

    .line 1266
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1265
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    .line 1238
    :cond_f
    :goto_6
    invoke-static {v0, v6, v12, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V

    .line 1273
    :cond_10
    :goto_7
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v6

    .line 1274
    if-eqz v6, :cond_11

    .line 1275
    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 1276
    invoke-virtual {v6, v9}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 1279
    new-instance v9, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v9, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v6, v9}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1281
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 1287
    :cond_11
    const/4 v6, 0x3

    new-array v8, v6, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v4, v8, v9

    const-string v9, "contentPanel"

    const/4 v12, 0x1

    aput-object v9, v8, v12

    aput-object v3, v8, v11

    .line 1289
    const/4 v9, 0x0

    :goto_8
    if-ge v9, v6, :cond_18

    aget-object v12, v8, v9

    .line 1290
    invoke-static {v0, v1, v12}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v13

    .line 1291
    if-nez v13, :cond_12

    goto :goto_9

    .line 1292
    :cond_12
    const/4 v15, 0x0

    invoke-virtual {v13, v15, v15, v15, v15}, Landroid/view/View;->setPadding(IIII)V

    .line 1293
    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    instance-of v15, v15, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v15, :cond_15

    .line 1295
    nop

    .line 1297
    invoke-virtual {v13}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    check-cast v15, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1298
    const/4 v11, 0x0

    iput v11, v15, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1299
    iput v11, v15, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1300
    iput v11, v15, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1301
    iput v11, v15, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1302
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_13

    .line 1303
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 1304
    :cond_13
    iput v10, v15, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1305
    :cond_14
    invoke-virtual {v13, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1307
    :cond_15
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_16

    .line 1308
    invoke-virtual {v4, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_17

    .line 1309
    :cond_16
    invoke-virtual {v13, v10}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1289
    :cond_17
    :goto_9
    add-int/lit8 v9, v9, 0x1

    const/4 v11, 0x2

    goto :goto_8

    .line 1313
    :cond_18
    const-string v3, "parentPanel"

    invoke-static {v0, v1, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1314
    if-eqz v3, :cond_19

    .line 1315
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1316
    invoke-virtual {v3, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1317
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_19

    .line 1319
    nop

    .line 1321
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1322
    const/4 v8, 0x0

    iput v8, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1323
    iput v8, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1324
    iput v8, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1325
    iput v8, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1326
    const/4 v8, -0x2

    iput v8, v4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1327
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1334
    :cond_19
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1a

    .line 1335
    const-string v2, "customPanel"

    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1336
    if-eqz v2, :cond_1a

    .line 1337
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1338
    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1339
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_1a

    .line 1341
    nop

    .line 1343
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1344
    const/4 v4, 0x0

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1345
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1346
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1347
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1348
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1352
    :cond_1a
    new-array v2, v6, [I

    const/4 v3, -0x1

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, -0x3

    const/4 v4, 0x1

    aput v3, v2, v4

    const/4 v3, 0x2

    const/4 v4, -0x2

    aput v4, v2, v3

    .line 1355
    nop

    .line 1356
    move-object/from16 v3, v16

    const/4 v11, 0x0

    :goto_a
    if-ge v11, v6, :cond_1e

    aget v4, v2, v11

    .line 1357
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v4

    .line 1358
    if-nez v4, :cond_1b

    goto :goto_b

    .line 1359
    :cond_1b
    if-nez v3, :cond_1c

    move-object v3, v4

    .line 1360
    :cond_1c
    invoke-static {v4, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogButton(Landroid/widget/Button;Z)V

    .line 1364
    invoke-virtual {v4}, Landroid/widget/Button;->getPaddingLeft()I

    move-result v8

    .line 1365
    invoke-virtual {v4}, Landroid/widget/Button;->getPaddingRight()I

    move-result v9

    .line 1364
    const/4 v12, 0x0

    invoke-virtual {v4, v8, v12, v9, v12}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1366
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 1367
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setMinWidth(I)V

    .line 1368
    invoke-virtual {v4, v12}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 1369
    invoke-virtual {v4, v10}, Landroid/widget/Button;->setHeight(I)V

    .line 1370
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    if-eqz v8, :cond_1d

    .line 1371
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    iput v10, v8, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1372
    invoke-virtual {v4}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1356
    :cond_1d
    :goto_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_a

    .line 1379
    :cond_1e
    if-eqz v3, :cond_20

    .line 1380
    invoke-virtual {v3}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_1f

    .line 1381
    invoke-virtual {v3}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/view/View;

    goto :goto_c

    :cond_1f
    nop

    :goto_c
    move-object/from16 v2, v16

    .line 1382
    invoke-static {v2, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1383
    if-eqz v2, :cond_20

    .line 1384
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_20

    .line 1385
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 1386
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1387
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_20

    .line 1388
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v3, v10, :cond_20

    .line 1390
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v4, -0x2

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1392
    nop

    .line 1393
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 1392
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1397
    :cond_20
    const-string v2, "materialTitleDivider"

    invoke-static {v0, v5, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1399
    const-string v2, "materialButtonDivider"

    invoke-static {v0, v5, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1404
    nop

    .line 1405
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1406
    if-eqz v2, :cond_21

    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v4, -0x2

    if-eq v3, v4, :cond_21

    .line 1409
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {v3, v2, v4}, Landroid/view/Window;->setLayout(II)V

    .line 1412
    :cond_21
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->compensateButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1413
    invoke-virtual {v5}, Landroid/view/View;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1415
    goto :goto_d

    .line 1414
    :catchall_0
    move-exception v0

    .line 1416
    :goto_d
    return-void
.end method

.method private static alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 10

    .line 498
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 499
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 500
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "message"

    const-string v5, "id"

    const-string v6, "android"

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 502
    const/4 v4, 0x0

    if-nez v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 503
    :goto_0
    instance-of v5, v3, Landroid/widget/TextView;

    if-nez v5, :cond_1

    return-void

    .line 504
    :cond_1
    check-cast v3, Landroid/widget/TextView;

    .line 505
    invoke-static {p0, p1, v3, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I

    move-result v5

    .line 506
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 507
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

    .line 522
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

    .line 521
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 523
    const v0, 0x800013

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 524
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 525
    invoke-virtual {v3, v2, v0, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 526
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setHeight(I)V

    .line 527
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 528
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 529
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 530
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    :cond_4
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_5

    .line 533
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_2

    :cond_5
    move-object v1, v4

    .line 534
    :goto_2
    if-eqz v1, :cond_8

    .line 535
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 536
    invoke-virtual {v1, p0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 537
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 538
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 539
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    :cond_6
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    if-eqz p0, :cond_7

    .line 542
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move-object v4, p0

    check-cast v4, Landroid/view/View;

    :cond_7
    nop

    .line 543
    if-eqz v4, :cond_8

    .line 544
    invoke-virtual {v4, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 545
    invoke-virtual {v4, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 546
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 547
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput v9, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 549
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 553
    :cond_8
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 554
    nop

    .line 555
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 556
    if-eqz p0, :cond_9

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_9

    .line 557
    iput v9, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 558
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 561
    :cond_9
    invoke-virtual {v3}, Landroid/widget/TextView;->requestLayout()V

    .line 563
    goto :goto_4

    .line 508
    :cond_a
    :goto_3
    mul-float v0, v0, v8

    .line 509
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 508
    invoke-static {p0, v3, v2, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V

    .line 510
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 511
    nop

    .line 512
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 513
    if-eqz p0, :cond_b

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_b

    .line 514
    iput v9, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 516
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 519
    :cond_b
    return-void

    .line 562
    :catchall_0
    move-exception p0

    .line 564
    :goto_4
    return-void
.end method

.method public static alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 4

    .line 1421
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChrome(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1423
    :try_start_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1426
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 1427
    if-eqz v0, :cond_0

    .line 1428
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$6;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$6;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 1432
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1434
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1435
    :goto_0
    if-eqz v0, :cond_2

    .line 1436
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$7;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$7;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1442
    :cond_2
    :goto_1
    goto :goto_2

    .line 1441
    :catchall_0
    move-exception p0

    .line 1443
    :goto_2
    return-void
.end method

.method private static alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 14

    .line 568
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 569
    if-nez v0, :cond_0

    .line 570
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 571
    return-void

    .line 573
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 574
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, p0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 575
    const/high16 v3, 0x41200000    # 10.0f

    mul-float v3, v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 576
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 577
    nop

    .line 578
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v8

    if-ge v6, v8, :cond_7

    .line 579
    invoke-virtual {v0, v6}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 580
    instance-of v9, v8, Landroid/widget/TextView;

    if-nez v9, :cond_1

    goto :goto_3

    .line 581
    :cond_1
    check-cast v8, Landroid/widget/TextView;

    .line 582
    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 583
    nop

    .line 584
    const/16 v10, 0xa

    if-eqz v9, :cond_3

    .line 585
    const/4 v11, 0x0

    const/4 v12, 0x1

    :goto_1
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-ge v11, v13, :cond_4

    .line 586
    invoke-interface {v9, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    if-ne v13, v10, :cond_2

    add-int/lit8 v12, v12, 0x1

    .line 585
    :cond_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 584
    :cond_3
    const/4 v12, 0x1

    .line 593
    :cond_4
    if-gt v12, v4, :cond_5

    const/high16 v9, 0x42300000    # 44.0f

    goto :goto_2

    :cond_5
    const/high16 v9, 0x41c00000    # 24.0f

    int-to-float v11, v12

    const/high16 v12, 0x41a00000    # 20.0f

    mul-float v11, v11, v12

    add-float/2addr v9, v11

    .line 594
    :goto_2
    mul-float v9, v9, p0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 595
    add-int/lit8 v11, v9, 0x1

    add-int/2addr v7, v11

    .line 596
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 597
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 598
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 599
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 600
    const v10, 0x800013

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 601
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 602
    invoke-virtual {v8, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 603
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 604
    invoke-virtual {v8}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    .line 605
    if-eqz v10, :cond_6

    .line 606
    iput v9, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 607
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 578
    :cond_6
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 614
    :cond_7
    if-lez v7, :cond_8

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 615
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput v7, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 616
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 618
    :cond_8
    invoke-virtual {v0}, Landroid/widget/ListView;->requestLayout()V

    .line 619
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 620
    nop

    .line 621
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 622
    if-eqz p0, :cond_9

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_9

    .line 623
    const/4 v0, -0x2

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 624
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 628
    :cond_9
    goto :goto_4

    .line 627
    :catchall_0
    move-exception p0

    .line 629
    :goto_4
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

    .line 49
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 50
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 51
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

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

.method private static caption(Landroid/app/Activity;)Ljava/lang/String;
    .locals 7

    .line 234
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    .line 235
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 236
    :goto_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    array-length v0, v0

    .line 237
    :goto_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->sizeOf(Ljava/io/File;)J

    move-result-wide v2

    .line 239
    const-wide/32 v4, 0x40000000

    const/4 p0, 0x1

    cmp-long v6, v2, v4

    if-ltz v6, :cond_2

    .line 240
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

    .line 241
    :cond_2
    const-wide/32 v4, 0x100000

    cmp-long v6, v2, v4

    if-ltz v6, :cond_3

    .line 242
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

    .line 243
    :cond_3
    const-wide/16 v4, 0x400

    cmp-long v6, v2, v4

    if-ltz v6, :cond_4

    .line 244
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

    .line 245
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " B"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 246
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

    .line 697
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 698
    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 699
    invoke-static {p2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 700
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 701
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p0, p0, p2

    .line 703
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p2, 0x1

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p2, -0x1

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 701
    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 704
    return-object v0
.end method

.method public static chromeDividerColor(Z)I
    .locals 0

    .line 658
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

    .line 662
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

    .line 1070
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1071
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 1072
    const-string v1, "buttonPanel"

    invoke-static {p0, p1, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1073
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    .line 1074
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 1076
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 1077
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 1078
    const/high16 v2, 0x42300000    # 44.0f

    mul-float p0, p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1079
    const v2, 0x6d663635

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 1081
    instance-of v4, v3, Ljava/lang/Integer;

    const/4 v5, 0x3

    if-eqz v4, :cond_2

    .line 1082
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 1084
    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 1085
    if-gt v3, p0, :cond_3

    return-void

    .line 1086
    :cond_3
    sub-int/2addr v3, p0

    sub-int v3, p0, v3

    .line 1092
    mul-int/lit8 p0, p0, 0x3

    div-int/lit8 p0, p0, 0x4

    if-ge v3, p0, :cond_4

    return-void

    .line 1093
    :cond_4
    nop

    .line 1094
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 1093
    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move p0, v3

    .line 1099
    :goto_0
    nop

    .line 1100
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

    .line 1103
    const/4 v2, 0x0

    :goto_1
    const/4 v4, 0x0

    if-ge v2, v5, :cond_6

    aget v6, v0, v2

    .line 1104
    invoke-virtual {p1, v6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v6

    .line 1105
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v7, v7, Landroid/view/View;

    if-eqz v7, :cond_5

    .line 1106
    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 1107
    goto :goto_2

    .line 1103
    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    move-object p1, v4

    .line 1110
    :goto_2
    if-nez p1, :cond_7

    move-object p1, v1

    .line 1111
    :cond_7
    :goto_3
    if-eqz p1, :cond_b

    .line 1112
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 1113
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 1112
    invoke-virtual {p1, v0, v3, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1114
    invoke-virtual {p1, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1115
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 1116
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1117
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1119
    :cond_8
    if-ne p1, v1, :cond_9

    goto :goto_4

    .line 1120
    :cond_9
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_a

    .line 1121
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_a
    move-object p1, v4

    goto :goto_3

    .line 1124
    :cond_b
    :goto_4
    goto :goto_6

    .line 1075
    :cond_c
    :goto_5
    return-void

    .line 1123
    :catchall_0
    move-exception p0

    .line 1125
    :goto_6
    return-void
.end method

.method private static copyTree(Ljava/io/File;Ljava/io/File;)Z
    .locals 7

    .line 131
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 132
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 133
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 134
    if-eqz p0, :cond_2

    .line 135
    array-length v1, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 136
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->copyTree(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_1

    return v0

    .line 135
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 139
    :cond_2
    return v2

    .line 141
    :cond_3
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 143
    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 145
    const/high16 v4, 0x10000

    :try_start_2
    new-array v4, v4, [B

    .line 147
    :goto_1
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 148
    :cond_4
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 149
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 150
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 151
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/io/File;->setLastModified(J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 152
    return v2

    .line 149
    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 150
    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 153
    :catchall_2
    move-exception p0

    .line 154
    return v0
.end method

.method public static deleteToTrash(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 1

    .line 184
    :try_start_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteToTrashInner(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 185
    :catchall_0
    move-exception p1

    .line 186
    const/4 p1, 0x1

    const-string v0, "\u30b4\u30df\u7bb1\u3078\u79fb\u305b\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u5143\u306e\u30d5\u30a1\u30a4\u30eb\u306f\u6d88\u3057\u3066\u3044\u307e\u305b\u3093"

    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 187
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 188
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

    .line 193
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 194
    :cond_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->insideTrash(Landroid/app/Activity;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 195
    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    move-result p0

    .line 196
    return p0

    .line 198
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v1

    .line 199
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

    .line 200
    :cond_3
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 201
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_4

    const-string v2, ""

    goto :goto_1

    .line 202
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 203
    :goto_1
    invoke-static {p1, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->moveTree(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 204
    nop

    .line 205
    const-string p1, "trash_meta"

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 206
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 207
    const/4 p0, 0x1

    return p0

    .line 203
    :cond_5
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "move"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 193
    :cond_6
    :goto_2
    return v0
.end method

.method private static deleteTree(Ljava/io/File;)Z
    .locals 4

    .line 159
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 160
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 161
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 162
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 164
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    .line 159
    :cond_2
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 4

    .line 80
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

    .line 81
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

    .line 96
    const/4 p0, 0x1

    return p0
.end method

.method private static ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V
    .locals 11

    .line 738
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 739
    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 744
    invoke-virtual {v0, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 745
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 746
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 747
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 748
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 749
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 751
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p0, p0, p2

    .line 752
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 751
    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 753
    nop

    .line 754
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 753
    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 756
    :cond_0
    return-void

    .line 760
    :cond_1
    const/4 v0, 0x0

    .line 761
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    .line 763
    invoke-virtual {v4, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 764
    :goto_0
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    const-string v5, "buttonPanel"

    const-string v6, "topPanel"

    const-string v7, "android"

    const-string v8, "id"

    if-nez p1, :cond_4

    .line 765
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 766
    instance-of v9, p1, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_2

    move-object v9, p1

    check-cast v9, Landroid/widget/LinearLayout;

    .line 767
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v10

    if-ne v10, v3, :cond_2

    .line 769
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    .line 770
    invoke-virtual {v10, v6, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 769
    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 772
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    .line 773
    invoke-virtual {v10, v5, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 772
    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 775
    nop

    .line 776
    move-object v0, v9

    goto :goto_2

    .line 778
    :cond_2
    instance-of v5, p1, Landroid/view/ViewGroup;

    if-eqz v5, :cond_3

    .line 779
    check-cast p1, Landroid/view/ViewGroup;

    .line 780
    const/4 v5, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_3

    .line 781
    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 780
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 783
    :cond_3
    goto :goto_0

    .line 784
    :cond_4
    :goto_2
    if-nez v0, :cond_5

    return-void

    .line 785
    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v6, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 787
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 789
    nop

    .line 790
    const/4 v5, 0x0

    :goto_3
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_8

    .line 791
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 792
    const-string v7, "materialTitleDivider"

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 793
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v7

    if-ne v7, p1, :cond_6

    add-int/lit8 v1, v5, 0x1

    .line 794
    :cond_6
    const-string v7, "materialButtonDivider"

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 795
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v6

    if-ne v6, v4, :cond_7

    move v1, v5

    .line 790
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 797
    :cond_8
    if-gez v1, :cond_9

    return-void

    .line 798
    :cond_9
    invoke-static {v3}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result p1

    if-ne p3, p1, :cond_a

    const/4 v2, 0x1

    .line 799
    :cond_a
    invoke-static {p0, p2, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDivider(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 800
    return-void
.end method

.method private static findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 732
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "id"

    const-string v1, "android"

    invoke-virtual {p0, p2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 733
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

.method private static insideTrash(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 2

    .line 107
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 108
    :cond_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 110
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

    .line 84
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

    .line 85
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v5

    .line 84
    const-string v2, "label"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 86
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 87
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 88
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 90
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 91
    return-object v0
.end method

.method private static moveTree(Ljava/io/File;Ljava/io/File;)Z
    .locals 1

    .line 168
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 169
    :cond_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->copyTree(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 170
    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    .line 171
    const/4 p0, 0x0

    return p0

    .line 173
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static navBackdrop(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 1458
    :try_start_0
    const-string v0, "browseRoot"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1459
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 1460
    :cond_0
    check-cast v0, Landroid/view/View;

    .line 1462
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1463
    instance-of v1, p1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_1

    .line 1464
    check-cast p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p1

    goto :goto_0

    .line 1466
    :cond_1
    const-string p1, "darkMode"

    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1467
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1468
    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 1470
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1471
    sget p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    .line 1472
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$8;

    invoke-direct {v1, p1, p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport$8;-><init>(ILandroid/app/Activity;Landroid/view/View;)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1481
    goto :goto_2

    .line 1459
    :cond_3
    :goto_1
    return-void

    .line 1480
    :catchall_0
    move-exception p0

    .line 1482
    :goto_2
    return-void
.end method

.method public static openCategory(Landroid/app/Activity;)V
    .locals 6

    .line 212
    :try_start_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 216
    :cond_0
    const-string v1, "homeEntryDir"

    invoke-static {p0, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 219
    const-string v1, "pendingNavAnim"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p0, v1, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 220
    const-string v1, "openDir"

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/io/File;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    invoke-static {p0, v1, v3, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    const-string v0, "\u3054\u307f\u7bb1"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 222
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 223
    return-void
.end method

.method private static pinButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 22

    .line 862
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "parentPanel"

    const-string v0, "android"

    const-string v4, "id"

    const-string v5, "buttonPanel"

    :try_start_0
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "materialMode"

    .line 863
    invoke-static {v1, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 862
    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 864
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    .line 865
    const/high16 v8, 0x42300000    # 44.0f

    mul-float v8, v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 866
    const/high16 v9, 0x41800000    # 16.0f

    mul-float v9, v9, v7

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 867
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v5, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 869
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v3, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 871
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

    .line 883
    nop

    .line 884
    nop

    .line 885
    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v0, v11, :cond_2

    aget v14, v12, v0

    .line 886
    invoke-virtual {v2, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v14

    .line 887
    if-eqz v14, :cond_1

    .line 888
    invoke-virtual {v14}, Landroid/widget/Button;->getVisibility()I

    move-result v17

    if-eqz v17, :cond_0

    .line 889
    goto :goto_1

    .line 890
    :cond_0
    add-int/lit8 v15, v15, 0x1

    .line 891
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v17

    if-eqz v17, :cond_1

    .line 892
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-interface {v14}, Ljava/lang/CharSequence;->length()I

    .line 885
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    const/4 v14, 0x1

    goto :goto_0

    .line 901
    :cond_2
    nop

    .line 902
    if-lt v15, v11, :cond_3

    .line 903
    const/high16 v0, 0x40800000    # 4.0f

    mul-float v7, v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 904
    :cond_3
    const/4 v7, 0x0

    :goto_2
    const/4 v0, 0x0

    if-ge v7, v11, :cond_f

    aget v14, v12, v7

    .line 905
    invoke-virtual {v2, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v14

    .line 906
    if-nez v14, :cond_4

    move/from16 v20, v4

    move/from16 v21, v6

    const/4 v4, 0x1

    goto/16 :goto_a

    .line 907
    :cond_4
    invoke-static {v14, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogButton(Landroid/widget/Button;Z)V

    .line 908
    invoke-virtual {v14, v9, v13, v9, v13}, Landroid/widget/Button;->setPadding(IIII)V

    .line 909
    invoke-virtual {v14, v13}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 910
    invoke-virtual {v14, v13}, Landroid/widget/Button;->setMinWidth(I)V

    .line 911
    invoke-virtual {v14, v13}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 912
    invoke-virtual {v14, v8}, Landroid/widget/Button;->setHeight(I)V

    .line 913
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v18

    if-eqz v18, :cond_8

    .line 914
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v8, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 915
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_5

    .line 917
    nop

    .line 919
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 920
    iput v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 921
    iput v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 923
    :cond_5
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v11, :cond_7

    .line 925
    nop

    .line 927
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/widget/LinearLayout$LayoutParams;

    .line 928
    const/4 v13, 0x3

    if-lt v15, v13, :cond_6

    .line 936
    const/4 v13, 0x0

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 937
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 938
    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 939
    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_3

    .line 941
    :cond_6
    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 943
    :goto_3
    const/16 v13, 0x10

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 945
    :cond_7
    invoke-virtual {v14}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 947
    :cond_8
    invoke-virtual {v14}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_9

    .line 948
    invoke-virtual {v14}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_4

    :cond_9
    const/4 v0, 0x0

    :goto_4
    move-object v11, v0

    .line 949
    :goto_5
    if-eqz v11, :cond_e

    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v0

    if-eq v0, v4, :cond_e

    .line 950
    invoke-static {v11, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 951
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Landroid/view/View;->setMinimumHeight(I)V

    .line 955
    instance-of v0, v11, Landroid/view/ViewGroup;

    if-eqz v0, :cond_a

    .line 956
    move-object v0, v11

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v13}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    .line 957
    move-object v0, v11

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, v13}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    .line 959
    :cond_a
    instance-of v0, v11, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_b

    .line 960
    move-object v13, v11

    check-cast v13, Landroid/widget/LinearLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 964
    nop

    .line 965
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

    .line 968
    const/4 v4, 0x1

    :try_start_4
    new-array v6, v4, [Ljava/lang/Object;

    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v16, 0x0

    aput-object v14, v6, v16

    invoke-virtual {v0, v13, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 970
    goto :goto_7

    .line 969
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

    .line 971
    :goto_7
    const/4 v6, 0x0

    :try_start_5
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 973
    nop

    .line 974
    invoke-virtual {v13}, Landroid/widget/LinearLayout;->getGravity()I

    move-result v0

    and-int/lit8 v0, v0, 0x7

    const/16 v6, 0x10

    or-int/2addr v0, v6

    .line 973
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_8

    .line 959
    :cond_b
    move/from16 v20, v4

    move/from16 v21, v6

    const/4 v4, 0x1

    const/16 v6, 0x10

    .line 977
    :goto_8
    invoke-virtual {v11}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, v10, :cond_c

    goto :goto_a

    .line 978
    :cond_c
    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_d

    .line 979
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

    .line 949
    :cond_e
    move/from16 v20, v4

    move/from16 v21, v6

    const/4 v4, 0x1

    .line 904
    :goto_a
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v20

    move/from16 v6, v21

    const/4 v11, 0x3

    const/4 v13, 0x0

    goto/16 :goto_2

    .line 982
    :cond_f
    const/4 v4, 0x3

    if-lt v15, v4, :cond_16

    .line 985
    const/4 v6, 0x0

    :goto_b
    if-ge v6, v4, :cond_16

    aget v7, v12, v6

    .line 986
    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v7

    .line 987
    if-eqz v7, :cond_15

    .line 988
    invoke-virtual {v7}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/ViewGroup;

    if-nez v9, :cond_10

    .line 989
    goto :goto_e

    .line 990
    :cond_10
    invoke-virtual {v7}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 991
    const/4 v6, 0x0

    :goto_c
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-ge v6, v7, :cond_14

    .line 992
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 993
    instance-of v9, v7, Landroid/widget/Button;

    if-eqz v9, :cond_11

    .line 994
    goto :goto_d

    .line 995
    :cond_11
    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    .line 996
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_13

    .line 997
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v10, 0x0

    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 998
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v9, v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v9, :cond_12

    .line 1000
    nop

    .line 1001
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1004
    :cond_12
    nop

    .line 1005
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1004
    invoke-virtual {v7, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 991
    :cond_13
    :goto_d
    add-int/lit8 v6, v6, 0x1

    goto :goto_c

    .line 1008
    :cond_14
    goto :goto_f

    .line 985
    :cond_15
    :goto_e
    add-int/lit8 v6, v6, 0x1

    goto :goto_b

    .line 1011
    :cond_16
    :goto_f
    invoke-static {v1, v2, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1012
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1013
    if-eqz v0, :cond_17

    .line 1014
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1018
    :cond_17
    move-object v4, v0

    .line 1019
    :goto_10
    if-eqz v4, :cond_1b

    .line 1020
    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    .line 1021
    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    .line 1020
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 1022
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_19

    .line 1024
    nop

    .line 1026
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1027
    if-eq v4, v0, :cond_18

    .line 1028
    const/4 v6, 0x0

    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1029
    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1031
    :cond_18
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1033
    :cond_19
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_1a

    .line 1034
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_10

    :cond_1a
    const/4 v4, 0x0

    goto :goto_10

    .line 1036
    :cond_1b
    invoke-static {v1, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1037
    if-eqz v0, :cond_1c

    .line 1038
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 1039
    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1040
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1c

    .line 1041
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v3, -0x2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1043
    nop

    .line 1044
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1043
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1047
    :cond_1c
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1d

    .line 1048
    nop

    .line 1049
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1050
    if-eqz v0, :cond_1d

    .line 1051
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    invoke-virtual {v1, v0, v2}, Landroid/view/Window;->setLayout(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1056
    :cond_1d
    goto :goto_11

    .line 1055
    :catchall_3
    move-exception v0

    .line 1057
    :goto_11
    return-void
.end method

.method private static pinRow(Landroid/view/View;I)V
    .locals 3

    .line 806
    if-nez p0, :cond_0

    return-void

    .line 807
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 808
    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 809
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 810
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 811
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_1

    .line 813
    nop

    .line 815
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 816
    iput v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 817
    iput v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 823
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p1, :cond_2

    .line 825
    nop

    .line 826
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 828
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 830
    :cond_3
    return-void
.end method

.method public static refreshHomeTile(Landroid/app/Activity;)V
    .locals 13

    .line 255
    const-string v0, "\u3054\u307f\u7bb1"

    :try_start_0
    const-string v1, "tileCaptions"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 256
    instance-of v2, v1, Ljava/util/Map;

    if-nez v2, :cond_0

    return-void

    .line 257
    :cond_0
    check-cast v1, Ljava/util/Map;

    .line 258
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 259
    instance-of v3, v2, Landroid/widget/TextView;

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 260
    move-object v3, v2

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 261
    if-eqz v3, :cond_2

    invoke-static {p0, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->underHomePanel(Landroid/app/Activity;Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 262
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 263
    check-cast v2, Landroid/widget/TextView;

    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->caption(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 265
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/widget/LinearLayout;

    if-eqz p0, :cond_1

    .line 266
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    .line 267
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 268
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 269
    invoke-virtual {p0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 272
    :cond_1
    return-void

    .line 276
    :cond_2
    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    :cond_3
    const-string v2, "\u30ea\u30e2\u30fc\u30c8"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 279
    instance-of v3, v2, Landroid/widget/TextView;

    if-nez v3, :cond_4

    return-void

    .line 280
    :cond_4
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 281
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-nez v3, :cond_5

    return-void

    .line 282
    :cond_5
    check-cast v2, Landroid/widget/LinearLayout;

    .line 283
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/LinearLayout;

    if-nez v3, :cond_6

    return-void

    .line 284
    :cond_6
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 286
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 287
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 288
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getGravity()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 289
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v7

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v8

    .line 290
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v9

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v10

    .line 289
    invoke-virtual {v5, v7, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 291
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 292
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 293
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 295
    :cond_7
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 296
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const-string v9, "ic_tile_trash"

    const-string v10, "drawable"

    .line 297
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 296
    invoke-virtual {v8, v9, v10, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 298
    if-eqz v8, :cond_8

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 299
    :cond_8
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2a

    invoke-static {p0, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {p0, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    nop

    .line 302
    const v7, -0x555556

    .line 303
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/4 v9, -0x1

    if-le v8, v6, :cond_9

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/TextView;

    if-eqz v8, :cond_9

    .line 304
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v8

    goto :goto_0

    .line 305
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

    .line 306
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v7

    .line 307
    :cond_a
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v0, v2, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 308
    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 309
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 312
    const/4 v12, 0x5

    invoke-static {p0, v12}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 313
    invoke-virtual {v5, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->caption(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {p0, v2, v10, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 315
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 316
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 317
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    new-instance v0, Ljp/melodyfiles/app/PluginTrashSupport$1;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/PluginTrashSupport$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 325
    const/4 v0, 0x3

    :try_start_1
    const-string v1, "jp.melodyfiles.app.MainActivity$DrawerListener"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 327
    new-array v2, v0, [Ljava/lang/Class;

    .line 328
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v2, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v2, v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v2, v11

    .line 327
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 329
    invoke-virtual {v1, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 330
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

    .line 331
    instance-of v2, v1, Landroid/view/View$OnTouchListener;

    if-eqz v2, :cond_b

    .line 332
    check-cast v1, Landroid/view/View$OnTouchListener;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 333
    :catchall_0
    move-exception v1

    :cond_b
    :goto_1
    nop

    .line 335
    :try_start_2
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 337
    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result p0

    .line 338
    invoke-virtual {v1, p0, p0, p0, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 339
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 341
    :catchall_1
    move-exception p0

    :goto_2
    nop

    .line 342
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 63
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 64
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 65
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 66
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 67
    return-void
.end method

.method public static showPermanentDelete(Landroid/app/Activity;Ljava/io/File;)V
    .locals 5

    .line 348
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 349
    const-string v1, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d\u3092\u5b8c\u5168\u306b\u524a\u9664\u3057\u307e\u3059\u304b\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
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

    .line 350
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 352
    const-string v1, "\u524a\u9664"

    new-instance v2, Ljp/melodyfiles/app/PluginTrashSupport$2;

    invoke-direct {v2, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$2;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 359
    const-string p1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 360
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 361
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 365
    const-string v0, "trashPubShape"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    const-string v0, "applyDarkDialogFrame"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p0, v0, v2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 369
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 370
    return-void
.end method

.method public static showPermanentDeleteList(Landroid/app/Activity;Ljava/util/List;)V
    .locals 5

    .line 374
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 375
    const-string v1, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 376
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

    .line 377
    const-string v1, "\u524a\u9664"

    new-instance v2, Ljp/melodyfiles/app/PluginTrashSupport$3;

    invoke-direct {v2, p1, p0}, Ljp/melodyfiles/app/PluginTrashSupport$3;-><init>(Ljava/util/List;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 388
    const-string p1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 389
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 390
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 394
    const-string v0, "trashPubShape"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    const-string v0, "applyDarkDialogFrame"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p0, v0, v2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 398
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 399
    return-void
.end method

.method private static sizeOf(Ljava/io/File;)J
    .locals 6

    .line 226
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 227
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 228
    :cond_1
    nop

    .line 229
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 230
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

    .line 231
    :cond_2
    return-wide v0

    .line 226
    :cond_3
    :goto_1
    return-wide v0
.end method

.method private static styleDialogButton(Landroid/widget/Button;Z)V
    .locals 3

    .line 839
    if-eqz p1, :cond_0

    const/high16 v0, 0x41800000    # 16.0f

    goto :goto_0

    .line 840
    :cond_0
    const/high16 v0, 0x41600000    # 14.0f

    .line 841
    :goto_0
    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setGravity(I)V

    .line 842
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 843
    invoke-virtual {p0, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 844
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 845
    const/4 v1, 0x1

    xor-int/2addr p1, v1

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 846
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    .line 847
    invoke-virtual {p0, v1}, Landroid/widget/Button;->setMaxLines(I)V

    .line 848
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 849
    const/16 p1, 0xa

    .line 850
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x2

    .line 849
    invoke-virtual {p0, p1, v0, v1, v2}, Landroid/widget/Button;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 852
    return-void
.end method

.method public static styleDialogTitle(Landroid/widget/TextView;ZZ)V
    .locals 4

    .line 672
    if-nez p0, :cond_0

    return-void

    .line 673
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 674
    const/high16 v1, 0x42300000    # 44.0f

    mul-float v1, v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 675
    const/high16 v2, 0x41800000    # 16.0f

    mul-float v0, v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 676
    const v2, 0x800013

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 677
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 682
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 683
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 684
    invoke-virtual {p0, v0, v2, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 685
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setHeight(I)V

    .line 686
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 687
    invoke-static {p2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 688
    if-eqz p1, :cond_1

    const/high16 p2, 0x41900000    # 18.0f

    goto :goto_0

    .line 689
    :cond_1
    const/high16 p2, 0x41a00000    # 20.0f

    .line 688
    :goto_0
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 690
    if-eqz p1, :cond_2

    .line 691
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_1

    .line 692
    :cond_2
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 690
    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 693
    return-void
.end method

.method public static trashDir(Landroid/app/Activity;)Ljava/io/File;
    .locals 3

    .line 100
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "trashRoot"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 101
    instance-of v0, p0, Ljava/io/File;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/io/File;

    goto :goto_0

    .line 102
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p0

    .line 103
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v1, ".MelodyFilesTrash"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static underHomePanel(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 2

    .line 69
    const-string v0, "homePanel"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 70
    instance-of v0, p0, Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    .line 71
    :cond_0
    nop

    .line 72
    :goto_0
    if-eqz p1, :cond_3

    .line 73
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 74
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 75
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/view/View;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 76
    :goto_1
    goto :goto_0

    .line 77
    :cond_3
    return v1

    .line 70
    :cond_4
    :goto_2
    return v1
.end method

.method private static unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 114
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 116
    :cond_0
    nop

    .line 117
    nop

    .line 118
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 119
    if-lez v0, :cond_1

    .line 120
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 121
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    move-object p1, v1

    goto :goto_0

    .line 119
    :cond_1
    const-string v0, ""

    .line 123
    :goto_0
    const/4 v1, 0x1

    .line 124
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

    .line 125
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 123
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public static usePermanentDialog(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 0

    .line 402
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->insideTrash(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method private static wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V
    .locals 4

    .line 463
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 464
    const/high16 v0, 0x41000000    # 8.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 465
    const v0, 0x800013

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 466
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 467
    invoke-virtual {p1, p2, p0, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 468
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 469
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const/4 p2, -0x2

    if-eqz p0, :cond_0

    .line 470
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 472
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 474
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    const/4 p3, 0x0

    if-eqz p0, :cond_1

    .line 475
    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object p0, p3

    .line 476
    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-eqz p0, :cond_5

    const/4 v2, 0x3

    if-ge v1, v2, :cond_5

    .line 477
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 478
    invoke-virtual {p0, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 479
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 480
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 482
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_2

    .line 484
    nop

    .line 485
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 487
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_4

    .line 490
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_2

    :cond_4
    move-object p0, p3

    .line 476
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 492
    :cond_5
    invoke-virtual {p1}, Landroid/widget/TextView;->requestLayout()V

    .line 493
    return-void
.end method

.method private static wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I
    .locals 5

    .line 432
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 433
    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 434
    :cond_0
    nop

    .line 436
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 437
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 438
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 441
    :cond_1
    const/4 p1, 0x0

    :goto_0
    goto :goto_1

    .line 440
    :catchall_0
    move-exception p1

    const/4 p1, 0x0

    .line 442
    :goto_1
    if-gtz p1, :cond_2

    .line 443
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 444
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const p1, 0x3f666666    # 0.9f

    mul-float p0, p0, p1

    .line 443
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 446
    :cond_2
    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p1, p3

    .line 447
    if-gtz p1, :cond_3

    return v1

    .line 448
    :cond_3
    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    .line 449
    nop

    .line 450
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

    .line 451
    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 452
    int-to-float v4, p1

    div-float/2addr v3, v4

    float-to-double v3, v3

    .line 453
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 452
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v0, v3

    .line 450
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 455
    :cond_4
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 433
    :cond_5
    :goto_3
    return v1
.end method
