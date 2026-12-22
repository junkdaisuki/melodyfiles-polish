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

    .line 623
    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 624
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 625
    if-nez v0, :cond_1

    return-void

    .line 626
    :cond_1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const v2, 0x6d663634

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 627
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 628
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$4;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$4;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 634
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$5;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$5;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    const-wide/16 v2, 0x50

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 638
    :cond_2
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 640
    goto :goto_0

    .line 639
    :catchall_0
    move-exception p0

    .line 641
    :goto_0
    return-void

    .line 623
    :cond_3
    :goto_1
    return-void
.end method

.method private static alignDialogChromeNow(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 20

    .line 964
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

    .line 965
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    .line 966
    if-nez v5, :cond_1

    return-void

    .line 969
    :cond_1
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->pinButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 970
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "darkMode"

    invoke-static {v0, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 976
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v8, "materialMode"

    .line 977
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    .line 976
    invoke-virtual {v7, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 978
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    .line 979
    const/high16 v9, 0x42300000    # 44.0f

    mul-float v10, v8, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 980
    const/high16 v11, 0x41800000    # 16.0f

    mul-float v12, v8, v11

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    .line 981
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result v13

    .line 982
    invoke-static {v6}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result v14

    .line 983
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v15

    .line 984
    instance-of v9, v15, Landroid/widget/TextView;

    const/16 v17, 0x0

    const/4 v11, 0x0

    if-eqz v9, :cond_4

    .line 985
    check-cast v15, Landroid/widget/TextView;

    .line 986
    invoke-static {v15, v7, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->styleDialogTitle(Landroid/widget/TextView;ZZ)V

    .line 987
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 988
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    const/4 v9, -0x1

    iput v9, v6, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 990
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iput v10, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 991
    invoke-virtual {v15}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {v15, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 997
    :cond_2
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v6, v6, Landroid/view/View;

    if-eqz v6, :cond_3

    .line 998
    invoke-virtual {v15}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_0

    :cond_3
    move-object/from16 v6, v17

    .line 999
    :goto_0
    invoke-static {v6, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1000
    if-eqz v6, :cond_4

    .line 1001
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_4

    .line 1002
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    .line 1003
    invoke-virtual {v6, v11}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1004
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 1005
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v9, v10, :cond_4

    .line 1007
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    const/4 v15, -0x2

    iput v15, v9, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1009
    nop

    .line 1010
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 1009
    invoke-virtual {v6, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1014
    :cond_4
    const-string v6, "message"

    invoke-static {v0, v1, v6}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 1015
    instance-of v9, v6, Landroid/widget/TextView;

    if-eqz v9, :cond_f

    .line 1016
    check-cast v6, Landroid/widget/TextView;

    .line 1017
    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 1018
    nop

    .line 1019
    if-eqz v9, :cond_7

    .line 1020
    move v15, v11

    const/16 v18, 0x1

    :goto_1
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v11

    if-ge v15, v11, :cond_6

    .line 1021
    invoke-interface {v9, v15}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v11

    move-object/from16 v19, v5

    const/16 v5, 0xa

    if-ne v11, v5, :cond_5

    add-int/lit8 v18, v18, 0x1

    .line 1020
    :cond_5
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v5, v19

    const/4 v11, 0x0

    goto :goto_1

    :cond_6
    move-object/from16 v19, v5

    move/from16 v5, v18

    goto :goto_2

    .line 1019
    :cond_7
    move-object/from16 v19, v5

    const/4 v5, 0x1

    .line 1023
    :goto_2
    const v11, 0x800013

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 1024
    const/4 v11, 0x0

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1025
    invoke-virtual {v6, v12, v11, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1026
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1027
    if-eqz v7, :cond_8

    const/high16 v11, 0x41600000    # 14.0f

    goto :goto_3

    :cond_8
    const/high16 v11, 0x41800000    # 16.0f

    :goto_3
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1028
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 1031
    if-eqz v9, :cond_a

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v9

    const/16 v11, 0x50

    if-gt v9, v11, :cond_9

    goto :goto_4

    :cond_9
    const/high16 v9, 0x41800000    # 16.0f

    goto/16 :goto_8

    .line 1033
    :cond_a
    :goto_4
    const/4 v9, 0x1

    if-gt v5, v9, :cond_b

    const/high16 v9, 0x41800000    # 16.0f

    const/high16 v16, 0x42300000    # 44.0f

    goto :goto_5

    :cond_b
    int-to-float v5, v5

    const/high16 v9, 0x41a00000    # 20.0f

    mul-float/2addr v5, v9

    const/high16 v9, 0x41800000    # 16.0f

    add-float/2addr v5, v9

    move/from16 v16, v5

    :goto_5
    mul-float v16, v16, v8

    .line 1032
    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 1035
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setHeight(I)V

    .line 1036
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :cond_c

    .line 1037
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v5, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1038
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1040
    :cond_c
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    instance-of v11, v11, Landroid/view/View;

    if-eqz v11, :cond_d

    .line 1041
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    check-cast v6, Landroid/view/View;

    goto :goto_6

    :cond_d
    move-object/from16 v6, v17

    .line 1042
    :goto_6
    if-eqz v6, :cond_10

    .line 1043
    const/4 v11, 0x0

    invoke-virtual {v6, v11, v11, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 1044
    invoke-virtual {v6, v11}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1045
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :cond_10

    .line 1046
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    iput v5, v11, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1047
    nop

    .line 1048
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 1047
    invoke-virtual {v6, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1049
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_e

    .line 1050
    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    goto :goto_7

    :cond_e
    move-object/from16 v5, v17

    .line 1051
    :goto_7
    if-eqz v5, :cond_10

    .line 1052
    const/4 v6, 0x0

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 1053
    invoke-virtual {v5, v6}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1054
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_10

    .line 1055
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    const/4 v11, -0x2

    iput v11, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1057
    nop

    .line 1058
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    .line 1057
    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    .line 1015
    :cond_f
    move-object/from16 v19, v5

    const/high16 v9, 0x41800000    # 16.0f

    .line 1065
    :cond_10
    :goto_8
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v5

    .line 1066
    if-eqz v5, :cond_11

    .line 1067
    const/4 v6, 0x0

    invoke-virtual {v5, v6, v6, v6, v6}, Landroid/widget/ListView;->setPadding(IIII)V

    .line 1068
    invoke-virtual {v5, v6}, Landroid/widget/ListView;->setClipToPadding(Z)V

    .line 1071
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1073
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v8, 0x1

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 1079
    :cond_11
    const-string v5, "contentPanel"

    filled-new-array {v4, v5, v3}, [Ljava/lang/String;

    move-result-object v5

    .line 1081
    const/4 v6, 0x0

    :goto_9
    const/4 v8, 0x3

    if-ge v6, v8, :cond_18

    aget-object v8, v5, v6

    .line 1082
    invoke-static {v0, v1, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v11

    .line 1083
    if-nez v11, :cond_12

    goto :goto_a

    .line 1084
    :cond_12
    const/4 v12, 0x0

    invoke-virtual {v11, v12, v12, v12, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 1085
    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    instance-of v12, v12, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_15

    .line 1087
    nop

    .line 1089
    invoke-virtual {v11}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1090
    const/4 v13, 0x0

    iput v13, v12, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1091
    iput v13, v12, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1092
    iput v13, v12, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1093
    iput v13, v12, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1094
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_13

    .line 1095
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_14

    .line 1096
    :cond_13
    iput v10, v12, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1097
    :cond_14
    invoke-virtual {v11, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1099
    :cond_15
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_16

    .line 1100
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17

    .line 1101
    :cond_16
    invoke-virtual {v11, v10}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1081
    :cond_17
    :goto_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    .line 1105
    :cond_18
    const-string v3, "parentPanel"

    invoke-static {v0, v1, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    .line 1106
    if-eqz v3, :cond_19

    .line 1107
    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1108
    invoke-virtual {v3, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1109
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v4, :cond_19

    .line 1111
    nop

    .line 1113
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1114
    const/4 v5, 0x0

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1115
    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1116
    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1117
    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1118
    const/4 v5, -0x2

    iput v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 1119
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1126
    :cond_19
    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1a

    .line 1127
    const-string v2, "customPanel"

    invoke-static {v0, v1, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1128
    if-eqz v2, :cond_1a

    .line 1129
    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1130
    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1131
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v3, :cond_1a

    .line 1133
    nop

    .line 1135
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1136
    const/4 v4, 0x0

    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1137
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1138
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1139
    iput v4, v3, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1140
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1144
    :cond_1a
    new-array v2, v8, [I

    const/4 v3, -0x1

    const/4 v4, 0x0

    aput v3, v2, v4

    const/4 v3, -0x3

    const/4 v4, 0x1

    aput v3, v2, v4

    const/4 v3, 0x2

    const/4 v5, -0x2

    aput v5, v2, v3

    .line 1147
    nop

    .line 1148
    move-object/from16 v3, v17

    const/4 v11, 0x0

    :goto_b
    if-ge v11, v8, :cond_20

    aget v5, v2, v11

    .line 1149
    invoke-virtual {v1, v5}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v5

    .line 1150
    if-nez v5, :cond_1b

    goto :goto_e

    .line 1151
    :cond_1b
    if-nez v3, :cond_1c

    move-object v3, v5

    .line 1152
    :cond_1c
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setGravity(I)V

    .line 1153
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 1154
    if-eqz v7, :cond_1d

    move v6, v9

    goto :goto_c

    .line 1155
    :cond_1d
    const/high16 v6, 0x41600000    # 14.0f

    .line 1154
    :goto_c
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 1156
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1157
    if-nez v7, :cond_1e

    move v6, v4

    goto :goto_d

    :cond_1e
    const/4 v6, 0x0

    :goto_d
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 1161
    invoke-virtual {v5}, Landroid/widget/Button;->getPaddingLeft()I

    move-result v6

    .line 1162
    invoke-virtual {v5}, Landroid/widget/Button;->getPaddingRight()I

    move-result v12

    .line 1161
    const/4 v13, 0x0

    invoke-virtual {v5, v6, v13, v12, v13}, Landroid/widget/Button;->setPadding(IIII)V

    .line 1163
    invoke-virtual {v5, v13}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 1164
    invoke-virtual {v5, v13}, Landroid/widget/Button;->setMinWidth(I)V

    .line 1165
    invoke-virtual {v5, v13}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 1166
    invoke-virtual {v5, v10}, Landroid/widget/Button;->setHeight(I)V

    .line 1167
    invoke-virtual {v5}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_1f

    .line 1168
    invoke-virtual {v5}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    iput v10, v6, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1169
    invoke-virtual {v5}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1148
    :cond_1f
    :goto_e
    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    .line 1176
    :cond_20
    if-eqz v3, :cond_22

    .line 1177
    invoke-virtual {v3}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_21

    .line 1178
    invoke-virtual {v3}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    move-object/from16 v17, v2

    check-cast v17, Landroid/view/View;

    goto :goto_f

    :cond_21
    nop

    :goto_f
    move-object/from16 v2, v17

    .line 1179
    invoke-static {v2, v10}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 1180
    if-eqz v2, :cond_22

    .line 1181
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/View;

    if-eqz v3, :cond_22

    .line 1182
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 1183
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setMinimumHeight(I)V

    .line 1184
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-eqz v3, :cond_22

    .line 1185
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-ne v3, v10, :cond_22

    .line 1187
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    const/4 v4, -0x2

    iput v4, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1189
    nop

    .line 1190
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 1189
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1194
    :cond_22
    const-string v2, "materialTitleDivider"

    move-object/from16 v3, v19

    invoke-static {v0, v3, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1196
    const-string v2, "materialButtonDivider"

    invoke-static {v0, v3, v2, v14}, Ljp/melodyfiles/app/PluginTrashSupport;->ensureDivider(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;I)V

    .line 1201
    nop

    .line 1202
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1203
    if-eqz v2, :cond_23

    iget v4, v2, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v5, -0x2

    if-eq v4, v5, :cond_23

    .line 1206
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-virtual {v4, v2, v5}, Landroid/view/Window;->setLayout(II)V

    .line 1209
    :cond_23
    invoke-static/range {p0 .. p1}, Ljp/melodyfiles/app/PluginTrashSupport;->compensateButtonRow(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1210
    invoke-virtual {v3}, Landroid/view/View;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1212
    goto :goto_10

    .line 1211
    :catchall_0
    move-exception v0

    .line 1213
    :goto_10
    return-void
.end method

.method private static alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 11

    .line 425
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 426
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, v0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 427
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v3, "message"

    const-string v4, "id"

    const-string v5, "android"

    invoke-virtual {p0, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 429
    const/4 v3, 0x0

    if-nez p0, :cond_0

    move-object p0, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p1, p0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 430
    :goto_0
    instance-of v4, p0, Landroid/widget/TextView;

    if-nez v4, :cond_1

    return-void

    .line 431
    :cond_1
    check-cast p0, Landroid/widget/TextView;

    .line 432
    nop

    .line 433
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    .line 434
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_3

    .line 435
    move v8, v5

    move v7, v6

    :goto_1
    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-ge v7, v9, :cond_4

    .line 436
    invoke-interface {v4, v7}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    const/16 v10, 0xa

    if-ne v9, v10, :cond_2

    add-int/lit8 v8, v8, 0x1

    .line 435
    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 434
    :cond_3
    move v8, v5

    .line 439
    :cond_4
    if-gt v8, v5, :cond_5

    const/high16 v1, 0x42300000    # 44.0f

    goto :goto_2

    :cond_5
    int-to-float v4, v8

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v4, v5

    add-float/2addr v1, v4

    :goto_2
    mul-float/2addr v1, v0

    .line 438
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 440
    const v1, 0x800013

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 441
    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 442
    invoke-virtual {p0, v2, v6, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 443
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setHeight(I)V

    .line 444
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 445
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 446
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 447
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    :cond_6
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_7

    .line 450
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    goto :goto_3

    :cond_7
    move-object v1, v3

    .line 451
    :goto_3
    const/4 v2, -0x2

    if-eqz v1, :cond_a

    .line 452
    invoke-virtual {v1, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 453
    invoke-virtual {v1, v0}, Landroid/view/View;->setMinimumHeight(I)V

    .line 454
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    if-eqz v4, :cond_8

    .line 455
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iput v0, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 456
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    :cond_8
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_9

    .line 459
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/view/View;

    :cond_9
    nop

    .line 460
    if-eqz v3, :cond_a

    .line 461
    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 462
    invoke-virtual {v3, v6}, Landroid/view/View;->setMinimumHeight(I)V

    .line 463
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 464
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 466
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 470
    :cond_a
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 471
    nop

    .line 472
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 473
    if-eqz v0, :cond_b

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v1, :cond_b

    .line 474
    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 475
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 478
    :cond_b
    invoke-virtual {p0}, Landroid/widget/TextView;->requestLayout()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 480
    goto :goto_4

    .line 479
    :catchall_0
    move-exception p0

    .line 481
    :goto_4
    return-void
.end method

.method public static alignTrashDialog(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 4

    .line 1218
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignDialogChrome(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1220
    :try_start_0
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 1223
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 1224
    if-eqz v0, :cond_0

    .line 1225
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$6;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$6;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    goto :goto_1

    .line 1229
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "message"

    const-string v2, "id"

    const-string v3, "android"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1231
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1232
    :goto_0
    if-eqz v0, :cond_2

    .line 1233
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$7;

    invoke-direct {v1, p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport$7;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1239
    :cond_2
    :goto_1
    goto :goto_2

    .line 1238
    :catchall_0
    move-exception p0

    .line 1240
    :goto_2
    return-void
.end method

.method private static alignTrashRows(Landroid/app/Activity;Landroid/app/AlertDialog;)V
    .locals 14

    .line 485
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object v0

    .line 486
    if-nez v0, :cond_0

    .line 487
    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->alignEmptyMessage(Landroid/app/Activity;Landroid/app/AlertDialog;)V

    .line 488
    return-void

    .line 490
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 491
    const/high16 v1, 0x41800000    # 16.0f

    mul-float v2, p0, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 492
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 493
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 494
    nop

    .line 495
    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_0
    invoke-virtual {v0}, Landroid/widget/ListView;->getChildCount()I

    move-result v8

    if-ge v6, v8, :cond_7

    .line 496
    invoke-virtual {v0, v6}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 497
    instance-of v9, v8, Landroid/widget/TextView;

    if-nez v9, :cond_1

    goto :goto_3

    .line 498
    :cond_1
    check-cast v8, Landroid/widget/TextView;

    .line 499
    invoke-virtual {v8}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v9

    .line 500
    nop

    .line 501
    const/16 v10, 0xa

    if-eqz v9, :cond_3

    .line 502
    move v12, v4

    move v11, v5

    :goto_1
    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-ge v11, v13, :cond_4

    .line 503
    invoke-interface {v9, v11}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v13

    if-ne v13, v10, :cond_2

    add-int/lit8 v12, v12, 0x1

    .line 502
    :cond_2
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 501
    :cond_3
    move v12, v4

    .line 510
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

    .line 511
    :goto_2
    mul-float/2addr v9, p0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 512
    add-int/lit8 v11, v9, 0x1

    add-int/2addr v7, v11

    .line 513
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 514
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 515
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 516
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 517
    const v10, 0x800013

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 518
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 519
    invoke-virtual {v8, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 520
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 521
    invoke-virtual {v8}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    .line 522
    if-eqz v10, :cond_6

    .line 523
    iput v9, v10, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 524
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    :cond_6
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 531
    :cond_7
    if-lez v7, :cond_8

    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 532
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    iput v7, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 533
    invoke-virtual {v0}, Landroid/widget/ListView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    :cond_8
    invoke-virtual {v0}, Landroid/widget/ListView;->requestLayout()V

    .line 536
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 537
    nop

    .line 538
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    .line 539
    if-eqz p0, :cond_9

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    if-lez v0, :cond_9

    .line 540
    const/4 v0, -0x2

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 541
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 545
    :cond_9
    goto :goto_4

    .line 544
    :catchall_0
    move-exception p0

    .line 546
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

    const-string v1, " B"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 244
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

    .line 610
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 611
    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 612
    invoke-static {p2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 613
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 614
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float/2addr p0, p2

    .line 616
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p2, 0x1

    invoke-static {p2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 p2, -0x1

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 614
    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    return-object v0
.end method

.method public static chromeDividerColor(Z)I
    .locals 0

    .line 575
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

    .line 579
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

    .line 909
    :try_start_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 910
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 911
    const-string v1, "buttonPanel"

    invoke-static {p0, p1, v1}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 912
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    .line 913
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_5

    .line 915
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 916
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 917
    const/high16 v2, 0x42300000    # 44.0f

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 918
    const v2, 0x6d663635

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    .line 920
    instance-of v4, v3, Ljava/lang/Integer;

    const/4 v5, 0x2

    if-eqz v4, :cond_2

    .line 921
    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    .line 923
    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v3

    .line 924
    if-gt v3, p0, :cond_3

    return-void

    .line 925
    :cond_3
    sub-int/2addr v3, p0

    sub-int v3, p0, v3

    .line 926
    div-int/2addr p0, v5

    if-ge v3, p0, :cond_4

    return-void

    .line 927
    :cond_4
    nop

    .line 928
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 927
    invoke-virtual {v0, v2, p0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    move p0, v3

    .line 933
    :goto_0
    nop

    .line 934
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

    .line 937
    move v3, v4

    :goto_1
    const/4 v5, 0x0

    if-ge v3, v0, :cond_6

    aget v6, v2, v3

    .line 938
    invoke-virtual {p1, v6}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v6

    .line 939
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    instance-of v7, v7, Landroid/view/View;

    if-eqz v7, :cond_5

    .line 940
    invoke-virtual {v6}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 941
    goto :goto_2

    .line 937
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_6
    move-object p1, v5

    .line 944
    :goto_2
    if-nez p1, :cond_7

    move-object p1, v1

    .line 945
    :cond_7
    :goto_3
    if-eqz p1, :cond_b

    .line 946
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    .line 947
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v2

    .line 946
    invoke-virtual {p1, v0, v4, v2, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 948
    invoke-virtual {p1, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 949
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 950
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 951
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 953
    :cond_8
    if-ne p1, v1, :cond_9

    goto :goto_4

    .line 954
    :cond_9
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_a

    .line 955
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :cond_a
    move-object p1, v5

    goto :goto_3

    .line 958
    :cond_b
    :goto_4
    goto :goto_6

    .line 914
    :cond_c
    :goto_5
    return-void

    .line 957
    :catchall_0
    move-exception p0

    .line 959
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

    .line 651
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 652
    const/4 v1, -0x1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 657
    invoke-virtual {v0, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 658
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 659
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 660
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 661
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 662
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 664
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float/2addr p0, p2

    .line 665
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 664
    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 666
    nop

    .line 667
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 666
    invoke-virtual {v0, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 669
    :cond_0
    return-void

    .line 673
    :cond_1
    const/4 v0, 0x0

    .line 674
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    .line 676
    invoke-virtual {v4, p1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 677
    :goto_0
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p1

    const-string v5, "buttonPanel"

    const-string v6, "topPanel"

    const-string v7, "android"

    const-string v8, "id"

    if-nez p1, :cond_4

    .line 678
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    .line 679
    instance-of v9, p1, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_2

    move-object v9, p1

    check-cast v9, Landroid/widget/LinearLayout;

    .line 680
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v10

    if-ne v10, v3, :cond_2

    .line 682
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    .line 683
    invoke-virtual {v10, v6, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 682
    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 685
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    .line 686
    invoke-virtual {v10, v5, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 685
    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_2

    .line 688
    nop

    .line 689
    move-object v0, v9

    goto :goto_2

    .line 691
    :cond_2
    instance-of v5, p1, Landroid/view/ViewGroup;

    if-eqz v5, :cond_3

    .line 692
    check-cast p1, Landroid/view/ViewGroup;

    .line 693
    move v5, v2

    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_3

    .line 694
    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 693
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 696
    :cond_3
    goto :goto_0

    .line 697
    :cond_4
    :goto_2
    if-nez v0, :cond_5

    return-void

    .line 698
    :cond_5
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v6, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 700
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5, v8, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 702
    nop

    .line 703
    move v5, v2

    :goto_3
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_8

    .line 704
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 705
    const-string v7, "materialTitleDivider"

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 706
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v7

    if-ne v7, p1, :cond_6

    add-int/lit8 v1, v5, 0x1

    .line 707
    :cond_6
    const-string v7, "materialButtonDivider"

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 708
    invoke-virtual {v6}, Landroid/view/View;->getId()I

    move-result v6

    if-ne v6, v4, :cond_7

    move v1, v5

    .line 703
    :cond_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 710
    :cond_8
    if-gez v1, :cond_9

    return-void

    .line 711
    :cond_9
    invoke-static {v3}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDividerColor(Z)I

    move-result p1

    if-ne p3, p1, :cond_a

    move v2, v3

    .line 712
    :cond_a
    invoke-static {p0, p2, v2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeDivider(Landroid/app/Activity;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {v0, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 713
    return-void
.end method

.method private static findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 645
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v0, "id"

    const-string v1, "android"

    invoke-virtual {p0, p2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 646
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

    .line 1255
    :try_start_0
    const-string v0, "browseRoot"

    invoke-static {p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1256
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 1257
    :cond_0
    check-cast v0, Landroid/view/View;

    .line 1259
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1260
    instance-of v1, p1, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v1, :cond_1

    .line 1261
    check-cast p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p1

    goto :goto_0

    .line 1263
    :cond_1
    const-string p1, "darkMode"

    invoke-static {p0, p1}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 1264
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1265
    const/high16 p1, -0x1000000

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 1267
    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1268
    sget p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Ljp/melodyfiles/app/PluginTrashSupport;->navBackdropGen:I

    .line 1269
    new-instance v1, Ljp/melodyfiles/app/PluginTrashSupport$8;

    invoke-direct {v1, p1, p0, v0}, Ljp/melodyfiles/app/PluginTrashSupport$8;-><init>(ILandroid/app/Activity;Landroid/view/View;)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1278
    goto :goto_2

    .line 1256
    :cond_3
    :goto_1
    return-void

    .line 1277
    :catchall_0
    move-exception p0

    .line 1279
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
    .locals 20

    .line 753
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "parentPanel"

    const-string v0, "android"

    const-string v4, "id"

    const-string v5, "buttonPanel"

    :try_start_0
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v7, "materialMode"

    .line 754
    invoke-static {v1, v7}, Ljp/melodyfiles/app/PluginTrashSupport;->getField(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    .line 753
    invoke-virtual {v6, v7}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 755
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v7

    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    .line 756
    const/high16 v8, 0x42300000    # 44.0f

    mul-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    .line 757
    const/high16 v9, 0x41800000    # 16.0f

    mul-float v10, v7, v9

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 758
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v5, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v11

    .line 760
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v3, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 762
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

    .line 774
    nop

    .line 775
    nop

    .line 776
    move v0, v14

    move v9, v0

    move v15, v9

    :goto_0
    if-ge v0, v12, :cond_2

    aget v14, v13, v0

    .line 777
    invoke-virtual {v2, v14}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v14

    .line 778
    if-eqz v14, :cond_1

    .line 779
    invoke-virtual {v14}, Landroid/widget/Button;->getVisibility()I

    move-result v18

    if-eqz v18, :cond_0

    .line 780
    goto :goto_1

    .line 781
    :cond_0
    add-int/lit8 v9, v9, 0x1

    .line 782
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v18

    if-eqz v18, :cond_1

    .line 783
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-interface {v14}, Ljava/lang/CharSequence;->length()I

    move-result v14

    add-int/2addr v15, v14

    .line 776
    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    const/4 v14, 0x0

    goto :goto_0

    .line 785
    :cond_2
    nop

    .line 786
    if-lt v9, v12, :cond_3

    const/16 v0, 0xd

    if-le v15, v0, :cond_3

    .line 787
    const/high16 v0, 0x40800000    # 4.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v10

    .line 788
    :cond_3
    const/4 v7, 0x0

    :goto_2
    if-ge v7, v12, :cond_f

    aget v0, v13, v7

    .line 789
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    .line 790
    if-nez v0, :cond_4

    move/from16 v19, v4

    const/4 v4, 0x1

    goto/16 :goto_b

    .line 791
    :cond_4
    const/16 v14, 0x11

    invoke-virtual {v0, v14}, Landroid/widget/Button;->setGravity(I)V

    .line 792
    const/4 v14, 0x0

    invoke-virtual {v0, v14}, Landroid/widget/Button;->setIncludeFontPadding(Z)V

    .line 793
    if-eqz v6, :cond_5

    const/high16 v14, 0x41800000    # 16.0f

    goto :goto_3

    .line 794
    :cond_5
    const/high16 v14, 0x41600000    # 14.0f

    .line 793
    :goto_3
    invoke-virtual {v0, v14}, Landroid/widget/Button;->setTextSize(F)V

    .line 795
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v14}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 796
    if-nez v6, :cond_6

    const/4 v14, 0x1

    goto :goto_4

    :cond_6
    const/4 v14, 0x0

    :goto_4
    invoke-virtual {v0, v14}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 797
    const/4 v14, 0x0

    invoke-virtual {v0, v10, v14, v10, v14}, Landroid/widget/Button;->setPadding(IIII)V

    .line 798
    invoke-virtual {v0, v14}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 799
    invoke-virtual {v0, v14}, Landroid/widget/Button;->setMinWidth(I)V

    .line 800
    invoke-virtual {v0, v14}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 801
    invoke-virtual {v0, v8}, Landroid/widget/Button;->setHeight(I)V

    .line 802
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    const/16 v15, 0x10

    if-eqz v14, :cond_9

    .line 803
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    iput v8, v14, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 804
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    instance-of v14, v14, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v14, :cond_7

    .line 806
    nop

    .line 808
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v14

    check-cast v14, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 809
    const/4 v9, 0x0

    iput v9, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 810
    iput v9, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 812
    :cond_7
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v9, v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v9, :cond_8

    .line 814
    nop

    .line 816
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    .line 817
    const/4 v14, 0x0

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 818
    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 820
    :cond_8
    invoke-virtual {v0}, Landroid/widget/Button;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 822
    :cond_9
    invoke-virtual {v0}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v9

    instance-of v9, v9, Landroid/view/View;

    if-eqz v9, :cond_a

    .line 823
    invoke-virtual {v0}, Landroid/widget/Button;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_5

    :cond_a
    const/4 v0, 0x0

    :goto_5
    move-object v9, v0

    .line 824
    :goto_6
    if-eqz v9, :cond_e

    invoke-virtual {v9}, Landroid/view/View;->getId()I

    move-result v0

    if-eq v0, v4, :cond_e

    .line 825
    invoke-static {v9, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 826
    const/4 v14, 0x0

    invoke-virtual {v9, v14}, Landroid/view/View;->setMinimumHeight(I)V

    .line 827
    instance-of v0, v9, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_b

    .line 828
    move-object v14, v9

    check-cast v14, Landroid/widget/LinearLayout;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 832
    nop

    .line 833
    :try_start_1
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v12, "setAllowStacking"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move/from16 v19, v4

    const/4 v15, 0x1

    :try_start_2
    new-array v4, v15, [Ljava/lang/Class;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    sget-object v15, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/16 v17, 0x0

    aput-object v15, v4, v17

    invoke-virtual {v0, v12, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 836
    const/4 v4, 0x1

    :try_start_4
    new-array v12, v4, [Ljava/lang/Object;

    sget-object v15, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v16, 0x0

    aput-object v15, v12, v16

    invoke-virtual {v0, v14, v12}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 838
    goto :goto_8

    .line 837
    :catchall_0
    move-exception v0

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_7

    :catchall_2
    move-exception v0

    move v4, v15

    goto :goto_8

    :catchall_3
    move-exception v0

    move/from16 v19, v4

    :goto_7
    const/4 v4, 0x1

    .line 839
    :goto_8
    const/4 v12, 0x0

    :try_start_5
    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 841
    nop

    .line 842
    invoke-virtual {v14}, Landroid/widget/LinearLayout;->getGravity()I

    move-result v0

    and-int/lit8 v0, v0, 0x7

    const/16 v12, 0x10

    or-int/2addr v0, v12

    .line 841
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    goto :goto_9

    .line 827
    :cond_b
    move/from16 v19, v4

    move v12, v15

    const/4 v4, 0x1

    .line 845
    :goto_9
    invoke-virtual {v9}, Landroid/view/View;->getId()I

    move-result v0

    if-ne v0, v11, :cond_c

    goto :goto_b

    .line 846
    :cond_c
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-eqz v0, :cond_d

    .line 847
    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    move-object v9, v0

    goto :goto_a

    :cond_d
    const/4 v9, 0x0

    :goto_a
    move v15, v12

    move/from16 v4, v19

    const/4 v12, 0x3

    goto :goto_6

    .line 824
    :cond_e
    move/from16 v19, v4

    const/4 v4, 0x1

    .line 788
    :goto_b
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v19

    const/4 v12, 0x3

    goto/16 :goto_2

    .line 850
    :cond_f
    invoke-static {v1, v2, v5}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 851
    invoke-static {v0, v8}, Ljp/melodyfiles/app/PluginTrashSupport;->pinRow(Landroid/view/View;I)V

    .line 852
    if-eqz v0, :cond_10

    .line 853
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/view/View;->setMinimumHeight(I)V

    .line 857
    :cond_10
    move-object v4, v0

    .line 858
    :goto_c
    if-eqz v4, :cond_14

    .line 859
    invoke-virtual {v4}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    .line 860
    invoke-virtual {v4}, Landroid/view/View;->getPaddingRight()I

    move-result v6

    .line 859
    const/4 v7, 0x0

    invoke-virtual {v4, v5, v7, v6, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 861
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_12

    .line 863
    nop

    .line 865
    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 866
    if-eq v4, v0, :cond_11

    .line 867
    const/4 v6, 0x0

    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 868
    iput v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 870
    :cond_11
    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 872
    :cond_12
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    instance-of v5, v5, Landroid/view/View;

    if-eqz v5, :cond_13

    .line 873
    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_c

    :cond_13
    const/4 v4, 0x0

    goto :goto_c

    .line 875
    :cond_14
    invoke-static {v1, v2, v3}, Ljp/melodyfiles/app/PluginTrashSupport;->findPanel(Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 876
    if-eqz v0, :cond_15

    .line 877
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 878
    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 879
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    if-eqz v1, :cond_15

    .line 880
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v3, -0x2

    iput v3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 882
    nop

    .line 883
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 882
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 886
    :cond_15
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 887
    nop

    .line 888
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 889
    if-eqz v0, :cond_16

    .line 890
    invoke-virtual/range {p1 .. p1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v2, -0x2

    invoke-virtual {v1, v0, v2}, Landroid/view/Window;->setLayout(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 895
    :cond_16
    goto :goto_d

    .line 894
    :catchall_4
    move-exception v0

    .line 896
    :goto_d
    return-void
.end method

.method private static pinRow(Landroid/view/View;I)V
    .locals 3

    .line 719
    if-nez p0, :cond_0

    return-void

    .line 720
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 721
    invoke-virtual {p0, p1}, Landroid/view/View;->setMinimumHeight(I)V

    .line 722
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 723
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 724
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_1

    .line 726
    nop

    .line 728
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 729
    iput v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 730
    iput v2, p1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 736
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    instance-of p1, p1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p1, :cond_2

    .line 738
    nop

    .line 739
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, 0x0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 741
    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 743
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

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u300d\u3092\u5b8c\u5168\u306b\u524a\u9664\u3057\u307e\u3059\u304b\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    const-string v2, "\u4ef6\u3092\u5b8c\u5168\u306b\u524a\u9664\u3057\u307e\u3059\u304b\uff1f\n\u30d5\u30a9\u30eb\u30c0\u306e\u5834\u5408\u306f\u4e2d\u8eab\u3082\u524a\u9664\u3055\u308c\u307e\u3059\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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
    .locals 3

    .line 589
    if-nez p0, :cond_0

    return-void

    .line 590
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 591
    const/high16 v1, 0x42300000    # 44.0f

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 592
    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 593
    const v2, 0x800013

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 594
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 595
    invoke-virtual {p0, v0, v2, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 596
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setHeight(I)V

    .line 597
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    .line 598
    invoke-static {p2}, Ljp/melodyfiles/app/PluginTrashSupport;->chromeTextColor(Z)I

    move-result p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 599
    if-eqz p1, :cond_1

    const/high16 p2, 0x41900000    # 18.0f

    goto :goto_0

    .line 600
    :cond_1
    const/high16 p2, 0x41a00000    # 20.0f

    .line 599
    :goto_0
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 601
    if-eqz p1, :cond_2

    .line 602
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_1

    .line 605
    :cond_2
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 601
    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 606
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

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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
