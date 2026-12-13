Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163232;
	b=UrXOYUFCixps8hNrJ7eKPb8DdyCu6VYDoaIlpCG0RiNvqjKLEhXTHLN36FkLGq958ngS
	 LKiEWRKZBDNzA2G1rNCTjTr3fNJzWir6sSb+/5D3ZnLesJwCPk07Xiowx4Vjpe8WumwU1
	 4/+5EW+Mg8xRsBKXuTUHC4NHb3wFPPw7djbha/24rYvRDWQXk+w1FVwlMVluzhGeYSG2Q
	 xez2+SkCbmTvZTFD++Wqx2QwMD4ZulZC2C5ABS5cukNp+gLd8oNWhaZt4YIsXVJpK9hvj
	 ogIfbnO3UKSPZ5X38vBEiQGOc0OP49vtiiL+HMfpo4WD85V6RpZpSvd4tH3t24H3//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VWzLS2Le2JcAMAfabCauuTuChfQCflrt0zF+8OFi4+g=;
	b=5ViXNCMzdW7qyDvE+9ZYxb3nv236Bq+aJ3kXXXYQcPbj3TGScFYEVm7v+pGFmXAGwfyt
	 yCiEO/91vZHnrZIzoLda9SASjj/TFU/5irI1EBl+YFzzrZRLWanBIsTYJFFo+3JysSV1E
	 MdfxHkU0utd6jk1XFPcB8BbvHBHbvOH3Ua5uM9GHXuAA6lpx/aTHkEXdqN4hnceHHbxVv
	 k8Qw77kjzY5MV/9av3V2O5mA6MmDH63h++5fz/QRZ/ssJYNZDxmoox8TDEe5mx11oUt/g
	 hoFTUVhTxHb3WRprcftWDXjLY0pZRmkChOhCPPy/y90zHn4XwZZcYY5+YJBn/tZP3pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqVRGAVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D116606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 12:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iqVRGAVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB6F1F01562;
	Sun, 13 Dec 2026 12:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797163231;
	bh=VWzLS2Le2JcAMAfabCauuTuChfQCflrt0zF+8OFi4+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iqVRGAVnfFrNuzTd55ndxNLUYEHwsPomXQx62F88FsdRLHNG1YQ3gZME/fOvcGBf9
	 z4FgKfywHfU14oe9du9NaZ22gtuHZSRx1M9puSSYMTyDq0T3SrMFktzAa2RMCRAPto
	 bemum/a+JjaA7B7aQcDA3BaS4jaoKKjOO/gRQsnvBvFbDnJG5xQMPjENXk6RSo4orz
	 KmoJPSTr4nVnphdXVk/EruUDh19toiAqNPI/TIXfFPP6oBDm1pFwBaiZDwFo3NXbqV
	 IOr22KHvXUzB6juifKgmwiTDU6wn/X8Y6MlWU6kz6ELGXo3634PCKd8SEMh4AIzS/E
	 tcXd+12J+7EZw==
Message-ID: <sashiko-outbox-266750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 21/25] wifi: brcmax: add DMA, buffer memory and RX
 status ring
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-22-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-22-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 12:00:30 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] wifi: brcmax: unbounded NAPI spin and DMA sync bug in
  brcmax_dma_rx_poll()
- [High] wifi: brcmax: DMA retry overwrite and NAPI livelock in
  brcmax_dma_rx_poll()
- [Medium] wifi: brcmax: NAPI mask race in brcmax_isr() and
  brcmax_napi_poll()
- [Medium] wifi: brcmax: 2048-byte RX buffers drop valid MPDUs and
  A-MSDUs
- [Medium] wifi: brcmax: brcmax_sts_skip() clears shared A-MPDU RX
  status entry
- [Medium] wifi: brcmax: full-buffer DMA cache sync per RX frame in
  brcmax_dma_rx_poll()
- [Medium] wifi: brcmax: redundant uncached DMA reads per entry in
  brcmax_sts_poll()
- [Low] wifi: brcmax: 16-bit truncation in D11_BMC_DESC write in
  brcmax_bmc_init()
