.class public final Ljp/melodyfiles/app/UsbRoots;
.super Ljava/lang/Object;
.source "UsbRoots.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    return-void
.end method

.method private static collect(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 23
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, ""

    const/16 v3, 0x1e

    if-lt v1, v3, :cond_5

    .line 25
    :try_start_0
    const-string v1, "storage"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/storage/StorageManager;

    .line 26
    if-eqz v1, :cond_4

    .line 27
    invoke-virtual {v1}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/storage/StorageVolume;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 29
    :try_start_1
    invoke-virtual {v3}, Landroid/os/storage/StorageVolume;->isPrimary()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 30
    goto :goto_0

    .line 32
    :cond_0
    invoke-virtual {v3}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object v5

    const-string v4, "mounted"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    const-string v4, "mounted_ro"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 33
    goto :goto_0

    .line 35
    :cond_1
    invoke-virtual {v3}, Landroid/os/storage/StorageVolume;->getDirectory()Ljava/io/File;

    move-result-object v4

    .line 36
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v4, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 37
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v5, :cond_3

    .line 38
    nop

    .line 40
    :try_start_2
    invoke-virtual {v3, p0}, Landroid/os/storage/StorageVolume;->getDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 42
    goto :goto_1

    .line 41
    :catch_0
    move-exception v3

    move-object v3, v2

    .line 43
    :goto_1
    :try_start_3
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    if-nez v3, :cond_2

    move-object v3, v2

    :cond_2
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 48
    :cond_3
    goto :goto_2

    .line 46
    :catch_1
    move-exception v3

    .line 49
    :goto_2
    goto :goto_0

    .line 53
    :cond_4
    goto :goto_3

    .line 51
    :catch_2
    move-exception v1

    .line 57
    :cond_5
    :goto_3
    const/4 v1, 0x0

    const/4 v3, 0x0

    :try_start_4
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object p0

    .line 58
    if-eqz p0, :cond_8

    .line 59
    const/4 v1, 0x1

    :goto_4
    array-length v4, p0

    if-ge v1, v4, :cond_8

    .line 60
    aget-object v4, p0, v1

    .line 61
    move v5, v3

    :goto_5
    const/4 v6, 0x4

    if-ge v5, v6, :cond_6

    if-eqz v4, :cond_6

    .line 62
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 61
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 64
    :cond_6
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-virtual {v4, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 65
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 66
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 59
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 72
    :cond_8
    goto :goto_6

    .line 70
    :catch_3
    move-exception p0

    .line 75
    :goto_6
    :try_start_5
    new-instance p0, Ljava/io/File;

    const-string v1, "/storage"

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 76
    if-eqz p0, :cond_b

    .line 77
    array-length v1, p0

    :goto_7
    if-ge v3, v1, :cond_b

    aget-object v4, p0, v3

    .line 78
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 79
    const-string v6, "emulated"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "self"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 80
    goto :goto_8

    .line 82
    :cond_9
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-virtual {v4, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    .line 83
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    .line 84
    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 85
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 77
    :cond_a
    :goto_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 91
    :cond_b
    goto :goto_9

    .line 89
    :catch_4
    move-exception p0

    .line 92
    :goto_9
    return-void
.end method

.method public static extraRoots(Landroid/content/Context;)[Ljava/io/File;
    .locals 2

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 97
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 98
    invoke-static {p0, v0, v1}, Ljp/melodyfiles/app/UsbRoots;->collect(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 99
    const/4 p0, 0x0

    new-array p0, p0, [Ljava/io/File;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/io/File;

    return-object p0
.end method

.method private static hasUsbMassStorage(Landroid/content/Context;)Z
    .locals 7

    :try_start_0
    const-string v0, "usb"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/usb/UsbManager;

    if-eqz v0, :cond_none

    invoke-virtual {v0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_none

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_dev
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_none

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getDeviceClass()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_found

    invoke-virtual {v1}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v2

    const/4 v4, 0x0

    :goto_iface
    if-ge v4, v2, :goto_dev

    invoke-virtual {v1, v4}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v5

    if-eqz v5, :cond_iface_next

    invoke-virtual {v5}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v5

    const/16 v6, 0x8

    if-eq v5, v6, :cond_found

    :cond_iface_next
    add-int/lit8 v4, v4, 0x1

    goto :goto_iface

    :cond_found
    const/4 v0, 0x1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    :cond_none
    const/4 v0, 0x0

    return v0
.end method

.method private static pickRoot(Landroid/content/Context;Z)Ljava/io/File;
    .locals 10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0, v0, v1}, Ljp/melodyfiles/app/UsbRoots;->collect(Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-nez v2, :cond_have

    const/4 v0, 0x0

    return-object v0

    :cond_have
    invoke-static {p0}, Ljp/melodyfiles/app/UsbRoots;->hasUsbMassStorage(Landroid/content/Context;)Z

    move-result v3

    const/4 v4, -0x1

    move v5, v4

    move v6, v4

    move v7, v4

    move v8, v4

    const/4 v4, 0x0

    :goto_loop
    if-ge v4, v2, :cond_loop_done

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v9

    const-string p0, "USB"

    invoke-virtual {v9, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_not_usb

    if-gez v6, :cond_next

    move v6, v4

    goto :cond_next

    :cond_not_usb
    const-string p0, "SD"

    invoke-virtual {v9, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_unknown

    if-gez v5, :cond_next

    move v5, v4

    goto :cond_next

    :cond_unknown
    if-gez v7, :cond_unknown_last

    move v7, v4

    :cond_unknown_last
    move v8, v4

    :cond_next
    add-int/lit8 v4, v4, 0x1

    goto :goto_loop

    :cond_loop_done
    if-eqz p1, :cond_want_sd

    # want USB
    if-ltz v6, :cond_usb_no_explicit

    move v4, v6

    goto :cond_return_idx

    :cond_usb_no_explicit
    if-eqz v3, :cond_none

    const/4 p0, 0x1

    if-ne v2, p0, :cond_usb_multi

    const/4 v4, 0x0

    goto :cond_return_idx

    :cond_usb_multi
    if-ltz v7, :cond_usb_last

    if-ltz v5, :cond_usb_unknown_last

    move v4, v7

    goto :cond_return_idx

    :cond_usb_unknown_last
    move v4, v8

    goto :cond_return_idx

    :cond_usb_last
    add-int/lit8 v4, v2, -0x1

    goto :cond_return_idx

    :cond_want_sd
    if-eqz v3, :cond_sd_normal

    const/4 p0, 0x1

    if-ne v2, p0, :cond_sd_normal

    goto :cond_none

    :cond_sd_normal
    if-ltz v5, :cond_sd_unknown

    move v4, v5

    goto :cond_return_idx

    :cond_sd_unknown
    if-ltz v7, :cond_none

    move v4, v7

    :cond_return_idx
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    return-object v0

    :cond_none
    const/4 v0, 0x0

    return-object v0
.end method

.method public static sdRoot(Landroid/content/Context;)Ljava/io/File;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljp/melodyfiles/app/UsbRoots;->pickRoot(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method public static usbRoot(Landroid/content/Context;)Ljava/io/File;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Ljp/melodyfiles/app/UsbRoots;->pickRoot(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
