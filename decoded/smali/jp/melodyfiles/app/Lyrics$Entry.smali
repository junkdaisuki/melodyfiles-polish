.class public Ljp/melodyfiles/app/Lyrics$Entry;
.super Ljava/lang/Object;
.source "Lyrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljp/melodyfiles/app/Lyrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entry"
.end annotation


# instance fields
.field public final text:Ljava/lang/String;

.field public final timeMs:J


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ljp/melodyfiles/app/Lyrics$Entry;->timeMs:J

    iput-object p3, p0, Ljp/melodyfiles/app/Lyrics$Entry;->text:Ljava/lang/String;

    return-void
.end method
