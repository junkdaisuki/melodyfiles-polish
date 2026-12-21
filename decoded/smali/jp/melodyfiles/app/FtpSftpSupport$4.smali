.class Ljp/melodyfiles/app/FtpSftpSupport$4;
.super Ljava/lang/Object;
.source "FtpSftpSupport.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljp/melodyfiles/app/FtpSftpSupport;->showEdit(Landroid/app/Activity;I[Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$authGroup:Landroid/widget/RadioGroup;

.field final synthetic val$existing:Lorg/json/JSONObject;

.field final synthetic val$host:Landroid/widget/EditText;

.field final synthetic val$index:I

.field final synthetic val$key:Landroid/widget/EditText;

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$pass:Landroid/widget/EditText;

.field final synthetic val$phrase:Landroid/widget/EditText;

.field final synthetic val$port:Landroid/widget/EditText;

.field final synthetic val$protoGroup:Landroid/widget/RadioGroup;

.field final synthetic val$share:Landroid/widget/EditText;

.field final synthetic val$user:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/app/Activity;ILorg/json/JSONObject;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 801
    iput-object p1, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$a:Landroid/app/Activity;

    iput p2, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$index:I

    iput-object p3, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$existing:Lorg/json/JSONObject;

    iput-object p4, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$name:Landroid/widget/EditText;

    iput-object p5, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$protoGroup:Landroid/widget/RadioGroup;

    iput-object p6, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$host:Landroid/widget/EditText;

    iput-object p7, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$port:Landroid/widget/EditText;

    iput-object p8, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$share:Landroid/widget/EditText;

    iput-object p9, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$authGroup:Landroid/widget/RadioGroup;

    iput-object p10, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$user:Landroid/widget/EditText;

    iput-object p11, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$pass:Landroid/widget/EditText;

    iput-object p12, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$key:Landroid/widget/EditText;

    iput-object p13, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$phrase:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 13

    .line 803
    iget-object v0, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$a:Landroid/app/Activity;

    iget v1, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$index:I

    iget-object v2, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$existing:Lorg/json/JSONObject;

    iget-object v3, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$name:Landroid/widget/EditText;

    iget-object v4, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$protoGroup:Landroid/widget/RadioGroup;

    iget-object v5, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$host:Landroid/widget/EditText;

    iget-object v6, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$port:Landroid/widget/EditText;

    iget-object v7, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$share:Landroid/widget/EditText;

    iget-object v8, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$authGroup:Landroid/widget/RadioGroup;

    iget-object v9, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$user:Landroid/widget/EditText;

    iget-object v10, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$pass:Landroid/widget/EditText;

    iget-object v11, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$key:Landroid/widget/EditText;

    iget-object v12, p0, Ljp/melodyfiles/app/FtpSftpSupport$4;->val$phrase:Landroid/widget/EditText;

    invoke-static/range {v0 .. v12}, Ljp/melodyfiles/app/FtpSftpSupport;->access$600(Landroid/app/Activity;ILorg/json/JSONObject;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/RadioGroup;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 805
    return-void
.end method
