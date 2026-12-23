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

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 42
    invoke-static {p0, p1, p2, p3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 42
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 0

    .line 42
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    return-void
.end method

.method static synthetic access$300()I
    .locals 1

    .line 42
    sget v0, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    return v0
.end method

.method static synthetic access$400(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 42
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

    .line 1094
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

    .line 1095
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    .line 1096
    if-nez v5, :cond_1

    return-void

    .line 1099
    :cond_1
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->pinButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1100
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "darkMode"

    invoke-static {v0, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 1106
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v8, "materialMode"

    .line 1107
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 1106
    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 1108
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    .line 1109
    const/high16 v9, 0x42300000    # 44.0f

    mul-float v10, v8, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 1110
    const/high16 v11, 0x41800000    # 16.0f

    mul-float v12, v8, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 1111
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result v13

    .line 1112
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result v14

    .line 1113
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v15

    .line 1114
    instance-of v9, v15, Landroid/widget/TextView;

    const/16 v16, 0x0

    const/4 v11, 0x0

    if-eqz v9, :cond_8

    .line 1115
    check-cast v15, Landroid/widget/TextView;

    .line 1116
    invoke-static {v15, v7, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogTitle(Landroid/widget/TextView;ZZ)V

    .line 1117
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/View;

    if-eqz v6, :cond_2

    .line 1118
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object/from16 v6, v16

    .line 1119
    :goto_0
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 1120
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1121
    instance-of v9, v6, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_3

    move-object v9, v6

    check-cast v9, Landroid/widget/LinearLayout;

    .line 1123
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v9

    if-nez v9, :cond_3

    .line 1125
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v9, v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v9, :cond_3

    .line 1133
    nop

    .line 1135
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 1136
    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 1137
    const/high16 v11, 0x3f800000    # 1.0f

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1138
    const/4 v11, 0x0

    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1139
    iput v11, v9, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1140
    goto :goto_1

    .line 1141
    :cond_3
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v11, -0x1

    iput v11, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1144
    :goto_1
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    invoke-virtual {v15, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1147
    :cond_4
    const-string v9, "icon"

    invoke-static {v0, v1, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 1148
    if-eqz v9, :cond_6

    .line 1149
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v11

    if-eqz v11, :cond_6

    .line 1150
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :cond_6

    .line 1151
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    const/4 v15, 0x0

    iput v15, v11, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1152
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_5

    .line 1154
    nop

    .line 1156
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1157
    const/4 v15, 0x0

    iput v15, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1158
    iput v15, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1160
    :cond_5
    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1161
    const/4 v11, 0x0

    invoke-virtual {v9, v11, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 1167
    :cond_6
    invoke-static {v6, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1168
    if-eqz v6, :cond_7

    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 1169
    :cond_7
    if-eqz v6, :cond_8

    .line 1170
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_8

    .line 1171
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 1172
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1173
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_8

    .line 1174
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v9, v10, :cond_8

    .line 1176
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v11, -0x2

    iput v11, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1178
    nop

    .line 1179
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1178
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1183
    :cond_8
    const-string v6, "message"

    invoke-static {v0, v1, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 1184
    instance-of v9, v6, Landroid/widget/TextView;

    const/4 v11, 0x2

    if-eqz v9, :cond_10

    .line 1185
    check-cast v6, Landroid/widget/TextView;

    .line 1186
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 1187
    const v15, 0x800013

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1188
    const/4 v15, 0x0

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1189
    invoke-virtual {v6, v12, v15, v12, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1190
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1191
    if-eqz v7, :cond_9

    const/high16 v13, 0x41600000    # 14.0f

    goto :goto_2

    :cond_9
    const/high16 v13, 0x41800000    # 16.0f

    :goto_2
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1192
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 1193
    invoke-static {v0, v1, v6, v12}, Ljp/melodyfiles/app/PluginTrashSupport;->wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I

    move-result v13

    .line 1200
    if-gt v13, v11, :cond_f

    if-eqz v9, :cond_a

    .line 1201
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    const/16 v15, 0x50

    if-le v9, v15, :cond_a

    const/high16 v13, 0x41800000    # 16.0f

    goto/16 :goto_6

    .line 1205
    :cond_a
    const/4 v9, 0x1

    if-gt v13, v9, :cond_b

    const/high16 v9, 0x42300000    # 44.0f

    const/high16 v13, 0x41800000    # 16.0f

    goto :goto_3

    :cond_b
    int-to-float v9, v13

    const/high16 v12, 0x41a00000    # 20.0f

    mul-float/2addr v9, v12

    const/high16 v13, 0x41800000    # 16.0f

    add-float/2addr v9, v13

    :goto_3
    mul-float/2addr v9, v8

    .line 1204
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 1207
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setHeight(I)V

    .line 1208
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    if-eqz v12, :cond_c

    .line 1209
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v9, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1210
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1212
    :cond_c
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v12

    instance-of v12, v12, Landroid/view/View;

    if-eqz v12, :cond_d

    .line 1213
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_4

    :cond_d
    move-object/from16 v6, v16

    .line 1214
    :goto_4
    if-eqz v6, :cond_11

    .line 1215
    const/4 v12, 0x0

    invoke-virtual {v6, v12, v12, v12, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 1216
    invoke-virtual {v6, v12}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1217
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    if-eqz v12, :cond_11

    .line 1218
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v9, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1219
    nop

    .line 1220
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1219
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1221
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_e

    .line 1222
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_5

    :cond_e
    move-object/from16 v6, v16

    .line 1223
    :goto_5
    if-eqz v6, :cond_11

    .line 1224
    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 1225
    invoke-virtual {v6, v9}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1226
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_11

    .line 1227
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v12, -0x2

    iput v12, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1229
    nop

    .line 1230
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1229
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    .line 1200
    :cond_f
    const/high16 v13, 0x41800000    # 16.0f

    .line 1202
    :goto_6
    invoke-static {v0, v6, v12, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V

    goto :goto_7

    .line 1184
    :cond_10
    const/high16 v13, 0x41800000    # 16.0f

    .line 1237
    :cond_11
    :goto_7
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v6

    .line 1238
    if-eqz v6, :cond_12

    .line 1239
    const/4 v9, 0x0

    invoke-virtual {v6, v9, v9, v9, v9}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 1240
    invoke-virtual {v6, v9}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 1243
    new-instance v9, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v9, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v6, v9}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1245
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 1251
    :cond_12
    const-string v6, "contentPanel"

    filled-new-array {v4, v6, v3}, [Ljava/lang/String;

    move-result-object v6

    .line 1253
    const/4 v8, 0x0

    :goto_8
    const/4 v9, 0x3

    if-ge v8, v9, :cond_19

    aget-object v9, v6, v8

    .line 1254
    invoke-static {v0, v1, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    .line 1255
    if-nez v12, :cond_13

    goto :goto_9

    .line 1256
    :cond_13
    const/4 v15, 0x0

    invoke-virtual {v12, v15, v15, v15, v15}, Landroid/view/View;->setPadding(IIII)V

    .line 1257
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    instance-of v15, v15, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v15, :cond_16

    .line 1259
    nop

    .line 1261
    invoke-virtual {v12}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v15

    check-cast v15, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1262
    const/4 v13, 0x0

    iput v13, v15, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1263
    iput v13, v15, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1264
    iput v13, v15, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1265
    iput v13, v15, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1266
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_14

    .line 1267
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_15

    .line 1268
    :cond_14
    iput v10, v15, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1269
    :cond_15
    invoke-virtual {v12, v15}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1271
    :cond_16
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_17

    .line 1272
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_18

    .line 1273
    :cond_17
    invoke-virtual {v12, v10}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1253
    :cond_18
    :goto_9
    add-int/lit8 v8, v8, 0x1

    const/high16 v13, 0x41800000    # 16.0f

    goto :goto_8

    .line 1277
    :cond_19
    const-string v3, "parentPanel"

    invoke-static {v0, v1, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1278
    if-eqz v3, :cond_1a

    .line 1279
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1280
    invoke-virtual {v3, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1281
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_1a

    .line 1283
    nop

    .line 1285
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1286
    const/4 v6, 0x0

    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1287
    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1288
    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1289
    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1290
    const/4 v6, -0x2

    iput v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1291
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1298
    :cond_1a
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1b

    .line 1299
    const-string v2, "customPanel"

    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1300
    if-eqz v2, :cond_1b

    .line 1301
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1302
    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1303
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_1b

    .line 1305
    nop

    .line 1307
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1308
    const/4 v4, 0x0

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1309
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1310
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1311
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1312
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1316
    :cond_1b
    new-array v2, v9, [I

    const/4 v3, -0x1

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, -0x3

    const/4 v4, 0x1

    aput v3, v2, v4

    const/4 v3, -0x2

    aput v3, v2, v11

    .line 1319
    nop

    .line 1320
    move-object/from16 v3, v16

    const/4 v11, 0x0

    :goto_a
    if-ge v11, v9, :cond_21

    aget v6, v2, v11

    .line 1321
    invoke-virtual {v1, v6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v6

    .line 1322
    if-nez v6, :cond_1c

    goto :goto_d

    .line 1323
    :cond_1c
    if-nez v3, :cond_1d

    move-object v3, v6

    .line 1324
    :cond_1d
    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setGravity(I)V

    .line 1325
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 1326
    if-eqz v7, :cond_1e

    const/high16 v8, 0x41800000    # 16.0f

    goto :goto_b

    .line 1327
    :cond_1e
    const/high16 v8, 0x41600000    # 14.0f

    .line 1326
    :goto_b
    invoke-virtual {v6, v8}, Landroid/widget/Button;->setTextSize(F)V

    .line 1328
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1329
    if-nez v7, :cond_1f

    move v8, v4

    goto :goto_c

    :cond_1f
    const/4 v8, 0x0

    :goto_c
    invoke-virtual {v6, v8}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1333
    invoke-virtual {v6}, Landroid/widget/Button;->getPaddingLeft()I

    move-result v8

    .line 1334
    invoke-virtual {v6}, Landroid/widget/Button;->getPaddingRight()I

    move-result v12

    .line 1333
    const/4 v13, 0x0

    invoke-virtual {v6, v8, v13, v12, v13}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1335
    invoke-virtual {v6, v13}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 1336
    invoke-virtual {v6, v13}, Landroid/widget/Button;->setMinWidth(I)V

    .line 1337
    invoke-virtual {v6, v13}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 1338
    invoke-virtual {v6, v10}, Landroid/widget/Button;->setHeight(I)V

    .line 1339
    invoke-virtual {v6}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    if-eqz v8, :cond_20

    .line 1340
    invoke-virtual {v6}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    iput v10, v8, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1341
    invoke-virtual {v6}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1320
    :cond_20
    :goto_d
    add-int/lit8 v11, v11, 0x1

    goto :goto_a

    .line 1348
    :cond_21
    if-eqz v3, :cond_23

    .line 1349
    invoke-virtual {v3}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_22

    .line 1350
    invoke-virtual {v3}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/view/View;

    goto :goto_e

    :cond_22
    nop

    :goto_e
    move-object/from16 v2, v16

    .line 1351
    invoke-static {v2, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1352
    if-eqz v2, :cond_23

    .line 1353
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_23

    .line 1354
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 1355
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1356
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_23

    .line 1357
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v3, v10, :cond_23

    .line 1359
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v4, -0x2

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1361
    nop

    .line 1362
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 1361
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1366
    :cond_23
    const-string v2, "materialTitleDivider"

    invoke-static {v0, v5, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1368
    const-string v2, "materialButtonDivider"

    invoke-static {v0, v5, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1373
    nop

    .line 1374
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1375
    if-eqz v2, :cond_24

    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v4, -0x2

    if-eq v3, v4, :cond_24

    .line 1378
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {v3, v2, v4}, Landroid/view/Window;->setLayout(II)V

    .line 1381
    :cond_24
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->compensateButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1382
    invoke-virtual {v5}, Landroid/view/View;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1384
    goto :goto_f

    .line 1383
    :catchall_0
    move-exception v0

    .line 1385
    :goto_f
    return-void
.end method

.method private static alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 10

    .line 496
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 497
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 498
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "message"

    const-string v5, "id"

    const-string v6, "android"

    invoke-virtual {v3, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 500
    const/4 v4, 0x0

    if-nez v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v3}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 501
    :goto_0
    instance-of v5, v3, Landroid/widget/TextView;

    if-nez v5, :cond_1

    return-void

    .line 502
    :cond_1
    check-cast v3, Landroid/widget/TextView;

    .line 503
    invoke-static {p0, p1, v3, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I

    move-result v5

    .line 504
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 505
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

    .line 520
    :cond_2
    const/4 p0, 0x1

    if-gt v5, p0, :cond_3

    goto :goto_1

    :cond_3
    int-to-float p0, v5

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr p0, v5

    add-float v8, p0, v1

    :goto_1
    mul-float/2addr v8, v0

    .line 519
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 521
    const v0, 0x800013

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 522
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 523
    invoke-virtual {v3, v2, v0, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 524
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setHeight(I)V

    .line 525
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 526
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 527
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 528
    invoke-virtual {v3}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    :cond_4
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_5

    .line 531
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_2

    :cond_5
    move-object v1, v4

    .line 532
    :goto_2
    if-eqz v1, :cond_8

    .line 533
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 534
    invoke-virtual {v1, p0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 535
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 536
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p0, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 537
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
    :cond_6
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    if-eqz p0, :cond_7

    .line 540
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    move-object v4, p0

    check-cast v4, Landroid/view/View;

    :cond_7
    nop

    .line 541
    if-eqz v4, :cond_8

    .line 542
    invoke-virtual {v4, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 543
    invoke-virtual {v4, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 544
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 545
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput v9, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 547
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    :cond_8
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 552
    nop

    .line 553
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 554
    if-eqz p0, :cond_9

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_9

    .line 555
    iput v9, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 556
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 559
    :cond_9
    invoke-virtual {v3}, Landroid/widget/TextView;->requestLayout()V

    .line 561
    goto :goto_4

    .line 506
    :cond_a
    :goto_3
    mul-float/2addr v0, v8

    .line 507
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 506
    invoke-static {p0, v3, v2, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V

    .line 508
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_b

    .line 509
    nop

    .line 510
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 511
    if-eqz p0, :cond_b

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_b

    .line 512
    iput v9, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 514
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    :cond_b
    return-void

    .line 560
    :catchall_0
    move-exception p0

    .line 562
    :goto_4
    return-void
.end method

.method public static alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 4

    .line 1390
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChrome(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1392
    :try_start_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1395
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 1396
    if-eqz v0, :cond_0

    .line 1397
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$6;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$6;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 1401
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1403
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1404
    :goto_0
    if-eqz v0, :cond_2

    .line 1405
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$7;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$7;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1411
    :cond_2
    :goto_1
    goto :goto_2

    .line 1410
    :catchall_0
    move-exception p0

    .line 1412
    :goto_2
    return-void
.end method

.method private static alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 14

    .line 566
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 567
    if-nez v0, :cond_0

    .line 568
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 569
    return-void

    .line 571
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 572
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, p0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 573
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 574
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 575
    nop

    .line 576
    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v8

    if-ge v6, v8, :cond_7

    .line 577
    invoke-virtual {v0, v6}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 578
    instance-of v9, v8, Landroid/widget/TextView;

    if-nez v9, :cond_1

    goto :goto_3

    .line 579
    :cond_1
    check-cast v8, Landroid/widget/TextView;

    .line 580
    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 581
    nop

    .line 582
    const/16 v10, 0xa

    if-eqz v9, :cond_3

    .line 583
    move v12, v4

    move v11, v5

    :goto_1
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-ge v11, v13, :cond_4

    .line 584
    invoke-interface {v9, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    if-ne v13, v10, :cond_2

    add-int/lit8 v12, v12, 0x1

    .line 583
    :cond_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 582
    :cond_3
    move v12, v4

    .line 591
    :cond_4
    if-gt v12, v4, :cond_5

    const/high16 v9, 0x42300000    # 44.0f

    goto :goto_2

    :cond_5
    const/high16 v9, 0x41c00000    # 24.0f

    int-to-float v11, v12

    const/high16 v12, 0x41a00000    # 20.0f

    mul-float/2addr v11, v12

    add-float/2addr v9, v11

    .line 592
    :goto_2
    mul-float/2addr v9, p0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 593
    add-int/lit8 v11, v9, 0x1

    add-int/2addr v7, v11

    .line 594
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 595
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 596
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 597
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 598
    const v10, 0x800013

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 599
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 600
    invoke-virtual {v8, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 601
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 602
    invoke-virtual {v8}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    .line 603
    if-eqz v10, :cond_6

    .line 604
    iput v9, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 605
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    :cond_6
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 612
    :cond_7
    if-lez v7, :cond_8

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 613
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput v7, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 614
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 616
    :cond_8
    invoke-virtual {v0}, Landroid/widget/ListView;->requestLayout()V

    .line 617
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 618
    nop

    .line 619
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 620
    if-eqz p0, :cond_9

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_9

    .line 621
    const/4 v0, -0x2

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 622
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 626
    :cond_9
    goto :goto_4

    .line 625
    :catchall_0
    move-exception p0

    .line 627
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

    .line 47
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 48
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 49
    invoke-virtual {p1, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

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

.method private static caption(Landroid/app/Activity;)Ljava/lang/String;
    .locals 7

    .line 232
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    .line 233
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 234
    :goto_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    array-length v0, v0

    .line 235
    :goto_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->sizeOf(Ljava/io/File;)J

    move-result-wide v2

    .line 237
    const-wide/32 v4, 0x40000000

    cmp-long p0, v2, v4

    const/4 v4, 0x1

    if-ltz p0, :cond_2

    .line 238
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    long-to-double v2, v2

    const-wide/high16 v5, 0x41d0000000000000L    # 1.073741824E9

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v4, v1

    const-string v1, "%.1f GB"

    invoke-static {p0, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 239
    :cond_2
    const-wide/32 v5, 0x100000

    cmp-long p0, v2, v5

    if-ltz p0, :cond_3

    .line 240
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    long-to-double v2, v2

    const-wide/high16 v5, 0x4130000000000000L    # 1048576.0

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v4, v1

    const-string v1, "%.1f MB"

    invoke-static {p0, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 241
    :cond_3
    const-wide/16 v5, 0x400

    cmp-long p0, v2, v5

    if-ltz p0, :cond_4

    .line 242
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-array v4, v4, [Ljava/lang/Object;

    long-to-double v2, v2

    const-wide/high16 v5, 0x4090000000000000L    # 1024.0

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v4, v1

    const-string v1, "%.1f KB"

    invoke-static {p0, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 243
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " B"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 244
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u4ef6 \u30fb "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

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

    mul-float/2addr p0, p2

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

    .line 656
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

    .line 660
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

    .line 1039
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1040
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 1041
    const-string v1, "buttonPanel"

    invoke-static {p0, p1, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 1042
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    .line 1043
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 1045
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 1046
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 1047
    const/high16 v2, 0x42300000    # 44.0f

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1048
    const v2, 0x6d663635

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 1050
    instance-of v4, v3, Ljava/lang/Integer;

    const/4 v5, 0x2

    if-eqz v4, :cond_2

    .line 1051
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 1053
    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 1054
    if-gt v3, p0, :cond_3

    return-void

    .line 1055
    :cond_3
    sub-int/2addr v3, p0

    sub-int v3, p0, v3

    .line 1056
    div-int/2addr p0, v5

    if-ge v3, p0, :cond_4

    return-void

    .line 1057
    :cond_4
    nop

    .line 1058
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 1057
    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move p0, v3

    .line 1063
    :goto_0
    nop

    .line 1064
    const/4 v0, 0x3

    new-array v2, v0, [I

    const/4 v3, -0x1

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, -0x3

    const/4 v6, 0x1

    aput v3, v2, v6

    const/4 v3, -0x2

    aput v3, v2, v5

    .line 1067
    move v3, v4

    :goto_1
    const/4 v5, 0x0

    if-ge v3, v0, :cond_6

    aget v6, v2, v3

    .line 1068
    invoke-virtual {p1, v6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v6

    .line 1069
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v7, v7, Landroid/view/View;

    if-eqz v7, :cond_5

    .line 1070
    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 1071
    goto :goto_2

    .line 1067
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_6
    move-object p1, v5

    .line 1074
    :goto_2
    if-nez p1, :cond_7

    move-object p1, v1

    .line 1075
    :cond_7
    :goto_3
    if-eqz p1, :cond_b

    .line 1076
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 1077
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 1076
    invoke-virtual {p1, v0, v4, v2, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1078
    invoke-virtual {p1, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1079
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 1080
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1081
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1083
    :cond_8
    if-ne p1, v1, :cond_9

    goto :goto_4

    .line 1084
    :cond_9
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_a

    .line 1085
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_a
    move-object p1, v5

    goto :goto_3

    .line 1088
    :cond_b
    :goto_4
    goto :goto_6

    .line 1044
    :cond_c
    :goto_5
    return-void

    .line 1087
    :catchall_0
    move-exception p0

    .line 1089
    :goto_6
    return-void
.end method

.method private static copyTree(Ljava/io/File;Ljava/io/File;)Z
    .locals 7

    .line 129
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 130
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 131
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 132
    if-eqz p0, :cond_2

    .line 133
    array-length v1, p0

    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    .line 134
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->copyTree(Ljava/io/File;Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_1

    return v0

    .line 133
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 137
    :cond_2
    return v2

    .line 139
    :cond_3
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 141
    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 143
    const/high16 v4, 0x10000

    :try_start_2
    new-array v4, v4, [B

    .line 145
    :goto_1
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_4

    invoke-virtual {v3, v4, v0, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 146
    :cond_4
    invoke-virtual {v3}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 147
    :try_start_3
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 148
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 149
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/io/File;->setLastModified(J)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 150
    return v2

    .line 147
    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 148
    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 151
    :catchall_2
    move-exception p0

    .line 152
    return v0
.end method

.method public static deleteToTrash(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 1

    .line 182
    :try_start_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteToTrashInner(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 183
    :catchall_0
    move-exception p1

    .line 184
    const/4 p1, 0x1

    const-string v0, "\u30b4\u30df\u7bb1\u3078\u79fb\u305b\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u5143\u306e\u30d5\u30a1\u30a4\u30eb\u306f\u6d88\u3057\u3066\u3044\u307e\u305b\u3093"

    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 185
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 186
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

    .line 191
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 192
    :cond_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->insideTrash(Landroid/app/Activity;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 193
    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    move-result p0

    .line 194
    return p0

    .line 196
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v1

    .line 197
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

    .line 198
    :cond_3
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 199
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_4

    const-string v2, ""

    goto :goto_1

    .line 200
    :cond_4
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 201
    :goto_1
    invoke-static {p1, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->moveTree(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 202
    nop

    .line 203
    const-string p1, "trash_meta"

    invoke-virtual {p0, p1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 204
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 205
    const/4 p0, 0x1

    return p0

    .line 201
    :cond_5
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "move"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 191
    :cond_6
    :goto_2
    return v0
.end method

.method private static deleteTree(Ljava/io/File;)Z
    .locals 4

    .line 157
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 158
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 159
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 160
    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 162
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    .line 157
    :cond_2
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static dp(Landroid/app/Activity;I)I
    .locals 4

    .line 78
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

    .line 79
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

    .line 94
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

    mul-float/2addr p0, p2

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
    move v5, v2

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
    move v5, v2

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

    move v2, v3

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

    .line 54
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 55
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 56
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 57
    :catch_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static insideTrash(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 2

    .line 105
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 106
    :cond_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 107
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 108
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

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

    .line 82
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

    .line 83
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v5

    .line 82
    const-string v2, "label"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 84
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/widget/TextView;

    return-object v0

    .line 85
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 86
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 87
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 88
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    return-object v0
.end method

.method private static moveTree(Ljava/io/File;Ljava/io/File;)Z
    .locals 1

    .line 166
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 167
    :cond_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->copyTree(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 168
    invoke-static {p1}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    .line 169
    const/4 p0, 0x0

    return p0

    .line 171
    :cond_1
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->deleteTree(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static navBackdrop(Landroid/app/Activity;Landroid/view/View;)V
    .locals 2

    .line 1427
    :try_start_0
    const-string v0, "browseRoot"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1428
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 1429
    :cond_0
    check-cast v0, Landroid/view/View;

    .line 1431
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1432
    instance-of v1, p1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_1

    .line 1433
    check-cast p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p1

    goto :goto_0

    .line 1435
    :cond_1
    const-string p1, "darkMode"

    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1436
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1437
    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 1439
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1440
    sget p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    .line 1441
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$8;

    invoke-direct {v1, p1, p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport$8;-><init>(ILandroid/app/Activity;Landroid/view/View;)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1450
    goto :goto_2

    .line 1428
    :cond_3
    :goto_1
    return-void

    .line 1449
    :catchall_0
    move-exception p0

    .line 1451
    :goto_2
    return-void
.end method

.method public static openCategory(Landroid/app/Activity;)V
    .locals 6

    .line 210
    :try_start_0
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->trashDir(Landroid/app/Activity;)Ljava/io/File;

    move-result-object v0

    .line 211
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 214
    :cond_0
    const-string v1, "homeEntryDir"

    invoke-static {p0, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 217
    const-string v1, "pendingNavAnim"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p0, v1, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 218
    const-string v1, "openDir"

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/io/File;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    invoke-static {p0, v1, v3, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    const-string v0, "\u3054\u307f\u7bb1"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 220
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 221
    return-void
.end method

.method private static pinButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 21

    .line 840
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "parentPanel"

    const-string v0, "android"

    const-string v4, "id"

    const-string v5, "buttonPanel"

    :try_start_0
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "materialMode"

    .line 841
    invoke-static {v1, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 840
    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 842
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    .line 843
    const/high16 v8, 0x42300000    # 44.0f

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 844
    const/high16 v9, 0x41800000    # 16.0f

    mul-float v10, v7, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 845
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v5, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 847
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v3, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 849
    const/4 v12, 0x3

    new-array v13, v12, [I

    const/4 v0, -0x1

    const/4 v14, 0x0

    aput v0, v13, v14

    const/4 v0, -0x3

    const/4 v15, 0x1

    aput v0, v13, v15

    const/4 v0, 0x2

    const/4 v9, -0x2

    aput v9, v13, v0

    .line 861
    nop

    .line 862
    nop

    .line 863
    move v0, v14

    move v9, v0

    move v15, v9

    :goto_0
    if-ge v0, v12, :cond_2

    aget v14, v13, v0

    .line 864
    invoke-virtual {v2, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v14

    .line 865
    if-eqz v14, :cond_1

    .line 866
    invoke-virtual {v14}, Landroid/widget/Button;->getVisibility()I

    move-result v18

    if-eqz v18, :cond_0

    .line 867
    goto :goto_1

    .line 868
    :cond_0
    add-int/lit8 v9, v9, 0x1

    .line 869
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v18

    if-eqz v18, :cond_1

    .line 870
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-interface {v14}, Ljava/lang/CharSequence;->length()I

    move-result v14

    add-int/2addr v15, v14

    .line 863
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    const/4 v14, 0x0

    goto :goto_0

    .line 872
    :cond_2
    nop

    .line 873
    if-lt v9, v12, :cond_3

    const/16 v0, 0xd

    if-le v15, v0, :cond_3

    .line 874
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 875
    :cond_3
    const/4 v7, 0x0

    :goto_2
    const/4 v0, 0x0

    if-ge v7, v12, :cond_10

    aget v15, v13, v7

    .line 876
    invoke-virtual {v2, v15}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v15

    .line 877
    if-nez v15, :cond_4

    move/from16 v19, v4

    move/from16 v20, v6

    const/4 v4, 0x1

    goto/16 :goto_c

    .line 878
    :cond_4
    const/16 v14, 0x11

    invoke-virtual {v15, v14}, Landroid/widget/Button;->setGravity(I)V

    .line 879
    const/4 v14, 0x0

    invoke-virtual {v15, v14}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 880
    if-eqz v6, :cond_5

    const/high16 v14, 0x41800000    # 16.0f

    goto :goto_3

    .line 881
    :cond_5
    const/high16 v14, 0x41600000    # 14.0f

    .line 880
    :goto_3
    invoke-virtual {v15, v14}, Landroid/widget/Button;->setTextSize(F)V

    .line 882
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v15, v14}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 883
    if-nez v6, :cond_6

    const/4 v14, 0x1

    goto :goto_4

    :cond_6
    const/4 v14, 0x0

    :goto_4
    invoke-virtual {v15, v14}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 884
    const/4 v14, 0x0

    invoke-virtual {v15, v10, v14, v10, v14}, Landroid/widget/Button;->setPadding(IIII)V

    .line 885
    invoke-virtual {v15, v14}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 886
    invoke-virtual {v15, v14}, Landroid/widget/Button;->setMinWidth(I)V

    .line 887
    invoke-virtual {v15, v14}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 888
    invoke-virtual {v15, v8}, Landroid/widget/Button;->setHeight(I)V

    .line 889
    invoke-virtual {v15}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    if-eqz v14, :cond_a

    .line 890
    invoke-virtual {v15}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    iput v8, v14, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 891
    invoke-virtual {v15}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    instance-of v14, v14, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v14, :cond_7

    .line 893
    nop

    .line 895
    invoke-virtual {v15}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 896
    const/4 v12, 0x0

    iput v12, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 897
    iput v12, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 899
    :cond_7
    invoke-virtual {v15}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    instance-of v12, v12, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v12, :cond_9

    .line 901
    nop

    .line 903
    invoke-virtual {v15}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout$LayoutParams;

    .line 904
    const/4 v14, 0x3

    if-lt v9, v14, :cond_8

    .line 912
    const/4 v14, 0x0

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 913
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, v12, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 914
    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 915
    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    goto :goto_5

    .line 917
    :cond_8
    iput v0, v12, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 919
    :goto_5
    const/16 v14, 0x10

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 921
    :cond_9
    invoke-virtual {v15}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 923
    :cond_a
    invoke-virtual {v15}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_b

    .line 924
    invoke-virtual {v15}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    :goto_6
    move-object v12, v0

    .line 925
    :goto_7
    if-eqz v12, :cond_f

    invoke-virtual {v12}, Landroid/view/View;->getId()I

    move-result v0

    if-eq v0, v4, :cond_f

    .line 926
    invoke-static {v12, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 927
    const/4 v14, 0x0

    invoke-virtual {v12, v14}, Landroid/view/View;->setMinimumHeight(I)V

    .line 928
    instance-of v0, v12, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_c

    .line 929
    move-object v14, v12

    check-cast v14, Landroid/widget/LinearLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 933
    nop

    .line 934
    :try_start_1
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v15, "setAllowStacking"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move/from16 v19, v4

    move/from16 v20, v6

    const/4 v4, 0x1

    :try_start_2
    new-array v6, v4, [Ljava/lang/Class;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v17, 0x0

    aput-object v4, v6, v17

    invoke-virtual {v0, v15, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 937
    const/4 v4, 0x1

    :try_start_4
    new-array v6, v4, [Ljava/lang/Object;

    sget-object v15, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v16, 0x0

    aput-object v15, v6, v16

    invoke-virtual {v0, v14, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 939
    goto :goto_9

    .line 938
    :catchall_0
    move-exception v0

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_9

    :catchall_2
    move-exception v0

    move/from16 v19, v4

    move/from16 v20, v6

    :goto_8
    const/4 v4, 0x1

    .line 940
    :goto_9
    const/4 v6, 0x0

    :try_start_5
    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 942
    nop

    .line 943
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getGravity()I

    move-result v0

    and-int/lit8 v0, v0, 0x7

    const/16 v6, 0x10

    or-int/2addr v0, v6

    .line 942
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_a

    .line 928
    :cond_c
    move/from16 v19, v4

    move/from16 v20, v6

    const/4 v4, 0x1

    const/16 v6, 0x10

    .line 946
    :goto_a
    invoke-virtual {v12}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, v11, :cond_d

    goto :goto_c

    .line 947
    :cond_d
    invoke-virtual {v12}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_e

    .line 948
    invoke-virtual {v12}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    move-object v12, v0

    goto :goto_b

    :cond_e
    const/4 v12, 0x0

    :goto_b
    move/from16 v4, v19

    move/from16 v6, v20

    goto :goto_7

    .line 925
    :cond_f
    move/from16 v19, v4

    move/from16 v20, v6

    const/4 v4, 0x1

    .line 875
    :goto_c
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v19

    move/from16 v6, v20

    const/4 v12, 0x3

    goto/16 :goto_2

    .line 951
    :cond_10
    const/4 v4, 0x3

    if-lt v9, v4, :cond_17

    .line 954
    const/4 v6, 0x0

    :goto_d
    if-ge v6, v4, :cond_17

    aget v7, v13, v6

    .line 955
    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v7

    .line 956
    if-eqz v7, :cond_16

    .line 957
    invoke-virtual {v7}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/ViewGroup;

    if-nez v9, :cond_11

    .line 958
    goto :goto_10

    .line 959
    :cond_11
    invoke-virtual {v7}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 960
    const/4 v6, 0x0

    :goto_e
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    if-ge v6, v7, :cond_15

    .line 961
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 962
    instance-of v9, v7, Landroid/widget/Button;

    if-eqz v9, :cond_12

    .line 963
    goto :goto_f

    .line 964
    :cond_12
    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Landroid/view/View;->setVisibility(I)V

    .line 965
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_14

    .line 966
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v10, 0x0

    iput v10, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 967
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v9, v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v9, :cond_13

    .line 969
    nop

    .line 970
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 973
    :cond_13
    nop

    .line 974
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 973
    invoke-virtual {v7, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    :cond_14
    :goto_f
    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    .line 977
    :cond_15
    goto :goto_11

    .line 954
    :cond_16
    :goto_10
    add-int/lit8 v6, v6, 0x1

    goto :goto_d

    .line 980
    :cond_17
    :goto_11
    invoke-static {v1, v2, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 981
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 982
    if-eqz v0, :cond_18

    .line 983
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 987
    :cond_18
    move-object v4, v0

    .line 988
    :goto_12
    if-eqz v4, :cond_1c

    .line 989
    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    .line 990
    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    .line 989
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 991
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_1a

    .line 993
    nop

    .line 995
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 996
    if-eq v4, v0, :cond_19

    .line 997
    const/4 v6, 0x0

    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 998
    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1000
    :cond_19
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1002
    :cond_1a
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_1b

    .line 1003
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_12

    :cond_1b
    const/4 v4, 0x0

    goto :goto_12

    .line 1005
    :cond_1c
    invoke-static {v1, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 1006
    if-eqz v0, :cond_1d

    .line 1007
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 1008
    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1009
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_1d

    .line 1010
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v3, -0x2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1012
    nop

    .line 1013
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 1012
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1016
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 1017
    nop

    .line 1018
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 1019
    if-eqz v0, :cond_1e

    .line 1020
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    invoke-virtual {v1, v0, v2}, Landroid/view/Window;->setLayout(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 1025
    :cond_1e
    goto :goto_13

    .line 1024
    :catchall_3
    move-exception v0

    .line 1026
    :goto_13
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

    .line 253
    const-string v0, "\u3054\u307f\u7bb1"

    :try_start_0
    const-string v1, "tileCaptions"

    invoke-static {p0, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 254
    instance-of v2, v1, Ljava/util/Map;

    if-nez v2, :cond_0

    return-void

    .line 255
    :cond_0
    check-cast v1, Ljava/util/Map;

    .line 256
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 257
    instance-of v3, v2, Landroid/widget/TextView;

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 258
    move-object v3, v2

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 259
    if-eqz v3, :cond_2

    invoke-static {p0, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->underHomePanel(Landroid/app/Activity;Landroid/view/View;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 260
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 261
    check-cast v2, Landroid/widget/TextView;

    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->caption(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/widget/LinearLayout;

    if-eqz p0, :cond_1

    .line 264
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    .line 265
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    if-eqz v0, :cond_1

    .line 266
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 267
    invoke-virtual {p0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 270
    :cond_1
    return-void

    .line 274
    :cond_2
    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    :cond_3
    const-string v2, "\u30ea\u30e2\u30fc\u30c8"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 277
    instance-of v3, v2, Landroid/widget/TextView;

    if-nez v3, :cond_4

    return-void

    .line 278
    :cond_4
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 279
    instance-of v3, v2, Landroid/widget/LinearLayout;

    if-nez v3, :cond_5

    return-void

    .line 280
    :cond_5
    check-cast v2, Landroid/widget/LinearLayout;

    .line 281
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/widget/LinearLayout;

    if-nez v3, :cond_6

    return-void

    .line 282
    :cond_6
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 284
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 285
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 286
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getGravity()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 287
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v7

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v8

    .line 288
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v9

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v10

    .line 287
    invoke-virtual {v5, v7, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 289
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 290
    if-eqz v7, :cond_7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v8

    if-eqz v8, :cond_7

    .line 291
    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 293
    :cond_7
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 294
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const-string v9, "ic_tile_trash"

    const-string v10, "drawable"

    .line 295
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 294
    invoke-virtual {v8, v9, v10, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 296
    if-eqz v8, :cond_8

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 297
    :cond_8
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x2a

    invoke-static {p0, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-static {p0, v9}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 299
    nop

    .line 300
    const v7, -0x555556

    .line 301
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v8

    const/4 v9, -0x1

    if-le v8, v6, :cond_9

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/TextView;

    if-eqz v8, :cond_9

    .line 302
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    invoke-virtual {v8}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v8

    goto :goto_0

    .line 303
    :cond_9
    move v8, v9

    :goto_0
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v10

    const/4 v11, 0x2

    if-le v10, v11, :cond_a

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    instance-of v10, v10, Landroid/widget/TextView;

    if-eqz v10, :cond_a

    .line 304
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v7

    .line 305
    :cond_a
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p0, v0, v2, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 306
    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 307
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 310
    const/4 v12, 0x5

    invoke-static {p0, v12}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 311
    invoke-virtual {v5, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    invoke-static {p0}, Ljp/melodyfiles/app/PluginTrashSupport;->caption(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {p0, v2, v10, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->label(Landroid/app/Activity;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 313
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 314
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 315
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    new-instance v0, Ljp/melodyfiles/app/PluginTrashSupport$1;

    invoke-direct {v0, p0}, Ljp/melodyfiles/app/PluginTrashSupport$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 323
    const/4 v0, 0x3

    :try_start_1
    const-string v1, "jp.melodyfiles.app.MainActivity$DrawerListener"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 325
    new-array v2, v0, [Ljava/lang/Class;

    .line 326
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    aput-object v7, v2, v4

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v2, v6

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v2, v11

    .line 325
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 327
    invoke-virtual {v1, v6}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 328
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

    .line 329
    instance-of v2, v1, Landroid/view/View$OnTouchListener;

    if-eqz v2, :cond_b

    .line 330
    check-cast v1, Landroid/view/View$OnTouchListener;

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 331
    :catchall_0
    move-exception v1

    :cond_b
    :goto_1
    nop

    .line 333
    :try_start_2
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 335
    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->dp(Landroid/app/Activity;I)I

    move-result p0

    .line 336
    invoke-virtual {v1, p0, p0, p0, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 337
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 338
    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 339
    :catchall_1
    move-exception p0

    :goto_2
    nop

    .line 340
    return-void
.end method

.method private static setField(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 61
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 62
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 63
    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 64
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 65
    return-void
.end method

.method public static showPermanentDelete(Landroid/app/Activity;Ljava/io/File;)V
    .locals 5

    .line 346
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 347
    const-string v1, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 348
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u300c"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u300d\u3092\u5b8c\u5168\u306b\u524a\u9664\u3057\u307e\u3059\u304b\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 349
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "\n\u30d5\u30a9\u30eb\u30c0\u5185\u306e\u30d5\u30a1\u30a4\u30eb\u3082\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 348
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 350
    const-string v1, "\u524a\u9664"

    new-instance v2, Ljp/melodyfiles/app/PluginTrashSupport$2;

    invoke-direct {v2, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$2;-><init>(Landroid/app/Activity;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 357
    const-string p1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 358
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 359
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 363
    const-string v0, "trashPubShape"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    const-string v0, "applyDarkDialogFrame"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p0, v0, v2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 367
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 368
    return-void
.end method

.method public static showPermanentDeleteList(Landroid/app/Activity;Ljava/util/List;)V
    .locals 5

    .line 372
    :try_start_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 373
    const-string v1, "\u524a\u9664\u306e\u78ba\u8a8d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 374
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u4ef6\u3092\u5b8c\u5168\u306b\u524a\u9664\u3057\u307e\u3059\u304b\uff1f\n\u30d5\u30a9\u30eb\u30c0\u306e\u5834\u5408\u306f\u4e2d\u8eab\u3082\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 375
    const-string v1, "\u524a\u9664"

    new-instance v2, Ljp/melodyfiles/app/PluginTrashSupport$3;

    invoke-direct {v2, p1, p0}, Ljp/melodyfiles/app/PluginTrashSupport$3;-><init>(Ljava/util/List;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 386
    const-string p1, "\u30ad\u30e3\u30f3\u30bb\u30eb"

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 387
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 388
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 392
    const-string v0, "trashPubShape"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-static {p0, v0, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 393
    const-string v0, "applyDarkDialogFrame"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/app/AlertDialog;

    aput-object v3, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p0, v0, v2, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 395
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 396
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 397
    return-void
.end method

.method private static sizeOf(Ljava/io/File;)J
    .locals 6

    .line 224
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 225
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 226
    :cond_1
    nop

    .line 227
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 228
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

    .line 229
    :cond_2
    return-wide v0

    .line 224
    :cond_3
    :goto_1
    return-wide v0
.end method

.method public static styleDialogTitle(Landroid/widget/TextView;ZZ)V
    .locals 4

    .line 670
    if-nez p0, :cond_0

    return-void

    .line 671
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 672
    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 673
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 674
    const v2, 0x800013

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 675
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 680
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 681
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 682
    invoke-virtual {p0, v0, v2, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 683
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setHeight(I)V

    .line 684
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 685
    invoke-static {p2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 686
    if-eqz p1, :cond_1

    const/high16 p2, 0x41900000    # 18.0f

    goto :goto_0

    .line 687
    :cond_1
    const/high16 p2, 0x41a00000    # 20.0f

    .line 686
    :goto_0
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 688
    if-eqz p1, :cond_2

    .line 689
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_1

    .line 692
    :cond_2
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 688
    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 693
    return-void
.end method

.method public static trashDir(Landroid/app/Activity;)Ljava/io/File;
    .locals 3

    .line 98
    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "trashRoot"

    invoke-static {p0, v2, v1, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 99
    instance-of v0, p0, Ljava/io/File;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/io/File;

    goto :goto_0

    .line 100
    :cond_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p0

    .line 101
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v1, ".MelodyFilesTrash"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static underHomePanel(Landroid/app/Activity;Landroid/view/View;)Z
    .locals 2

    .line 67
    const-string v0, "homePanel"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 68
    instance-of v0, p0, Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto :goto_2

    .line 69
    :cond_0
    nop

    .line 70
    :goto_0
    if-eqz p1, :cond_3

    .line 71
    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    .line 72
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    .line 73
    instance-of v0, p1, Landroid/view/View;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/view/View;

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 74
    :goto_1
    goto :goto_0

    .line 75
    :cond_3
    return v1

    .line 68
    :cond_4
    :goto_2
    return v1
.end method

.method private static unique(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 112
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 113
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 114
    :cond_0
    nop

    .line 115
    nop

    .line 116
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 117
    if-lez v0, :cond_1

    .line 118
    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 119
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move-object v0, p1

    move-object p1, v1

    goto :goto_0

    .line 117
    :cond_1
    const-string v0, ""

    .line 121
    :goto_0
    const/4 v1, 0x1

    .line 122
    :goto_1
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 123
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_2

    return-object v2

    .line 121
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1
.end method

.method public static usePermanentDialog(Landroid/app/Activity;Ljava/io/File;)Z
    .locals 0

    .line 400
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->insideTrash(Landroid/app/Activity;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method private static wrapMessage(Landroid/app/Activity;Landroid/widget/TextView;II)V
    .locals 4

    .line 461
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 462
    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 463
    const v0, 0x800013

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 464
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 465
    invoke-virtual {p1, p2, p0, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 466
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 467
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const/4 p2, -0x2

    if-eqz p0, :cond_0

    .line 468
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 470
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 472
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    instance-of p0, p0, Landroid/view/View;

    const/4 p3, 0x0

    if-eqz p0, :cond_1

    .line 473
    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_1
    move-object p0, p3

    .line 474
    :goto_0
    move v1, v0

    :goto_1
    if-eqz p0, :cond_5

    const/4 v2, 0x3

    if-ge v1, v2, :cond_5

    .line 475
    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 476
    invoke-virtual {p0, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 477
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 478
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput p2, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 480
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_2

    .line 482
    nop

    .line 483
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 485
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    :cond_3
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_4

    .line 488
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    goto :goto_2

    :cond_4
    move-object p0, p3

    .line 474
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 490
    :cond_5
    invoke-virtual {p1}, Landroid/widget/TextView;->requestLayout()V

    .line 491
    return-void
.end method

.method private static wrappedLines(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;I)I
    .locals 5

    .line 430
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 431
    const/4 v1, 0x1

    if-eqz v0, :cond_5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 432
    :cond_0
    nop

    .line 434
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 435
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    .line 436
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 439
    :cond_1
    move p1, v2

    :goto_0
    goto :goto_1

    .line 438
    :catchall_0
    move-exception p1

    move p1, v2

    .line 440
    :goto_1
    if-gtz p1, :cond_2

    .line 441
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 442
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float p0, p0

    const p1, 0x3f666666    # 0.9f

    mul-float/2addr p0, p1

    .line 441
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 444
    :cond_2
    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p1, p3

    .line 445
    if-gtz p1, :cond_3

    return v1

    .line 446
    :cond_3
    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p0

    .line 447
    nop

    .line 448
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, -0x1

    const-string v0, "\n"

    invoke-virtual {p2, v0, p3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p2

    array-length p3, p2

    move v0, v2

    :goto_2
    if-ge v2, p3, :cond_4

    aget-object v3, p2, v2

    .line 449
    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    .line 450
    int-to-float v4, p1

    div-float/2addr v3, v4

    float-to-double v3, v3

    .line 451
    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    .line 450
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v0, v3

    .line 448
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 453
    :cond_4
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 431
    :cond_5
    :goto_3
    return v1
.end method
