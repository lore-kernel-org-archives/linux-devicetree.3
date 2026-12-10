Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918083;
	b=K3drj33MK4T0ExOJxcXoFH2FLoCpRPYHPkfQutVYwNqmvgBaTtNBBNzxkowjZUDar+/t
	 na9rZcgYiYQxgZTDVrb+Gfy2qqb5ZLG+3UR4Q43JyQvEDdeMifh4S6FmMQrDtkxymq5eo
	 N6rArorLwkq+ZI1pb8TwEqCMYy5LMq0sr1+8Bz0yMWsmOqUMOvQ5wSSgBgj9y5UCJNcKb
	 1IGQ1/Z9CF0Uz+ufT5jOH1WJP0Ot8t+5m08H7/mIwRG+cDkd3wYyWAkCcM2cWsTkmulMq
	 4lXub8YnHNpc6lF/h+y3hbfK9Fp8fjyOFiT7hRI37bLxn4Nh4WnVjCEZyyryo0u0pVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918083;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HubLJrx73y+NnpE4ZAyPmu4X2dsX588cxIgF9mcgZ34=;
	b=3aFAdJcb7h1+ESik7Q/RGXCbpuoNCWdK2KPGlqjNG4BQXdUWP/GXtydE1Hzpn9xOBrKQ
	 NyTJZHc5UxIA4ZqUqbkyVEB4Kg5x3/mE6NdngYInkZ0qE+Irl8Hd/PhZU+t0kuDHVck1m
	 +9mxZsdwxN009I4WfB901PDLRHq0x9x9uD8oWqeGFB50iJJGhFPy6N5wmjiXD79r0XEb7
	 +ukbxBeo0NkVd2M7KcbisSUf/V3wQqvFByBC38ov3/ZDLrg3q1J5cYarq7GhI1+KqzaF6
	 SftqMCyb/Ee8eVccDTYW9Fprw81w4UQIXgA7fRTRfvt03SdJb4dQN1Oui7d/ilStBkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9ud7sjE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9076606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9ud7sjE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1961F00936;
	Thu, 10 Dec 2026 15:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918082;
	bh=HubLJrx73y+NnpE4ZAyPmu4X2dsX588cxIgF9mcgZ34=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W9ud7sjEcIBJHBlOI4baeTrWjLVndQGVanaIOtLtMYCSKet9APsjhoRm4ue3TPF3s
	 o0aHynxMhLBjEqUbYrCjjE6qvSoPd1dDQtRTeqdgW5iaUDXE1So2ZshJPDmDZ4ADwg
	 LxtXjUseXQ8QzmTZu/1lDuM2+o4qVA5u0bBryKTTw2UaKZYnlbE8spa6XT0SrQHBFb
	 ebdD4kShtpmJU8KMx9K7CGyr4jxv/jphBjZ92R90Jr4sxgp1BXb8gxOKcZOMGu92AU
	 SfdZ/5xb6aIBvuCzbNi1p3k9H2j80JwExXT2QBO+ponLL4pXdy53aUx3UbdFH1QMNu
	 hXxY+YP2X5zcA==
Message-ID: <sashiko-outbox-261519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 2/3] net: ethernet: mtk_eth_soc: add the
 MT7620A/N frame engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-mt7620-ethernet-rfc-20261208-v2-2-e714c1853dd7@gmail.com>
References: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
 <20261209-mt7620-ethernet-rfc-20261208-v2-2-e714c1853dd7@gmail.com>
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
Date: Thu, 10 Dec 2026 15:54:42 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: mtk_eth_soc: 32-bit BIT(i) shift wrap breaks MT7620 probe
  in mtk_probe()
- [Medium] net: mtk_eth_soc: unguarded mtk_handle_status_irq() on MT7620
  in mtk_napi_rx()
- [Medium] net: mtk_eth_soc: clock leak on MT7620 reset error in
  mtk_hw_init()
- [Medium] net: mtk_eth_soc: MT7620 FE reset clears GDMA1_FWD_CFG
  drop/offload state
- [Low] net: mtk_eth_soc: redundant MT7620 guards instead of
  rt5350_phylink_ops
- [Low] net: mtk_eth_soc: avoid uncached DMA readback of txd4 in
  mtk_tx_map()
--

commit 18260fc844a4dd9bd962571a05d335231a7ae293
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: add the MT7620A/N frame engine

This commit adds register map, SoC data, and driver support for the
MediaTek MT7620A/N frame engine, including fixed-link switch handling,
legacy PDMA descriptor setup, FE reset handling, and software netdev
statistics.

