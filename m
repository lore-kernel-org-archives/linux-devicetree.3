Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536371;
	b=P/oB2klp8B+f4hFJFFFtBNx197OITr3QW81+bFEnFmkThQ5qXNHiwDOx2n05EZ/WNn0O
	 Hu8N9aAq6A8jhdjSN+OFskdymDOcfF1a1BKy9Y46j2kVpK4LfePfD6f24RX5HLcpBifJ3
	 P/A7PoSV+haFidHH302B5zycxumtIKMGDwbS8HLwAMPdNhnLydxwFSoz62K+l8k6irshB
	 SqCbzbfMlPTpdKavBR3xktdH+bI92apZyEfhvIu+rIcaPHl1mlwyOhuOnIr11k5krIR8e
	 xIHlXmE1O75pKHZv85t5pp5aHL1JgHET3MzrbBLV1YNmU4jqhl6rDG/uncKXI7ih1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536371;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gY96NdNzy2rTxPMpYlO/DAe1P7+f1cqp9ajpGpTBrM4=;
	b=Kh4+gwFsHUiEPuBLSOZR+qwc5ECUsHy1iN4ItiKCb60QMNJzl6GOFyf2BkTquy9xKFMd
	 rVl2UJqv6lYAFCZcOcrrJhV39f0BbKw6y0U08sghQg17raa7/1vMG6ghtJSMlqfPYl5ao
	 HNtWBRP160crVsQKm0h08BVtEkF7zqELuojjPzqFN5h9Lz1U0PjFacYXBgLoVs3azk/lf
	 5RQnPaaOfQglR+XlzaBZURj8rSsjDFk0iLhKY6GPotZnjYXpNaQ3KMTtZuTzIH5s3lmY5
	 JaFaIvZptHMMNA86SOIEzoKtgkEoaROQAEuwWeN1+jj9szUmNUJ1t2MvjiyBhg8xQHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TC3qCtMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199A8606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TC3qCtMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7967E1F000DA;
	Thu, 17 Dec 2026 19:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536370;
	bh=gY96NdNzy2rTxPMpYlO/DAe1P7+f1cqp9ajpGpTBrM4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TC3qCtMHNRgZTQLVt3zlgiTSHgdfMhslI3eLjjf+V/zPWv5NoADvke14TUOpKSu36
	 /PhFUNW1YZQRLqDTcbCBPcFrxm4pVcia0MbhgJOgg0KMIAPYG9Ph9nRQ7I9ZIkliQo
	 sqstchsvNefZmakm+UbNUwvAh1o06IuKrWE7flEA8/Ebe9q140ZWV9ZUW5HsQKayqi
	 ZsYYc2tBJxhuacSDy2RuMGE2UD9VACtSnjFtHEupdCDD8kkTUn3rg3N0yEetIDjVma
	 pSS5Fc6cVYk8lBOXOEky9G7LHGARpCRTRxCsIFKG9puOmZS+xtACR3mqHydpIIBWYf
	 fdea28MPDhLlA==
Message-ID: <sashiko-outbox-276059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 20/36] media: qcom: av1e: Configure the encode session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-21-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-21-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:39:30 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: qcom: av1e: session DMA buffers outlive av1e_remove()
  unbind
- [Medium] media: qcom: av1e: missing acquire/release ordering on
  core->state
- [Medium] media: qcom: av1e: GET_SEQ_HEADER errors/truncation ignored
  in MsgQ handler
- [Medium] media: qcom: av1e: av1e_session_start() calls stop on
  pre-submit failure
- [Medium] media: qcom: av1e: av1e_session_stop() holds core->lock
  across dma_free_attrs()
- [Low] media: qcom: av1e: missing payload length check for
  HFI_MSG_EVENT_NOTIFY_2
--

commit e157ddffa5ed4c8ccc2218a00f398065cbac1469
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Configure the encode session

This commit sends the encode session configuration, internal LINE and DPB
buffers, and sequence header request between OPEN and START.  It also
tracks session buffers across stop and defers freeing them until core reset
if the firmware may still access them.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index bb9a9dbf493fe..cb4ae834e643d 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -222,6 +223,8 @@ void av1e_core_deinit(struct av1e_core *core)
>  		av1e_core_set_irq(core, false);
>  		av1e_core_vpu_deinit(core);
>  		av1e_core_power_off(core);
> +		/* The core is in reset, nothing writes to these anymore */
> +		av1e_session_free_dead_bufs(core);
>  		av1e_hfi_queues_deallocate(core);
>  		core->state =3D AV1E_CORE_DEINIT;
>  	}

[Severity: Medium]
Does core->state need acquire/release ordering between av1e_core_init() and
its lockless fast path?

