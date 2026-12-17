Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535413;
	b=G/vO1+zMwkUwrDhf4uA/i+cKZRE0o+rvxqy9PMuJI2Oro/uKb8hSZ/1YxrQMtJnWT1LO
	 cA/7BzbDMSnSV+fXeIyyx7mdyAg+GT5fn3jAu/emcgdtWTczlHhUn3fdWNnZpSQJV1msE
	 SX/y3weMdsgMda0VmrAl/BXZOyJYQOKhiwPbzj7vcocLLIptqV9mEmqPLq4IUMuTBV2qi
	 cfNPqFbuAuXbisddggYUTLhy5gO3RgDqRN74mlxOYX7FOPaCPB6ngf0MlCvLmxvBR8Mj4
	 yBg73peMPlZhAS6ZXSF0ePyLjySfjTT9uItF5R1Br6vSotoNiALqMuAOGEgsAdrQ9Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MZq7pJzpzYcu33Ln961R0HC5xbtIFdkwg73yBhQI2JE=;
	b=LhECAePK6Tg1Jd+/cd9xc7rl3XSCrZRpyY3BjgP4PS00dOlLz3+mhFH0qa9YHZ5lsgdk
	 jJPsDUhY7Z6jLdy6vrDIV8BvazNRIMzsKrWMvTCspD7N7m7cQQ5fG8hzdEaJ1p8dQK9Pt
	 atoB4ec0oMK9feZlKORMMbDBSd158U0BfLS5m9+ob4dDdUQRKwNOq0n1J2pudyo0gPAOy
	 wLUyWGlAIKvvChCi3U7gXcKJWVxwQnVvyANd4bxOmfQqd/lmLpZYL9HuExvWuRjVcZw9L
	 CVl2ikSanH5RF4gydQZedgPEjWZHTZBZXH5cHtiCzJjvNMBVDUgfRKdyjoPamSDVZmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzOHe0Ce;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959D3606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LzOHe0Ce
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35BE61F000D9;
	Thu, 17 Dec 2026 19:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535413;
	bh=MZq7pJzpzYcu33Ln961R0HC5xbtIFdkwg73yBhQI2JE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LzOHe0CeAiFAaZyd07/XW0gFRqU1ZZQaWUJcjPhcm11AQ4WVdTg+pMptS/YlMR0dg
	 VjgbQptJcqvxmvZXzDlcocLzncsqHbpRiy2q/kYhUHFzNSItJ/ReegOfMgkHs4Fndp
	 bS6s2ReC18PnwQl44N6hDcyh4+kmNhyTxyREX76BlHxSXRZMTVGfqipNG9UWhqBYAL
	 A4glQzPkTZosfDbz2iMcek0sfYvzV/8l2wZLEcXiQjru2S9FuEQpWfODjUMwp9xHxj
	 2nohUqeoBfymWWeBDDwJTYifFbgcNgFqXXzJXma2kuIs+79Y9tOrm32ComrGAamSPO
	 d1rB5jJK+yCcw==
Message-ID: <sashiko-outbox-276045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 14/36] media: qcom: av1e: Wait for the HFI system init
 responses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-15-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-15-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:23:32 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] media: qcom: av1e: missing release-acquire ordering on
  core->state
- [Medium] media: qcom: av1e: qheader_rx_req left cleared after MsgQ
  drain
- [Medium] media: qcom: av1e: missing mb() after qheader_read_idx update
- [Low] media: qcom: av1e: missing packet framing checks in
  av1e_hfi_check_sys_resp()
- [Low] media: qcom: av1e: stale msg_scratch read on short SysInit
  packet
- [Low] media: qcom: av1e: unaligned u32 dereference in
  av1e_hfi_queue_try_read()
- [Low] media: qcom: av1e: equal out-of-range queue indices masked as
  -ENODATA
- [Low] media: qcom: av1e: missing linux/types.h include in
  av1e_hfi_queue.h
--

commit fa35bb75d00fe331900d902ae4ac8f6708af26ca
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Wait for the HFI system init responses

This commit adds message queue reading and polls for the firmware's HFI
system init responses (interface version, codec caps, and HFI_CMD_INIT)
before marking the AV1E core initialized.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index 27173bc6d133d..8af93bba7f9d2 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c

[ ... ]

> @@ -164,6 +171,9 @@ int av1e_core_init(struct av1e_core *core)
> =20
>  	core->state =3D AV1E_CORE_INIT;
> =20
> +	dev_info(core->dev, "AV1E core initialised, HFI host 0x%x engine 0x%x\n=
",
> +		 core->intf_ver.host_intf_ver, core->intf_ver.engine_intf_ver);
> +
>  	mutex_unlock(&core->lock);

[Severity: Medium]
Does publishing core->state =3D AV1E_CORE_INIT here need release-acquire
ordering with the unlocked fast path at the start of av1e_core_init()?