Link: https://github.com/openwrt/openwrt/pull/24557

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 21abeccfe094c..7bef3a34ca919 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -563,6 +590,14 @@ static void mtk_mac_config(struct phylink_config *co=
nfig, unsigned int mode,
>  	int val, ge_mode, err =3D 0;
>  	u32 i;
> =20
> +	/* MT7620 terminates GDMA directly at its integrated switch and has no
> +	 * standalone GMAC control block at MTK_MAC_MCR().
> +	 */
> +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
> +		mac->interface =3D state->interface;
> +		return;
> +	}
> +
>  	if (mac->interface !=3D state->interface) {

[Severity: Low]
Could MT7620 select rt5350_phylink_ops in mtk_add_mac() instead of adding
six MTK_SOC_MT7620 early-return guards across mtk_phylink_ops?

rt5350_phylink_ops already provides no-op mac_config, mac_link_down, and
mac_link_up callbacks without mac_finish or LPI hooks.  The only fields
updated by the new guards are mac->interface and mac->speed, which are only
read in paths skipped on MT7620 (mtk_mac_config(), mtk_mac_enable_tx_lpi(),
and the QDMA-only mtk_device_event()).

[ ... ]

> @@ -1619,6 +1691,8 @@ static int mtk_tx_map(struct sk_buff *skb, struct n=
et_device *dev,
>  		return -ENOMEM;
> =20
>  	mtk_tx_set_dma_desc(dev, itxd, &txd_info);
> +	if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620))
> +		WRITE_ONCE(itxd_pdma->txd4, READ_ONCE(itxd->txd4));
> =20
>  	itx_buf->flags |=3D MTK_TX_FLAGS_SINGLE0;
>  	itx_buf->mac_id =3D mac->id;
> @@ -1662,6 +1736,9 @@ static int mtk_tx_map(struct sk_buff *skb, struct n=
et_device *dev,
>  				goto err_dma;
> =20
>  			mtk_tx_set_dma_desc(dev, txd, &txd_info);
> +			if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620) && new_desc)
> +				WRITE_ONCE(txd_pdma->txd4,
> +					   READ_ONCE(txd->txd4));
> =20
>  			tx_buf =3D mtk_desc_to_tx_buf(ring, txd,
>  						    soc->tx.desc_size);

[Severity: Low]
Can mtk_tx_map() avoid the uncached DMA readback in READ_ONCE(itxd->txd4)
and READ_ONCE(txd->txd4)?

On MT7620 (DMA_NONCOHERENT MIPS), mtk_dma_ring_alloc() allocates ring->dma
with dma_alloc_coherent(), which maps to uncached KSEG1 memory.  Reading
txd4 back immediately after mtk_tx_set_dma_desc_v1() wrote it forces an
uncached memory read on every transmitted packet (and on every new
scatter-gather descriptor, where info->first is false so txd4 is always 0
on MT7620).  Returning or passing the computed txd4 value directly would
avoid the readback.

[ ... ]

> @@ -3358,7 +3448,9 @@ static void mtk_tx_timeout(struct net_device *dev, =
unsigned int txqueue)
>  	if (test_bit(MTK_RESETTING, &eth->state))
>  		return;
> =20
> -	if (!mtk_hw_reset_check(eth))
> +	/* MT7620 FE interrupt status does not contain the NETSYS error bits. */
> +	if (!MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620) &&
> +	    !mtk_hw_reset_check(eth))
>  		return;
> =20
>  	eth->netdev[mac->id]->stats.tx_errors++;

[Severity: Medium]
Does mtk_napi_rx() also need to skip mtk_handle_status_irq() on MT7620?

Unlike mtk_napi_tx(), which gates mtk_handle_status_irq() on MTK_QDMA,
mtk_napi_rx() calls it unconditionally on every RX NAPI poll:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_handle_status_irq() {
	u32 status2 =3D mtk_r32(eth, MTK_INT_STATUS2);

	if (unlikely(status2 & (MTK_GDM1_AF | MTK_GDM2_AF))) {
		mtk_stats_update(eth);
		mtk_w32(eth, (MTK_GDM1_AF | MTK_GDM2_AF),
			MTK_INT_STATUS2);
	}
}

Since MTK_INT_STATUS2 (offset 0x08) does not carry NETSYS status bits on
MT7620, every RX poll performs an unnecessary MMIO read, and whenever bit
28 or 29 is set it calls mtk_stats_update() and writes those bits back,
potentially clearing unrelated MT7620 status bits.  Guarding the call in
mtk_napi_rx() with MTK_QDMA (matching mtk_napi_tx()) or excluding
MTK_SOC_MT7620 avoids this.

