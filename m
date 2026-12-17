Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537409;
	b=WQtiqmxO6qi/g/4AocR9S8os++dUz3aZuSELHPe0Q5yRuNdPdqCAOwgiAJmt93mCN8vd
	 p7wIoN/8/1I4l2UTrJsMcRuQH9WHvwbmd4OZjrCRuYNvw/NjnIRivowDNbcdeN8Q/pjrY
	 W83j+D+IGoLRR3R5nLXJ741NQKBDzzbFcrTJTbwJtGwRGG7edN1U5cDJnmXgm6qQMfurC
	 2fCypY+YM/QQ5tQhL0BuPXdnXzY3HcwBYjcJiKZ61OFKnlgNDRgijNQAJcRLdwG0Ng+ww
	 lzyFTUkFtT4A4kPFudxfrfIiJSaR+SM4nSEc0OS7cCOlH0/sFpk588zEX2torOwZ3ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hj65GcixJXHmQzKzxqxkMTzsEA8zhImelHtmPTlpchg=;
	b=1YnXFtoPyYDenNtjuTHGXSzpWsY29G1OZeq3rWK3tLEU1K/JbxFVqjbg8VBO/40djDin
	 MXyGn46z1IepmIbKBvNaCBrBJHQpWEguT6AjQ4DDHeGmbOE228LDrqHYqFJlomfhqfR0m
	 gBH+6zYDIFy8yaTg/I86lm3QC+WYDgTLKZFSyFOlWZGzL++LfypuQQJi8IFNLc9brYxCU
	 QYqK7/OAv335nXG7RLmNlEn46TqVbA5e5cIV56vMHaJseLnVvSEaQbuk2dPypz2DxGOxp
	 RNlhwMeZjEn+R0xjD/H5WKmaV6FPISn/9CCo0ZtRukODHR8R4bbbesBZFcsceaJdtyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzHqlywS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654AA606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzHqlywS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EB11F000DA;
	Thu, 17 Dec 2026 19:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537409;
	bh=hj65GcixJXHmQzKzxqxkMTzsEA8zhImelHtmPTlpchg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hzHqlywSONUskb7PzKTUn1Imai19E5maYmyn+6vUEcyikOrpAS6Mmt4l8LCsIoZRg
	 GnHs4ZoEa12uTvgDpiH9fUEcUCssyD2mA+ws1Mk9v8RJejSvy5yT2iz6Ds8BC1tZ6p
	 T5vAw/MUtWEIhcoILf8ChuQ3wOsXBMDxJVN81dTQYeaxk3inMlO/HvnwBHJbmFRe1A
	 d6SHdub+RwFjZUppy20ruI6YRJcEq0sEIBUswKv/bz/iyF6api0eb42Vn9MfB2leJt
	 s+dmEpA2vnZhpQ4JOsy6tkJRtQcL/h077rCUHyQHS+gwKmqlji1lIKAEEF3BVf3iVU
	 JSN6RyPAzXm1A==
Message-ID: <sashiko-outbox-276096@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 28/36] media: qcom: av1e: Log the firmware debug
 messages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dipayaan Roy" <dipayaan.roy@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261217184700.2460913-29-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-29-dipayaan.roy@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 19:56:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] media: av1e: av1e_hfi_queue_try_read() drops rx_req on
  -EBADMSG
- [Medium] media: av1e: setting rx_req on DbgQ triggers spurious
  firmware interrupts
- [Medium] media: av1e: missing mb() before tx_req load in
  av1e_hfi_queue_try_read()
- [Medium] media: qcom: av1e: unbounded drain loop in
  av1e_hfi_process_dbg_queue()
- [Low] media: av1e: unsynchronized debugfs reads in
  av1e_core_hwl_start()
- [Low] media: av1e: missing READ_ONCE() on pkt_size in
  av1e_hfi_queue_try_read()
--

commit d263b0392e9081a794ef07b47bff9bf3a17038e7
Author: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

media: qcom: av1e: Log the firmware debug messages

This commit sends debugfs-configured firmware log level and debug config
masks on each AV1E core boot, and drains the firmware DbgQ into dev_dbg()
from the IRQ thread and failed boot paths.

