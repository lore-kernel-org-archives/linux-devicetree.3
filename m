Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674101;
	b=oq8uHLVX3Pg/5Ba94fsQxqLvuLbWKjTUs1C8+Fi1wfFH2O4kC60zM9lgwVx9tJyWRlaK
	 a71KKfJs4CCwNp9ee30iuO/CUUX8zhB5d/yQMexdYZXzXCu7tOeabEiNEE03e52Bbfj6L
	 YSiw1PZJTgAANCUkLnAr9J6l6CZbDz3hq8x5T07LMtmCYyfuuAg3zn240xf+ls7y9f4VC
	 h++ZhepLEGcsTMi8st/8wCSn7BT5cB9WmFhHo3vn+6B3zbAexpzOwCIVUTbr+rTO4aPyp
	 X2Rn8U6hv/EtqfCMbdN4e8yjgUJ/SG2krhEugAiA9TY1Q4ZzWB+Qg3RRamlcA8nSEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gykF6msJi6TW0543XdXqIH3nwanfR/tfgOhYVzjgsew=;
	b=Zx27PHTz8KgVcaOKytV+z3rnFz9CsDqX3qQwwDnUJHmo1Z3ARPpbuEVXGs/zRqt4LKqP
	 JbmRjMtMktFslfVZ71e2G4q7g8iLg/Xzqm8zVxEayZx6WKCb/CQWQmX1rpzEPHI7rwkW+
	 v6mN36AIBc34U9aEWFSWHzzy9I+yx/q+e8U/FQnsmSIkxyAR9xb7va+fcXqNlg5yYWv5y
	 hjdYrPUjtXJTpz58sgK8YXOdvEU9iQErgDHte3+ApeH05DxJBbQC0fTvsKy5LFMHPZxEU
	 vyg2Mmjn51NmX4JCjmnMbQDaWktt1HRk+t3OMyJ0v0UYVW6GDYUf2c66wUQ13L9vozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+thpYlx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B954A606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O+thpYlx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B9D1F000D9;
	Sat, 19 Dec 2026 09:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674101;
	bh=gykF6msJi6TW0543XdXqIH3nwanfR/tfgOhYVzjgsew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O+thpYlx8aC5u6EP240PnW9DuTPk5+a9vy+7cQVDSOfZ1sl+gbmU560jk7XIjJT06
	 uci7IM42jQlnKzFXy1bwqjlC87R5J4w11E5MRv8zJ78HdvogM8GaZWXd0P1x92R+dr
	 CkXYwlOYgTSn73LfY/u9C/aBdpZCp4nf/YDs31H3DRvfzLKMvOhX0CBhwWxAH9iLdH
	 idrmC0GO0PRpru3DQB2IvlLtD+jOXi/mLOUr2pvXNGm0ujeZrJS+lZoDRjwKaFacej
	 aWvA1MI5HevULr8/PR9mMTeMNKIR3GQukQTDUb29cwBhkZyph/QOl89cxbtLkbCErb
	 ufGWZtWLPuAew==
Message-ID: <sashiko-outbox-279298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 02/14] media: mediatek: vcodec: add driver to
 support vcp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyrie Wu" <kyrie.wu@mediatek.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261219093423.2468448-3-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-3-kyrie.wu@mediatek.com>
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
Date: Sat, 19 Dec 2026 09:54:56 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [Critical] media: mediatek: vcodec: signal abort in VCP ipi_send
  causes UAF and desync
- [High] media: mediatek: vcodec: missing VCP headers and MTK_VCP_RPROC
  dependency
- [High] media: mediatek: vcodec: 10000-iteration modprobe loop in
  open()
- [Medium] media: mediatek: vcodec: unchecked vsi_addr and vsi_size in
  load_firmware()
- [Medium] media: mediatek: vcodec: unlocked ipi_id_ack read and wrong
  errno in VCP send
- [Medium] media: mediatek: vcodec: missing barriers and data race on
  VCP msg_signaled
- [Medium] media: mediatek: vcodec: bad init order, unchecked VSI, and
  unwind leak in VCP
- [Medium] media: mediatek: vcodec: UAF race between VCP release and
  concurrent ipi_send
- [Medium] media: mediatek: vcodec: UAF race between VCP load_firmware
  and release
- [Medium] media: mediatek: vcodec: redundant kthread hop in
  mtk_vcodec_vcp_msg_ack_isr()
- [Medium] media: mediatek: vcodec: global ipi_mutex in
  mtk_vcodec_vcp_msg_ipi_send()