av1e_core_init() publishes AV1E_CORE_INIT with a plain store after
populating core->caps, core->hfi.queue_info, and core->boot_id, and the fast
path at the top of av1e_core_init() checks READ_ONCE(core->state) =3D=3D
AV1E_CORE_INIT without smp_load_acquire().  Because vdev->lock is not set, a
concurrent av1e_open() on ARM64 can observe AV1E_CORE_INIT before those
writes become visible:

CPU0                                CPU1
av1e_core_init()
  av1e_core_hwl_start()
    /* writes core->caps */
  WRITE_ONCE(core->boot_id, ...)
  core->state =3D AV1E_CORE_INIT
                                    av1e_open()
                                      av1e_core_init()
                                        READ_ONCE(core->state) =3D=3D INIT
                                      av1e_dim_limits()
                                        reads core->caps  <-- stale/zero

The same reordering lets av1e_session_start() latch a stale core->boot_id,
causing av1e_session_alive() to fail with -EIO.  The plain store to
AV1E_CORE_DEINIT here also races with the lockless READ_ONCE(core->state)
readers.  Using smp_store_release() / smp_load_acquire() on core->state (and
WRITE_ONCE() on deinit) would close both issues.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_session.c b/drivers/me=
dia/platform/qcom/av1e/av1e_session.c
> index d56834effef69..8962ea74a46ea 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_session.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_session.c

[ ... ]

> +static void av1e_session_free_buffers(struct av1e_session *sess)
> +{
> +	struct device *dev =3D sess->core->dev;
> +	struct av1e_dma_buf *buf;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(sess->int_buffer); i++) {
> +		buf =3D &sess->int_buffer[i];
> +		if (buf->size)
> +			dma_free_attrs(dev, buf->size, buf->kva, buf->daddr, buf->attrs);
> +		memset(buf, 0, sizeof(*buf));
> +	}
> +
> +	buf =3D &sess->seq_hdr.buff;
> +	if (buf->size)
> +		dma_free_attrs(dev, buf->size, buf->kva, buf->daddr, buf->attrs);
> +	memset(buf, 0, sizeof(*buf));
> +}

[Severity: High]
Can active session DMA buffers outlive av1e_remove() and trigger a
use-after-free of core->dev on late file close?

av1e_probe() stores core->dev without taking a device reference, while open
files may outlive the platform device until av1e_v4l2_release().  If the
driver is unbound while a streaming file descriptor is open,
av1e_core_deinit() frees core->dead_bufs and HFI queues but leaves active
sessions' int_buffer[] and seq_hdr.buff allocated.

av1e_remove() then calls v4l2_device_unregister() (which drops the device
reference) and returns, letting the driver core tear down DMA/IOMMU state
via platform_dma_cleanup() and device_unbind_cleanup() while those buffers
are still mapped.  When the file closes later, av1e_session_stop() calls
av1e_session_free_buffers() -> dma_free_attrs(core->dev, ...) on the unbound
or freed device.

In addition, av1e_session_start() calls av1e_session_alloc_buffers() without
holding core->lock or checking core->removed, so it can race with
av1e_remove() and allocate DMA buffers after unbind.  Freeing active
sessions' buffers during av1e_core_deinit() and checking core->removed under
core->lock before allocating would keep all DMA mappings within the bound
device lifetime.

[ ... ]

> @@ -312,6 +654,15 @@ int av1e_session_start(struct av1e_session *sess)
>  		return -EINVAL;
>  	}
> =20
> +	ret =3D av1e_calc_buffer_reqs(&sess->prop, &sess->yuv_req, sess->int_bu=
ff_size,
> +				    &sess->bits_buff_size);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D av1e_session_alloc_buffers(sess);
> +	if (ret)
> +		return ret;
> +
>  	/* Before submitting, the OPEN response moves the session on */
>  	sess->boot_id =3D READ_ONCE(core->boot_id);
>  	av1e_session_set_state(sess, AV1E_SESS_STARTING);

[Severity: Medium]
Should av1e_session_start() avoid calling av1e_session_stop() when
av1e_session_submit() fails before queuing HFI_CMD_OPEN?

av1e_session_submit() can return -ENOSPC (when CmdQ is full) or -ETIMEDOUT
before writing a start fence or calling av1e_session_cmd_start(), so the
firmware never received HFI_CMD_OPEN or any buffer DMA address.  Jumping to
err_stop still submits HFI_CMD_STOP and HFI_CMD_CLOSE for an unopened
session; if that stop submission also fails or times out, av1e_session_stop=
()
defers the never-submitted multi-megabyte buffers onto core->dead_bufs until
driver unbind.

[ ... ]

