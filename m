Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622158;
	b=rkioW2ulUDrCayoUfWyP+js1qTt1D79axWqYh77BmXJWNWgYfCaz8wxaxSK3ouALZnN5
	 aLKhOjseC341HLHfEq7c0N9N6b5WqKcNZ50Epc1ATf3uDLUMl5knFZCakPQZz+IPEXHyV
	 YNKQB0gY6kF+rIJZ3917eOn94kJZX/ecA5Yjp5zyhn/gImPYYG0Kc6RM42i7tStYlZWxM
	 IvC5C/1uk+eSJoisYZ/+62djcQYBaln2vN+Qqh1Q3J3HYuxUPSIKA4SFtXiR6LVA4iRed
	 mqDamfsT+k3Sr2mjndoZJ07ldVyNw3LvWYNTEWzsEbhbDc2KhAkHJsyzDD7GV0PmNkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m9Hn01ACrQAzuPmmdW5y5DCCChrEnRhdNDFf7P/q3b0=;
	b=wBsNk/GhGswWP+G7QiiZNLhWUTbs93fIdHWf19yofqNseZb5b6iVLaI91kTPHFwAR4dG
	 fiNNuxmxYr55g/TFdzF0Lhx3GA5w8SmbHrynX8UbHwbBEzo+FAW/ZC623vLcLhvnHK72k
	 M6BtrWtGuxVj63uW2oBisNQqSoiFN/R/4dGTNTFyXXMYf2GQUWH8UtYht/4b+KWLmkTAi
	 E7w75z7tVuuuXfHAapQTrnQdWuAzZKpyo/A1vEbWu6F5nSPO7KvxMv2Mfy7Wnqdy5PHO2
	 wD/Rv9A0mWuB/N90wnySbQ1eLGnPdr1XYtYiY/VVjKQYVG9twtc8+Euo7F2MVVI8QTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsdCJnoH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50FC606A33E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JsdCJnoH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386461F000E8;
	Fri, 18 Dec 2026 19:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622158;
	bh=m9Hn01ACrQAzuPmmdW5y5DCCChrEnRhdNDFf7P/q3b0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JsdCJnoHZVV5ZsrvHoCZZNwJqYZWYdaR9et6JxyqFr4grHuJ/4Cdy2mU0N4lfuopb
	 joW2exS9AEiCUzXFs7eqCG00SGstm0cUoOhtUF8f5mr0pNzHlGaZc+h2tl7Un3gfHj
	 r2GvM3/R8+ahj7Vjym5tpiEEixcL3Kwtsw4DOBnc2GMmTElRr7KEMfOmg6ONPa5D4z
	 2RL0ILS5Mei7zrDrP02VkBYaDWx7jkE7tiSuGE3Wu8/laSBS/eFZCo0mFGfWLoXIZU
	 8zO7LA3x8NaSQAsRBw63XY6LFDMVUrkO7/llnSmny5eWzwxAZavFhd5HygcD0sicew
	 MlA16ZaTJcvBA==
Message-ID: <sashiko-outbox-278513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] remoteproc: amd_mbv_bram: Add RPMsg support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Levinsky" <ben.levinsky@amd.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218191533.2655637-3-ben.levinsky@amd.com>
References: <20261218191533.2655637-1-ben.levinsky@amd.com>
 <20261218191533.2655637-3-ben.levinsky@amd.com>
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
Date: Fri, 18 Dec 2026 19:29:17 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] remoteproc: amd_mbv_bram: missing ZynqMP IPI RX ACK in rx
  callback
- [High] remoteproc: amd_mbv_bram: wrong RX IPI framing and bufferless
  drop
- [High] remoteproc: amd_mbv_bram: active mailboxes in stop() race and
  poll
- [Medium] remoteproc: amd_mbv_bram: carveouts leaked on parse_fw()
  failure
- [Medium] remoteproc: amd_mbv_bram: depends on MAILBOX breaks BRAM-only
  configs
- [Medium] remoteproc: uncoalesced kicks overflow TX mailbox in
  amd_bram_rproc_kick()
- [Medium] remoteproc: 64-bit DMA mask breaks 32-bit RPMsg fallback
  allocations
- [Low] remoteproc: amd_mbv_bram: dev_err_probe() called outside probe
- [Low] remoteproc: 256 per-ID devm_kzalloc() calls in
  amd_bram_rproc_request_mboxes()
