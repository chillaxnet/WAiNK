.class public final synthetic Lfr/ahmed/waink/Main$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lfr/ahmed/waink/Main;

.field public final synthetic f$1:Landroid/graphics/ImageDecoder$Source;


# direct methods
.method public synthetic constructor <init>(Lfr/ahmed/waink/Main;Landroid/graphics/ImageDecoder$Source;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda5;->f$0:Lfr/ahmed/waink/Main;

    iput-object p2, p0, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda5;->f$1:Landroid/graphics/ImageDecoder$Source;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda5;->f$0:Lfr/ahmed/waink/Main;

    iget-object v1, p0, Lfr/ahmed/waink/Main$$ExternalSyntheticLambda5;->f$1:Landroid/graphics/ImageDecoder$Source;

    invoke-virtual {v0, v1}, Lfr/ahmed/waink/Main;->lambda$decode$6$fr-ahmed-waink-Main(Landroid/graphics/ImageDecoder$Source;)V

    return-void
.end method
