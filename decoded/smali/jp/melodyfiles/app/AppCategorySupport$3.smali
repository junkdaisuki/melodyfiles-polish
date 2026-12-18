.class Ljp/melodyfiles/app/AppCategorySupport$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/AppCategorySupport;->ensureMetadataPreload(Landroid/app/Activity;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$copy:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Ljp/melodyfiles/app/AppCategorySupport$3;->val$copy:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Ljp/melodyfiles/app/AppCategorySupport$3;->val$copy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v2, v0}, Ljp/melodyfiles/app/AppCategorySupport;->access$400(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljava/lang/String;

    iget-object v3, p0, Ljp/melodyfiles/app/AppCategorySupport$3;->val$activity:Landroid/app/Activity;

    invoke-static {v3, v2, v0}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljp/melodyfiles/app/AppCategorySupport$AppMeta;

    goto :goto_0

    :cond_1
    return-void
.end method
