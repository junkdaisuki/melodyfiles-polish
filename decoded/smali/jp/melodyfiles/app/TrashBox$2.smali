.class Ljp/melodyfiles/app/TrashBox$2;
.super Ljava/lang/Object;
.source "TrashBox.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/TrashBox;->showTrash(Ljp/melodyfiles/app/MainActivity;)V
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

    iput-object p1, p0, Ljp/melodyfiles/app/TrashBox$2;->val$a:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Ljp/melodyfiles/app/TrashBox$2;->val$a:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1, p2}, Ljp/melodyfiles/app/TrashBox;->access$000(Ljp/melodyfiles/app/MainActivity;I)V

    return-void
.end method