av1e_open() calls av1e_core_init() without holding core->lock, and the fast
path checks READ_ONCE(core->state) =3D=3D AV1E_CORE_INIT without an acquire
barrier:

CPU0                                CPU1
av1e_core_init()                    av1e_open() -> av1e_core_init()
  core->caps.codec =3D ...
  core->state =3D AV1E_CORE_INIT;
                                      READ_ONCE(core->state) =3D=3D AV1E_CO=
RE_INIT
                                      return 0;
                                    /* reads stale or zero core->caps */

On weakly ordered architectures such as ARM64, a concurrent opener can
observe AV1E_CORE_INIT before the initialization stores to core->caps and
core->intf_ver are visible.  Commit "media: qcom: av1e: Recover from
firmware exceptions" later converts this store to WRITE_ONCE(), which still
leaves the ordering gap; pairing smp_store_release(&core->state,
AV1E_CORE_INIT) with smp_load_acquire(&core->state) closes it.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c b/drivers=
/media/platform/qcom/av1e/av1e_hfi_packet.c
> index 2e876e478b8b5..d38c55fbe7c20 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_packet.c

[ ... ]

> @@ -94,3 +95,87 @@ int av1e_hfi_build_cmd_prop(struct av1e_hfi_data *hfi,=
 u8 *scratch, u32 scratch_
>  					 cmd_prop, host_flags, payload_info,
>  					 &hfi->curr_packet_id);
>  }
> +
> +/*
> + * Checks shared by the SysInit responses: no session, at least min_size=
 and
> + * at most the bytes read from the MsgQ, then the firmware flags, which =
are
> + * separate bits.
> + */
> +static int av1e_hfi_check_sys_resp(struct av1e_core *core, const char *n=
ame,
> +				   const struct av1e_hfi_pkt *pkt, u32 read_len, u32 min_size)
> +{
> +	u32 flags =3D pkt->packet.flags;
> +
> +	if (pkt->header.session_id || pkt->header.size < min_size ||
> +	    pkt->header.size > read_len) {
> +		dev_err(core->dev, "%s resp: unexpected session_id %u / size %u (min %=
u read %u)\n",
> +			name, pkt->header.session_id, pkt->header.size, min_size, read_len);
> +		return -EBADMSG;
> +	}

[Severity: Low]
Should av1e_hfi_check_sys_resp() also validate pkt->header.num_packets =3D=
=3D 1,
pkt->packet.size, and pkt->header.size =3D=3D read_len?

