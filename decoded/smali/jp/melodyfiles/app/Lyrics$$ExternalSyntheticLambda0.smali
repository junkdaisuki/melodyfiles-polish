.class public final synthetic Ljp/melodyfiles/app/Lyrics$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    check-cast p1, Ljp/melodyfiles/app/Lyrics$Entry;

    check-cast p2, Ljp/melodyfiles/app/Lyrics$Entry;

    invoke-static {p1, p2}, Ljp/melodyfiles/app/Lyrics;->lambda$load$0(Ljp/melodyfiles/app/Lyrics$Entry;Ljp/melodyfiles/app/Lyrics$Entry;)I

    move-result p1

    return p1
.end method
