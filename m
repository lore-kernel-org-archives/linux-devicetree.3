Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674025;
	b=gythiqtQaVcN2Yk8pAUdqmuW5rh2y/+o0cypJlE3jxs9NK5O6rXDV4rAGvfPUqBBKTFB
	 arA8yv92j8rOabnJ2iQZHvtTFrez6natGCbztjEKw62v+yihTtUYz5Tk9AvyHSQmpG/wD
	 WtTAfdlFb1sO2JaTAMF3rwu7X9Sf90efaDHLShLnXRBm3ytHb94erQDcVDdEauLhqvppc
	 L6sucLJIoSVeaCvI9zYG8MQE70PmIenqXCJT3oohy2MvIsOPo0SJuKVCUd4EpR5uUIaO4
	 mnT+5s1N7UyJBP8KsObE79KGndCKmiURZiU0XZFWV+UVQbAwu8J1C7oVkFslMi5G3kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674025;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XYvPahogN6Ha91EfEUhRQQwnZW33rH3Vj6BZRm/sQDY=;
	b=j/5UlesajHq+3AdCbDT10R5lfZ1ycJEAuz63Rt9PtW0KDMalmibFvcAGdwG2LB9WFbLt
	 Hg/IxpnVVD9xhrH9JbtAIJ69usaRnb5DDZD4lLPKiJ2cVzvBSOweK95PwMfuYcycFMPgd
	 C0d9vih1f+BJU8//Mf6UMZDp+YO8CbUlqFWTpjNH0aJzUiMym9tQuWpHuFP9TsDRDkgBp
	 H9pHzF379cX39qOWZ77xJtNykd+YqCvvJ9J+iD/QM5QTwmD4KZlAK5y6Plp/RFiGTfKGA
	 Lx1tS+URUFZZfrnVe/FijoGNmlOHhSAdgzKHSTN+2KTD47RoHIkrT4ONgE6TcEK7foQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zse14awc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FB5606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zse14awc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F5B1F000D9;
	Sat, 19 Dec 2026 09:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674025;
	bh=XYvPahogN6Ha91EfEUhRQQwnZW33rH3Vj6BZRm/sQDY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zse14awclJV0LW9uQtmnywXodTQyv34HtjDdEEyKOXyKaIom3BCzPMgvQP14/spKE
	 HlAJIGM4tWsYvxrMZBHlwCl4st/RUGumxP08rsasHfjY8ho1xedUhh6INlxuF+DpM8
	 Z/1tqQXJO4OXHGhQuSbl2K6kJAWthEXnPsiTR5xMD7japzdKcRiJm1VRyyMKIhDvsW
	 JPSYRw3s6eXZs2FwC/9t+gxzuVPIjLPMBW8x8CAWJnzbJiu/M+hYAj9VTqVHPf6yuv
	 dVZhW+koY2lVwUrG0xMiOjjoxdVFotc/FBIeYXeZpZXXmu1UW3MgSmwtsuG0f2DrSU
	 jL5mLYlts8Tlg==
Message-ID: <sashiko-outbox-279296@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 03/14] media: mediatek: vcodec: add driver to
 support vcp encoder
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-4-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-4-kyrie.wu@mediatek.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 09:53:44 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] media: mediatek: vcodec: UAF in IPI handlers after VCP IPC
  timeout
- [Medium] media: mediatek: vcodec: unlocked read of ipi_id_ack in VCP
  IPI send
- [Medium] media: mediatek: vcodec: missing barriers on msg_signaled in
  VCP IPI wait
- [Low] media: mediatek: vcodec: duplicate setup in
  mtk_vcodec_vcp_load_firmware()
--

commit f24cb3d845b3a26c05be3ca4e5e0fbb32160fa4e
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: add driver to support vcp encoder

This commit extends the VCP firmware backend to support the MediaTek video
encoder in addition to the decoder, adding encoder feature, mailbox, shared
memory, and message thread setup.

> diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_=
vcp.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
> index 3b85ae0e632a8..5ec7a67b51b67 100644
> --- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
> +++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c

[ ... ]

> @@ -223,8 +225,13 @@ static int mtk_vcodec_vcp_msg_ipi_send(struct mtk_vc=
odec_fw *fw, int id, void *b
>  	}
> =20
>  	mutex_lock(&vcp->ipi_mutex);
> -	feature_id =3D VDEC_FEATURE_ID;
> -	mailbox_id =3D IPI_OUT_VDEC_1;
> +	if (fw->fw_use =3D=3D ENCODER) {
> +		feature_id =3D VENC_FEATURE_ID;
> +		mailbox_id =3D IPI_OUT_VENC_0;
> +	} else {
> +		feature_id =3D VDEC_FEATURE_ID;
> +		mailbox_id =3D IPI_OUT_VDEC_1;
> +	}
> =20
>  	timeout_jiffies =3D jiffies + msecs_to_jiffies(VCP_SYNC_TIMEOUT_MS);
>  	while (!vcp_device->ops->vcp_is_ready(vcp_device, feature_id)) {

[Severity: High]
Can mtk_vcodec_vcp_msg_ipi_send() leave a VCP ACK in flight and trigger a
use-after-free on vpu and vpu->ctx when a process is killed during close?

mtk_vcodec_vcp_msg_ipi_send() ignores its wait argument (2000ms from
vpu_enc_send_msg() and vcodec_vpu_send_msg()) and waits via
wait_event_interruptible_timeout() with a 100ms timeout (IPI_TIMEOUT_MS).
When a task has a pending SIGKILL while closing the device,
wait_event_interruptible_timeout() returns -ERESTARTSYS immediately,
exhausts the five retries, and returns failure while the firmware ACK is
still pending:

CPU0 (closing task, SIGKILL)      CPU1 (msg_thread)
fops_vcodec_release()
  h264_enc_deinit()
    vpu_enc_deinit()
      mtk_vcodec_vcp_msg_ipi_send()
        returns -1 (-ERESTARTSYS)
    kfree(inst)  /* frees vpu */
  kfree(ctx)
                                  mtk_vcodec_vcp_msg_process_thread()
                                    vpu_enc_ipi_handler()
                                      vpu->ctx  <-- use-after-free
                                      vpu->failure =3D -EINVAL

Even when vpu_enc_check_ap_inst() or vpu_dec_check_ap_inst() rejects a
torn-down instance, both handlers still dereference vpu->ctx and write
vpu->failure and vpu->signaled on the freed memory.  Waiting with
uninterruptible wait_event_timeout() using the caller's wait timeout (as
scp_ipi_send() does) and avoiding vpu accesses after a failed instance check
would prevent this.