If the firmware packs multiple packets into one message or sets
pkt->packet.size smaller than min_size - AV1E_HFI_HEADER_SIZE, callers such
as av1e_hfi_process_prop_caps_resp() read trailing bytes or the next packet
header as payload words and silently discard any remaining packets in the
message.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/=
media/platform/qcom/av1e/av1e_hfi_queue.c
> index f05813f73c680..72cd42c03e947 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
> @@ -27,6 +27,81 @@
> =20
>  #include "av1e_core.h"
>  #include "av1e_hfi_queue.h"
> +#include "av1e_vpu_common.h"
> +
> +static int av1e_hfi_queue_try_read(struct av1e_iface_q_info *q, u32 buf_=
size, u8 *buf,
> +				   bool *tx_req_set, u32 *read_len)
> +{

[ ... ]

> +	/* Queue is empty: ask for an interrupt with the next packet, then look=
 again */
> +	if (read_idx =3D=3D write_idx) {
> +		WRITE_ONCE(qhdr->qheader_rx_req, 1);
> +		/* The FW sees rx_req before the write_idx read, a packet it adds is n=
ot missed */
> +		mb();
> +		write_idx =3D READ_ONCE(qhdr->qheader_write_idx);
> +		if (read_idx =3D=3D write_idx)
> +			return -ENODATA;
> +	}
> +
> +	if (read_idx >=3D q_size || write_idx >=3D q_size)
> +		return -EINVAL;

[Severity: Low]
Should the read_idx >=3D q_size || write_idx >=3D q_size check happen befor=
e the
read_idx =3D=3D write_idx empty-queue branch?

If both indices in shared DMA memory are corrupted to the same out-of-range
value, this writes qheader_rx_req =3D 1 and returns -ENODATA instead of
-EINVAL, causing av1e_hfi_handle_sys_init_resp() to spin for the full
timeout instead of failing immediately.

[ ... ]

> +	if (read_idx + sizeof(u32) > q_size) {
> +		for (i =3D 0; i < sizeof(u32); i++)
> +			size_bytes[i] =3D qstart[(read_idx + i) % q_size];
> +	} else {
> +		pkt_size =3D *(u32 *)(qstart + read_idx);
> +	}

[Severity: Low]
Can *(u32 *)(qstart + read_idx) perform an unaligned 32-bit dereference?

Neither read_idx nor pkt_size is validated for 4-byte alignment, and the
wrapping branch above explicitly anticipates an unaligned read_idx.  For an
unaligned read_idx with read_idx + sizeof(u32) <=3D q_size, this cast is
undefined behavior and triggers CONFIG_UBSAN_ALIGNMENT reports; using
get_unaligned() or memcpy() avoids it.

[ ... ]

> +	/* Payload reads are done before the slot is released. */
> +	mb();
> +	WRITE_ONCE(qhdr->qheader_read_idx, new_read_idx);
> +
> +	/* clear qheader_rx_req since the queue is not empty */
> +	if (new_read_idx !=3D READ_ONCE(qhdr->qheader_write_idx))
> +		WRITE_ONCE(qhdr->qheader_rx_req, 0);

[Severity: Medium]
Can qheader_rx_req stay cleared to 0 after the message queue is drained?

av1e_hfi_queue_try_read() clears qheader_rx_req while packets remain queued,
but never re-arms it to 1 when the final packet empties the queue.  Because
the firmware batches the three SysInit responses, reading the first response
clears qheader_rx_req, and after consuming HFI_CMD_INIT,
av1e_hfi_sys_init_step() returns 0 without an extra empty read to set
qheader_rx_req back to 1.

The -EBADMSG drop path earlier in av1e_hfi_queue_try_read() likewise sets
qheader_read_idx =3D write_idx without restoring qheader_rx_req.  Leaving
qheader_rx_req cleared on an empty queue can suppress firmware interrupts
once IRQs are enabled.

> +
> +	*tx_req_set =3D READ_ONCE(qhdr->qheader_tx_req) =3D=3D 1;

[Severity: Medium]
Is an mb() missing between updating qheader_read_idx and reading
qheader_tx_req (and qheader_write_idx)?

The queue headers are mapped with DMA_ATTR_WRITE_COMBINE in
av1e_hfi_queues_allocate().  On ARM64, the load of qheader_tx_req can be
reordered ahead of the store to qheader_read_idx:

CPU0                                VPU firmware
WRITE_ONCE(qheader_read_idx, new)
  (buffered in write-combine)
                                    qheader_tx_req =3D 1
                                    read qheader_read_idx (stale, full)
                                    wait for HOST_INT_REQ
READ_ONCE(qheader_tx_req) =3D=3D 0
  skips av1e_vpu_host_int_req()     <-- missed wakeup

When tx_req_set is false (or on the -EBADMSG drop path, which also skips
checking qheader_tx_req), no barrier drains the write-combined header stores
either.  Adding an mb() after writing qheader_read_idx, mirroring the empty
queue path above, orders the store before the qheader_tx_req check.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h b/drivers/=
media/platform/qcom/av1e/av1e_hfi_queue.h
> index b0169984bab2e..66d904aec0612 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.h
> @@ -11,6 +11,7 @@ struct av1e_core;
>  int av1e_hfi_queues_allocate(struct av1e_core *core);
>  void av1e_hfi_queues_init(struct av1e_core *core);
>  void av1e_hfi_queues_deallocate(struct av1e_core *core);
> +int av1e_hfi_msgq_read(struct av1e_core *core, void *buf, u32 buf_size, =
u32 *read_len);
>  int av1e_hfi_cmdq_write(struct av1e_core *core, const void *pkt);

[Severity: Low]
av1e_hfi_queue.h now uses u32 without including <linux/types.h>, which
breaks compilation if it is included before a header that pulls in
<linux/types.h>.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drive=
rs/media/platform/qcom/av1e/av1e_hfi_response.c
> new file mode 100644
> index 0000000000000..bc88567c17a48
> --- /dev/null
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c

[ ... ]

> +static int av1e_hfi_process_sys_init_resp(struct av1e_core *core, struct=
 av1e_hfi_pkt *pkt,
> +					  u32 read_len)
> +{
> +	int ret;
> +
> +	switch (pkt->packet.type) {
> +	case HFI_PROP_INTERFACE_VERSION:
> +	case HFI_PROP_CODEC_CAPS:
> +	case HFI_CMD_INIT:
> +		break;
> +	default:
> +		dev_warn(core->dev, "sys init: skipping packet 0x%08x\n", pkt->packet.=
type);
> +		return 0;
> +	}

[Severity: Low]
Can this switch read stale bytes from msg_scratch when the firmware sends a
short packet?

av1e_hfi_queue_try_read() accepts packets as small as sizeof(u32) and copies
only read_len bytes into the reused msg_scratch buffer.  Checking read_len
against AV1E_HFI_HEADER_SIZE + AV1E_HFI_PACKET_SIZE before inspecting
pkt->packet.type prevents silently skipping a truncated packet or returning
-EPROTO based on leftover bytes from the previous message.  Similarly,
av1e_hfi_check_sys_resp() reads pkt->packet.flags and logs
pkt->header.session_id before verifying read_len >=3D min_size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D14
