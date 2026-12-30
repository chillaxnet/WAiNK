.class final Lfr/ahmed/waink/Engine;
.super Ljava/lang/Object;
.source "Engine.java"


# instance fields
.field private final assets:Landroid/content/res/AssetManager;

.field private env:Lai/onnxruntime/OrtEnvironment;

.field private session:Lai/onnxruntime/OrtSession;


# direct methods
.method constructor <init>(Landroid/content/res/AssetManager;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/ahmed/waink/Engine;->assets:Landroid/content/res/AssetManager;

    return-void
.end method

.method private init()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lfr/ahmed/waink/Engine;->session:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_0

    return-void

    .line 17
    :cond_0
    invoke-static {}, Lai/onnxruntime/OrtEnvironment;->getEnvironment()Lai/onnxruntime/OrtEnvironment;

    move-result-object v0

    iput-object v0, p0, Lfr/ahmed/waink/Engine;->env:Lai/onnxruntime/OrtEnvironment;

    .line 18
    iget-object v0, p0, Lfr/ahmed/waink/Engine;->assets:Landroid/content/res/AssetManager;

    const-string v1, "cars.onnx"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 19
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 20
    :try_start_1
    new-instance v2, Lai/onnxruntime/OrtSession$SessionOptions;

    invoke-direct {v2}, Lai/onnxruntime/OrtSession$SessionOptions;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 21
    const/4 v3, 0x3

    :try_start_2
    invoke-virtual {v2, v3}, Lai/onnxruntime/OrtSession$SessionOptions;->setIntraOpNumThreads(I)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lai/onnxruntime/OrtSession$SessionOptions;->setInterOpNumThreads(I)V

    .line 22
    invoke-virtual {v1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v4

    sget-object v5, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v6

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v8

    invoke-virtual/range {v4 .. v9}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v3

    .line 23
    iget-object v4, p0, Lfr/ahmed/waink/Engine;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-virtual {v4, v3, v2}, Lai/onnxruntime/OrtEnvironment;->createSession(Ljava/nio/ByteBuffer;Lai/onnxruntime/OrtSession$SessionOptions;)Lai/onnxruntime/OrtSession;

    move-result-object v3

    iput-object v3, p0, Lfr/ahmed/waink/Engine;->session:Lai/onnxruntime/OrtSession;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 24
    :try_start_3
    invoke-virtual {v2}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 25
    :cond_1
    return-void

    .line 18
    :catchall_0
    move-exception v3

    :try_start_5
    invoke-virtual {v2}, Lai/onnxruntime/OrtSession$SessionOptions;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    :try_start_7
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception v1

    if-eqz v0, :cond_2

    :try_start_9
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_2

    :catchall_5
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v1
.end method


# virtual methods
.method close()V
    .locals 1

    .line 47
    :try_start_0
    iget-object v0, p0, Lfr/ahmed/waink/Engine;->session:Lai/onnxruntime/OrtSession;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lfr/ahmed/waink/Engine;->session:Lai/onnxruntime/OrtSession;

    invoke-virtual {v0}, Lai/onnxruntime/OrtSession;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    return-void
.end method

.method infer(Landroid/graphics/Bitmap;)Ljava/lang/String;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 27
    invoke-direct {p0}, Lfr/ahmed/waink/Engine;->init()V

    .line 28
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0xe0

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 29
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int/2addr v2, v4

    const/4 v5, 0x2

    div-int/2addr v2, v5

    sub-int/2addr v3, v4

    div-int/2addr v3, v5

    .line 30
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v7, Landroid/graphics/Rect;

    add-int v8, v2, v4

    add-int/2addr v4, v3

    invoke-direct {v7, v2, v3, v8, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Rect;

    const/4 v10, 0x0

    invoke-direct {v2, v10, v10, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v5}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v6, p1, v7, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 31
    const p1, 0xc400

    new-array v1, p1, [I

    const/16 v8, 0xe0

    const/16 v9, 0xe0

    const/4 v4, 0x0

    const/16 v5, 0xe0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v0

    move-object v3, v1

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 32
    const v0, 0x24c00

    new-array v0, v0, [F

    .line 33
    move v2, v10

    :goto_0
    if-ge v2, p1, :cond_0

    .line 34
    aget v3, v1, v2

    shr-int/lit8 v3, v3, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v3, v4

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v3, v5

    div-float/2addr v3, v5

    aput v3, v0, v2

    .line 35
    add-int v3, p1, v2

    aget v6, v1, v2

    shr-int/lit8 v6, v6, 0x8

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    div-float/2addr v6, v4

    sub-float/2addr v6, v5

    div-float/2addr v6, v5

    aput v6, v0, v3

    .line 36
    const v3, 0x18800

    add-int/2addr v3, v2

    aget v6, v1, v2

    and-int/lit16 v6, v6, 0xff

    int-to-float v6, v6

    div-float/2addr v6, v4

    sub-float/2addr v6, v5

    div-float/2addr v6, v5

    aput v6, v0, v3

    .line 33
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 38
    :cond_0
    iget-object p1, p0, Lfr/ahmed/waink/Engine;->env:Lai/onnxruntime/OrtEnvironment;

    invoke-static {v0}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v1, 0x4

    new-array v1, v1, [J

    fill-array-data v1, :array_0

    invoke-static {p1, v0, v1}, Lai/onnxruntime/OnnxTensor;->createTensor(Lai/onnxruntime/OrtEnvironment;Ljava/nio/FloatBuffer;[J)Lai/onnxruntime/OnnxTensor;

    move-result-object p1

    .line 39
    :try_start_0
    iget-object v0, p0, Lfr/ahmed/waink/Engine;->session:Lai/onnxruntime/OrtSession;

    const-string v1, "pixel_values"

    invoke-static {v1, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lai/onnxruntime/OrtSession;->run(Ljava/util/Map;)Lai/onnxruntime/OrtSession$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 40
    :try_start_1
    invoke-virtual {v0, v10}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v1

    invoke-interface {v1}, Lai/onnxruntime/OnnxValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[F

    aget-object v1, v1, v10

    .line 41
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lai/onnxruntime/OrtSession$Result;->get(I)Lai/onnxruntime/OnnxValue;

    move-result-object v2

    invoke-interface {v2}, Lai/onnxruntime/OnnxValue;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[F

    aget-object v2, v2, v10

    .line 42
    array-length v3, v2

    const-wide/16 v4, 0x0

    move v6, v10

    :goto_1
    if-ge v6, v3, :cond_1

    aget v7, v2, v6

    mul-float/2addr v7, v7

    float-to-double v7, v7

    add-double/2addr v4, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    .line 43
    nop

    :goto_2
    array-length v5, v2

    if-ge v10, v5, :cond_2

    aget v5, v2, v10

    float-to-double v5, v5

    div-double/2addr v5, v3

    double-to-float v5, v5

    aput v5, v2, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 44
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ","

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    if-eqz v0, :cond_3

    :try_start_2
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V

    .line 44
    :cond_4
    return-object v1

    .line 38
    :catchall_0
    move-exception v1

    if-eqz v0, :cond_5

    :try_start_3
    invoke-virtual {v0}, Lai/onnxruntime/OrtSession$Result;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p1, :cond_6

    :try_start_5
    invoke-virtual {p1}, Lai/onnxruntime/OnnxTensor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw v0

    nop

    :array_0
    .array-data 8
        0x1
        0x3
        0xe0
        0xe0
    .end array-data
.end method