> diff --git a/drivers/media/platform/qcom/av1e/av1e_core.c b/drivers/media=
/platform/qcom/av1e/av1e_core.c
> index cb4ae834e643d..a04885ad345e9 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_core.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_core.c
> @@ -97,9 +97,20 @@ static int av1e_core_hwl_start(struct av1e_core *core,=
 const struct firmware *fw
>  	if (ret)
>  		goto err_vpu_deinit;
> =20
> +	ret =3D av1e_hfi_send_dbg_msg_level(core);
> +	if (ret)
> +		goto err_vpu_deinit;
> +
> +	if (core->fw_dbg_config) {
> +		ret =3D av1e_hfi_send_dbg_config(core, core->fw_dbg_config);
> +		if (ret)
> +			goto err_vpu_deinit;
> +	}

[Severity: Low]
Can a concurrent debugfs write race with the double read of
core->fw_dbg_config here?

av1e_probe() exposes core->fw_dbg_config and core->fw_dbg_msg_mask_req
via debugfs_create_x32(), whose debugfs_u32_set() writes to the u32
without taking core->lock or using WRITE_ONCE().  If root writes 0 to
fw_debug_config between the if check and the argument load,
av1e_hfi_send_dbg_config() still sends HFI_PROP_DEBUG_CONFIG with 0.

av1e_hfi_send_dbg_msg_level() has the same data race on
core->fw_dbg_msg_mask_req.  Using DEFINE_DEBUGFS_ATTRIBUTE handlers that
take core->lock, or READ_ONCE()/WRITE_ONCE() with a single local load of
fw_dbg_config, would close both.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c b/drivers/=
media/platform/qcom/av1e/av1e_hfi_queue.c
> index e25265e26178f..2735203ffc186 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_queue.c
> @@ -169,6 +169,11 @@ int av1e_hfi_msgq_read(struct av1e_core *core, void =
*buf, u32 buf_size, u32 *rea
>  	return av1e_hfi_iface_read(core, AV1E_IFACEQ_MSGQ, buf, buf_size, read_=
len);
>  }
> =20
> +int av1e_hfi_dbgq_read(struct av1e_core *core, void *buf, u32 buf_size, =
u32 *read_len)
> +{
> +	return av1e_hfi_iface_read(core, AV1E_IFACEQ_DBGQ, buf, buf_size, read_=
len);
> +}

[Severity: Medium]
Does routing DbgQ through av1e_hfi_iface_read() leave qheader_rx_req set
on AV1E_IFACEQ_DBGQ and trigger spurious firmware interrupts?

av1e_hfi_queues_init() initializes qheader_rx_req to 1 for every queue,
and av1e_hfi_queue_try_read() sets it back to 1 whenever the queue drains
to empty.  Because av1e_hfi_send_dbg_msg_level() always enables ERROR and
FATAL logging (including routine firmware traces tagged as ERROR), every
debug entry written into an empty DbgQ wakes av1e_hfi_isr() and
av1e_hfi_isr_handler() even when no MsgQ response or fence completion is
pending and dev_dbg() is disabled.

Both drivers/media/platform/qcom/iris/iris_hfi_queue.c and
drivers/media/platform/qcom/venus/hfi_venus.c keep rx_req cleared to 0 on
the debug queue so debug messages do not interrupt the host.

[Severity: Medium]
Can av1e_hfi_queue_try_read() leave an emptied queue with qheader_rx_req
cleared to 0 after returning -EBADMSG?

While draining a multi-packet burst, av1e_hfi_queue_try_read() clears
qheader_rx_req to 0 after each valid packet if more data remains queued,
relying on the final empty read to set it back to 1.  If a subsequent
packet in the burst fails validation, it drops the queue and returns
without restoring qheader_rx_req:

drivers/media/platform/qcom/av1e/av1e_hfi_queue.c:av1e_hfi_queue_try_read()=
 {
    ...
	if (pkt_size < sizeof(u32) || pkt_size > buf_size || pkt_size > queued) {
		/* The bad packet would stay at the head, drop what is queued */
		WRITE_ONCE(qhdr->qheader_read_idx, write_idx);
		return -EBADMSG;
	}
    ...
}

Both av1e_hfi_process_msg_queue() and av1e_hfi_process_dbg_queue() exit
their drain loops on any non--ENODATA error, so qheader_rx_req remains 0
on MsgQ and the firmware stops raising interrupts for later responses
until another event polls the queue.  Restoring qheader_rx_req =3D 1 (with
mb() and a write_idx recheck) on the -EBADMSG path for MsgQ would
preserve the interrupt invariant.

[Severity: Medium]
Is an mb() missing in av1e_hfi_queue_try_read() between updating
qheader_read_idx and reading qheader_tx_req?

The queue headers live in DMA_ATTR_WRITE_COMBINE memory, where ARM64 can
reorder the buffered store to qheader_read_idx after the subsequent loads
of qheader_write_idx and qheader_tx_req from distinct addresses:

CPU0 (av1e_hfi_queue_try_read)    VPU firmware
------------------------------    ------------
WRITE_ONCE(qheader_read_idx, ...)
  (buffered in WC store buffer)
READ_ONCE(qheader_tx_req) -> 0
                                  qheader_tx_req =3D 1 (queue full)
                                  read qheader_read_idx (sees old value)
                                  wait for host doorbell
qheader_read_idx becomes visible
skip av1e_vpu_host_int_req()      <-- missed wakeup, queue stalls

Adding an mb() after WRITE_ONCE(qhdr->qheader_read_idx, new_read_idx),
matching the barrier already used between qheader_rx_req and
qheader_write_idx on the empty-queue path, orders the index update before
checking qheader_tx_req and qheader_write_idx.

[ ... ]

> diff --git a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c b/drive=
rs/media/platform/qcom/av1e/av1e_hfi_response.c
> index ff0581fa321ed..359e267ac1e58 100644
> --- a/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
> +++ b/drivers/media/platform/qcom/av1e/av1e_hfi_response.c
> @@ -124,6 +124,40 @@ int av1e_hfi_handle_sys_init_resp(struct av1e_core *=
core)
>  	return err;
>  }
> =20
> +/* Drain the firmware debug queue into the kernel log */
> +int av1e_hfi_process_dbg_queue(struct av1e_core *core)
> +{
> +	struct av1e_hfi_debug_header *hdr =3D (void *)core->hfi.dbg_scratch;
> +	char *dbg_data =3D (char *)core->hfi.dbg_scratch;
> +	u32 read_len;
> +	int ret;
> +
> +	/* Until the queue is empty, a failed boot may have logged before the l=
evel is set */
> +	for (;;) {
> +		/* One byte is kept for the NUL */
> +		ret =3D av1e_hfi_dbgq_read(core, hdr, AV1E_HFI_SCRATCH_SIZE - 1, &read=
_len);

[Severity: Medium]
Can this unbounded drain loop livelock av1e_hfi_isr_handler() and
deadlock av1e_core_deinit() if the firmware keeps writing to DbgQ?

Each read advances qheader_read_idx and rings av1e_vpu_host_int_req()
when qheader_tx_req is set, so fault-looping or verbose firmware can keep
refilling the 128 KiB DbgQ.  Because av1e_hfi_process_dbg_queue() runs in
the single threaded IRQ handler (and on err_vpu_deinit under core->lock
before av1e_core_vpu_deinit() stops the VPU), a stuck drain starves MsgQ
and fence completions and blocks av1e_core_deinit() in
av1e_core_set_irq(core, false) -> disable_irq() while holding core->lock.

The dev_dbg() call inside the loop is also unratelimited and can flood
the kernel log when dynamic debug is enabled.  Capping the packets or
bytes drained per call would bound both the IRQ thread and teardown.

[ ... ]

> +		/* Null terminate at the length that was checked, not at hdr->size */
> +		dbg_data[read_len] =3D '\0';

[Severity: Low]
Can the compiler reload pkt_size from DMA memory in
av1e_hfi_queue_try_read() after the bounds check and overflow
dbg_scratch?

av1e_hfi_queue_try_read() loads pkt_size from the firmware-writable queue
with a plain *(u32 *)(qstart + read_idx) (and plain byte loads when
wrapping) without READ_ONCE().  If the compiler reloads pkt_size after
checking pkt_size > buf_size while misbehaving firmware modifies the
queued header, memcpy() or dbg_data[read_len] =3D '\0' can write past
AV1E_HFI_SCRATCH_SIZE.

Reading pkt_size with READ_ONCE() prevents a double-fetch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217184700.2460=
913-1-dipayaan.roy@oss.qualcomm.com?part=3D28
