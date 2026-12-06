Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577817;
	b=RwDPMjolxI0wpQEXPKMfrXyWalCVo9McpwSiLfUNrD4V98MY7u1yj9EHGOBbeC+s/64C
	 Jp2W7XiwBM+Bf0hNZQJWovzlYoLGUNpZIF3IlmmrG0kyuAR6KaGglxNr4iL3EL0Qb8c6B
	 nn1zjqikeWCueJzqP/OJcouQUKFYLy/xO72vCGqk2eUy1IC6Blrx6rxel8hHB5DSSQqoz
	 YUHrhS17CCgItiUtC5JLG0a1r36H4R5QaeMrrHwZMhdv4jqYgueBVSYhoiwot4puYDWlJ
	 P+Lkfm9wF5zV6Cx1QaILwO90Oy1CYraHi0q6Ncie0zlm+6Xx6Vdtt1RSrlqAQjqJTAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577817;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nIKMBMr7lfUAV1j30xUIzvvpqYIHCa+JDj4qiBkTwjk=;
	b=q59HRjBxjXsNEmhZMF2rPzSu0mybELakZytlhCBIh5Ze8WvMGH4clLusuDG9v+99cuxA
	 AdceveBFW+nBdt4y9ChyONugJIBEhONDQ7sUgpUCICSyIrXI5ia4XGHdIX5ILHoaYsA/1
	 o1BBSFSC/qv3/n1pkbFYYxJw30RTcRNYjaHs2lf7kXoycTTW78FVxN2clMrFuMGSZ0+ot
	 0IG7Suvv1wCSXqdLvgG6YH7YBi0q7cBt46t0t0n1w57cOovdvmnxWl+nTZ2UhpPyh+2iI
	 GwHLhUI9Pa1ZjiGUC49Ybgk5xlphFXa+V0p9M9HZVq5zoXibBG0JsoLgPbrmvCOAnJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lt7c5zrK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79AD606A335
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:23:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lt7c5zrK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 770A61F0092B;
	Sun,  6 Dec 2026 17:23:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796577817;
	bh=nIKMBMr7lfUAV1j30xUIzvvpqYIHCa+JDj4qiBkTwjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lt7c5zrK9f2zo8bYZhAhvhOKJSERra3GwgS2cRQ4Gn9ptVIqitfuUsYE9xFP+2NL1
	 xtsschkqjGyIOukDdMpr4ITnAqWb70vcXsxTGaf9sqMMxjeWeMGjPyZaoa/OKRFNAJ
	 CdtLzvLqBjd6nEmaHoHhmBb9sZ8sjjG8AprUluLb5xMx+oCan9EgqdbCaVzEuSrX+T
	 cGsoEd9T0dJbs7F8+8h/e+wJePKMuzxgAgVKoTn/4f/8bHdny5Dc7CDut+oHzKxcHK
	 n/oEHkt6ctj4F5hb4maVeRQsQtH9J7yyx/X8ft2XxOCLjntjeFsuod4/5Txx2y1QbF
	 QRrmz9M4D1XAw==
Message-ID: <sashiko-outbox-252639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 08/13] net: ethernet: mtk_eth_soc: add RT3883
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ho Jie Feng" <hjf3108@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205172152.3142989-9-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
 <20261205172152.3142989-9-hjf3108@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:23:37 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mtk_eth_soc: mtk_napi_rx() aliases MTK_INT_STATUS2 with
  RT_FE_GLO_CFG
- [Medium] net: mtk_eth_soc: RT3883 GMACs not forced link-down on init
--

commit 49aa3d17d976b4658e7ceb8dd004807a2c3dbe40
Author: Ho Jie Feng <hjf3108@gmail.com>

net: ethernet: mtk_eth_soc: add RT3883 support

This commit adds RT3883 (RT2880 family) frame engine support to
mtk_eth_soc, including its register map, PDMA descriptor port and
checksum fields, phylink link-forcing callbacks, and hardware
initialization.

> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 83a829bfa0ac6..33750f6b5456b 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c

[ ... ]

> @@ -3349,7 +3472,13 @@ static void mtk_dma_free(struct mtk_eth *eth)
> =20
>  static bool mtk_hw_reset_check(struct mtk_eth *eth)
>  {
> -	u32 val =3D mtk_r32(eth, MTK_INT_STATUS2);
> +	u32 val;
> +
> +	/* no INT_STATUS2 and no reset recovery on the RT2880 family */
> +	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880))
> +		return false;
> +
> +	val =3D mtk_r32(eth, MTK_INT_STATUS2);
> =20
>  	return (val & MTK_FE_INT_FQ_EMPTY) || (val & MTK_FE_INT_RFIFO_UF) ||
>  	       (val & MTK_FE_INT_RFIFO_OV) || (val & MTK_FE_INT_TSO_FAIL) ||

[Severity: Medium]
Can mtk_napi_rx() still read and overwrite RT_FE_GLO_CFG (0x08) through
mtk_handle_status_irq()?

Unlike mtk_napi_tx(), mtk_napi_rx() calls mtk_handle_status_irq()
unconditionally without checking MTK_QDMA, and mtk_handle_status_irq()
accesses MTK_INT_STATUS2 (0x08), which aliases RT_FE_GLO_CFG on RT3883:

drivers/net/ethernet/mediatek/mtk_eth_soc.c:mtk_handle_status_irq() {
	u32 status2 =3D mtk_r32(eth, MTK_INT_STATUS2);

	if (unlikely(status2 & (MTK_GDM1_AF | MTK_GDM2_AF))) {
		mtk_stats_update(eth);
		mtk_w32(eth, (MTK_GDM1_AF | MTK_GDM2_AF),
			MTK_INT_STATUS2);
	}
}

Every RX NAPI poll performs an extraneous MMIO read of RT_FE_GLO_CFG,
and if bit 28 or 29 is set there, the writeback clears RT_US_CYC_CNT and
other global frame engine bits while latching those upper bits so the
overwrite and stats update repeat on every poll.  Guarding
mtk_handle_status_irq() with MTK_QDMA in mtk_napi_rx() (or returning
early inside mtk_handle_status_irq()) would avoid this.

[ ... ]

> @@ -4134,6 +4282,23 @@ static void mtk_hw_reset_monitor_work(struct work_=
struct *work)
>  			      MTK_DMA_MONITOR_TIMEOUT);
>  }
> =20
> +static void rt2880_hw_init(struct mtk_eth *eth)
> +{
> +	struct clk *clk =3D eth->clks[MTK_CLK_FE];
> +
> +	mtk_m32(eth, RT_US_CYC_CNT,
> +		FIELD_PREP(RT_US_CYC_CNT, clk_get_rate(clk) / HZ_PER_MHZ),
> +		RT_FE_GLO_CFG);
> +
> +	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
> +
> +	mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
> +		RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
> +
> +	mtk_w32(eth, RT_PSE_RESET, RT_FE_RST_GL);
> +	mtk_w32(eth, 0, RT_FE_RST_GL);
> +}

[Severity: Medium]
Should the RT3883 GMACs be forced link-down in RT_MDIO_CFG() during
initialization?

Neither rt2880_hw_init() nor mtk_add_mac() writes RT_MDIO_FRC_EN |
RT_MDIO_LNK_DWN to RT_MDIO_CFG(id), and mtk_hw_init() returns early on
the mtk_is_ralink() path before the loop that forces MAC_MCR link-down.

On a dual-GMAC RT3883 board, opening one interface configures
GDMA-to-PDMA forwarding for all registered MACs in mtk_open(), and
mtk_poll_rx() passes received frames to napi_gro_receive() without
checking netif_running().  An administratively down second interface
that has never reached link-up (so rt2880_mac_link_down() has never run)
can therefore deliver frames into the network stack.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205172152.3142=
989-1-hjf3108@gmail.com?part=3D8
