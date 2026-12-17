.class public final Ljp/melodyfiles/app/PluginPackageImporter;
.super Ljava/lang/Object;
.source "PluginPackageImporter.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    return-void
.end method

.method private static formatError()Ljava/lang/String;
    .locals 1

    .line 171
    const-string v0, "\u30d5\u30a1\u30a4\u30eb\u306e\u5f62\u5f0f\u304c\u6b63\u3057\u304f\u3042\u308a\u307e\u305b\u3093"

    return-object v0
.end method

.method public static importPackage(Landroid/content/Context;[BLjava/io/File;Ljava/util/Map;)Ljava/lang/String;
    .locals 20

    .line 33
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "ext_repo_defs"

    const-string v5, "version"

    const-string v6, "entry"

    const-string v7, "desc"

    const-string v8, "name"

    const-string v9, "id"

    const-string v10, ""

    if-eqz v1, :cond_14

    if-eqz v0, :cond_14

    if-nez v2, :cond_0

    goto/16 :goto_a

    .line 35
    :cond_0
    const/4 v11, 0x0

    .line 36
    nop

    .line 37
    :try_start_0
    new-instance v12, Ljava/util/zip/ZipInputStream;

    new-instance v13, Ljava/io/ByteArrayInputStream;

    invoke-direct {v13, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v12, v13}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v14, 0x0

    .line 40
    :goto_0
    :try_start_1
    invoke-virtual {v12}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v15

    const/16 v16, 0x1

    if-eqz v15, :cond_4

    .line 41
    invoke-virtual {v15}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v15

    .line 42
    const-string v13, "plugin.json"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 43
    const/high16 v11, 0x10000

    invoke-static {v12, v11}, Ljp/melodyfiles/app/PluginPackageImporter;->readLimited(Ljava/io/InputStream;I)[B

    move-result-object v11

    goto :goto_1

    .line 44
    :cond_1
    const-string v13, "classes.dex"

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 45
    const/4 v13, 0x4

    new-array v14, v13, [B

    .line 46
    invoke-static {v12, v14}, Ljp/melodyfiles/app/PluginPackageImporter;->readFully(Ljava/io/InputStream;[B)I

    move-result v15

    .line 47
    if-ne v15, v13, :cond_2

    const/4 v13, 0x0

    aget-byte v15, v14, v13

    const/16 v13, 0x64

    if-ne v15, v13, :cond_2

    aget-byte v13, v14, v16

    const/16 v15, 0x65

    if-ne v13, v15, :cond_2

    const/4 v13, 0x2

    aget-byte v13, v14, v13

    const/16 v15, 0x78

    if-ne v13, v15, :cond_2

    const/4 v13, 0x3

    aget-byte v13, v14, v13

    const/16 v14, 0xa

    if-ne v13, v14, :cond_2

    move/from16 v14, v16

    goto :goto_1

    :cond_2
    const/4 v14, 0x0

    .line 51
    :cond_3
    :goto_1
    invoke-virtual {v12}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 52
    goto :goto_0

    .line 54
    :cond_4
    :try_start_2
    invoke-virtual {v12}, Ljava/util/zip/ZipInputStream;->close()V

    .line 55
    nop

    .line 56
    if-eqz v11, :cond_13

    if-nez v14, :cond_5

    goto/16 :goto_9

    .line 58
    :cond_5
    new-instance v12, Lorg/json/JSONObject;

    new-instance v13, Ljava/lang/String;

    const-string v14, "UTF-8"

    invoke-direct {v13, v11, v14}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v12, v13}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 59
    invoke-virtual {v12, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 60
    invoke-virtual {v12, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    .line 61
    invoke-virtual {v12, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 62
    invoke-virtual {v12, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 63
    invoke-virtual {v12, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 64
    invoke-static {v11}, Ljp/melodyfiles/app/PluginPackageImporter;->validId(Ljava/lang/String;)Z

    move-result v17

    if-eqz v17, :cond_12

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v17

    if-eqz v17, :cond_12

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v17

    if-nez v17, :cond_6

    goto/16 :goto_8

    .line 68
    :cond_6
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->isDirectory()Z

    move-result v17

    if-nez v17, :cond_7

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->mkdirs()Z

    move-result v17

    if-nez v17, :cond_7

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->isDirectory()Z

    move-result v17

    if-nez v17, :cond_7

    .line 69
    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 71
    :cond_7
    new-instance v3, Ljava/io/File;

    move-object/from16 v17, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v18, v12

    const-string v12, ".jar"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 72
    new-instance v5, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v19, v6

    const-string v6, ".jar.tmp"

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 73
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 74
    :cond_8
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 76
    :try_start_3
    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 77
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 79
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 81
    goto :goto_2

    .line 80
    :catch_0
    move-exception v0

    .line 83
    :goto_2
    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 84
    nop

    .line 85
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_9

    .line 86
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 87
    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 89
    :cond_9
    invoke-virtual {v5, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 90
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 91
    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 93
    :cond_a
    invoke-virtual {v3}, Ljava/io/File;->setReadOnly()Z

    .line 95
    const-string v0, "melody"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 97
    invoke-interface {v0, v4, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 98
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_b

    goto :goto_3

    .line 99
    :cond_b
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    goto :goto_4

    :cond_c
    :goto_3
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 100
    :goto_4
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 101
    nop

    .line 102
    move v5, v2

    :goto_5
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v2, v6, :cond_f

    .line 103
    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 104
    if-nez v6, :cond_d

    goto :goto_6

    .line 105
    :cond_d
    invoke-virtual {v6, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e

    .line 106
    nop

    .line 107
    move/from16 v5, v16

    goto :goto_6

    .line 109
    :cond_e
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 102
    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 111
    :cond_f
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 112
    invoke-virtual {v2, v9, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 113
    invoke-virtual {v2, v8, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 114
    invoke-virtual {v2, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 115
    const-string v3, "plugin"

    const-string v6, "local"

    invoke-virtual {v2, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 116
    move-object/from16 v3, v19

    invoke-virtual {v2, v3, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 117
    move-object/from16 v6, v17

    move-object/from16 v3, v18

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 118
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 119
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    move-object/from16 v1, p3

    if-eqz v1, :cond_10

    invoke-interface {v1, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    :cond_10
    if-eqz v5, :cond_11

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u30e2\u30b8\u30e5\u30fc\u30eb\u3092\u66f4\u65b0\u3057\u307e\u3057\u305f: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    .line 124
    :cond_11
    const-string v0, "\u30e2\u30b8\u30e5\u30fc\u30eb\u3092\u8ffd\u52a0\u3057\u307e\u3057\u305f: 1\u4ef6"

    .line 122
    :goto_7
    return-object v0

    .line 83
    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 84
    throw v0

    .line 65
    :cond_12
    :goto_8
    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 56
    :cond_13
    :goto_9
    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 54
    :catchall_1
    move-exception v0

    invoke-virtual {v12}, Ljava/util/zip/ZipInputStream;->close()V

    .line 55
    throw v0

    .line 33
    :cond_14
    :goto_a
    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return-object v0

    .line 125
    :catchall_2
    move-exception v0

    .line 126
    invoke-static {}, Ljp/melodyfiles/app/PluginPackageImporter;->formatError()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static readFully(Ljava/io/InputStream;[B)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    const/4 v0, 0x0

    .line 162
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 163
    array-length v1, p1

    sub-int/2addr v1, v0

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    .line 164
    if-gez v1, :cond_0

    goto :goto_1

    .line 165
    :cond_0
    add-int/2addr v0, v1

    .line 166
    goto :goto_0

    .line 167
    :cond_1
    :goto_1
    return v0
.end method

.method private static readLimited(Ljava/io/InputStream;I)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 148
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 149
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 150
    const/4 v2, 0x0

    move v3, v2

    .line 152
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    .line 153
    add-int/2addr v3, v4

    .line 154
    if-gt v3, p1, :cond_0

    .line 155
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 154
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "plugin.json too large"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 157
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static validId(Ljava/lang/String;)Z
    .locals 8

    .line 131
    const/4 v0, 0x0

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-le v1, v2, :cond_0

    goto/16 :goto_3

    .line 132
    :cond_0
    const-string v1, "thumb"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "size"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "info"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 133
    const-string v1, "sample"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 136
    :cond_1
    const-string v1, ".."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 137
    :cond_2
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_b

    .line 138
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 139
    const/16 v4, 0x61

    const/16 v5, 0x2d

    const/16 v6, 0x5f

    const/16 v7, 0x2e

    if-lt v2, v4, :cond_3

    const/16 v4, 0x7a

    if-le v2, v4, :cond_7

    :cond_3
    const/16 v4, 0x41

    if-lt v2, v4, :cond_4

    const/16 v4, 0x5a

    if-le v2, v4, :cond_7

    :cond_4
    const/16 v4, 0x30

    if-lt v2, v4, :cond_5

    const/16 v4, 0x39

    if-le v2, v4, :cond_7

    :cond_5
    if-eq v2, v7, :cond_7

    if-eq v2, v6, :cond_7

    if-ne v2, v5, :cond_6

    goto :goto_1

    :cond_6
    move v3, v0

    .line 141
    :cond_7
    :goto_1
    if-nez v3, :cond_8

    return v0

    .line 142
    :cond_8
    if-nez v1, :cond_a

    if-eq v2, v7, :cond_9

    if-eq v2, v6, :cond_9

    if-ne v2, v5, :cond_a

    :cond_9
    return v0

    .line 137
    :cond_a
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 144
    :cond_b
    return v3

    .line 134
    :cond_c
    :goto_2
    return v0

    .line 131
    :cond_d
    :goto_3
    return v0
.end method
