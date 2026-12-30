.class public Lfr/ahmed/waink/Main;
.super Landroid/app/Activity;
.source "Main.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lfr/ahmed/waink/Main$Bridge;
    }
.end annotation


# instance fields
.field active:Z

.field asked:Z

.field badge:Lfr/ahmed/waink/Badge;

.field busy:Z

.field cam:Landroid/hardware/Camera;

.field engine:Lfr/ahmed/waink/Engine;

.field serial:J

.field t:Landroid/view/TextureView;

.field torch:Z

.field w:Landroid/webkit/WebView;

.field want:Z

.field worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 16
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lfr/ahmed/waink/Main;->worker:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method static synthetic lambda$decode$3(Landroid/graphics/ImageDecoder;Landroid/graphics/ImageDecoder$ImageInfo;Landroid/graphics/ImageDecoder$Source;)V
    .locals 7

    .line 114
    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/graphics/ImageDecoder;->setAllocator(I)V

    .line 115
    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 116
    const/16 v1, 0x640

    if-le v0, v1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x640

    mul-long/2addr v1, v3

    int-to-long v5, v0

    div-long/2addr v1, v5

    long-to-int v0, v1

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/ImageDecoder$ImageInfo;->getSize()Landroid/util/Size;

    move-result-object p1

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    int-to-long v1, p1

    mul-long/2addr v1, v3

    div-long/2addr v1, v5

    long-to-int p1, v1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Landroid/graphics/ImageDecoder;->setTargetSize(II)V

    :cond_0
    return-void
.end method


