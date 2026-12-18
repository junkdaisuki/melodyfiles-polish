.class public final synthetic Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda232;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# instance fields
.field public final synthetic f$0:Ljp/melodyfiles/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ljp/melodyfiles/app/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda232;->f$0:Ljp/melodyfiles/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 6

    iget-object v0, p0, Ljp/melodyfiles/app/MainActivity$$ExternalSyntheticLambda232;->f$0:Ljp/melodyfiles/app/MainActivity;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Ljp/melodyfiles/app/MainActivity;->lambda$buildBrowsePanel$232$jp-melodyfiles-app-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    move-result p1

    return p1
.end method
