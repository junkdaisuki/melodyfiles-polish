.class Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/widget/AdapterView$OnItemLongClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ExtDeleteListener"
.end annotation


# instance fields
.field private final action:I

.field private final index:I

.field private final moduleId:Ljava/lang/String;

.field private final moduleName:Ljava/lang/String;

.field final synthetic this$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method constructor <init>(Ljp/melodyfiles/app/MainActivity;IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iput p2, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    iput p3, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    iput-object p4, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleId:Ljava/lang/String;

    iput-object p5, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x93

    if-ne v0, v1, :zip_not_choice

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0, p2}, Ljp/melodyfiles/app/MainActivity;->zipChoiceAction(I)V

    return-void

    :zip_not_choice
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x94

    if-ne v0, v1, :zip_not_pick

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0, p2}, Ljp/melodyfiles/app/MainActivity;->zipPickAction(I)V

    return-void

    :zip_not_pick
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x97

    if-ne v0, v1, :zip_not_cancel

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->zipCancel(I)V

    return-void

    :zip_not_cancel
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x8d

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteOpDialog(I)V

    return-void

    :cond_0
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x8e

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteOpDialog(I)V

    return-void

    :cond_1
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x8c

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remotePasteCancel(I)V

    return-void

    :cond_2
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x86

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteOpDialog(I)V

    return-void

    :cond_3
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x87

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteOpDialog(I)V

    return-void

    :cond_4
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x7f

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1, p2}, Ljp/melodyfiles/app/MainActivity;->remoteFileAction(II)V

    return-void

    :cond_5
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x7d

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteDownloadCancel(I)V

    return-void

    :cond_6
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x72

    if-lt v0, v1, :cond_7

    const/16 v1, 0x77

    if-gt v0, v1, :cond_7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    move v2, p2

    iget v3, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    move-object v4, p1

    invoke-virtual/range {v0 .. v4}, Ljp/melodyfiles/app/MainActivity;->remoteBrowseAction(IIILandroid/content/DialogInterface;)V

    return-void

    :cond_7
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x6e

    if-lt v0, v1, :cond_8

    const/16 v1, 0x71

    if-gt v0, v1, :cond_8

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    move v2, p2

    iget v3, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    move-object v4, p1

    invoke-virtual/range {v0 .. v4}, Ljp/melodyfiles/app/MainActivity;->remoteAction(IIILandroid/content/DialogInterface;)V

    return-void

    :cond_8
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x69

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->openUsbStorageSettings()V

    return-void

    :cond_9
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_a

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    move v2, p2

    iget-object v3, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleId:Ljava/lang/String;

    iget-object v4, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleName:Ljava/lang/String;

    invoke-static/range {v0 .. v4}, Ljp/melodyfiles/app/MainActivity;->trashAction(Ljp/melodyfiles/app/MainActivity;IILjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->clearHistory()V

    return-void

    :cond_b
    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleId:Ljava/lang/String;

    if-eqz v1, :cond_c

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->deleteExtModule(Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x9a

    if-lt v0, v1, :cond_mf372_not

    const/16 v1, 0x9c

    if-gt v0, v1, :cond_mf372_not

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_mf372_dismissed

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_mf372_dismissed

    check-cast v2, Landroid/view/View;

    move-object v4, v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Landroid/app/AlertDialog;

    if-nez v3, :cond_mf378_have_dialog

    invoke-virtual {v4}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_mf372_dismissed

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Landroid/app/AlertDialog;

    if-eqz v3, :cond_mf372_dismissed

    :cond_mf378_have_dialog
    check-cast v2, Landroid/app/AlertDialog;

    invoke-virtual {v2}, Landroid/app/AlertDialog;->dismiss()V

    :cond_mf372_dismissed
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x9c

    if-eq v0, v1, :cond_mf372_return

    iget v2, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v3, 0x9a

    sub-int/2addr v2, v3

    iget v3, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    const/4 v4, 0x0

    const/16 v1, 0x6f

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual/range {v0 .. v4}, Ljp/melodyfiles/app/MainActivity;->remoteAction(IIILandroid/content/DialogInterface;)V

    :cond_mf372_return
    return-void

    :cond_mf372_not
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x81

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remotePanelButton(I)V

    return-void

    :cond_0
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x82

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteConnAction(I)V

    :cond_1
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 5

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x80

    if-ne v0, v1, :cond_0

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    if-ge p3, v0, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0, p3}, Ljp/melodyfiles/app/MainActivity;->remoteTap(I)V

    :cond_0
    return-void
.end method

.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 3

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x7e

    if-ne v0, v1, :cond_0

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    if-ge p3, v0, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    const/4 v1, 0x2

    invoke-virtual {v0, p3, v1}, Ljp/melodyfiles/app/MainActivity;->remoteFileAction(II)V

    const/4 v0, 0x1

    return v0

    :cond_0
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x7a

    if-ne v0, v1, :cond_1

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    if-ge p3, v0, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0, p3}, Ljp/melodyfiles/app/MainActivity;->remoteListLongPress(I)V

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x83

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteConnLong(I)V

    const/4 v0, 0x1

    return v0

    :cond_0
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x68

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->usbStorageMenu()V

    const/4 v0, 0x1

    return v0

    :cond_1
    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->extLongPress(I)V

    const/4 v0, 0x1

    return v0
