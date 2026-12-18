.class Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "listGuardMoved"

    :try_start_0
    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1100(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)I

    move-result v1

    if-ltz v1, :cond_3

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1200(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1300(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/app/Activity;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Ljp/melodyfiles/app/AppCategorySupport;->access$1400(Ljava/lang/Object;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    const/4 v3, 0x1

    invoke-static {v1, v3}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1202(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;Z)Z

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1500(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->performHapticFeedback(I)Z

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1500(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->cancelPendingInputEvents()V

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1500(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setPressed(Z)V

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1500(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/widget/ListView;

    move-result-object v1

    iget-object v4, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v4}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1100(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)I

    move-result v4

    iget-object v5, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v5}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1500(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/widget/ListView;

    move-result-object v5

    invoke-virtual {v5}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v1, v4}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v2}, Landroid/view/View;->setPressed(Z)V

    :cond_2
    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1300(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/app/Activity;

    move-result-object v1

    const-string v4, "extractAppApk"

    new-array v5, v3, [Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    new-array v6, v3, [Ljava/lang/Object;

    iget-object v7, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v7}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1100(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-static {v1, v4, v5, v6}, Ljp/melodyfiles/app/AppCategorySupport;->access$1600(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener$1;->this$0:Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;

    invoke-static {v1}, Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;->access$1300(Ljp/melodyfiles/app/AppCategorySupport$AppLongPressListener;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1, v0, v3}, Ljp/melodyfiles/app/AppCategorySupport;->access$1700(Ljava/lang/Object;Ljava/lang/String;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    :goto_1
    return-void
.end method
