.class public final synthetic Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lfr/ahmed/waink/Main$Bridge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lfr/ahmed/waink/Main$Bridge;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$0:Lfr/ahmed/waink/Main$Bridge;

    iput-object p2, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput p4, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$0:Lfr/ahmed/waink/Main$Bridge;

    iget-object v1, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iget v3, p0, Lfr/ahmed/waink/Main$Bridge$$ExternalSyntheticLambda3;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lfr/ahmed/waink/Main$Bridge;->lambda$analyze$0$fr-ahmed-waink-Main$Bridge(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
