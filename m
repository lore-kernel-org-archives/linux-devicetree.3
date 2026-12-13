Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162484;
	b=14AMej6D22YYLWFUeFzUMGeb/08QQ22jvstZ/6I7ToL5x27IFZ/MqGeriXWrThDutQGu
	 xK0emJaZrmumpoTL5icB4M1fXCSbHXRTTw72KDeXEf3hEpVll/NFanyev4SXsa9ddjTYj
	 3NsONqnLIp1zQ4ANzmkVff4ColVW4RrmwFBIHM1NQNX+GuvWAHlur6rZj+usoQvJHgooq
	 JX9/G9iZRa6Kov+CcdNZPZoyPVUpPc/7PBEPE2avfLO9Xx49yw+0OCORfMevWdYRjv7cm
	 geU60xLLcGcPXFxXrFwpr2TrqOpdlLk+xaDLEtGhxqJeZd27+2AlHEmGcIVHu1/oDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GRAFfVnQj6kdxgNUoNO8DmqvUFRGlajV/tzCBYsDSXw=;
	b=bggnReBKygOma/byEW6I3eQcO76OlrM+0V74Wy/dfGDCZBfCTpNXGhf1yTM4w05cmksL
	 hWVffhaXTEv2jvEaYELiEfT4EHBVxWp9WcPJ9429gXle3HJTbqQFCdGo6q7cJjD7elUhM
	 UuIFu/dD+mQunNoX5WC/KapF4d7jN3MiVXx8bWdjUhSBTDZPcMd+Xeh+ALPM0CPf/UR8N
	 qfk3ycPsJEN1eTeWqs4ikWN6zjSmTNojRCU33FmhDlgXcKhUWUank8dVuDjnE9Z7Ip9xJ
	 2eEF+m0ki0pRvlWDqCQ1GBr8KiW1Uf3wHHZcGa+BFnXEg0zClOQNemdbXrm2tvtPWDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj89WYyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C027C606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj89WYyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FAB1F00936;
	Sun, 13 Dec 2026 11:48:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162484;
	bh=GRAFfVnQj6kdxgNUoNO8DmqvUFRGlajV/tzCBYsDSXw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wj89WYyfCAh3CZLaYRC373OLuIj2+CtVk3IL3yWEfpvoGmNPoqkt9mADjqxAJNdjI
	 f/WLMCKrWSht9zEc8UWcU/4uRCo+6DvEnv3g6ujfl20gq0kO9F0VnWzToFTEqMyyYR
	 XiUsuyTFZA4QnSHo06WjBblZqEAEvpiz2Qy7p0thyYNs9O6wsdXdsi1m0pqCJjOvoH
	 hMurroFyLewbAFDoLBq8okBYjkkYSEvDsdZLyMoWOZdkQmziQOwms4wa11BiHRGmn0
	 QrAFyothDEk2IB3gmf46D8eakHn15p/zfuEKs5jnUvSck9SvRCdbIcv9/6vca31Ui+
	 dD4qtQ3dZkafQ==
Message-ID: <sashiko-outbox-266741@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 16/25] wifi: brcmax: add headers for the BCM47622
 802.11ax driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-17-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-17-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:48:03 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] wifi: brcmax: SoC firmware bundles board PA data and
  hardcodes 28 dBm max
- [Medium] wifi: brcmax: oversized struct brcmax forces high-order
  kzalloc in mac80211
- [Low] wifi: brcmax: hardcoding SoC physical addresses couples driver
  to BCM47622
- [Low] wifi: brcmax: BRCMAX_STA_RIDX() comment contradicts probe
  indices 65..95
- [Low] wifi: brcmax: rxhdr.h uses BIT() and GENMASK() without
  linux/bits.h
- [Low] wifi: brcmax: comment for brcmax_phyctl1() contradicts subband
  formula
--

commit c23987586736c7a32b9af4634af9cc1da1ef6d9d
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add headers for the BCM47622 802.11ax driver

This commit adds the shared data structures, register definitions, and RX
header macros for the new brcmax SoftMAC driver targeting Broadcom BCM47622
family SoCs.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h b/dr=
ivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
> new file mode 100644
> index 0000000000000..66513ea77a86f
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/brcmax.h
> @@ -0,0 +1,441 @@

[ ... ]

> +#define BRCMAX_FW_NAME "brcm/bcm47622-d11.bin"
> +
> +#define BRCMAX_SLICE0_ADDR	0x85001000
> +#define BRCMAX_SLICE1_ADDR	0x86001000

[Severity: Low]
Should slice selection avoid hardcoding BCM47622 physical addresses?

0x85001000 and 0x86001000 are SoC-specific AXI translations from
bcm47622.dtsi rather than portable bcma core identifiers.  Matching
bx->core->addr against them causes brcmax_phy_attach() to return -ENODEV
on other BCM47622-family SoCs with different ranges.

Deriving the slice or band from Device Tree properties or hardware
capability registers would keep the driver portable.

[ ... ]

> +	BRCMAX_FW_SEQ_TBL,	/* static PHY tables from wl.ko */