> @@ -377,6 +732,24 @@ int av1e_session_stop(struct av1e_session *sess)
>  		}
>  	}
> =20
> +	/*
> +	 * Unless the FW closed the session or the core was reset since it
> +	 * started, it may still write to the buffers. Keep them until the core
> +	 * is reset rather than risk a stray write into reused memory.
> +	 */
> +	mutex_lock(&core->lock);
> +	if ((fw_alive && !ret) || core->state =3D=3D AV1E_CORE_DEINIT ||
> +	    core->boot_id !=3D sess->boot_id) {
> +		av1e_session_free_buffers(sess);
> +	} else {
> +		dev_warn(core->dev, "session %u: buffers kept until the core is reset\=
n",
> +			 sess->id);
> +		for (i =3D 0; i < ARRAY_SIZE(sess->int_buffer); i++)
> +			av1e_session_defer_buf(core, &sess->int_buffer[i]);
> +		av1e_session_defer_buf(core, &sess->seq_hdr.buff);
> +	}
> +	mutex_unlock(&core->lock);
> +
>  	av1e_session_set_state(sess, AV1E_SESS_CREATED);
> =20
>  	return ret;

[Severity: Medium]
Can core->lock be dropped before calling av1e_session_free_buffers()?

core->lock serializes every HFI command and frame submission across all
sessions on the core via av1e_session_submit().  On IOMMU-backed platforms,
av1e_session_free_buffers() runs iommu_dma_free() on three multi-megabyte
buffers (IOMMU unmap, IOTLB sync, vunmap, and page freeing), stalling all
other active sessions while it completes.  Since av1e_session_free_buffers()
only touches per-session buffers, core->lock only needs to guard the state
check and the core->dead_bufs deferral path.

[ ... ]

> @@ -447,6 +820,11 @@ static bool av1e_session_transition(struct av1e_sess=
ion *sess, enum av1e_session
>  	return ok;
>  }
> =20
> +static bool av1e_session_pkt_has(struct av1e_hfi_pkt *pkt, size_t payloa=
d_size)
> +{
> +	return pkt->header.size >=3D sizeof(pkt->header) + sizeof(pkt->packet) =
+ payload_size;
> +}
> +
>  /* Handle one MsgQ packet. Runs in the IRQ thread. */
>  void av1e_session_process_msg_pkt(struct av1e_core *core, struct av1e_hf=
i_pkt *pkt)
>  {

[Severity: Low]
Should the HFI_MSG_EVENT_NOTIFY_2 case in av1e_session_process_msg_pkt()
also check av1e_session_pkt_has(pkt, sizeof(pkt->event_notify))?

av1e_hfi_process_msg_queue() only validates that pkt->header.size covers
pkt->header and pkt->packet, and core->hfi.msg_scratch is reused without
zeroing trailing bytes.  A truncated HFI_MSG_EVENT_NOTIFY_2 packet will
therefore read and log stale bytes from prior MsgQ messages.

[ ... ]

> @@ -484,6 +862,22 @@ void av1e_session_process_msg_pkt(struct av1e_core *=
core, struct av1e_hfi_pkt *p
>  	dev_dbg(core->dev, "MsgQ: session %u type 0x%08x flags 0x%x\n", sess_id=
, type, flags);
> =20
>  	switch (type) {
> +	case HFI_CMD_SESSION_GET_SEQ_HEADER:
> +		if (!av1e_session_pkt_has(pkt, sizeof(pkt->seq_hdr_done))) {
> +			dev_err(core->dev, "session %u: short seq header reply, flags 0x%x\n",
> +				sess_id, flags);
> +			break;
> +		}
> +		if (!ok) {
> +			dev_err(core->dev, "session %u: seq header error 0x%x flags 0x%x\n",
> +				sess_id, pkt->seq_hdr_done.error_type, flags);
> +			break;
> +		}
> +		WRITE_ONCE(sess->seq_hdr.len, min(pkt->seq_hdr_done.seq_header_size,
> +						  sess->seq_hdr.buff_size));
> +		dev_dbg(core->dev, "session %u: seq header %u bytes\n", sess_id,
> +			sess->seq_hdr.len);
> +		break;

[Severity: Medium]
Should HFI_CMD_SESSION_GET_SEQ_HEADER failures call av1e_session_error(sess)
like HFI_CMD_OPEN and HFI_CMD_START do?

On a short reply or !ok, this logs an error and breaks, leaving the session
in AV1E_SESS_STARTED with seq_hdr.len at 0 so key frames are emitted without
a Sequence Header OBU.  Likewise, clamping seq_header_size with min()
silently accepts an oversized header instead of failing the session, which
would prepend a truncated Sequence Header OBU to the bitstream.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D20
