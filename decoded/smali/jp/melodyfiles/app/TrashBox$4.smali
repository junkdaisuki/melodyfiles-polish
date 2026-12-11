.class Ljp/melodyfiles/app/TrashBox$4;
.super Ljava/lang/Object;
.source "TrashBox.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/TrashBox;->itemMenu(Ljp/melodyfiles/app/MainActivity;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Ljp/melodyfiles/app/MainActivity;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Ljp/melodyfiles/app/TrashBox$4;->val$a:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/TrashBox$4;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p0, Ljp/melodyfiles/app/TrashBox$4;->val$a:Ljp/melodyfiles/app/MainActivity;

    iget-object p2, p0, Ljp/melodyfiles/app/TrashBox$4;->val$name:Ljava/lang/String;

    invoke-static {p1, p2}, Ljp/melodyfiles/app/TrashBox;->access$200(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;)V

    return-void
.end method
