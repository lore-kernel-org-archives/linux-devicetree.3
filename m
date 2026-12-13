Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162769;
	b=EbCRnEfei/vd4SfL8RU1tFR9OwHZOWJ03rivBII3OMJCTyV5h3sylrPbya8j/fdBFQ2/
	 MyPHzYUZsT4UgQ4VtJwIjfv5GzZhzUx+32tvNhJE8dzOBnKqFaJqziD9iAynQOJDligqg
	 2DBmjd1Uf4euTvQIPXhoyKx6bTBUt4/tr9nFhNtEhr0jF63h2oy7rm/tHEZ8ApcLgUrXM
	 DJXD0nE+ZTM2AtdSkyKmnpReKWaMM4vfiqUXn2ZJM/Oz3Sm5icQ+mPBV8AKozz+MBuYax
	 n7e5EH6aWlP3fiDr9Tl6eP7Z7uwU5cS26N6mRYWfLVstL5xG6QM7vGkW9lKUOi2vZfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162769;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6pcW+ZzHXHOt4f8L2x3/kDSyWnvziUM/yTDlaOqRIFA=;
	b=fdRE+STU9Esc5HdWI7rPJJn964uCrE+w7mjLXQogBooa2VBAJmthISVyVLtTfuOafCfr
	 7RpFCCMq2kW7gynZmFOMTB/zcsuxzZIweP+K52YhFN/fuRyjM+HcZGf/AF7UqIeokIdxq
	 qAU66A2Rf51iE/D1i3VtUJekfKKZ0gPGUpg+7UL8QhjwGer06FWwvgsvWKd9H/qvyQgjN
	 ByXU7b8XpLLoliDe+mm+5kca6yaB64ydODvUjwzO/yTsgWSRcqCTmA/maSiTWlQZ27uy1
	 8udLRdrUWYcs9MBcDQw6IHXD4T7z9b8LnBVhrVXQ2waehKKxMznAlZ55+0Ziqsv/ifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hayZhDZw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 203E8606A336
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hayZhDZw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3C121F0156A;
	Sun, 13 Dec 2026 11:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162769;
	bh=6pcW+ZzHXHOt4f8L2x3/kDSyWnvziUM/yTDlaOqRIFA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hayZhDZwT5o5koOSGg/AkBPINQUNODO2gsZ0TLUNX5rFoKZEy5k5ndLuJxW4z08QL
	 j9Te9GwDppOM+ihW1896b5hsRGsBGyWHodJdC9s6h+5oxl2J1ch1CSGSRBpNB1NAPf
	 /AsHK22tzooGEx5xhl8FRyennjYHITtofLh9ipxs9T09f7FyOkkgjJa2uJa1amXvl3
	 l0Bgeg9YojkfNBc8PmGljUeBGvfsMQDjOnX2C870j3DSMlSsIFovsH3HHYrSNP1y/q
	 qFRBCJ9WbteaXPZez4mAcsVNZ6GXoMrVJCPoYW4JvVzfiDOhXHGaXHrOsNPOZiGOQU
	 SyFGYLL/WpTuw==
Message-ID: <sashiko-outbox-266746@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 17/25] wifi: brcmax: add core, firmware and
 microcode loading
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-18-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-18-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:52:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] wifi: brcmax: MI_GP0 handler in brcmax_isr() ignores
  bx->rx_masked
- [Medium] wifi: brcmax: brcmax_isr() ignores bx->rx_masked and races
  NAPI/irq_lock
- [Medium] wifi: brcmax: NAPI TX status stays active across
  ieee80211_unregister_hw()
- [Low] wifi: brcmax: commit message claims SMC download added here
- [Low] wifi: brcmax: missing MMIO readback flush in brcmax_isr() and
  brcmax_irq_off()
- [Low] wifi: brcmax: brcmax_inits_check() allows 16-bit writes to 0x2,
  0x6, 0xe
--

commit 72517f0e7c271d552795f2b7fc41881fe2eb005e
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add core, firmware and microcode loading