[ ... ]

> @@ -3721,6 +3847,13 @@ static void mtk_stop_dma(struct mtk_eth *eth, u32 =
glo_cfg)
>  		}
>  		break;
>  	}
> +	if (i =3D=3D 10 && MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
> +		reset_control_assert(eth->rst_fe);
> +		usleep_range(60, 120);
> +		reset_control_deassert(eth->rst_fe);
> +		usleep_range(1000, 1200);
> +	}
> +
>  }

[Severity: Medium]
Does pulsing eth->rst_fe here wipe the MTK_GDMA_DROP_ALL setting that
mtk_stop() just wrote to MT7620_GDMA1_FWD_CFG?

Because the phylink callbacks are no-ops on MT7620, MT7620_GDMA1_FWD_CFG
is the only frame-engine RX gate.  Both this forced reset in mtk_stop_dma()
and the reset in mtk_hw_init() leave MT7620_GDMA1_FWD_CFG at its hardware
defaults instead of MTK_GDMA_DROP_ALL, letting frames from the switch enter
GDMA1 while the interface is closed.

On the next mtk_open(), mtk_start_dma() enables MTK_RX_DMA_EN before
mtk_gdm_config() programs MT7620_GDMA_CSUM_EN | BIT(16), so early frames
can be DMA'd before RX checksum verification and CRC stripping are enabled.
Calling mtk_gdm_config(eth, 0, MTK_GDMA_DROP_ALL) after deasserting
eth->rst_fe in mtk_hw_init() and mtk_stop_dma() keeps GDMA1 dropping frames
until mtk_open() completes setup.

[ ... ]

> @@ -4149,6 +4300,27 @@ static int mtk_hw_init(struct mtk_eth *eth, bool r=
eset)
>  		regmap_update_bits(eth->ethsys, ETHSYS_DMA_AG_MAP, dma_mask,
>  				   of_dma_is_coherent(eth->dma_dev->of_node) * dma_mask);
> =20
> +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
> +		ret =3D reset_control_assert(eth->rst_fe);
> +		if (ret)
> +			goto err_disable_pm;
> +		usleep_range(60, 120);
> +		ret =3D reset_control_deassert(eth->rst_fe);
> +		if (ret)
> +			goto err_disable_pm;
> +		usleep_range(1000, 1200);

[Severity: Medium]
Do these goto err_disable_pm error paths leak the MTK_CLK_FE clock
reference if reset_control_assert() or reset_control_deassert() fails?

Earlier in mtk_hw_init(), mtk_clk_enable() prepares and enables
eth->clks[MTK_CLK_FE] and sets MTK_HW_INIT in eth->state.  Jumping to
err_disable_pm only unwinds runtime PM without calling mtk_clk_disable() or
clearing MTK_HW_INIT, and mtk_probe() jumps to err_wed_exit (skipping
mtk_hw_deinit()), leaving the clock permanently enabled.

Also, mtk_pending_work() ignores the return value of mtk_hw_init(eth, true)
and proceeds to call mtk_open() even if FE reset deassertion fails.

[ ... ]

> @@ -5676,7 +5896,30 @@ static const struct mtk_soc_data rt5350_data =3D {
>  	},
>  };
> =20
> +static const struct mtk_soc_data mt7620_data =3D {
> +	.reg_map =3D &mt7620_reg_map,
> +	.caps =3D MT7620_CAPS,
> +	.required_clks =3D BIT_ULL(MTK_CLK_FE),
> +	.hw_features =3D NETIF_F_RXCSUM,

[Severity: High]
Does setting .required_clks =3D BIT_ULL(MTK_CLK_FE) cause mtk_probe() to fa=
il
with -EINVAL on 32-bit MIPS?

In mtk_probe(), the clock loop iterates over all MTK_CLK_MAX (44) clocks
and tests required_clks using 32-bit BIT(i):

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_probe() {
	...
			if (eth->soc->required_clks & BIT(i)) {
				dev_err(&pdev->dev, "clock %s not found\n",
					mtk_clks_source_name[i]);
				err =3D -EINVAL;
				goto err_wed_exit;
			}
	...
}

On 32-bit MIPS, BIT(i) shifts a 32-bit unsigned long modulo 32, so when
devm_clk_get() fails at index 43 (MTK_CLK_TOP_NETSYS_WARP_SEL), BIT(43)
wraps to BIT(11) and matches BIT_ULL(MTK_CLK_FE).  Every MT7620 boot with a
standard devicetree will then abort probe with -EINVAL.  Using BIT_ULL(i)
in mtk_probe() fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-mt7620-eth=
ernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com?part=3D2
