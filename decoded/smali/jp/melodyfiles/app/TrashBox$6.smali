.class Ljp/melodyfiles/app/TrashBox$6;
.super Ljava/lang/Object;
.source "TrashBox.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/TrashBox;->confirmEmpty(Ljp/melodyfiles/app/MainActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Ljp/melodyfiles/app/TrashBox$6;->val$a:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    :try_start_0
    iget-object p1, p0, Ljp/melodyfiles/app/TrashBox$6;->val$a:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1}, Ljp/melodyfiles/app/TrashBox;->access$400(Ljp/melodyfiles/app/MainActivity;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget-object v1, p1, v0

    invoke-static {v1}, Ljp/melodyfiles/app/TrashBox;->access$500(Ljava/io/File;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Ljp/melodyfiles/app/TrashBox$6;->val$a:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1}, Ljp/melodyfiles/app/TrashBox;->access$600(Ljp/melodyfiles/app/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p1, p0, Ljp/melodyfiles/app/TrashBox$6;->val$a:Ljp/melodyfiles/app/MainActivity;

    const-string p2, "\u3054\u307f\u7bb1\u3092\u7a7a\u306b\u3057\u307e\u3057\u305f"

    invoke-static {p1, p2}, Ljp/melodyfiles/app/TrashBox;->access$700(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    iget-object p1, p0, Ljp/melodyfiles/app/TrashBox$6;->val$a:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {p1}, Ljp/melodyfiles/app/MainActivity;->refreshAfterChange()V

    iget-object p1, p0, Ljp/melodyfiles/app/TrashBox$6;->val$a:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1}, Ljp/melodyfiles/app/TrashBox;->showTrash(Ljp/melodyfiles/app/MainActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    :goto_1
    nop

    return-void
.end method