This commit adds the bcma driver core, shared memory helpers, firmware
parser, microcode upload and verification, and the PHY op list
interpreter for BCM47622.

> Add the bcma driver, the firmware file parser, the microcode and SMC
> download and the PHY op lists from the firmware file.

[Severity: Low]
Does this commit actually add the SMC download?  ucode.c only validates
the BRCMAX_FW_SMC section length, while brcmax_smc_download() is not
implemented until a later patch in phy.c.  This commit also adds the
shared-memory accessors in shm.c.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/core.c b/driv=
ers/net/wireless/broadcom/brcm80211/brcmax/core.c
> new file mode 100644
> index 0000000000000..9657718b9c80f
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/core.c

[ ... ]

> +static irqreturn_t brcmax_isr(int irq, void *data)
> +{
> +	struct brcmax *bx =3D data;
> +	unsigned long st;
> +	unsigned int bit;
> +
> +	st =3D brcmax_r32(bx, D11_MACINTSTATUS) & bx->intmask;
> +	if (!st)
> +		return IRQ_NONE;
> +	brcmax_w32(bx, D11_MACINTSTATUS, st);

[Severity: Medium]
Can brcmax_isr() race with brcmax_napi_poll() because it reads
bx->intmask without bx->irq_lock and ignores bx->rx_masked?

When a non-NAPI interrupt such as MI_DTIM_TBTT fires on another CPU while
NAPI is completing, brcmax_isr() sees pending MI_DMAINT/MI_TFS bits in
D11_MACINTSTATUS even though bx->rx_masked is set:

CPU0                              CPU1
brcmax_napi_poll()
  napi_complete_done()
                                  brcmax_isr() [MI_DTIM_TBTT | MI_DMAINT]
                                    napi_schedule_prep() -> true
                                    brcmax_rx_mask(bx, true)
                                    __napi_schedule()
  brcmax_rx_mask(bx, false)  <-- unmasks BRCMAX_MI_NAPI while NAPI active

This unmasks BRCMAX_MI_NAPI while the newly scheduled NAPI poll is active,
allowing repeated hardirqs during polling.  If the non-NAPI interrupt
instead arrives just before napi_complete_done(), brcmax_isr() clears the
latched MI_DMAINT/MI_TFS and D11_INTSTAT_FIFO0 bits while
napi_schedule_prep() returns false, dropping the notification for new RX
frames or TX completions until another interrupt occurs.

Separately, the unlocked read of bx->intmask in brcmax_isr() races with
brcmax_irq_off() clearing bx->intmask under bx->irq_lock before free_irq()
and brcmax_probe() initializing bx->intmask after request_irq().

[ ... ]

> +	if (st & MI_GP0) {
> +		/* PSM watchdog: the ucode is dead until the next probe */
> +		dev_err(&bx->core->dev, "ucode fatal error, pc %#x\n",
> +			brcmax_r16(bx, D11_PSM_PC));
> +		spin_lock(&bx->irq_lock);
> +		bx->intmask &=3D ~MI_GP0;
> +		brcmax_w32(bx, D11_MACINTMASK, bx->intmask);
> +		spin_unlock(&bx->irq_lock);
> +	}

[Severity: Medium]
Should the MI_GP0 handler respect bx->rx_masked when updating
D11_MACINTMASK?

Writing raw bx->intmask directly unmasks BRCMAX_MI_NAPI (MI_DMAINT |
MI_TFS) if MI_GP0 fires while NAPI is already scheduled or polling.
Because napi_schedule_prep() later in brcmax_isr() returns false while
NAPI is active, brcmax_rx_mask(bx, true) is skipped and the NAPI
interrupts stay unmasked until the poll completes.

[ ... ]

> +static void brcmax_irq_off(struct brcmax *bx)
> +{
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&bx->irq_lock, flags);
> +	bx->intmask =3D 0;
> +	brcmax_w32(bx, D11_MACINTMASK, 0);
> +	spin_unlock_irqrestore(&bx->irq_lock, flags);
> +	free_irq(bx->core->irq, bx);
> +	cancel_work_sync(&bx->dtim_work);
> +}

