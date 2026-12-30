.class public Lfr/ahmed/waink/Main$Bridge;
.super Ljava/lang/Object;
.source "Main.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lfr/ahmed/waink/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Bridge"
.end annotation


# instance fields
.field final synthetic this$0:Lfr/ahmed/waink/Main;


# direct methods
.method public constructor <init>(Lfr/ahmed/waink/Main;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 131
    iput-object p1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public analyze(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 133
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x55730

    if-le v0, v1, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object v0, v0, Lfr/ahmed/waink/Main;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2, p3, p1}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;-><init>(Lfr/ahmed/waink/Main$Bridge;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 146
    return-void

    .line 133
    :cond_1
    :goto_0
    return-void
.end method

.method public close()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 148
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda1;-><init>(Lfr/ahmed/waink/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public flash()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 151
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda0;-><init>(Lfr/ahmed/waink/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 153
    return-void
.end method

.method synthetic lambda$analyze$0$fr-ahmed-waink-Main$Bridge(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 5

    .line 135
    const-string v0, ","

    const-string v1, "matches("

    .line 137
    const/4 v2, 0x2

    const/4 v3, 0x0

    :try_start_0
    invoke-static {p1, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 138
    array-length v2, p1

    const/4 v4, 0x0

    invoke-static {p1, v4, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 139
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    const/16 v2, 0xe0

    if-ne p1, v2, :cond_0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    if-ne p1, v2, :cond_0

    .line 140
    iget-object p1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object p1, p1, Lfr/ahmed/waink/Main;->engine:Lfr/ahmed/waink/Engine;

    invoke-virtual {p1, v3}, Lfr/ahmed/waink/Engine;->infer(Landroid/graphics/Bitmap;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "[]"
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    :try_start_1
    iget-object v4, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object v4, v4, Lfr/ahmed/waink/Main;->badge:Lfr/ahmed/waink/Badge;

    invoke-virtual {v4, p2}, Lfr/ahmed/waink/Badge;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 142
    :goto_0
    :try_start_2
    iget-object p2, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    .line 144
    if-eqz v3, :cond_1

    goto :goto_1

    .line 139
    :cond_0
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 144
    :catchall_0
    move-exception p1

    goto :goto_2

    .line 143
    :catch_1
    move-exception p1

    :try_start_3
    const-string p2, "WAiNK"

    const-string v0, "Inference"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ",null,null)"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 144
    if-eqz v3, :cond_1

    :goto_1
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 145
    :cond_1
    return-void

    .line 144
    :goto_2
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    throw p1
.end method

.method synthetic lambda$close$2$fr-ahmed-waink-Main$Bridge()V
    .locals 1

    .line 148
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {v0}, Lfr/ahmed/waink/Main;->finish()V

    return-void
.end method

.method synthetic lambda$flash$5$fr-ahmed-waink-Main$Bridge()V
    .locals 3

    .line 152
    :try_start_0
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object v0, v0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    invoke-virtual {v0}, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;

    move-result-object v0

    iget-object v1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-boolean v1, v1, Lfr/ahmed/waink/Main;->torch:Z

    if-eqz v1, :cond_0

    const-string v1, "off"

    goto :goto_0

    :cond_0
    const-string v1, "torch"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V

    iget-object v1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object v1, v1, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    invoke-virtual {v1, v0}, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V

    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object v1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-boolean v1, v1, Lfr/ahmed/waink/Main;->torch:Z

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    iput-boolean v1, v0, Lfr/ahmed/waink/Main;->torch:Z

    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "light("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-boolean v2, v2, Lfr/ahmed/waink/Main;->torch:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    goto :goto_2

    :catch_0
    move-exception v0

    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    const-string v1, "toast(\'Lampe indisponible\')"

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method synthetic lambda$live$1$fr-ahmed-waink-Main$Bridge(Z)V
    .locals 1

    .line 147
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iput-boolean p1, v0, Lfr/ahmed/waink/Main;->want:Z

    iget-object p1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-boolean p1, p1, Lfr/ahmed/waink/Main;->want:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {p1}, Lfr/ahmed/waink/Main;->start()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {p1}, Lfr/ahmed/waink/Main;->stop()V

    :goto_0
    return-void
.end method

.method synthetic lambda$pick$4$fr-ahmed-waink-Main$Bridge()V
    .locals 3

    .line 150
    :try_start_0
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "image/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Lfr/ahmed/waink/Main;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {v0}, Lfr/ahmed/waink/Main;->fail()V

    :goto_0
    return-void
.end method

.method synthetic lambda$settings$3$fr-ahmed-waink-Main$Bridge()V
    .locals 4

    .line 149
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Landroid/content/Intent;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {v3}, Lfr/ahmed/waink/Main;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$shoot$6$fr-ahmed-waink-Main$Bridge([BLandroid/hardware/Camera;)V
    .locals 1

    .line 157
    iget-object p2, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    const/4 v0, 0x0

    iput-boolean v0, p2, Lfr/ahmed/waink/Main;->want:Z

    iget-object p2, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {p2}, Lfr/ahmed/waink/Main;->stop()V

    if-nez p1, :cond_0

    iget-object p1, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {p1}, Lfr/ahmed/waink/Main;->fail()V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/ImageDecoder;->createSource(Ljava/nio/ByteBuffer;)Landroid/graphics/ImageDecoder$Source;

    move-result-object p1

    invoke-virtual {p2, p1}, Lfr/ahmed/waink/Main;->decode(Landroid/graphics/ImageDecoder$Source;)V

    :goto_0
    return-void
.end method

.method synthetic lambda$shoot$7$fr-ahmed-waink-Main$Bridge()V
    .locals 3

    .line 155
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object v0, v0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-boolean v0, v0, Lfr/ahmed/waink/Main;->busy:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 156
    :cond_0
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lfr/ahmed/waink/Main;->busy:Z

    .line 157
    :try_start_0
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    iget-object v0, v0, Lfr/ahmed/waink/Main;->cam:Landroid/hardware/Camera;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda4;-><init>(Lfr/ahmed/waink/Main$Bridge;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1}, Landroid/hardware/Camera;->takePicture(Landroid/hardware/Camera$ShutterCallback;Landroid/hardware/Camera$PictureCallback;Landroid/hardware/Camera$PictureCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    invoke-virtual {v0}, Lfr/ahmed/waink/Main;->fail()V

    .line 159
    :goto_0
    return-void

    .line 155
    :cond_1
    :goto_1
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    const-string v1, "unlock()"

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->js(Ljava/lang/String;)V

    return-void
.end method

.method public live(Z)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 147
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda6;-><init>(Lfr/ahmed/waink/Main$Bridge;Z)V

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public pick()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 150
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda7;-><init>(Lfr/ahmed/waink/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public settings()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 149
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda2;-><init>(Lfr/ahmed/waink/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public shoot()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 154
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge;->this$0:Lfr/ahmed/waink/Main;

    new-instance v1, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda5;-><init>(Lfr/ahmed/waink/Main$Bridge;)V

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 159
    return-void
.end method
