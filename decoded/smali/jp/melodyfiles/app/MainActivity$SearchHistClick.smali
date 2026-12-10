.class Ljp/melodyfiles/app/MainActivity$SearchHistClick;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;

.field private final query:Ljava/lang/String;

.field private final delete:Z


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;Ljava/lang/String;Z)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$SearchHistClick;->this$0:Ljp/melodyfiles/app/MainActivity;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$SearchHistClick;->query:Ljava/lang/String;

    iput-boolean p3, p0, Ljp/melodyfiles/app/MainActivity$SearchHistClick;->delete:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$SearchHistClick;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$SearchHistClick;->query:Ljava/lang/String;

    iget-boolean p1, p0, Ljp/melodyfiles/app/MainActivity$SearchHistClick;->delete:Z

    invoke-virtual {v0, v1, p1}, Ljp/melodyfiles/app/MainActivity;->searchHistTap(Ljava/lang/String;Z)V

    return-void
.end method
