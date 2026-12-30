.class final Lfr/ahmed/waink/Badge;
.super Ljava/lang/Object;
.source "Badge.java"


# instance fields
.field final assets:Landroid/content/res/AssetManager;

.field detector:Lai/onnxruntime/OrtSession;

.field dict:[Ljava/lang/String;

.field reader:Lai/onnxruntime/OrtSession;


# direct methods
.method constructor <init>(Landroid/content/res/AssetManager;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/ahmed/waink/Badge;->assets:Landroid/content/res/AssetManager;

    return-void
.end method

.method static synthetic lambda$read$0(Landroid/graphics/Rect;Landroid/graphics/Rect;)I
    .locals 0

    .line 64
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method close()V
    .locals 1

    .line 88
    :try_start_0
    iget-object v0, p0, Lfr/ahmed/waink/Badge;->reader:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lfr/ahmed/waink/Badge;->reader:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V

    :cond_0
    iget-object v0, p0, Lfr/ahmed/waink/Badge;->detector:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lfr/ahmed/waink/Badge;->detector:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    return-void
.end method

.method load(Ljava/lang/String;)Lai/onnxruntime/OrtSession;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lfr/ahmed/waink/Badge;->assets:Landroid/content/res/AssetManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".onnx"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    .line 17
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 18
    :try_start_1
    new-instance v1, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v1}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 19
    const/4 v2, 0x2

    :try_start_2
    invoke-virtual {v1, v2}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lai/onnxruntime/OrtSession$SessionOptions;->setInterOpNumThreads(I)V

    .line 20
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v2

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3

    sget-object v4, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v5

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lai/onnxruntime/OrtEnvironment;->createSession(Ljava/nio/ByteBuffer;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 21
    :try_start_3
    invoke-virtual {v1}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 20
    :cond_0
    return-object v2

    .line 16
    :catchall_0
    move-exception v2

    :try_start_5
    invoke-virtual {v1}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    :try_start_7
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v0

    if-eqz p1, :cond_1

    :try_start_9
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_2

    :catchall_5
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_2
    throw v0
.end method

.method read(Ljava/lang/String;)Ljava/lang/String;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "[]"

    if-eqz v1, :cond_19

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    const v4, 0x4c4b40

    if-le v3, v4, :cond_0

    goto/16 :goto_c

    .line 39
    :cond_0
    const/4 v7, 0x2

    invoke-static {v1, v7}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 40
    array-length v3, v1

    const/4 v8, 0x0

    invoke-static {v1, v8, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 41
    if-nez v9, :cond_1

    return-object v2

    .line 43
    :cond_1
    :try_start_0
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v3, 0x5a

    if-ge v1, v3, :cond_2

    .line 86
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 43
    return-object v2

    .line 44
    :cond_2
    :try_start_1
    iget-object v1, v0, Lfr/ahmed/waink/Badge;->detector:Lai/onnxruntime/OrtSession;

    if-nez v1, :cond_3

    const-string v1, "det"

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Badge;->load(Ljava/lang/String;)Lai/onnxruntime/OrtSession;

    move-result-object v1

    iput-object v1, v0, Lfr/ahmed/waink/Badge;->detector:Lai/onnxruntime/OrtSession;

    .line 45
    :cond_3
    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43f00000    # 480.0f

    div-float/2addr v2, v1

    .line 46
    int-to-float v1, v10

    mul-float/2addr v1, v2

    const/high16 v3, 0x42000000    # 32.0f

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/4 v12, 0x1

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v13, 0x20

    mul-int/lit8 v14, v1, 0x20

    int-to-float v1, v11

    mul-float/2addr v2, v1

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    mul-int/lit8 v15, v1, 0x20

    .line 47
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v8, v8, v10, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v6, 0x1

    move-object/from16 v1, p0

    move-object v2, v9

    move v4, v14

    move v5, v15

    invoke-virtual/range {v1 .. v6}, Lfr/ahmed/waink/Badge;->run(Landroid/graphics/Bitmap;Landroid/graphics/Rect;IIZ)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[[F

    aget-object v1, v1, v8

    aget-object v1, v1, v8

    .line 48
    mul-int v2, v14, v15

    new-array v2, v2, [I

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 49
    move v3, v8

    :goto_0
    if-ge v3, v15, :cond_10

    move v4, v8

    :goto_1
    if-ge v4, v14, :cond_f

    .line 50
    aget-object v5, v1, v3

    aget v5, v5, v4

    const v16, 0x3e8f5c29    # 0.28f

    cmpg-float v5, v5, v16

    if-gtz v5, :cond_4

    move-object/from16 v16, v1

    move-object/from16 v18, v9

    goto/16 :goto_6

    .line 51
    :cond_4
    mul-int v5, v3, v14

    add-int/2addr v5, v4

    aput v5, v2, v8

    aget-object v5, v1, v3

    const/16 v17, 0x0

    aput v17, v5, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 52
    move v7, v4

    move v5, v8

    move-object/from16 v18, v9

    move v13, v12

    move v9, v3

    move v12, v9

    move v8, v7

    :goto_2
    if-ge v5, v13, :cond_b

    .line 53
    :try_start_2
    aget v19, v2, v5

    rem-int v0, v19, v14

    aget v19, v2, v5

    move/from16 v20, v13

    div-int v13, v19, v14

    .line 54
    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v9, v13}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 55
    move/from16 v19, v7

    const/4 v7, 0x0

    :goto_3
    move/from16 v21, v8

    const/4 v8, 0x4

    if-ge v7, v8, :cond_a

    .line 56
    if-nez v7, :cond_5

    const/4 v8, -0x1

    goto :goto_4

    :cond_5
    const/4 v8, 0x1

    if-ne v7, v8, :cond_6

    const/4 v8, 0x1

    goto :goto_4

    :cond_6
    const/4 v8, 0x0

    :goto_4
    add-int/2addr v8, v0

    move/from16 v23, v0

    const/4 v0, 0x2

    if-ne v7, v0, :cond_7

    const/16 v22, -0x1

    goto :goto_5

    :cond_7
    const/4 v0, 0x3

    if-ne v7, v0, :cond_8

    const/16 v22, 0x1

    goto :goto_5

    :cond_8
    const/16 v22, 0x0

    :goto_5
    add-int v0, v13, v22

    .line 57
    if-ltz v8, :cond_9

    if-ge v8, v14, :cond_9

    if-ltz v0, :cond_9

    if-ge v0, v15, :cond_9

    aget-object v22, v1, v0

    aget v22, v22, v8

    cmpl-float v22, v22, v16

    if-lez v22, :cond_9

    add-int/lit8 v22, v20, 0x1

    mul-int v24, v0, v14

    add-int v24, v24, v8

    aput v24, v2, v20

    aget-object v0, v1, v0

    aput v17, v0, v8

    move/from16 v20, v22

    .line 55
    :cond_9
    add-int/lit8 v7, v7, 0x1

    move/from16 v8, v21

    move/from16 v0, v23

    goto :goto_3

    .line 52
    :cond_a
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p0

    move/from16 v7, v19

    move/from16 v13, v20

    move/from16 v8, v21

    goto :goto_2

    .line 60
    :cond_b
    sub-int v0, v8, v7

    const/4 v13, 0x1

    add-int/2addr v0, v13

    sub-int v5, v12, v9

    add-int/2addr v5, v13

    .line 61
    const/16 v13, 0xf

    if-lt v0, v13, :cond_d

    const/4 v13, 0x3

    if-lt v5, v13, :cond_d

    int-to-float v13, v0

    move-object/from16 v16, v1

    int-to-float v1, v5

    const v17, 0x3fcccccd    # 1.6f

    mul-float v17, v17, v1

    cmpg-float v13, v13, v17

    if-ltz v13, :cond_e

    mul-int/lit8 v5, v5, 0xd

    if-gt v0, v5, :cond_e

    int-to-float v0, v15

    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v5, v0

    cmpl-float v1, v1, v5

    if-lez v1, :cond_c

    goto :goto_6

    .line 62
    :cond_c
    new-instance v1, Landroid/graphics/Rect;

    mul-int/2addr v7, v10

    int-to-float v5, v7

    int-to-float v7, v14

    div-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    mul-int/2addr v9, v11

    int-to-float v9, v9

    div-float/2addr v9, v0

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/lit8 v8, v8, 0x1

    mul-int/2addr v8, v10

    int-to-float v8, v8

    div-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v7

    add-int/lit8 v12, v12, 0x1

    mul-int/2addr v12, v11

    int-to-float v8, v12

    div-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {v1, v5, v9, v7, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 61
    :cond_d
    move-object/from16 v16, v1

    .line 49
    :cond_e
    :goto_6
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v9, v18

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x20

    goto/16 :goto_1

    :cond_f
    move-object/from16 v16, v1

    move-object/from16 v18, v9

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v12, 0x1

    const/16 v13, 0x20

    goto/16 :goto_0

    .line 64
    :cond_10
    move-object/from16 v18, v9

    new-instance v0, Lfr/ahmed/waink/Badge$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lfr/ahmed/waink/Badge$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v6, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 65
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 66
    const/4 v7, 0x0

    :goto_7
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x5

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v7, v1, :cond_18

    .line 67
    move-object/from16 v8, p0

    iget-object v1, v8, Lfr/ahmed/waink/Badge;->reader:Lai/onnxruntime/OrtSession;

    if-nez v1, :cond_11

    .line 68
    const-string v1, "rec"

    invoke-virtual {v8, v1}, Lfr/ahmed/waink/Badge;->load(Ljava/lang/String;)Lai/onnxruntime/OrtSession;

    move-result-object v1

    iput-object v1, v8, Lfr/ahmed/waink/Badge;->reader:Lai/onnxruntime/OrtSession;

    .line 69
    iget-object v1, v8, Lfr/ahmed/waink/Badge;->reader:Lai/onnxruntime/OrtSession;

    invoke-virtual {v1}, Lai/onnxruntime/OrtSession;->getMetadata()Lai/onnxruntime/OnnxModelMetadata;

    move-result-object v1

    invoke-virtual {v1}, Lai/onnxruntime/OnnxModelMetadata;->getCustomMetadata()Ljava/util/Map;

    move-result-object v1

    const-string v2, "character"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v8, Lfr/ahmed/waink/Badge;->dict:[Ljava/lang/String;

    .line 71
    :cond_11
    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_12

    move-object v14, v6

    const/16 v12, 0x20

    goto/16 :goto_a

    .line 72
    :cond_12
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v9, 0x2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 73
    new-instance v3, Landroid/graphics/Rect;

    iget v4, v1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v4, v2

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iget v12, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v12, v2

    invoke-static {v5, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget v5, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v2

    invoke-static {v10, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v2

    invoke-static {v11, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v3, v4, v12, v5, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 74
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42400000    # 48.0f

    mul-float/2addr v1, v2

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v12, 0x20

    invoke-static {v12, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v2, 0x1c0

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 75
    const/16 v5, 0x30

    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, v18

    move-object v14, v6

    move v6, v13

    invoke-virtual/range {v1 .. v6}, Lfr/ahmed/waink/Badge;->run(Landroid/graphics/Bitmap;Landroid/graphics/Rect;IIZ)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[[F

    const/4 v5, 0x0

    aget-object v1, v1, v5

    .line 76
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 77
    array-length v3, v1

    move v4, v5

    move v6, v4

    :goto_8
    if-ge v4, v3, :cond_16

    aget-object v13, v1, v4

    .line 78
    move v15, v5

    const/4 v5, 0x1

    :goto_9
    array-length v9, v13

    if-ge v5, v9, :cond_14

    aget v9, v13, v5

    aget v16, v13, v15

    cmpl-float v9, v9, v16

    if-lez v9, :cond_13

    move v15, v5

    :cond_13
    add-int/lit8 v5, v5, 0x1

    const/4 v9, 0x2

    goto :goto_9

    .line 79
    :cond_14
    if-eq v15, v6, :cond_15

    if-lez v15, :cond_15

    iget-object v5, v8, Lfr/ahmed/waink/Badge;->dict:[Ljava/lang/String;

    array-length v5, v5

    if-gt v15, v5, :cond_15

    iget-object v5, v8, Lfr/ahmed/waink/Badge;->dict:[Ljava/lang/String;

    add-int/lit8 v6, v15, -0x1

    aget-object v5, v5, v6

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    :cond_15
    nop

    .line 77
    add-int/lit8 v4, v4, 0x1

    move v6, v15

    const/4 v5, 0x0

    const/4 v9, 0x2

    goto :goto_8

    .line 82
    :cond_16
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 83
    const-string v2, "[A-Z]{4,18}"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 66
    :cond_17
    :goto_a
    add-int/lit8 v7, v7, 0x1

    move-object v6, v14

    goto/16 :goto_7

    .line 85
    :cond_18
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 86
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->recycle()V

    .line 85
    return-object v0

    .line 86
    :catchall_0
    move-exception v0

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object/from16 v18, v9

    :goto_b
    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->recycle()V

    throw v0

    .line 38
    :cond_19
    :goto_c
    return-object v2
.end method

.method run(Landroid/graphics/Bitmap;Landroid/graphics/Rect;IIZ)Ljava/lang/Object;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 24
    move-object/from16 v0, p0

    move/from16 v9, p3

    move/from16 v10, p4

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v9, v10, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 25
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v11}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/Rect;

    const/4 v12, 0x0

    invoke-direct {v2, v12, v12, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v3, Landroid/graphics/Paint;

    const/4 v13, 0x2

    invoke-direct {v3, v13}, Landroid/graphics/Paint;-><init>(I)V

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 26
    mul-int v14, v9, v10

    new-array v15, v14, [I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v1, v11

    move-object v2, v15

    move/from16 v4, p3

    move/from16 v7, p3

    move/from16 v8, p4

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 27
    mul-int/lit8 v1, v14, 0x3

    new-array v1, v1, [F

    const/4 v2, 0x3

    new-array v3, v2, [F

    fill-array-data v3, :array_0

    new-array v4, v2, [F

    fill-array-data v4, :array_1

    .line 28
    move v5, v12

    :goto_0
    if-ge v5, v2, :cond_2

    move v6, v12

    :goto_1
    if-ge v6, v14, :cond_1

    .line 29
    aget v7, v15, v6

    mul-int/lit8 v8, v5, 0x8

    shr-int/2addr v7, v8

    and-int/lit16 v7, v7, 0xff

    .line 30
    mul-int v8, v5, v14

    add-int/2addr v8, v6

    int-to-float v7, v7

    if-eqz p5, :cond_0

    const/high16 v11, 0x437f0000    # 255.0f

    div-float/2addr v7, v11

    aget v11, v3, v5

    sub-float/2addr v7, v11

    aget v11, v4, v5

    div-float/2addr v7, v11

    goto :goto_2

    :cond_0
    const/high16 v11, 0x42ff0000    # 127.5f

    div-float/2addr v7, v11

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float/2addr v7, v11

    :goto_2
    aput v7, v1, v8

    .line 28
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 32
    :cond_2
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v3

    invoke-static {v1}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v1

    int-to-long v4, v10

    int-to-long v6, v9

    const/4 v8, 0x4

    new-array v8, v8, [J

    const-wide/16 v9, 0x1

    aput-wide v9, v8, v12

    const-wide/16 v9, 0x3

    const/4 v11, 0x1

    aput-wide v9, v8, v11

    aput-wide v4, v8, v13

    aput-wide v6, v8, v2

    invoke-static {v3, v1, v8}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object v1

    .line 33
    if-eqz p5, :cond_3

    :try_start_0
    iget-object v0, v0, Lfr/ahmed/waink/Badge;->detector:Lai/onnxruntime/OrtSession;

    goto :goto_3

    :cond_3
    iget-object v0, v0, Lfr/ahmed/waink/Badge;->reader:Lai/onnxruntime/OrtSession;

    :goto_3
    const-string v2, "x"

    invoke-static {v2, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v2}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 34
    :try_start_1
    invoke-virtual {v2, v12}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v0

    invoke-interface {v0}, Lai/onnxruntime/OnnxValue;->getValue()Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    if-eqz v2, :cond_4

    :try_start_2
    invoke-virtual {v2}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lai/onnxruntime/OnnxTensor;->close()V

    .line 34
    :cond_5
    return-object v0

    .line 32
    :catchall_0
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_6

    :try_start_3
    invoke-virtual {v2}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_7

    :try_start_5
    invoke-virtual {v1}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_5
    throw v2

    nop

    :array_0
    .array-data 4
        0x3ef851ec    # 0.485f
        0x3ee978d5    # 0.456f
        0x3ecfdf3b    # 0.406f
    .end array-data

    :array_1
    .array-data 4
        0x3e6a7efa    # 0.229f
        0x3e656042    # 0.224f
        0x3e666666    # 0.225f
    .end array-data
.end method
