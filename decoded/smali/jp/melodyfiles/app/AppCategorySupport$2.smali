.class Ljp/melodyfiles/app/AppCategorySupport$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/AppCategorySupport;->sortShown(Landroid/app/Activity;Ljava/util/List;ILandroid/content/pm/PackageManager;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroid/content/pm/ApplicationInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$pm:Landroid/content/pm/PackageManager;

.field final synthetic val$sortMode:I


# direct methods
.method constructor <init>(ILandroid/content/pm/PackageManager;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput p1, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$sortMode:I

    iput-object p2, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    iput-object p3, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I
    .locals 6

    iget v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$sortMode:I

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {p1, p2, v0}, Ljp/melodyfiles/app/AppCategorySupport;->access$100(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)I

    move-result v0

    goto :goto_1

    :cond_0
    const/4 v2, 0x3

    if-gt v0, v2, :cond_1

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$200(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljp/melodyfiles/app/AppCategorySupport;->access$200(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v2, 0x5

    if-gt v0, v2, :cond_2

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {v0, p1, v2}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljp/melodyfiles/app/AppCategorySupport$AppMeta;

    move-result-object v0

    iget-wide v2, v0, Ljp/melodyfiles/app/AppCategorySupport$AppMeta;->lastUpdateTime:J

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {v0, p2, v4}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljp/melodyfiles/app/AppCategorySupport$AppMeta;

    move-result-object v0

    iget-wide v4, v0, Ljp/melodyfiles/app/AppCategorySupport$AppMeta;->lastUpdateTime:J

    :goto_0
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    goto :goto_1

    :cond_2
    const/4 v2, 0x7

    if-gt v0, v2, :cond_3

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {v0, p1, v2}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljp/melodyfiles/app/AppCategorySupport$AppMeta;

    move-result-object v0

    iget-wide v2, v0, Ljp/melodyfiles/app/AppCategorySupport$AppMeta;->firstInstallTime:J

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {v0, p2, v4}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljp/melodyfiles/app/AppCategorySupport$AppMeta;

    move-result-object v0

    iget-wide v4, v0, Ljp/melodyfiles/app/AppCategorySupport$AppMeta;->firstInstallTime:J

    goto :goto_0

    :cond_3
    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {v0, p1, v2}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljp/melodyfiles/app/AppCategorySupport$AppMeta;

    move-result-object v0

    iget-wide v2, v0, Ljp/melodyfiles/app/AppCategorySupport$AppMeta;->size:J

    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$activity:Landroid/app/Activity;

    iget-object v4, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {v0, p2, v4}, Ljp/melodyfiles/app/AppCategorySupport;->access$300(Landroid/app/Activity;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljp/melodyfiles/app/AppCategorySupport$AppMeta;

    move-result-object v0

    iget-wide v4, v0, Ljp/melodyfiles/app/AppCategorySupport$AppMeta;->size:J

    goto :goto_0

    :goto_1
    if-eqz v0, :cond_6

    if-gez v0, :cond_4

    const/4 p1, -0x1

    goto :goto_2

    :cond_4
    move p1, v1

    :goto_2
    iget p2, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$sortMode:I

    and-int/2addr p2, v1

    if-eqz p2, :cond_5

    neg-int p1, p1

    :cond_5
    return p1

    :cond_6
    iget-object v0, p0, Ljp/melodyfiles/app/AppCategorySupport$2;->val$pm:Landroid/content/pm/PackageManager;

    invoke-static {p1, p2, v0}, Ljp/melodyfiles/app/AppCategorySupport;->access$100(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)I

    move-result v0

    if-eqz v0, :cond_7

    return v0

    :cond_7
    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->access$200(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljp/melodyfiles/app/AppCategorySupport;->access$200(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Landroid/content/pm/ApplicationInfo;

    check-cast p2, Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p0, p1, p2}, Ljp/melodyfiles/app/AppCategorySupport$2;->compare(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/ApplicationInfo;)I

    move-result p1

    return p1
.end method
