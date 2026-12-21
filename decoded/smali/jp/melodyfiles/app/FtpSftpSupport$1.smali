.class Ljp/melodyfiles/app/FtpSftpSupport$1;
.super Ljava/lang/Object;
.source "FtpSftpSupport.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/FtpSftpSupport;->showEdit(Landroid/app/Activity;I[Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$authGroup:Landroid/widget/RadioGroup;

.field final synthetic val$keyBox:Landroid/widget/LinearLayout;

.field final synthetic val$passBox:Landroid/widget/LinearLayout;

.field final synthetic val$phraseBox:Landroid/widget/LinearLayout;

.field final synthetic val$port:Landroid/widget/EditText;

.field final synthetic val$portBox:Landroid/widget/LinearLayout;

.field final synthetic val$protoGroup:Landroid/widget/RadioGroup;

.field final synthetic val$userBox:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/widget/RadioGroup;Landroid/widget/RadioGroup;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 767
    iput-object p1, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$protoGroup:Landroid/widget/RadioGroup;

    iput-object p2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    iput-object p3, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$portBox:Landroid/widget/LinearLayout;

    iput-object p4, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$userBox:Landroid/widget/LinearLayout;

    iput-object p5, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$passBox:Landroid/widget/LinearLayout;

    iput-object p6, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$keyBox:Landroid/widget/LinearLayout;

    iput-object p7, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$phraseBox:Landroid/widget/LinearLayout;

    iput-object p8, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$port:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 769
    iget-object v0, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$protoGroup:Landroid/widget/RadioGroup;

    invoke-static {v0}, Ljp/melodyfiles/app/FtpSftpSupport;->access$300(Landroid/widget/RadioGroup;)I

    move-result v0

    .line 770
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    invoke-static {v1}, Ljp/melodyfiles/app/FtpSftpSupport;->access$300(Landroid/widget/RadioGroup;)I

    move-result v1

    .line 772
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v0, v3, :cond_0

    move v6, v4

    goto :goto_0

    :cond_0
    move v6, v5

    :goto_0
    invoke-static {v2, v4, v6}, Ljp/melodyfiles/app/FtpSftpSupport;->access$400(Landroid/widget/RadioGroup;IZ)V

    .line 773
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    if-ne v0, v4, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    move v6, v5

    :goto_1
    invoke-static {v2, v3, v6}, Ljp/melodyfiles/app/FtpSftpSupport;->access$400(Landroid/widget/RadioGroup;IZ)V

    .line 774
    if-nez v0, :cond_2

    if-eqz v1, :cond_2

    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    invoke-static {v2, v5}, Ljp/melodyfiles/app/FtpSftpSupport;->access$500(Landroid/widget/RadioGroup;I)V

    .line 775
    :cond_2
    if-ne v0, v4, :cond_3

    if-ne v1, v4, :cond_3

    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    invoke-static {v2, v5}, Ljp/melodyfiles/app/FtpSftpSupport;->access$500(Landroid/widget/RadioGroup;I)V

    .line 776
    :cond_3
    if-ne v0, v3, :cond_4

    if-ne v1, v3, :cond_4

    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    invoke-static {v1, v5}, Ljp/melodyfiles/app/FtpSftpSupport;->access$500(Landroid/widget/RadioGroup;I)V

    .line 777
    :cond_4
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$authGroup:Landroid/widget/RadioGroup;

    invoke-static {v1}, Ljp/melodyfiles/app/FtpSftpSupport;->access$300(Landroid/widget/RadioGroup;)I

    move-result v1

    .line 778
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$portBox:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    if-nez v0, :cond_5

    move v7, v6

    goto :goto_2

    :cond_5
    move v7, v5

    :goto_2
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 779
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$userBox:Landroid/widget/LinearLayout;

    if-ne v1, v3, :cond_6

    move v3, v6

    goto :goto_3

    :cond_6
    move v3, v5

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 780
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$passBox:Landroid/widget/LinearLayout;

    if-nez v1, :cond_7

    move v3, v5

    goto :goto_4

    :cond_7
    move v3, v6

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 781
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$keyBox:Landroid/widget/LinearLayout;

    if-ne v1, v4, :cond_8

    move v3, v5

    goto :goto_5

    :cond_8
    move v3, v6

    :goto_5
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 782
    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$phraseBox:Landroid/widget/LinearLayout;

    if-ne v1, v4, :cond_9

    goto :goto_6

    :cond_9
    move v5, v6

    :goto_6
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 783
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$port:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    if-eqz v0, :cond_b

    .line 784
    iget-object v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$1;->val$port:Landroid/widget/EditText;

    if-ne v0, v4, :cond_a

    const-string v0, "21"

    goto :goto_7

    :cond_a
    const-string v0, "22"

    :goto_7
    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 786
    :cond_b
    return-void
.end method
