Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832863;
	b=y2jGxaJURmw1Tm7uio6r2KjpulkKbYupjB8C0r2h37Sc16vA3zx8rlcBdNys4PLkFksv
	 otJjfja17b0fpKPV2dAqYhKS0Jvx0ojwIwMaSTANGoxZg4kUZN4c33imcyzchLhuX/rM2
	 A1aB4n/XSRwg43AaL7d+aa7HF9bOYO8vJhvviIiy8T+Kaywtl4YUDGiC2dkOdrCP8bRzm
	 uCDixZWxBmUNwLGE5dZu0HTAu52NHiq8CLPIfiPdev4XdYawoUIQin660Nw1DC/3xW/UE
	 rjCqE6eU+W1DDSuAZRrltGJBt9vYqsSEuJuhyqeYznElgK7cu9DUPnw/K9G45gbZx5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832863;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4yicxSoYuoRxzBPWXalvMsd0BAig+PjMTtCLYTeROlQ=;
	b=jBcNTU0NRJ2HHolHxmpPYAmyxPigF+XeBSVzCWRm4sY0gY78Ih1f7EkDkdk4g+4sUqmh
	 hYC16mU1vT2/WYPSVvEMflOCKG7LIF+ZqYhInewev7eZhNCMtMGthNMv+gquShAEMz+Gr
	 D9yXs/QNEWnVDj2eagU8/SL+hVbQaIW/qYX45mh9OuIpJ53DRDpIssMewfW+stnep+KUQ
	 v4QxoWt+IupQeyg1Kv0sUC+vWsLg/4eZJ4XI8fC5NO9UOV4iIz/zdjQ+HrtjeQ3Di1hZS
	 wfsLwJxenLa+DREL1o+lj/DmcA/r65Oh5UwKun+Nfa+UWl6U8LIAEnC5e7SLx9suF8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq5Pbrnc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00894606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pq5Pbrnc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CA931F0092B;
	Wed,  9 Dec 2026 16:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832862;
	bh=4yicxSoYuoRxzBPWXalvMsd0BAig+PjMTtCLYTeROlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pq5PbrncUhTK4talEIFwkRLOjwEm34ArDwKWlYpvsIdlX7IU0pBMrS4AjZEpyRjYF
	 uBvz4WPrQnHr2GvASW3vHF+dFxX/QdOqgR132JXgXWqg29NNinTX9i/XXTXSYM/UB2
	 ob5GqzmhmR+x9x+miJmlyxj3QPreMTB2DNldI3SXrSooWOh8FSjhuO4If5knz7fp/N
	 AHY4TUI+A00AbjtPDuL8eYXxkQsq3K3RGHuDV/YgWQIgCHbyh1HYKLO3YE8XkwILuL
	 R3o5ctxFrIXWs+FBjwOvJonbWi5eozv2EgUJeJGyzVxunPYgdSoW94iFMKczQ94UMb
	 6Sh8odE9DrtDA==
Message-ID: <sashiko-outbox-259155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next 2/3] net: ethernet: mtk_eth_soc: add the
 MT7620A/N frame engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-mt7620-ethernet-rfc-20261208-v1-2-44b4251d6e6d@gmail.com>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
 <20261208-mt7620-ethernet-rfc-20261208-v1-2-44b4251d6e6d@gmail.com>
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
Date: Wed, 09 Dec 2026 16:14:22 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] mtk_eth_soc: 32-bit BIT(i) shift wrap breaks MT7620 probe in
  mtk_probe()
- [Medium] net: mtk_eth_soc: unguarded mtk_handle_status_irq() on MT7620
  in mtk_napi_rx()
- [Medium] net: mtk_eth_soc: clock leak on MT7620 reset failure in
  mtk_hw_init()
- [Medium] net: mtk_eth_soc: MT7620 FE reset clears GDMA1_FWD_CFG
  drop/offload state
- [Low] net: mtk_eth_soc: duplicate MT7620 guards instead of reusing
  rt5350_phylink_ops
- [Low] net: mtk_eth_soc: avoid uncached DMA readback of txd4 in
  mtk_tx_map()
--

commit 26a99aac62fa9031e13249cc4cefdb2786dc4f25
Author: Gleb Pesin <dormancygrace@gmail.com>

net: ethernet: mtk_eth_soc: add the MT7620A/N frame engine

This commit adds MT7620A/N frame engine support to the MediaTek Ethernet
driver, including its register map, SoC data, FE reset handling, and
MT7620-specific guards for hardware blocks absent on this SoC.

Link: https://github.com/openwrt/openwrt/pull/24557

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 21abeccfe094c..8f9ea8b5537f0 100644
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

[Severity: Low]
Can MT7620 select rt5350_phylink_ops in mtk_add_mac() instead of adding six
MTK_SOC_MT7620 early-return guards across mtk_phylink_ops?

