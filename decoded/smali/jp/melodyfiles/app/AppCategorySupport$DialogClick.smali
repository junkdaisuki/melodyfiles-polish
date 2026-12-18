.class final Ljp/melodyfiles/app/AppCategorySupport$DialogClick;
.super Ljava/lang/Object;
.source "AppCategorySupport.java"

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


# instance fields
.field private final action:I

.field private final activity:Landroid/app/Activity;

.field private final value:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    iput p2, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    iput-boolean p3, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->value:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    :try_start_0
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$100(Landroid/app/Activity;)V

    goto :goto_0

    :cond_0
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x2

    const-string v2, "app_show_system"

    if-ne p1, v1, :cond_1

    :try_start_1
    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$200(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->applyAppFilter(Landroid/app/Activity;)V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->showAppFilterDialog(Landroid/app/Activity;)V

    goto :goto_0

    :cond_1
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;)V

    goto :goto_0

    :cond_2
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->showAppFilterDialog(Landroid/app/Activity;)V

    goto :goto_0

    :cond_3
    iget p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->action:I

    const/4 v0, 0x5

    if-ne p1, v0, :cond_4

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$200(Landroid/app/Activity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->value:Z

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->applyAppFilter(Landroid/app/Activity;)V

    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$DialogClick;->activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->showAppFilterDialog(Landroid/app/Activity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p1

    :goto_1
    return-void
.end method