# virtual methods
.method choose(Ljava/util/List;ID)Landroid/hardware/Camera$Size;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/hardware/Camera$Size;",
            ">;ID)",
            "Landroid/hardware/Camera$Size;"
        }
    .end annotation

    .line 107
    nop

    .line 108
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const-wide v1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/Camera$Size;

    iget v4, v3, Landroid/hardware/Camera$Size;->width:I

    sub-int/2addr v4, p2

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    int-to-double v4, v4

    iget v6, v3, Landroid/hardware/Camera$Size;->width:I

    int-to-double v6, v6

    iget v8, v3, Landroid/hardware/Camera$Size;->height:I

    int-to-double v8, v8

    div-double/2addr v6, v8

    sub-double/2addr v6, p3

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide v8, 0x40b3880000000000L    # 5000.0

    mul-double/2addr v6, v8

    add-double/2addr v4, v6

    .line 109
    cmpg-double v6, v4, v1

    if-gez v6, :cond_0

    move-object v0, v3

    move-wide v1, v4

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method decode(Landroid/graphics/ImageDecoder$Source;)V
    .locals 2

    .line 112
    iget-object v0, p0, Lfr/ahmed/waink/Main;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda5;-><init>(Lfr/ahmed/waink/Main;Landroid/graphics/ImageDecoder$Source;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 124
    return-void
.end method

.method fail()V
    .locals 1

    .line 125
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/ahmed/waink/Main;->busy:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/ahmed/waink/Main;->want:Z

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->stop()V

    const-string v0, "failed()"

    invoke-virtual {p0, v0}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->start()V

    return-void
.end method

.method immersive()V
    .locals 3

    .line 57
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 58
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_1

    .line 59
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    .line 60
    if-eqz v0, :cond_0

    .line 61
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 62
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 64
    :cond_0
    goto :goto_0

    .line 65
    :cond_1
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 70
    :goto_0
    return-void
.end method

.method js(Ljava/lang/String;)V
    .locals 1

    .line 53
    new-instance v0, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda4;-><init>(Lfr/ahmed/waink/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$decode$4$fr-ahmed-waink-Main(Ljava/lang/String;J)V
    .locals 2

    .line 120
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/ahmed/waink/Main;->busy:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "photo(\'data:image/jpeg;base64,"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\',"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$decode$5$fr-ahmed-waink-Main()V
    .locals 0

    .line 122
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->fail()V

    return-void
.end method

.method synthetic lambda$decode$6$fr-ahmed-waink-Main(Landroid/graphics/ImageDecoder$Source;)V
    .locals 5

    .line 114
    :try_start_0
    new-instance v0, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Landroid/graphics/ImageDecoder;->decodeBitmap(Landroid/graphics/ImageDecoder$Source;Landroid/graphics/ImageDecoder$OnHeaderDecodedListener;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 117
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 118
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x59

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 119
    iget-wide v1, p0, Lfr/ahmed/waink/Main;->serial:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lfr/ahmed/waink/Main;->serial:J

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const/4 v3, 0x2

    invoke-static {v0, v3}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    .line 120
    new-instance v3, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0, v1, v2}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda1;-><init>(Lfr/ahmed/waink/Main;Ljava/lang/String;J)V

    invoke-virtual {p0, v3}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 121
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 122
    goto :goto_0

    .line 118
    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    :catch_0
    move-exception p1

    new-instance p1, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda2;-><init>(Lfr/ahmed/waink/Main;)V

    invoke-virtual {p0, p1}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 123
    :goto_0
    return-void
.end method

.method synthetic lambda$js$1$fr-ahmed-waink-Main(Ljava/lang/String;)V
    .locals 2

    .line 53
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$0$fr-ahmed-waink-Main(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 5

    .line 32
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_2

    .line 33
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 34
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    .line 35
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    iget v4, v0, Landroid/graphics/Insets;->bottom:I

    if-eq v3, v4, :cond_1

    iget v3, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p1, v2, v2, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 36
    :cond_1
    if-eqz v1, :cond_2

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    if-nez v0, :cond_2

    new-instance v0, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda7;-><init>(Lfr/ahmed/waink/Main;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 37
    :cond_2
    return-object p2
.end method

.method synthetic lambda$onDestroy$2$fr-ahmed-waink-Main()V
    .locals 1

    .line 75
    iget-object v0, p0, Lfr/ahmed/waink/Main;->badge:Lfr/ahmed/waink/Badge;

    invoke-virtual {v0}, Lfr/ahmed/waink/Badge;->close()V

    iget-object v0, p0, Lfr/ahmed/waink/Main;->engine:Lfr/ahmed/waink/Engine;

    invoke-virtual {v0}, Lfr/ahmed/waink/Engine;->close()V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 127
    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 128
    const/4 p1, 0x1

    iput-boolean p1, p0, Lfr/ahmed/waink/Main;->busy:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lfr/ahmed/waink/Main;->want:Z

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->stop()V

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/graphics/ImageDecoder;->createSource(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    invoke-virtual {p0, p1}, Lfr/ahmed/waink/Main;->decode(Landroid/graphics/ImageDecoder$Source;)V

    goto :goto_0

    .line 129
    :cond_0
    const-string p1, "unlock()"

    invoke-virtual {p0, p1}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    .line 130
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 76
    const-string v0, "back()"

    invoke-virtual {p0, v0}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Lfr/ahmed/waink/Engine;

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-direct {p1, v0}, Lfr/ahmed/waink/Engine;-><init>(Landroid/content/res/AssetManager;)V

    iput-object p1, p0, Lfr/ahmed/waink/Main;->engine:Lfr/ahmed/waink/Engine;

    new-instance p1, Lfr/ahmed/waink/Badge;

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-direct {p1, v0}, Lfr/ahmed/waink/Badge;-><init>(Landroid/content/res/AssetManager;)V

    iput-object p1, p0, Lfr/ahmed/waink/Main;->badge:Lfr/ahmed/waink/Badge;

    .line 20
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 21
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 22
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x1

    const/16 v3, 0x1e

    if-lt v1, v3, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 23
    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 24
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 25
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v3, :cond_1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 26
    :cond_1
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 27
    const/high16 v1, -0x1000000

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 28
    new-instance v1, Landroid/view/TextureView;

    invoke-direct {v1, p0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    iget-object v1, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v1, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 29
    new-instance v1, Landroid/webkit/WebView;

    invoke-direct {v1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    iget-object v1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Lfr/ahmed/waink/Main;->setContentView(Landroid/view/View;)V

    .line 30
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->immersive()V

    .line 31
    new-instance v1, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda6;-><init>(Lfr/ahmed/waink/Main;)V

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 39
    iget-object p1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    iget-object p1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 40
    iget-object p1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 41
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 42
    iget-object p1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    new-instance v0, Lfr/ahmed/waink/Main$1;

    invoke-direct {v0, p0}, Lfr/ahmed/waink/Main$1;-><init>(Lfr/ahmed/waink/Main;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 50
    iget-object p1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    new-instance v0, Lfr/ahmed/waink/Main$Bridge;

    invoke-direct {v0, p0}, Lfr/ahmed/waink/Main$Bridge;-><init>(Lfr/ahmed/waink/Main;)V

    const-string v1, "Wink"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    iget-object p1, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    const-string v0, "https://wink.invalid/index.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 52
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 75
    iget-object v0, p0, Lfr/ahmed/waink/Main;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda3;-><init>(Lfr/ahmed/waink/Main;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lfr/ahmed/waink/Main;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    iget-object v0, p0, Lfr/ahmed/waink/Main;->w:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 55
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/ahmed/waink/Main;->active:Z

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->stop()V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 81
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->start()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 74
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/ahmed/waink/Main;->active:Z

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->immersive()V

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->start()V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 77
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->start()V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 79
    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->stop()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 78
    iget-object p1, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lfr/ahmed/waink/Main;->busy:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->stop()V

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->start()V

    :cond_0
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 80
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 72
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->immersive()V

    .line 73
    :cond_0
    return-void
.end method

.method start()V
    .locals 9

    .line 83
    const-string v0, "continuous-picture"

    iget-boolean v1, p0, Lfr/ahmed/waink/Main;->active:Z

    if-eqz v1, :cond_7

    iget-boolean v1, p0, Lfr/ahmed/waink/Main;->want:Z

    if-eqz v1, :cond_7

    iget-boolean v1, p0, Lfr/ahmed/waink/Main;->busy:Z

    if-nez v1, :cond_7

    iget-object v1, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    if-nez v1, :cond_7

    iget-object v1, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->isAvailable()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_5

    .line 84
    :cond_0
    const-string v1, "android.permission.CAMERA"

    invoke-virtual {p0, v1}, Lfr/ahmed/waink/Main;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    .line 85
    iget-boolean v0, p0, Lfr/ahmed/waink/Main;->asked:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lfr/ahmed/waink/Main;->asked:Z

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lfr/ahmed/waink/Main;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0

    .line 86
    :cond_1
    const-string v0, "statusCam(\'permission\')"

    invoke-virtual {p0, v0}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 89
    :cond_2
    :try_start_0
    new-instance v1, Landroid/hardware/Camera$CameraInfo;

    invoke-direct {v1}, Landroid/hardware/Camera$CameraInfo;-><init>()V

    const/4 v2, 0x0

    .line 90
    :goto_1
    invoke-static {}, Landroid/hardware/Camera;->getNumberOfCameras()I

    move-result v3

    if-ge v2, v3, :cond_4

    invoke-static {v2, v1}, Landroid/hardware/Camera;->getCameraInfo(ILandroid/hardware/Camera$CameraInfo;)V

    iget v3, v1, Landroid/hardware/Camera$CameraInfo;->facing:I

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 91
    :cond_4
    :goto_2
    invoke-static {v2}, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;

    move-result-object v2

    iput-object v2, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    .line 92
    iget v1, v1, Landroid/hardware/Camera$CameraInfo;->orientation:I

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Display;->getRotation()I

    move-result v2

    mul-int/lit8 v2, v2, 0x5a

    sub-int/2addr v1, v2

    add-int/lit16 v1, v1, 0x168

    rem-int/lit16 v1, v1, 0x168

    .line 93
    iget-object v2, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    invoke-virtual {v2, v1}, Landroid/hardware/Camera;->setDisplayOrientation(I)V

    .line 94
    iget-object v2, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    invoke-virtual {v2}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v2

    .line 95
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedPreviewSizes()Ljava/util/List;

    move-result-object v3

    const/16 v4, 0x500

    const-wide v5, 0x3ff5555555555555L    # 1.3333333333333333

    invoke-virtual {p0, v3, v4, v5, v6}, Lfr/ahmed/waink/Main;->choose(Ljava/util/List;ID)Landroid/hardware/Camera$Size;

    move-result-object v3

    .line 96
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedPictureSizes()Ljava/util/List;

    move-result-object v4

    iget v5, v3, Landroid/hardware/Camera$Size;->width:I

    int-to-double v5, v5

    iget v7, v3, Landroid/hardware/Camera$Size;->height:I

    int-to-double v7, v7

    div-double/2addr v5, v7

    const/16 v7, 0x800

    invoke-virtual {p0, v4, v7, v5, v6}, Lfr/ahmed/waink/Main;->choose(Ljava/util/List;ID)Landroid/hardware/Camera$Size;

    move-result-object v4

    .line 97
    iget v5, v3, Landroid/hardware/Camera$Size;->width:I

    iget v6, v3, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v2, v5, v6}, Landroid/hardware/Camera$Parameters;->setPreviewSize(II)V

    iget v5, v4, Landroid/hardware/Camera$Size;->width:I

    iget v4, v4, Landroid/hardware/Camera$Size;->height:I

    invoke-virtual {v2, v5, v4}, Landroid/hardware/Camera$Parameters;->setPictureSize(II)V

    invoke-virtual {v2, v1}, Landroid/hardware/Camera$Parameters;->setRotation(I)V

    .line 98
    invoke-virtual {v2}, Landroid/hardware/Camera$Parameters;->getSupportedFocusModes()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v2, v0}, Landroid/hardware/Camera$Parameters;->setFocusMode(Ljava/lang/String;)V

    .line 99
    :cond_5
    iget-object v0, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    invoke-virtual {v0, v2}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    .line 100
    rem-int/lit16 v1, v1, 0xb4

    if-nez v1, :cond_6

    iget v0, v3, Landroid/hardware/Camera$Size;->width:I

    int-to-float v0, v0

    iget v1, v3, Landroid/hardware/Camera$Size;->height:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_3

    :cond_6
    iget v0, v3, Landroid/hardware/Camera$Size;->height:I

    int-to-float v0, v0

    iget v1, v3, Landroid/hardware/Camera$Size;->width:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 101
    :goto_3
    iget-object v1, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    iget-object v1, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 102
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float v0, v2, v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v2, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v2}, Landroid/view/TextureView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    iget-object v5, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v5}, Landroid/view/TextureView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    invoke-virtual {v1, v3, v0, v2, v5}, Landroid/graphics/Matrix;->setScale(FFFF)V

    iget-object v0, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 103
    iget-object v0, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    iget-object v1, p0, Lfr/ahmed/waink/Main;->t:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V

    iget-object v0, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->startPreview()V

    const-string v0, "statusCam(\'ready\')"

    invoke-virtual {p0, v0}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    goto :goto_4

    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lfr/ahmed/waink/Main;->stop()V

    const-string v0, "statusCam(\'error\')"

    invoke-virtual {p0, v0}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    .line 105
    :goto_4
    return-void

    .line 83
    :cond_7
    :goto_5
    return-void
.end method

.method stop()V
    .locals 2

    .line 54
    iget-object v0, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    const/4 v1, 0x0

    iput-object v1, p0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/Camera;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lfr/ahmed/waink/Main;->torch:Z

    return-void
.end method