rt5350_phylink_ops already provides no-op mac_config, mac_link_down, and
mac_link_up callbacks without mac_finish or LPI ops.  The only fields these
early returns write are mac->interface (only read in skipped callbacks) and
mac->speed (only read in mtk_device_event(), which is registered only with
MTK_QDMA), and lpi_capabilities =3D 0 already makes EEE return -EOPNOTSUPP.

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

[Severity: Low]
Does READ_ONCE(itxd->txd4) cause an avoidable uncached DMA readback on every
transmitted packet on MT7620?

On non-coherent MIPS, ring->dma is allocated with dma_alloc_coherent() in
uncached KSEG1 memory.  mtk_tx_set_dma_desc_v1() just wrote desc->txd4, so
reading it back via READ_ONCE() stalls the pipeline to drain the write buff=
er
and fetch from DRAM; the scatter-gather loop repeats this even though txd4 =
is
always 0 when info->first is false.  Passing or returning the computed txd4
value directly would avoid the uncached readback.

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

[Severity: Medium]
Should mtk_napi_rx() also guard its call to mtk_handle_status_irq() on
MT7620?

mtk_napi_tx() gates mtk_handle_status_irq() behind MTK_QDMA, but
mtk_napi_rx() calls it unconditionally on every RX poll:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_handle_status_irq() {
	u32 status2 =3D mtk_r32(eth, MTK_INT_STATUS2);

	if (unlikely(status2 & (MTK_GDM1_AF | MTK_GDM2_AF))) {
		mtk_stats_update(eth);
		mtk_w32(eth, (MTK_GDM1_AF | MTK_GDM2_AF),
			MTK_INT_STATUS2);
	}
}

Because MT7620 assigns different meanings to offset 0x08 (MTK_INT_STATUS2),
every RX poll performs an extra uncached MMIO read, and whenever bit 28 or =
29
is set it writes those bits back, potentially clearing unrelated MT7620
frame-engine status bits.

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
Does resetting eth->rst_fe here wipe MT7620_GDMA1_FWD_CFG back to hardware
defaults without re-applying MTK_GDMA_DROP_ALL?

MT7620 has no MTK_MAC_MCR() link-down gate, so MT7620_GDMA1_FWD_CFG is the
only gate stopping frames from the live integrated switch.  Both this timeo=
ut
reset in mtk_stop_dma() and the reset in mtk_hw_init() leave
MT7620_GDMA1_FWD_CFG at its reset default, and on open mtk_start_dma()
enables MTK_RX_DMA_EN before mtk_open() calls mtk_gdm_config().

As a result, switch frames can enter GDMA1 while the interface is closed and
be DMA'd into the RX ring before MT7620_GDMA_CSUM_EN and BIT(16) are
programmed.  Calling mtk_gdm_config(eth, 0, MTK_GDMA_DROP_ALL) after
deasserting eth->rst_fe in both places would keep GDMA1 dropping frames unt=
il
mtk_open() enables forwarding.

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
Do these error paths leak the MTK_CLK_FE clock enabled earlier in
mtk_hw_init()?

When reset_control_assert() or reset_control_deassert() fails during probe,
jumping to err_disable_pm disables runtime PM without calling
mtk_clk_disable(eth) or clearing MTK_HW_INIT, and mtk_probe() jumps past
err_deinit_hw on error.  In addition, mtk_pending_work() ignores the return
value of mtk_hw_init(eth, true) and proceeds to mtk_open() even if FE reset
deassertion failed.

[ ... ]

> @@ -5676,7 +5896,30 @@ static const struct mtk_soc_data rt5350_data =3D {
>  	},
>  };
> =20
> +static const struct mtk_soc_data mt7620_data =3D {
> +	.reg_map =3D &mt7620_reg_map,
> +	.caps =3D MT7620_CAPS,
> +	.required_clks =3D BIT_ULL(MTK_CLK_FE),

[Severity: High]
Does setting required_clks to BIT_ULL(MTK_CLK_FE) break MT7620 probe on
32-bit MIPS?

In mtk_probe(), the clock loop iterates across all 44 entries in eth->clks[]
and checks each missing clock against 32-bit BIT(i):

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_probe() {
	for (i =3D 0; i < ARRAY_SIZE(eth->clks); i++) {
		...
			if (eth->soc->required_clks & BIT(i)) {
				dev_err(&pdev->dev, "clock %s not found\n",
					mtk_clks_source_name[i]);
				err =3D -EINVAL;
				goto err_wed_exit;
			}
	}
}

MT7620 is a 32-bit MIPS SoC where BIT(43) wraps modulo 32 to BIT(11),
matching MTK_CLK_FE (11).  Because MT7620 devicetrees only provide the "fe"
clock, devm_clk_get() fails at index 43 (top_netsys_warp_sel) and mtk_probe=
()
aborts with -EINVAL on every boot.  Using BIT_ULL(i) instead of BIT(i) in
mtk_probe() fixes the wrap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-mt7620-eth=
ernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com?part=3D2