[Severity: Medium]
Is there a data race on vcp->ipi_id_ack[id] at the end of
mtk_vcodec_vcp_msg_ipi_send()?

drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c:mtk_vcode=
c_vcp_msg_ipi_send() {
	...
	mutex_unlock(&vcp->ipi_mutex);

	return vcp->ipi_id_ack[id];
}

VP8 stateless contexts serialize under dec_mutex[MTK_VDEC_CORE] while
H.264/HEVC/VP9/AV1 contexts serialize under dec_mutex[MTK_VDEC_LAT0], yet
both send on the same LAT IPI id:

CPU0 (VP8)                        CPU1 (H.264)
mtk_vcodec_vcp_msg_ipi_send()
  vcp->ipi_id_ack[id] =3D FAIL
  mutex_unlock(&vcp->ipi_mutex)
                                  mtk_vcodec_vcp_msg_ipi_send()
                                    mutex_lock(&vcp->ipi_mutex)
                                    vcp->ipi_id_ack[id] =3D OK
  return vcp->ipi_id_ack[id]  <-- returns OK instead of FAIL

Copying vcp->ipi_id_ack[id] into a local variable before unlocking
vcp->ipi_mutex avoids returning another caller's status.

[Severity: Medium]
Does waiting on *msg_signaled in mtk_vcodec_vcp_msg_ipi_send() lack
acquire/release ordering against the response data written by handler()?

mtk_vcodec_vcp_msg_process_thread() writes response fields such as
vpu->failure and vpu->vsi in handler(), unlocks ipi_desc[obj->id].lock, and
then executes a plain store fw->vcp->msg_signaled[obj->id] =3D true.  On its
lockless fast path, wait_event_interruptible_timeout() checks *msg_signaled
with a plain load and no acquire barrier.

On weakly-ordered ARM64 CPUs, the sender can observe *msg_signaled =3D=3D t=
rue
and immediately read stale vpu->failure or vpu->vsi after returning.
Pairing smp_store_release() with smp_load_acquire() (or using a struct
completion) would fix both the memory ordering and the unmarked concurrent
access.

[ ... ]

> @@ -402,6 +414,26 @@ static int mtk_vcodec_vcp_load_firmware(struct mtk_v=
codec_fw *fw)
>  		mutex_init(&fw->vcp->ipi_desc[i].lock);
>  	mutex_init(&fw->vcp->ipi_mutex);
> =20
> +	if (fw->fw_use =3D=3D ENCODER) {
> +		init_waitqueue_head(&fw->vcp->msg_wq[VCP_IPI_ENCODER]);
> +		fw->vcp->msg_thread =3D
> +			kthread_run(mtk_vcodec_vcp_msg_process_thread, fw, "vcp_enc_msq_threa=
d");
> +		if (IS_ERR(fw->vcp->msg_thread)) {
> +			ret =3D PTR_ERR(fw->vcp->msg_thread);
> +			fw->vcp->msg_thread =3D NULL;
> +			goto err_deregister_feature;
> +		}
> +
> +		fw->vcp->vsi_addr =3D vcp_device->ops->get_mem_virt(vcp_device, mem_id=
);
> +		fw->vcp->vsi_size =3D vcp_device->ops->get_mem_size(vcp_device, mem_id=
);
> +		fw->vcp->iova_addr =3D vcp_device->ops->get_mem_iova(vcp_device, mem_i=
d);
> +
> +		dev_dbg(&fw->pdev->dev, "enc vcp init done =3D> va: %p size:0x%x iova:=
%pad.\n",
> +			fw->vcp->vsi_addr, fw->vcp->vsi_size, &fw->vcp->iova_addr);
> +
> +		return 0;
> +	}
> +
>  	init_waitqueue_head(&fw->vcp->msg_wq[VCP_IPI_LAT_DECODER]);
>  	init_waitqueue_head(&fw->vcp->msg_wq[VCP_IPI_CORE_DECODER]);
>  	fw->vcp->msg_thread =3D

[Severity: Low]
This isn't a bug, but this encoder branch duplicates the kthread_run()
creation, error rollback, shared memory lookups, and dev_dbg() print
immediately below it for the decoder.  Initializing all msg_wq[] entries in
the existing VCP_IPI_MAX loop and branching only on the thread name and
vsi_core_addr would avoid the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D3
