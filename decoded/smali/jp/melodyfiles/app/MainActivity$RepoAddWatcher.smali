.class Ljp/melodyfiles/app/MainActivity$RepoAddWatcher;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field private final input:Landroid/widget/EditText;

.field private final button:Landroid/widget/Button;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/Button;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$RepoAddWatcher;->input:Landroid/widget/EditText;

    iput-object p2, p0, Ljp/melodyfiles/app/MainActivity$RepoAddWatcher;->button:Landroid/widget/Button;

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$RepoAddWatcher;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$RepoAddWatcher;->button:Landroid/widget/Button;

    if-eqz v1, :cond_1

    if-lez v0, :cond_0

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setAlpha(F)V

    goto :cond_1

    :cond_0
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setEnabled(Z)V

    const v2, 0x3eb33333    # 0.35f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setAlpha(F)V

    :cond_1
    return-void
.end method