--

commit d89dbcab5434bf6301f29e567e42c782045d2635
Author: Ben Levinsky <ben.levinsky@amd.com>

remoteproc: amd_mbv_bram: Add RPMsg support

This commit adds optional RPMsg support to the AMD MicroBlaze/V BRAM
remoteproc driver using mailbox channels for virtqueue notifications and
reserved memory regions for vrings and buffers.

> diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
> index 70dec8c3fe4ec..6afccca521728 100644
> --- a/drivers/remoteproc/Kconfig
> +++ b/drivers/remoteproc/Kconfig
> @@ -26,6 +26,7 @@ config REMOTEPROC_CDEV
>  config AMD_MBV_BRAM_REMOTEPROC
>  	tristate "AMD MicroBlaze/V BRAM-based remoteproc support"
>  	depends on OF && COMMON_CLK && (GPIOLIB || COMPILE_TEST)
> +	depends on MAILBOX
>  	help
>  	  Say y or m here to support a MicroBlaze/V BRAM-based remote
>  	  processor managed through the remoteproc framework.

[Severity: Medium]
Should this use "select MAILBOX" instead of "depends on MAILBOX"?

Adding a hard dependency silently drops AMD_MBV_BRAM_REMOTEPROC during
olddefconfig on existing BRAM-only configs where MAILBOX is disabled.
MAILBOX has no dependencies of its own, and the other mailbox-using
remoteproc drivers in this file (such as XLNX_R5_REMOTEPROC and
IMX_REMOTEPROC) use "select MAILBOX".

> diff --git a/drivers/remoteproc/amd_mbv_bram_rproc.c b/drivers/remoteproc=
/amd_mbv_bram_rproc.c
> index e4a103cf84558..5338aba4fa202 100644
> --- a/drivers/remoteproc/amd_mbv_bram_rproc.c
> +++ b/drivers/remoteproc/amd_mbv_bram_rproc.c

[ ... ]

> +static void amd_bram_rproc_rx_callback(struct mbox_client *client, void =
*msg)
> +{
> +	struct amd_bram_rproc *priv =3D
> +		container_of(client, struct amd_bram_rproc, client);
> +	struct zynqmp_ipi_message *mb_msg =3D msg;
> +	size_t offset;
> +	u32 notifyid;
> +
> +	if (!msg) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "received mailbox notification without data\n");
> +		return;
> +	}
> +
> +	if (!mb_msg->len || mb_msg->len % sizeof(u32)) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "malformed mailbox notification: %zu bytes\n",
> +				     mb_msg->len);
> +		return;
> +	}
> +
> +	for (offset =3D 0; offset < mb_msg->len; offset +=3D sizeof(u32)) {
> +		memcpy(&notifyid, &mb_msg->data[offset], sizeof(notifyid));
> +		if (notifyid >=3D AMD_BRAM_RPROC_NUM_NOTIFY_IDS) {
> +			dev_warn_ratelimited(priv->dev, "invalid notify id %u\n",
> +					     notifyid);
> +			continue;
> +		}
> +
> +		set_bit(notifyid, priv->pending_notify_ids);
> +	}

[Severity: High]
Will this loop decode trailing words from the fixed-size IPI SRAM buffer as
extra notify IDs?

zynqmp_ipi_interrupt() unconditionally sets msg->len to the full hardware
buffer size (IPI_BUF_SIZE, 32 bytes) because ZynqMP and Versal IPI buffers
have no length register.  When the remote writes a single notify ID in word
0, trailing zero words set bit 0 on every kick and stale SRAM words trigger
spurious virtqueue interrupts or warning spam.

On bufferless IPI channels, zynqmp_ipi_interrupt() passes msg =3D=3D NULL (=
or
zero length), so the early returns above drop all notifications instead of
scanning registered virtqueues as xlnx_r5_remoteproc.c does.

> +	schedule_work(&priv->rx_work);
> +}

[Severity: High]
Does amd_bram_rproc_rx_callback() need to acknowledge the IPI on
priv->rx_chan with mbox_send_message(priv->rx_chan, NULL)?

zynqmp_ipi_interrupt() masks the IPI RX interrupt during status enquiry
before calling the client callback, and only zynqmp_ipi_send_data() on the
RX channel issues SMC_IPI_MAILBOX_ACK to re-enable it.  Without that ACK on
both normal and early-return paths, the RX IRQ stays permanently disabled
after the first notification and all later RPMsg kicks stall.

