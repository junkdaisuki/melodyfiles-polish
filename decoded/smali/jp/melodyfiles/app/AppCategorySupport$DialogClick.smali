.class final Ljp/melodyfiles/app/AppCategorySupport$DialogClick;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/AppCategorySupport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DialogClick"
.end annotation


# static fields
.field static final BACK:I = 0x4

.field static final CHOICE:I = 0x1

.field static final CLOSE:I = 0x3

.field static final RESET:I = 0x2

.field static final SET:I = 0x5

.field static final SET_SORT:I = 0x7

.field static final SORT_CHOICE:I = 0x6


# instance fields
.field private final action:I

.field private final activity:Landroid/app/Activity;

.field private final intValue:I

.field private final value:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;IZ)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;-><init>(Landroid/app/Activity;IZI)V

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;IZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    iput p2, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    iput-boolean p3, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->value:Z

    iput p4, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->intValue:I

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    :try_start_0
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$600(Landroid/app/Activity;)V

    goto/16 :goto_1

    :cond_0
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v1, 0x6

    if-ne p1, v1, :cond_1

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$700(Landroid/app/Activity;)V

    goto/16 :goto_1

    :cond_1
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const-string v3, "app_sort_mode"

    const-string v4, "app_show_system"

    if-ne p1, v1, :cond_2

    :try_start_1
    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$800(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->applyAppFilter(Landroid/app/Activity;)V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    :goto_0
    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->showAppFilterDialog(Landroid/app/Activity;)V

    goto :goto_1

    :cond_2
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$900(Landroid/app/Activity;)V

    goto :goto_1

    :cond_3
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    goto :goto_0

    :cond_4
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x5

    if-ne p1, v0, :cond_5

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$800(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->value:Z

    invoke-interface {p1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->applyAppFilter(Landroid/app/Activity;)V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    goto :goto_0

    :cond_5
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x7

    if-ne p1, v0, :cond_7

    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->intValue:I

    if-ltz p1, :cond_6

    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->intValue:I

    invoke-static {}, Ljp/melodyfiles/app/AppCategorySupport;->access$1000()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-ge p1, v0, :cond_6

    iget v2, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->intValue:I

    :cond_6
    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$800(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->applyAppFilter(Landroid/app/Activity;)V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :cond_7
    :goto_1
    return-void
.end method
