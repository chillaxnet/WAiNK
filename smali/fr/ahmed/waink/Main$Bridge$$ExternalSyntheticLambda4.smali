.class public final synthetic Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/hardware/Camera$PictureCallback;


# instance fields
.field public final synthetic f$0:Lfr/ahmed/waink/Main$Bridge;


# direct methods
.method public synthetic constructor <init>(Lfr/ahmed/waink/Main$Bridge;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda4;->f$0:Lfr/ahmed/waink/Main$Bridge;

    return-void
.end method


# virtual methods
.method public final onPictureTaken([BLandroid/hardware/Camera;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda4;->f$0:Lfr/ahmed/waink/Main$Bridge;

    invoke-virtual {v0, p1, p2}, Lfr/ahmed/waink/Main$Bridge;->lambda$shoot$6$fr-ahmed-waink-Main$Bridge([BLandroid/hardware/Camera;)V

    return-void
.end method