Note that in amd_bram_rproc_request_mboxes(), mbox_request_channel_byname()
enables the RX IRQ before priv->rx_chan is assigned, so the ACK path will
also need to handle an interrupt arriving before that store completes.

[ ... ]

> +static void amd_bram_rproc_kick(struct rproc *rproc, int vqid)
> +{
> +	struct amd_bram_rproc *priv =3D rproc->priv;
> +	int ret;
> +
> +	if (!priv->tx_chan) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "cannot kick vq%d: no TX mailbox\n", vqid);
> +		return;
> +	}
> +
> +	if (vqid < 0 || vqid >=3D AMD_BRAM_RPROC_NUM_NOTIFY_IDS) {
> +		dev_err_ratelimited(priv->dev, "invalid notify id %d\n", vqid);
> +		return;
> +	}
> +
> +	/* Make vring writes visible before the mailbox doorbell. */
> +	wmb();
> +	ret =3D mbox_send_message(priv->tx_chan, priv->notify_msgs[vqid]);
> +	if (ret < 0)
> +		dev_err_ratelimited(priv->dev, "failed to kick vq%d: %d\n",
> +				    vqid, ret);
> +}

[Severity: Medium]
Can bursty RPMsg sends overflow the 20-slot mailbox TX ring here?

rpmsg_send_offchannel_raw() kicks the virtqueue on every sent message,
while zynqmp-ipi-mailbox uses 5 ms hrtimer polling for TX completion.
Without coalescing per-vqid kicks or checking
mbox_chan_tx_slots_available() (as zynqmp_r5_rproc_kick() does), a burst of
more than 20 sends fills MBOX_TX_QUEUE_LEN, causing mbox_send_message() to
return -ENOBUFS (dropping kicks for other virtqueues too) and emit
un-ratelimited dev_err() messages.

[ ... ]

> +	for (notifyid =3D 0; notifyid < AMD_BRAM_RPROC_NUM_NOTIFY_IDS; notifyid=
++) {
> +		msg =3D devm_kzalloc(priv->dev, struct_size(msg, data, sizeof(notifyid=
)),
> +				   GFP_KERNEL);
> +		if (!msg)
> +			return -ENOMEM;
> +
> +		msg->len =3D sizeof(notifyid);
> +		memcpy(msg->data, &notifyid, sizeof(notifyid));
> +		priv->notify_msgs[notifyid] =3D msg;
> +	}

[Severity: Low]
Could these 256 immutable payloads be allocated in a single contiguous
array (or stored in a static table) instead of 256 separate devm_kzalloc()
calls?

On arm64, struct devres aligns data[] to ARCH_DMA_MINALIGN (128 bytes), so
each 12-byte allocation expands to a 192-byte kmalloc-192 object (~48 KiB
total plus 2 KiB for notify_msgs[] and 256 devres nodes), and the whole
loop is repeated whenever mbox_request_channel_byname() defers probe.

[ ... ]

> +		ret =3D of_property_read_string_index(np, "memory-region-names",
> +						    i, &name);
> +		if (ret)
> +			return dev_err_probe(priv->dev, ret,
> +					     "failed to read memory-region name %d\n", i);
> +
> +		ret =3D of_reserved_mem_region_to_resource(np, i, &res);
> +		if (ret)
> +			return dev_err_probe(priv->dev, ret,
> +					     "failed to parse memory-region %d\n", i);
> +
> +		/* The remote uses the physical address as device address. */
> +		if (res.end > U32_MAX)
> +			return dev_err_probe(priv->dev, -EINVAL,
> +					     "memory-region %d %pR is above 4 GiB\n",
> +					     i, &res);

[Severity: Low]
Should these three error paths use dev_err() instead of dev_err_probe()?

amd_bram_rproc_stage_reserved_mem() is only called from
amd_bram_rproc_prepare() during rproc_boot(), not from probe, and the rest
of amd_bram_rproc_prepare() uses dev_err().

[ ... ]

