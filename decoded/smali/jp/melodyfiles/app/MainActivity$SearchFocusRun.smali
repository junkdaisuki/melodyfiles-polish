.class Ljp/melodyfiles/app/MainActivity$SearchFocusRun;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$SearchFocusRun;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$SearchFocusRun;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->searchBoxForFocus()Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :sfr_done

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$SearchFocusRun;->this$0:Ljp/melodyfiles/app/MainActivity;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Ljp/melodyfiles/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :sfr_done

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :sfr_done
    return-void
.end method