.end method

.method public run()V
    .locals 3

    :try_start_0
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x95

    if-ne v0, v1, :zip_not_zipPickCompute

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->zipPickCompute(I)V

    return-void

    :zip_not_zipPickCompute
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x96

    if-ne v0, v1, :zip_not_zipPickApply

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->zipPickApply(I)V

    return-void

    :zip_not_zipPickApply
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x98

    if-ne v0, v1, :zip_not_zipExtractCompute

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->zipExtractCompute(I)V

    return-void

    :zip_not_zipExtractCompute
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x99

    if-ne v0, v1, :zip_not_zipExtractApply

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->zipExtractApply(I)V

    return-void

    :zip_not_zipExtractApply
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x8f

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteTextCompute(I)V

    goto/16 :goto_0

    :cond_0
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x91

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteSearchCompute(I)V

    goto/16 :goto_0

    :cond_1
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x92

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteSearchApply(I)V

    goto/16 :goto_0

    :cond_2
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x90

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteTextApply(I)V

    goto/16 :goto_0

    :cond_3
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x8a

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remotePasteProgress(I)V

    goto/16 :goto_0

    :cond_4
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x8b

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remotePasteApply(I)V

    goto/16 :goto_0

    :cond_5
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x88

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteOpCompute(I)V

    goto/16 :goto_0

    :cond_6
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x89

    if-ne v0, v1, :cond_7

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteOpApply(I)V

    goto/16 :goto_0

    :cond_7
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x84

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remotePropCompute(I)V

    goto/16 :goto_0

    :cond_8
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x85

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remotePropApply(I)V

    goto/16 :goto_0

    :cond_9
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x7b

    if-ne v0, v1, :cond_a

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteDownloadCompute(I)V

    goto :goto_0

    :cond_a
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x7c

    if-ne v0, v1, :cond_b

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteDownloadApply(I)V

    goto :goto_0

    :cond_b
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x78

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteBrowseCompute(I)V

    goto :goto_0

    :cond_c
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x79

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->index:I

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->remoteBrowseApply(I)V

    goto :goto_0

    :cond_d
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    invoke-virtual {v0}, Ljp/melodyfiles/app/MainActivity;->extTileRefresh()V

    goto :goto_0

    :cond_e
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x64

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->usbStatsCompute(Ljava/lang/String;)V

    goto :goto_0

    :cond_f
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x66

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljp/melodyfiles/app/MainActivity;->apkIntentCompute(Ljava/lang/String;)V

    goto :goto_0

    :cond_10
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x67

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleId:Ljava/lang/String;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->apkIntentApply(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_11
    iget v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->action:I

    const/16 v1, 0x65

    if-ne v0, v1, :cond_12

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->this$0:Ljp/melodyfiles/app/MainActivity;

    iget-object v1, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleId:Ljava/lang/String;

    iget-object v2, p0, Ljp/melodyfiles/app/MainActivity$ExtDeleteListener;->moduleName:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljp/melodyfiles/app/MainActivity;->usbStatsApply(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_12
    :goto_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method