- [Low] wifi: brcmax: stale header comments contradict dma.c and bmc.c
- [Low] wifi: brcmax: unconditional wmb() and MMIO write in
  brcmax_dma_rx_poll()
- [Low] wifi: brcmax: STS staleness check wraps at 32 bits and skips
  invalid entries
--

commit 510ffd6673dc782af32f4fb83dbdda0acb73faed
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add DMA, buffer memory and RX status ring

This commit adds the buffer memory controller setup, RX DMA ring handling,
and M2M PHY RX status ring for the brcmax driver.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/bmc.c
> new file mode 100644
> index 0000000000000..92916dffe8f7d
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/bmc.c
> @@ -0,0 +1,177 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Buffer memory controller (BMC). It holds the TX/RX fifo memory. Each
> + * slice has its own backplane with one d11 core, so this is the single
> + * core unit setup of the vendor driver: 512 byte buffers, one template
> + * area and no second init pass.
> + */

[Severity: Low]
Are the file header comments in bmc.c and dma.c stale?  This comment states
there is one template area and no second init pass, while brcmax_bmc_init()
configures a second template area (BMC_TPL_BUFS2).  Similarly, the header
comment in dma.c says frames are only counted and dropped, whereas
brcmax_dma_rx_poll() passes valid frames to brcmax_rx_frame().

[ ... ]

> +		case BMC_FIFO_TPL:
> +			maxb =3D BMC_TPL_BUFS;
> +			minb =3D BMC_TPL_BUFS;
> +			desc =3D BMC_TPL_BUFS;
> +			len =3D BMC_TPL_BUFS - 4;
> +			break;

[ ... ]

> +		default:
> +			maxb =3D memsz - BMC_TPL_BUFS;

[ ... ]

> +		/* second template area */
> +		bcma_write16(s0, D11_BMC_MAXBUFS, BMC_TPL_BUFS2);
> +		bcma_write16(s0, D11_BMC_MINBUFS, BMC_TPL_BUFS2);
> +		bcma_write16(s0, D11_BMC_DESC, (u16)(len << 11) | BMC_TPL_BUFS2);

[Severity: Low]
Is (u16)(len << 11) | BMC_TPL_BUFS2 supposed to truncate len here?  For
BMC_FIFO_TPL, len is BMC_TPL_BUFS - 4 (38, 0x26), so len << 11 is 0x13000
and the u16 cast discards bit 16, writing 0x3054 instead.

Also, memsz - BMC_TPL_BUFS can underflow if D11_BMC_MEMSZ ever reports fewer
than 42 buffers, and the BMC_CMD_TYPE_RX and BMC_CMD_TYPE_TPL macros are
unused.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/dma.c
> new file mode 100644
> index 0000000000000..334f830bb39df
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/dma.c
> @@ -0,0 +1,219 @@

[ ... ]

> +/* NAPI context, no lock: hand up to @budget completed frames on */
> +int brcmax_dma_rx_poll(struct brcmax *bx, int budget)