[Severity: Low]
Are MMIO readbacks needed after clearing and masking interrupts in
brcmax_isr() and brcmax_irq_off()?

The BCM47622 d11 interrupts are level-triggered high on the ARM GIC, so
posted AXI writes to D11_MACINTSTATUS, D11_INTSTAT_FIFO0, and
D11_MACINTMASK may not reach the core before GIC EOI or free_irq(),
causing spurious IRQ_NONE re-entries.

[ ... ]

> +static void brcmax_remove(struct bcma_device *core)
> +{
> +	struct brcmax *bx =3D bcma_get_drvdata(core);
> +
> +	brcmax_mac80211_unregister(bx);
> +	brcmax_debugfs_exit(bx);
> +	brcmax_irq_off(bx);
> +	napi_disable(&bx->napi);
> +	brcmax_sts_exit(bx);
> +	brcmax_hw_down(bx);
> +	netif_napi_del(&bx->napi);
> +	free_netdev(bx->napi_dev);
> +	brcmax_mac80211_free(bx);
> +}

[Severity: Medium]
Can NAPI TX status processing still run after ieee80211_unregister_hw()
kills wake_txqs_tasklet and lead to a use-after-free of
struct ieee80211_local?

brcmax_remove() calls brcmax_mac80211_unregister() before brcmax_irq_off()
and napi_disable().  Since brcmax_op_stop() only clears bx->started and
calls napi_synchronize() without disabling NAPI or masking MI_TFS, an
in-flight TX completion can still schedule brcmax_napi_poll() ->
brcmax_tx_status_poll(), which does not check bx->started:

CPU0                              CPU1 (<softirq>)
brcmax_remove()
  brcmax_mac80211_unregister()
    ieee80211_unregister_hw()
      tasklet_kill(&local->wake_txqs_tasklet)
                                  brcmax_napi_poll()
                                    brcmax_tx_status_poll()
                                      ieee80211_wake_queue()
                                        tasklet_schedule(...wake_txqs...)
  brcmax_irq_off()
  napi_disable()
  brcmax_mac80211_free()
    ieee80211_free_hw()
                                  ieee80211_wake_txqs()  <-- use-after-free

Because ieee80211_free_hw() does not kill wake_txqs_tasklet again, the
rescheduled tasklet can run after struct ieee80211_local is freed.
Concurrent ieee80211_tx_status_skb() or ieee80211_wake_queue() calls can
also traverse local->interfaces while ieee80211_remove_interfaces()
unlinks and frees interfaces.

[ ... ]

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c b/dri=
vers/net/wireless/broadcom/brcm80211/brcmax/ucode.c
> new file mode 100644
> index 0000000000000..129bf6624aa49
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/ucode.c

[ ... ]

> +static int brcmax_inits_check(const struct brcmax_fw_sect *s)
> +{
> +	size_t i;
> +
> +	if (s->len % 8)
> +		return -EINVAL;
> +	for (i =3D 0; i + 8 <=3D s->len; i +=3D 8) {
> +		u16 addr =3D get_unaligned_le16(s->data + i);
> +		u16 size =3D get_unaligned_le16(s->data + i + 2);
> +
> +		if (addr =3D=3D 0xffff)
> +			return 0;
> +		if (addr >=3D 0x1000 || addr =3D=3D 0x0 || addr =3D=3D 0x4 ||
> +		    addr =3D=3D 0xc || (size !=3D 2 && size !=3D 4) || addr % size)
> +			return -EINVAL;
> +	}
> +	return -EINVAL;		/* no terminator */
> +}

[Severity: Low]
Can a malformed initvals section bypass the 0x0, 0x4, and 0xc register
denylist with 16-bit writes to 0x2, 0x6, and 0xe?

Because those d11 host interface registers are 32-bit slots and
brcmax_inits_check() checks exact offsets while allowing size =3D=3D 2 on
2-byte boundaries, brcmax_write_inits() would issue brcmax_w16() to their
upper halves.  Masking the offset with addr & ~3 before checking would
cover the full 32-bit slots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D17