[ ... ]

> +	/* optional: board PA parameters, without them the TX gain is fixed */
> +	BRCMAX_FW_PAPARAMS,
> +	BRCMAX_FW_NUM,
> +};

[Severity: Medium]
Can a single SoC-scoped firmware file carry board-specific PA data?

Combining SoC microcode, wl.ko-extracted PHY sequences, and board NVRAM PA
parameters (BRCMAX_FW_PAPARAMS) inside brcm/bcm47622-d11.bin prevents
sharing one firmware image across different BCM47622/BCM6755 boards and
creates an upstream firmware ABI and redistributability issue.

Similarly, BRCMAX_TXPOWER_MAX later in this header hardcodes a single
28 dBm board limit for every channel, which risks overdriving boards with
lower PA ratings in regulatory domains permitting up to 30 dBm.

Separating per-board calibration and TX power limits from the SoC firmware
(via per-board calibration blobs or Device Tree properties, as in brcmfmac)
would avoid both issues.

[ ... ]

> +/*
> + * TX PhyCtl1: bw code and the position of the primary 20 MHz channel
> + * inside a frame of that bw
> + */
> +#define PC1_SB			GENMASK(4, 2)
> +
> +static inline u8 brcmax_phyctl1(u16 cs, u8 bw)
> +{
> +	return bw | FIELD_PREP(PC1_SB, FIELD_GET(CS_SB, cs) >> bw);
> +}

[Severity: Low]
Is the comment above brcmax_phyctl1() inverted?

FIELD_GET(CS_SB, cs) >> bw yields the subband position of a bw-wide frame
within the operating channel cs, not the primary 20 MHz position inside a
frame of width bw.  For example, with CS_SB =3D 1 on an 80 MHz channel,
bw =3D 0 (20 MHz) produces PC1_SB =3D 1 while bw =3D 2 (80 MHz) produces 0.

[ ... ]

> +#define BRCMAX_NSTA		32	/* index 0 unused */
> +/* normal and probe entry of station sid, below the fixed entry 63 */
> +#define BRCMAX_STA_RIDX(sid, k)	((sid) + ((k) ? 64 : 0))
> +#define BRCMAX_LINK_MEM		0x10000
> +#define BRCMAX_LINK_LEN		64
> +#define BRCMAX_RLM_IDX		63	/* entry for frames without station */

[Severity: Low]
Does the comment on BRCMAX_STA_RIDX() contradict the macro?

For valid sid values 1..31, probe entries (k !=3D 0) map to indices 65..95,
above BRCMAX_RLM_IDX (63) rather than below it.  The + 64 offset avoids
colliding with entry 63 and lets ridx & 0x3f recover sid, so the comment
should reflect that probe entries sit at 65..95.

[ ... ]

> +struct brcmax_sts {
> +	struct bcma_device *m2m;	/* NULL: no STS, no signal */
> +	void *ring;			/* dma_alloc_coherent */
> +	dma_addr_t ring_pa;
> +	unsigned int rd, last_wr;
> +	u64 entries, invalid, bad_wr, matched, unmatched;
> +	u8 last[32];			/* start of the last entry */
> +	struct brcmax_sts_seq seq[4096];	/* by 12 bit sequence */
> +};
> +
> +struct brcmax {
> +	struct bcma_device *core;
> +	struct ieee80211_hw *hw;	/* bx is hw->priv */

[Severity: Medium]
Will embedding seq[4096] and the TX/RX arrays in struct brcmax force a
costly high-order allocation in wiphy_new_nm()?

ieee80211_alloc_hw() allocates struct brcmax inline with ieee80211_local
and rdev via a single contiguous kzalloc().  With sts.seq[4096] (32 KiB)
and tx.q[5] (~10.5 to 20.8 KiB) embedded, that allocation reaches order-4
on 32-bit and order-5 on 64-bit, above PAGE_ALLOC_COSTLY_ORDER.

Under memory fragmentation during a driver reload on a RAM-constrained
router, this can fail with -ENOMEM, and it wastes 32 KiB per slice when
sts.m2m is NULL.  Allocating sts.seq via kvcalloc() in brcmax_sts_init()
would avoid this.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h b/dri=
vers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
> new file mode 100644
> index 0000000000000..6de3368a8e3ed
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/rxhdr.h
> @@ -0,0 +1,54 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/* d11 rev 130 RX header, in front of every received frame */
> +#ifndef BRCMAX_RXHDR_H
> +#define BRCMAX_RXHDR_H
> +
> +#define RXH_LEN			0	/* pad + PLCP area + MPDU with FCS */
> +#define RXH_MRXS		4
> +#define  MRXS_PAD		BIT(3)	/* 2 byte pad before the PLCP area */

[Severity: Low]
Should rxhdr.h include <linux/bits.h> for BIT() and GENMASK()?

Without it, any translation unit or standalone header check that includes
rxhdr.h before <linux/bits.h> will fail to build, unlike regs.h which
includes <linux/bits.h> directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D16
