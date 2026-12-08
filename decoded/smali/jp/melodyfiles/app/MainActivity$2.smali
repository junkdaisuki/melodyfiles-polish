.class Ljp/melodyfiles/app/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/MainActivity;->buildBrowsePanel()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    .line 787
    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$2;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 790
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 788
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 789
    iget-object p1, p0, Ljp/melodyfiles/app/MainActivity$2;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-static {p1}, Ljp/melodyfiles/app/MainActivity;->access$1500(Ljp/melodyfiles/app/MainActivity;)V

    return-void
.end method