- [Low] media: mediatek: vcodec: unnecessary fw_init callback refactor
  and exports
- [Low] media: mediatek: vcodec: unused variable/macro and missing VCP
  headers
- [Low] media: mediatek: vcodec: unchecked VCP ACK len and silent drop
  on full queue
- [Low] media: mediatek: vcodec: spurious dev_err in
  mtk_vcodec_vcp_release()
--

commit 85b70eb359d555371cc9f2643101e9ee214259f0
Author: Kyrie Wu <kyrie.wu@mediatek.com>

media: mediatek: vcodec: add driver to support vcp

This commit adds a VCP firmware backend for the MediaTek vcodec driver
for MT8196 and changes mtk_vcodec_fw_select() to dispatch through a
firmware init callback.

> diff --git a/drivers/media/platform/mediatek/vcodec/Kconfig b/drivers/med=
ia/platform/mediatek/vcodec/Kconfig
> index bc8292232530b..de9b83def3334 100644
> --- a/drivers/media/platform/mediatek/vcodec/Kconfig
> +++ b/drivers/media/platform/mediatek/vcodec/Kconfig

[ ... ]

> @@ -11,16 +14,18 @@ config VIDEO_MEDIATEK_VCODEC
>  	depends on MTK_IOMMU || COMPILE_TEST
>  	depends on VIDEO_DEV
>  	depends on ARCH_MEDIATEK || COMPILE_TEST
> -	depends on VIDEO_MEDIATEK_VPU || MTK_SCP
> -	# The two following lines ensure we have the same state ("m" or "y") as
> +	depends on VIDEO_MEDIATEK_VPU || MTK_SCP || MTK_VCP_RPROC
> +	# The three following lines ensure we have the same state ("m" or "y") =
as
>  	# our dependencies, to avoid missing symbols during link.
>  	depends on VIDEO_MEDIATEK_VPU || !VIDEO_MEDIATEK_VPU
>  	depends on MTK_SCP || !MTK_SCP
> +	depends on MTK_VCP_RPROC || !MTK_VCP_RPROC
>  	depends on MTK_SMI || (COMPILE_TEST && MTK_SMI=3Dn)
>  	select VIDEOBUF2_DMA_CONTIG
>  	select V4L2_MEM2MEM_DEV
>  	select VIDEO_MEDIATEK_VCODEC_VPU if VIDEO_MEDIATEK_VPU
>  	select VIDEO_MEDIATEK_VCODEC_SCP if MTK_SCP
> +	select VIDEO_MEDIATEK_VCODEC_VCP if MTK_VCP_RPROC

[Severity: High]
Does MTK_VCP_RPROC exist in the tree yet?  Without it,
VIDEO_MEDIATEK_VCODEC_VCP can never be selected, and mtk_vcodec_fw_vcp.c
fails to compile if enabled because linux/remoteproc/mtk_vcp_public.h,
linux/firmware/mediatek/mtk-vcp-ipc.h, and the VCP remoteproc/IPC APIs
they declare are missing from the repository.  The prerequisite VCP
remoteproc and IPC series needs to be merged first.

> diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.=
c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
> index 08949b08fbc6c..552d0d8a84444 100644
> --- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
> +++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
> @@ -4,25 +4,18 @@
>  #include "../encoder/mtk_vcodec_enc_drv.h"
>  #include "mtk_vcodec_fw_priv.h"
> =20
> -struct mtk_vcodec_fw *mtk_vcodec_fw_select(void *priv, enum mtk_vcodec_f=
w_type type,
> -					   enum mtk_vcodec_fw_use fw_use)
> +struct mtk_vcodec_fw *mtk_vcodec_fw_select(void *priv, enum mtk_vcodec_f=
w_use fw_use,
> +					   mtk_vcodec_fw_init_func fw_init)
>  {
> -	struct platform_device *plat_dev;
> -
> -	if (fw_use =3D=3D ENCODER)
> -		plat_dev =3D ((struct mtk_vcodec_enc_dev *)priv)->plat_dev;
> -	else
> -		plat_dev =3D ((struct mtk_vcodec_dec_dev *)priv)->plat_dev;
> +	if (!fw_init)
> +		return ERR_PTR(-EINVAL);
> =20
> -	switch (type) {
> -	case VPU:
> -		return mtk_vcodec_fw_vpu_init(priv, fw_use);
> -	case SCP:
> -		return mtk_vcodec_fw_scp_init(priv, fw_use);
> -	default:
> -		dev_err(&plat_dev->dev, "Invalid vcodec fw type");
> +	if (fw_use !=3D ENCODER && fw_use !=3D DECODER) {
> +		pr_err("Invalid firmware use %d\n", fw_use);
>  		return ERR_PTR(-EINVAL);
>  	}
> +
> +	return fw_init(priv, fw_use);
>  }

[Severity: Low]
Is this callback refactor of mtk_vcodec_fw_select() needed instead of
adding a case VCP: branch to the existing switch?  Replacing the switch
forces exporting mtk_vcodec_fw_vpu_init(), mtk_vcodec_fw_scp_init(), and
mtk_vcodec_fw_vcp_init() with EXPORT_SYMBOL_GPL, adds a persistent
fw_init field to struct mtk_vcodec_dec_dev and struct mtk_vcodec_enc_dev
that is never read after probe, and downgrades dev_err() to pr_err().

> diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_=
vcp.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
> new file mode 100644
> index 0000000000000..3b85ae0e632a8
> --- /dev/null
> +++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_vcp.c
> @@ -0,0 +1,571 @@

[ ... ]

> +#include <linux/delay.h>
> +#include <linux/dma-direction.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/iommu.h>
> +#include <linux/remoteproc/mtk_vcp_public.h>
> +#include <linux/firmware/mediatek/mtk-vcp-ipc.h>
> +
> +#include "../decoder/mtk_vcodec_dec_drv.h"
> +#include "../decoder/vdec_ipi_msg.h"
> +#include "mtk_vcodec_fw_priv.h"
> +
> +#define IPI_SEND_TIMEOUT_MS  100U
> +#define IPI_TIMEOUT_MS       100U

[Severity: Low]
Is IPI_SEND_TIMEOUT_MS used anywhere, and should this file include
linux/kthread.h and linux/kmod.h directly for kthread_run(),
kthread_stop(), kthread_should_stop(), and try_then_request_module()?
Also, mtk_vcodec_fw_vcp.h embeds list_head, wait_queue_head_t,
spinlock_t, atomic_t, mutex, notifier_block, dma_addr_t, and bool without
including their headers, and ipi_id in mtk_vcodec_vcp_load_firmware() is
set but unused (breaking CONFIG_WERROR=3Dy / W=3D1 builds until it is remov=
ed
in commit "media: mediatek: vcodec: add driver to support vcp encoder").

[ ... ]

> +		handler(msg, obj->len, fw->vcp->ipi_desc[obj->id].priv);
> +		mtk_vcodec_vcp_ipi_unlock(fw->vcp, obj->id);
> +
> +		fw->vcp->msg_signaled[obj->id] =3D true;
> +		wake_up(&fw->vcp->msg_wq[obj->id]);

[Severity: Medium]
Does this plain store to msg_signaled[obj->id] race with
mtk_vcodec_vcp_msg_ipi_send() and lack release/acquire ordering on ARM64?

CPU0 (msg_process_thread)            CPU1 (msg_ipi_send)
handler() writes vpu->failure/vsi
mutex_unlock(&ipi_desc[id].lock)
msg_signaled[id] =3D true              wait_event...(*msg_signaled)
                                     mutex_unlock(&ipi_mutex)
                                     reads stale vpu->failure/vsi

On ARM64, mutex_unlock() does not prevent the subsequent plain store from
reordering before handler()'s writes, and the wait_event fast path checks
*msg_signaled with no acquire barrier before vcodec_vpu_send_msg() reads
vpu->failure and vpu->vsi.  Replacing msg_signaled and msg_wq with struct
completion fixes both the ordering and the unlocked data race.

[ ... ]

> +	mtk_vcodec_vcp_msq_queue_lock(fw, &flags);
> +	if (!list_empty(&msg_queue->node_list)) {
> +		msg_node =3D list_entry(msg_queue->node_list.next, struct mtk_vcp_msg_=
node, list);
> +
> +		memcpy(&msg_node->ipi_data, obj, sizeof(*obj));
> +		list_move_tail(&msg_node->list, &msg_queue->msg_list);
> +		atomic_inc(&msg_queue->cnt);
> +		mtk_vcodec_vcp_msq_queue_unlock(fw, &flags);
> +
> +		dev_dbg(&fw->pdev->dev, "push ipi_id %x msg_id %x, msg cnt %d\n",
> +			obj->id, msg->msg_id, atomic_read(&msg_queue->cnt));
> +
> +		wake_up(&msg_queue->wq);

[Severity: Medium]
Is the extra kthread hop through msg_queue and vcp_vdec_msq_thread
necessary on every IPI ACK?  mtk-vcp-mailbox already dispatches RX in a
threaded IRQ and the registered vcodec IPI handlers are non-sleeping, so
unlike scp_ipi_handler() this adds a memcpy, three spin_lock_irqsave()
cycles, and an extra wakeup/context switch on every per-frame IPI
round-trip.  Protecting ipi_desc with a spinlock or RCU would allow
dispatching the handler and waking the waiter directly.

> +	} else {
> +		mtk_vcodec_vcp_msq_queue_unlock(fw, &flags);
> +		dev_err(&fw->pdev->dev, "no free nodes in msg queue\n");
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Should mtk_vcodec_vcp_msg_ack_isr() return an error such as -ENOMEM or
-EBUSY instead of 0 when node_list is empty and an ACK is dropped?  It
also ignores len and copies sizeof(*obj) from share_data unconditionally,
and mtk_vcodec_vcp_msg_process_thread() casts share_buf to struct
vdec_vpu_ipi_ack and passes obj->len to handler() without checking that
sizeof(*msg) <=3D obj->len <=3D VCP_SHARE_BUF_SIZE.

> +static int mtk_vcodec_vcp_msg_ipi_send(struct mtk_vcodec_fw *fw, int id,=
 void *buf,
> +				       unsigned int len, unsigned int wait)
> +{
> +	struct mtk_vcp *vcp =3D fw->vcp;
> +	struct mtk_vcp_device *vcp_device =3D vcp->vcp_device;

[ ... ]

> +	if (!vcp_device) {
> +		dev_dbg(&fw->pdev->dev, "vcp device is null\n");
> +		return -EINVAL;
> +	}
> +
> +	mutex_lock(&vcp->ipi_mutex);

[Severity: Medium]
Can caching vcp->vcp_device outside vcp->ipi_mutex cause a use-after-free
if the platform device is unbound while a V4L2 ioctl or close() is
sending an IPI?

CPU0 (mtk_vcodec_dec_remove)         CPU1 (ioctl / close)
                                     mtk_vcodec_vcp_msg_ipi_send()
                                       vcp_device =3D vcp->vcp_device
video_unregister_device()
mtk_vcodec_vcp_release()
  kthread_stop(msg_thread)
  rproc_put(vcp_device->rproc)
  vcp->vcp_device =3D NULL
                                       mutex_lock(&vcp->ipi_mutex)
                                       vcp_device->ops->vcp_is_ready()
                                         <-- use-after-free

video_unregister_device() does not wait for open file descriptors or
in-flight ioctls, and mtk_vcodec_vcp_release() drops rproc_put() without
taking ipi_mutex or waking waiters on msg_wq[].

> +	feature_id =3D VDEC_FEATURE_ID;
> +	mailbox_id =3D IPI_OUT_VDEC_1;
> +
> +	timeout_jiffies =3D jiffies + msecs_to_jiffies(VCP_SYNC_TIMEOUT_MS);
> +	while (!vcp_device->ops->vcp_is_ready(vcp_device, feature_id)) {
> +		if (time_after(jiffies, timeout_jiffies)) {
> +			vcp->ipi_id_ack[id] =3D -EINVAL;
> +			ret =3D -EINVAL;
> +			goto error;
> +		}
> +		usleep_range(1000, 2000);
> +	}

[Severity: Medium]
Does holding a single global vcp->ipi_mutex across this 1-2 ms
vcp_is_ready() polling loop and across the full ACK wait serialize
concurrent LAT and CORE decode stages?  mtk_vcodec_vcp_notifier() already
receives VCP_EVENT_READY and VCP_EVENT_RESUME events that could wake a
completion instead of polling, and the per-ID msg_wq/msg_signaled arrays
could avoid holding one global mutex for the entire ACK wait if firmware
allows independent LAT and CORE IPIs.

[ ... ]

> +wait_ack:
> +	/* wait for VCP's ACK */
> +	ret =3D wait_event_interruptible_timeout(*msg_wq, *msg_signaled,
> +					       msecs_to_jiffies(IPI_TIMEOUT_MS));
> +	if (!ret) {
> +		vcp->ipi_id_ack[id] =3D VCODEC_IPI_MSG_STATUS_FAIL;
> +		dev_err(&fw->pdev->dev, "wait ipi ack timeout! %d %d\n", ret, vcp->ipi=
_id_ack[id]);
> +	} else if (ret =3D=3D -ERESTARTSYS) {
> +		if (retry_cnt++ < 5)
> +			goto wait_ack;
> +
> +		dev_err(&fw->pdev->dev, "wait ipi ack err (%d)\n", vcp->ipi_id_ack[id]=
);
> +		vcp->ipi_id_ack[id] =3D VCODEC_IPI_MSG_STATUS_FAIL;
> +	} else if (ret < 0) {
> +		dev_err(&fw->pdev->dev, "wait ipi ack fail ret %d %d\n", ret, vcp->ipi=
_id_ack[id]);
> +		vcp->ipi_id_ack[id] =3D VCODEC_IPI_MSG_STATUS_FAIL;
> +	}

[Severity: Critical]
Can a pending signal abort this wait immediately and trigger a kernel
heap use-after-free when the delayed VCP ACK arrives?

When a local user delivers a signal during VIDIOC_STREAMON or close(),
wait_event_interruptible_timeout() returns -ERESTARTSYS without sleeping.
Because the signal remains pending, the 5-iteration retry loop exits in
microseconds and returns failure while VCP still holds the raw kernel
pointer ap_inst_addr =3D (unsigned long)vpu.  Callers such as
vdec_h264_slice_init() and vdec_h264_slice_deinit() then kfree(inst), and
when the late ACK arrives, vpu_dec_ipi_handler() dereferences freed
vpu->ctx and writes to freed vpu->failure and vpu->signaled (even when
vpu_dec_check_ap_inst() returns false), before msg_process_thread
prematurely wakes the next sender on msg_wq[obj->id].  This function also
ignores the caller-supplied wait timeout (2000 ms) in favor of the
hardcoded 100 ms IPI_TIMEOUT_MS; using uninterruptible
wait_event_timeout() for wait ms matches scp_ipi_send().

> +	mutex_unlock(&vcp->ipi_mutex);
> +
> +	return vcp->ipi_id_ack[id];
> +
> +error:
> +	mutex_unlock(&vcp->ipi_mutex);
> +	dev_err(&fw->pdev->dev, "send msg error type:%d msg:%d > %d ret:%d\n", =
fw->type, len,
> +		VCP_SHARE_BUF_SIZE, ret);
> +
> +	return ret;
> +}

[Severity: Medium]
Can reading vcp->ipi_id_ack[id] after mutex_unlock(&vcp->ipi_mutex)
return a concurrent sender's status on the same IPI ID?  Capturing the
status in a local variable before unlocking avoids the data race.

On wait timeout or error, vcp->ipi_id_ack[id] is also set to
VCODEC_IPI_MSG_STATUS_FAIL (-1, i.e. -EPERM) instead of -ETIMEDOUT or
-EIO, the error logs in the -ERESTARTSYS and ret < 0 branches print
vcp->ipi_id_ack[id] before updating it, and the error label prints a
size-overflow message even for ready-timeout and -EIO failures.

[ ... ]

> +static int mtk_vcodec_vcp_get_vcp_device(struct mtk_vcodec_fw *fw)
> +{
> +	struct device *dev =3D &fw->pdev->dev;
> +	int retry =3D 0, retry_cnt =3D 10000;
> +	phandle vcp_phandle;
> +
> +	while (!try_then_request_module(mtk_vcodec_vcp_driver_loaded(fw), "mtk-=
vcp")) {
> +		if (++retry > retry_cnt) {
> +			dev_err(dev, "failed to load mtk-vcp module");
> +			return -EPROBE_DEFER;
> +		}
> +		usleep_range(1000, 2000);
> +	}

[Severity: High]
Can opening /dev/videoX when the mtk-vcp driver is not registered trigger
up to 10,001 synchronous modprobe spawns and stall the decoder device for
10-20+ seconds?

fops_vcodec_open() calls mtk_vcodec_fw_load_firmware() while holding
dev->dev_mutex (vfd_dec->lock), so this loop blocks all V4L2 access to
the device with uninterruptible sleeps and lets any local user with
/dev/videoX access repeat the modprobe storm.  Deferring VCP device
lookup from probe to open() also breaks -EPROBE_DEFER handling (which
mtk_vcodec_vcp_load_firmware() discards as -EINVAL).  Acquiring the VCP
device in mtk_vcodec_fw_vcp_init() during probe, like
mtk_vcodec_fw_scp_init(), avoids both problems.

[ ... ]

> +static int mtk_vcodec_vcp_load_firmware(struct mtk_vcodec_fw *fw)
> +{

[ ... ]

> +	if (mtk_vcodec_vcp_get_vcp_device(fw) < 0) {
> +		dev_err(&fw->pdev->dev, "vcp device is null.\n");
> +		return -EINVAL;
> +	}
> +
> +	vcp_device =3D fw->vcp->vcp_device;

[Severity: Medium]
Can mtk_vcodec_vcp_load_firmware() race with mtk_vcodec_vcp_release()
during driver unbind and leave a live ISR and kthread pointing at freed
fw and fw->vcp memory?

CPU0 (mtk_vcodec_dec_remove)         CPU1 (first open)
                                     fops_vcodec_open()
                                       mtk_vcodec_vcp_load_firmware()
                                         mtk_vcodec_vcp_get_vcp_device()
video_unregister_device()
mtk_vcodec_vcp_release()
  if (!vcp->vcp_device) return;
devres frees fw and fw->vcp
                                         mtk_vcp_mbox_ipc_register(..., fw)
                                         kthread_run(..., fw)
                                           <-- use-after-free on fw/fw->vcp

v4l2_open() drops videodev_lock before calling fops_vcodec_open(), and
mtk_vcodec_dec_remove() calls mtk_vcodec_fw_release() without taking
dev->dev_mutex or any lock shared with load_firmware().

[ ... ]

> +	fw->vcp->vsi_addr =3D vcp_device->ops->get_mem_virt(vcp_device, mem_id);
> +	fw->vcp->vsi_core_addr =3D fw->vcp->vsi_addr + VCODEC_VSI_LEN;
> +	fw->vcp->vsi_size =3D vcp_device->ops->get_mem_size(vcp_device, mem_id);
> +	fw->vcp->iova_addr =3D vcp_device->ops->get_mem_iova(vcp_device, mem_id=
);

[Severity: Medium]
What happens if get_mem_virt() fails and returns NULL or an error
pointer, or if get_mem_size() is smaller than the fixed VSI offsets?
Computing fw->vcp->vsi_addr + VCODEC_VSI_LEN without checking vsi_addr
turns a NULL return into (void *)0x2000, bypassing callers' NULL checks
and leading to a kernel oops, and there is no rollback of msg_thread or
prior registrations on failure.

> +err_deregister_feature:
> +	if (fw->vcp->is_register_done) {
> +		vcp_device->ops->deregister_feature(vcp_device, feature_id);
> +		fw->vcp->is_register_done =3D false;
> +	}
> +err_unregister_notify:
> +	if (fw->vcp->is_notify_registered) {
> +		vcp_device->ops->unregister_notify(vcp_device, feature_id,
> +						       &fw->vcp->vcp_notify);
> +		fw->vcp->is_notify_registered =3D false;
> +	}
> +	if (fw->vcp->is_ipi_registered) {
> +		mtk_vcp_mbox_ipc_unregister(vcp_get_ipidev(vcp_device), mailbox_id);
> +		fw->vcp->is_ipi_registered =3D false;
> +	}
> +	fw->vcp->is_init_done =3D false;

[Severity: Medium]
Does the init and error-unwind order in mtk_vcodec_vcp_load_firmware()
leave the mailbox ISR armed while mutexes, waitqueues, and msg_thread are
uninitialized or during teardown?  If an interrupt queues nodes onto
msg_queue.msg_list before kthread_run() fails, the error path never
returns those nodes to node_list or resets msg_queue.cnt, permanently
depleting the 6-node pool and replaying stale messages on a retry.
Initializing all mutexes and msg_wq[] (in a loop over VCP_IPI_MAX) in
mtk_vcodec_fw_vcp_init(), starting msg_thread and validating VSI before
arming the mailbox ISR and setting is_init_done, and unregistering the
mailbox IPC first on error would avoid these issues.

[ ... ]

> +static void mtk_vcodec_vcp_release(struct mtk_vcodec_fw *fw)
> +{
> +	struct mtk_vcp_device *vcp_device =3D fw->vcp->vcp_device;
> +	struct device *dev =3D &fw->pdev->dev;
> +	int ret;
> +
> +	if (!fw->vcp->vcp_device) {
> +		dev_err(dev, "vcp device is null\n");
> +		return;
> +	}

[Severity: Low]
Should this return quietly (or use dev_dbg()) instead of dev_err()?
Because vcp_device is only acquired on the first open(), this logs a
spurious error on normal driver removal or probe deferral/error unwind
whenever /dev/videoX was never opened.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219093423.2468=
448-1-kyrie.wu@mediatek.com?part=3D2