[Severity: Medium]
Can brcmax_napi_poll() and brcmax_isr() in core.c (added in commit "wifi:
brcmax: add core, firmware and microcode loading") race on D11_MACINTMASK
around brcmax_dma_rx_poll()?

CPU0 (softirq)                    CPU1 (hardirq)
brcmax_napi_poll()
  brcmax_dma_rx_poll()
  napi_complete_done(napi, n)
                                  brcmax_isr()
                                    st =3D D11_MACINTSTATUS & bx->intmask
                                    napi_schedule_prep(&bx->napi)
                                    brcmax_rx_mask(bx, true)
                                    __napi_schedule(&bx->napi)
  brcmax_rx_mask(bx, false)  <-- unmasks BRCMAX_MI_NAPI while scheduled

brcmax_isr() masks D11_MACINTSTATUS with bx->intmask without holding
bx->irq_lock or checking bx->rx_masked.  If an unmasked interrupt fires in
that window while MI_DMAINT or MI_TFS is pending, brcmax_napi_poll() then
unmasks BRCMAX_MI_NAPI while NAPI is scheduled; if it fires just before
napi_complete_done(), brcmax_isr() can acknowledge MI_DMAINT/MI_TFS while
napi_schedule_prep() returns false, losing the wakeup.

In addition, the MI_GP0 handler in brcmax_isr() writes bx->intmask directly
to D11_MACINTMASK without checking bx->rx_masked, which also unmasks
BRCMAX_MI_NAPI while NAPI is active.

[ ... ]

> +	while (rx->rxin !=3D cur && n < budget) {
> +		unsigned int i =3D rx->rxin;
> +		__le32 *hdr =3D rx->buf[i];
> +
> +		dma_sync_single_for_cpu(dev, rx->buf_pa[i], BRCMAX_RXBUFSZ,
> +					DMA_BIDIRECTIONAL);
> +		if (rx->skip) {
> +			/* rest of a frame that did not fit one buffer */
> +			rx->skip--;
> +		} else {
> +			st =3D le32_to_cpup(hdr);
> +			len =3D FIELD_GET(D64_RXST_LEN, st);
> +			/*
> +			 * Status not in memory yet. Its IRQ is already acked,
> +			 * so poll again instead of waiting for the next frame.
> +			 */
> +			if (!len) {
> +				dma_sync_single_for_device(dev, rx->buf_pa[i],
> +							   BRCMAX_RXBUFSZ,
> +							   DMA_BIDIRECTIONAL);

[Severity: High]
Can this DMA_BIDIRECTIONAL sync-for-device overwrite an incoming frame?
When len is 0, hardware may still be DMA-writing the buffer.  Under SWIOTLB,
__swiotlb_sync_single_for_device() bounces the CPU buffer (still containing
*hdr =3D=3D 0) back over the DMA buffer for DMA_BIDIRECTIONAL, corrupting t=
he
in-flight frame and resetting len back to 0.

> +				n =3D budget;
> +				break;
> +			}

[Severity: High]
Can returning n =3D budget without a retry limit or advancing rx->rxin wedg=
e a
CPU in an unbounded NAPI spin?

brcmax_napi_poll() only calls napi_complete_done() and unmasks
BRCMAX_MI_NAPI when n < budget.  If hardware ever leaves a descriptor with
len =3D=3D 0 (for example after a MI_GP0 ucode watchdog error), NAPI stays
rescheduled forever at 100 percent CPU and leaves MI_TFS masked
indefinitely.  Capping retries before dropping and recycling the descriptor,
as b43 does, would avoid this.

> +			rx->skip =3D FIELD_GET(D64_RXST_DSCRCNT, st);
> +			if (rx->skip) {
> +				bx->rxdrop_multi++;
> +				brcmax_sts_skip(bx, hdr);
> +			} else if (len + BRCMAX_HWRXOFF > BRCMAX_RXBUFSZ) {
> +				bx->rxerr++;
> +				brcmax_sts_skip(bx, hdr);
> +			} else {

[Severity: Medium]
Does dropping multi-descriptor frames with a 2048-byte BRCMAX_RXBUFSZ break
reception of valid MPDUs and A-MSDUs?

After BRCMAX_HWRXOFF (40 bytes), a single descriptor holds at most 2008
bytes, which is smaller than standard 2304-byte MSDUs and the 3895-byte VHT
MPDUs advertised in brcmax_ht_vht_caps() via
IEEE80211_VHT_CAP_MAX_MPDU_LENGTH_3895.  Sizing BRCMAX_RXBUFSZ for at least
3895 bytes plus headers (such as 4096 bytes) or reassembling
multi-descriptor frames would handle these packets.

[ ... ]

> +		/*
> +		 * Clear the status, so a buffer the HW has not written yet
> +		 * reads as len 0. Bidirectional, so the sync writes it back.
> +		 */
> +		*hdr =3D 0;
> +		dma_sync_single_for_device(dev, rx->buf_pa[i], BRCMAX_RXBUFSZ,
> +					   DMA_BIDIRECTIONAL);

[Severity: Medium]
Is syncing the full BRCMAX_RXBUFSZ with DMA_BIDIRECTIONAL on both RX entry
and repost unnecessarily expensive on non-coherent ARMv7 (BCM47622)?  Every
received packet incurs 32 cacheline invalidations even for short frames and
32 cacheline cleans on repost when only the 4-byte *hdr word was written.

[ ... ]

> +	/* reposted descriptors before the new rcvptr */
> +	wmb();
> +	brcmax_dma_rx_ptr(bx);
> +	return n;

[Severity: Low]
Can wmb() and brcmax_dma_rx_ptr() be skipped when rx->rxin did not change?
brcmax_napi_poll() runs on every TX status interrupt (MI_TFS), so empty RX
polls currently execute an unnecessary write barrier and MMIO write of the
unchanged D11_RCV_PTR.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c b/drive=
rs/net/wireless/broadcom/brcm80211/brcmax/sts.c
> new file mode 100644
> index 0000000000000..216e3566566f3
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/sts.c
> @@ -0,0 +1,199 @@

[ ... ]

> +	while (sts->rd !=3D wr) {
> +		const u8 *e =3D sts->ring + sts->rd * BRCMAX_STS_LEN;
> +		struct brcmax_sts_seq *s;
> +		unsigned int seq, c;
> +
> +		memcpy(sts->last, e, sizeof(sts->last));
> +		seq =3D e[STS_SEQ_LO] | (e[STS_SEQ_HI] & 0xf0) << 4;
> +		s =3D &sts->seq[seq];
> +		if (get_unaligned_le16(e + STS_INVALID) =3D=3D 0xffff) {
> +			/* the frame has no status, drop an old one */
> +			s->valid =3D false;
> +			sts->invalid++;
> +		} else {
> +			for (c =3D 0; c < BRCMAX_NCORES; c++)
> +				s->rssi[c] =3D e[STS_RSSI + c];
> +			s->valid =3D true;
> +			s->stamp =3D sts->entries++;
> +		}
> +		sts->rd =3D (sts->rd + 1) & (BRCMAX_NSTS - 1);
> +		n++;
> +	}

[Severity: Medium]
Does copying sts->last on every iteration waste uncached DMA reads in the
NAPI hot path?  sts->ring is allocated with dma_alloc_coherent(), which is
uncached on BCM47622, yet sts->last is only used for debugfs and every
iteration before the last is immediately overwritten; reading the needed
fields once and copying only the final entry after the loop when n > 0 would
avoid the redundant uncached DRAM loads.

[ ... ]

> +	/* kept: all MPDUs of an A-MPDU have the same sequence */
> +	if (!s->valid)
> +		return false;
> +	/* older than one ring: the status of an earlier frame */
> +	if ((u32)sts->entries - s->stamp > BRCMAX_NSTS)
> +		return false;

[Severity: Low]
Can this staleness check let a frame without fresh status match an older
cached RSSI entry?  In brcmax_sts_poll(), invalid STS entries
(STS_INVALID =3D=3D 0xffff) advance the ring without incrementing sts->entr=
ies,
so more than BRCMAX_NSTS entries can pass while the difference stays within
the window; truncating u64 sts->entries to u32 in s->stamp also allows
wraparound aliasing after 2^32 valid entries.

[ ... ]

> +/* NAPI context: a frame that is not passed on, forget its status */
> +void brcmax_sts_skip(struct brcmax *bx, const void *rxh)
> +{
> +	bx->sts.seq[get_unaligned_le16(rxh + RXH_SEQ) & 0xfff].valid =3D false;
> +}

[Severity: Medium]
Does brcmax_sts_skip() strip RSSI metadata from the remaining valid MPDUs of
an A-MPDU?  All MPDUs in an A-MPDU share the same 12-bit RX sequence number,
so clearing valid when one oversized MPDU is dropped invalidates the shared
entry for the rest of the PPDU.  On the rxerr path, reading a potentially
corrupted RXH_SEQ can also invalidate an unrelated frame's status entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D21
