.class Ljp/melodyfiles/app/AppCategorySupport$1;
.super Ljava/lang/Object;
.source "AppCategorySupport.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/AppCategorySupport;->ensureClearButton(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    :try_start_0
    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$1;->val$activity:Landroid/app/Activity;

    const-string v0, "searchBox"

    invoke-static {p1, v0}, Ljp/melodyfiles/app/AppCategorySupport;->access$000(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    if-eqz p1, :cond_0

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/AppCategorySupport$1;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Ljp/melodyfiles/app/AppCategorySupport;->applyAppFilter(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    return-void
.end method