> +	list_for_each_entry(mem, &carveouts, node) {
> +		/* The virtio DMA pool has no remoteproc CPU mapping. */
> +		if (mem->of_resm_idx !=3D -1)
> +			continue;
> +
> +		ret =3D rproc_coredump_add_segment(rproc, mem->da, mem->len);
> +		if (ret)
> +			goto free_segments;
> +	}
> =20
> +	list_for_each_entry_safe(mem, tmp, &carveouts, node) {
> +		list_del(&mem->node);
> +		rproc_add_carveout(rproc, mem);
> +	}
>  	return 0;

[Severity: Medium]
Are these carveouts and coredump segments leaked if rproc_parse_fw() fails?

In rproc_fw_boot(), a failure from rproc_parse_fw() (such as -ENOMEM from
kmemdup() in rproc_elf_load_rsc_table()) jumps to unprepare_rproc and skips
rproc_resource_cleanup().  Because amd_bram_rproc_ops has no .unprepare
callback, the entries published here remain on rproc->carveouts and
rproc->dump_segments, leaking on unbind or getting duplicated on the next
boot retry.

[ ... ]

> @@ -116,6 +407,10 @@ static int amd_bram_rproc_stop(struct rproc *rproc)
>  		dev_err(priv->dev, "failed to assert reset: %d\n", ret);
>  		return ret;
>  	}
> +	if (priv->rx_chan) {
> +		cancel_work_sync(&priv->rx_work);
> +		bitmap_zero(priv->pending_notify_ids, AMD_BRAM_RPROC_NUM_NOTIFY_IDS);
> +	}
> =20
>  	/* Disable clock after asserting reset */
>  	clk_disable_unprepare(priv->clk);

[Severity: High]
Can leaving priv->rx_chan and priv->tx_chan active across
amd_bram_rproc_stop() cause a use-after-free during shutdown and leave the
TX mailbox polling indefinitely while offline?

Asserting the reset GPIO does not disable the RX mailbox IRQ or stop an
already-latched interrupt on another CPU, so amd_bram_rproc_rx_callback()
can race set_bit() with non-atomic bitmap_zero() and re-queue rx_work right
after cancel_work_sync() returns:

CPU0                             CPU1
amd_bram_rproc_stop()
  cancel_work_sync(&rx_work)
                                 amd_bram_rproc_rx_callback()
                                   set_bit(..., pending_notify_ids)
                                   schedule_work(&priv->rx_work)
__rproc_shutdown()
  rproc_resource_cleanup()
    rproc_virtio_remove()
      idr_remove(&notifyids, ...)
    devres_release_all()
      kfree(rvdev)
                                 amd_bram_rproc_dispatch_notifications()
                                   rproc_vq_interrupt()
                                     idr_find(&rproc->notifyids, ...)
                                     READ_ONCE(rvring->vq)
                                       <-- use-after-free

rproc_virtio_remove() frees rvdev without synchronize_srcu(&rproc->vq_srcu)
or synchronize_rcu(), and rproc_vq_interrupt() calls idr_find() without
rcu_read_lock().  The same window exists when rproc_fw_boot() unwinds
resources on failure without calling .stop.

On the TX side, any unread kick left in chan->active_req when the remote
stops or crashes causes txdone_hrtimer() to poll zynqmp_ipi_last_tx_done()
via SMC every 5 ms indefinitely while offline and leaves stale kicks queued
for the next boot.

[ ... ]

> @@ -178,6 +476,10 @@ static int amd_bram_rproc_probe(struct platform_devi=
ce *pdev)
>  		return dev_err_probe(dev, PTR_ERR(priv->reset),
>  				     "failed to get reset gpio\n");
> =20
> +	ret =3D amd_bram_rproc_request_mboxes(priv);
> +	if (ret)
> +		return ret;
> +
>  	rproc->auto_boot =3D false;
> =20
>  	ret =3D dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));

[Severity: Medium]
Now that .find_loaded_rsc_table and .kick enable virtio/RPMsg startup,
should this DMA mask be constrained to DMA_BIT_MASK(32)?

amd_bram_rproc_stage_reserved_mem() rejects regions above U32_MAX because
the remote uses 32-bit physical addresses, but memory-region is optional.
When a firmware with an RSC_VDEV entry falls back to dma_alloc_coherent()
on a host with DDR above 4 GiB, rproc_virtio_probe() inherits this 64-bit
mask, so allocations above 4 GiB are truncated to 32 bits in
rproc_alloc_carveout() or become unreachable by the remote.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218191533.2655=
637-1-ben.levinsky@amd.com?part=3D2
