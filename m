Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194846;
	b=CDLHWvFGjwSw7TuJM4pcusgy+DxQxeiyGEl+QwaLrFBYC5cJyVgqNq2o8OaSJOm1F5M+
	 EbUUFGJ3ulufbYQIYTRIvaSLpAERf1VrgC6jank15zleJ5q3N7ZqSA0F1MyfyLYKfMDtL
	 z3Yfeqit8JL1qbOTVp34BOtoSkLqo1Tp0talBQ7qs796W/9IJ7hhLN6npNzbM8J93RrLT
	 p8q/vrikS993P2jXVDWVDBSBkRTWIVvtyXlBRIRYJTATRr/FjBLjHsCJeoXcHowBGALDJ
	 24/lpQqfE4O5IXPsILst+M92r01PwyKP+vd6N4+CR/m6pM5jcQAHO2we+8CPMHGkD9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/8Imk74z6yxz5y0Yn7Y+mQ+SketNFzJ85ex0khNLf+M=;
	b=bXxd7Dy6mGTwmKXUN+eyURgeFqcGFgNOQF8C6GKcdNTWUEuRjv6nOj0yl8+281WewQfy
	 0cZskG4/rT5E5ObJwt/IWlhNOeXPBJaW8ZiyP/LlEsC5iS4BZ0I5I9ZX0UmZ2DBl4HVaP
	 5Ys+UUYji20xnOZ20SLydJQeDi4VVOtouJdfGks47+dT+/liSqFZKxYFb8tuSVrHrKPR5
	 AmWuOC2qmaJjHR4uNPB3MBZ33imqSLvGceC0IoRDabEomYtO3bibdpMB1kYgAU8z300z4
	 GC8521bfKcSz0T1UXy1gSCew2OlEZvd7XPYBQBGOZDWc9BJUu0Q7guUuqGZ62UmrzCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4urJMgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8576606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4urJMgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB9DA1F00923;
	Wed,  2 Dec 2026 07:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796194846;
	bh=/8Imk74z6yxz5y0Yn7Y+mQ+SketNFzJ85ex0khNLf+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k4urJMgrzQ/EnwwYgZYecVO1SoWezK6oY+TIRMM8bTK7JidG+O0qt9aSVKg6X6mbe
	 +aa7FhH56hlE3AnxoxwxKkSay7NbTvnTvdZ8N5b32JALbnyRj5/HpPOdoCz1OvUMZj
	 P1Hh73hNS+mBRPuAP0h9pXVy75q7/XjfeNkkil4pZqOucXBLtD5LIDipqEuPROLv8t
	 2SprBPC+bGnPcucUp6cQLNZvjkoRpwNnIKT+C34RYxh15vDsH1iPw/Bq14yk2q6iwI
	 qyzmHtSXWEt8w3Rs1CJJOphnro/enSGdAYwYpAvAxVozd8+/bGb4ddBoII7jj0kiuc
	 SzKuNDiCNKE7A==
Message-ID: <sashiko-outbox-245015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 3/3] net: stmmac: Add Siflower SF19A2890
 glue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-sf19a2890-gmac-v2-3-8d2c513db496@telaak.dev>
References: <20261201-sf19a2890-gmac-v2-0-8d2c513db496@telaak.dev>
 <20261201-sf19a2890-gmac-v2-3-8d2c513db496@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:00:45 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: stmmac: missing internal delay flags in
  sf19a2890_gmac_set_delays()
- [Low] net: stmmac: DWMAC_SF19A2890 depends on undefined symbol
  MACH_SIFLOWER_MIPS
- [Low] net: stmmac: sf19a2890: probe fails with -EOPNOTSUPP when
  CONFIG_NVMEM=3Dn
--

commit 498d2750a64a561804e902e01f161960b94efa83
Author: Joseph Telaak <joseph@telaak.dev>

net: stmmac: Add Siflower SF19A2890 glue

This commit adds the stmmac platform glue driver for the DesignWare GMAC
on the Siflower SF19A2890 SoC, configuring the PHY interface selection and
RGMII clock delays from factory nvmem calibration data.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/et=
hernet/stmicro/stmmac/Kconfig
> index c6559e749c0ce..3175f3c2bbc95 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
> +++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
> @@ -201,6 +201,18 @@ config DWMAC_S32
>  	  SOCs GMAC ethernet controller, ie. S32G2xx, S32G3xx and
>  	  S32R45.
> =20
> +config DWMAC_SF19A2890
> +	tristate "Siflower SF19A2890 GMAC support"
> +	default MACH_SIFLOWER_MIPS
> +	depends on OF && (MACH_SIFLOWER_MIPS || COMPILE_TEST)

[Severity: Low]
Is MACH_SIFLOWER_MIPS defined in the tree?  Because that Kconfig symbol
does not exist, it evaluates to n and prevents DWMAC_SF19A2890 from being
enabled unless COMPILE_TEST is set.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sf19a2890.c b/driv=
ers/net/ethernet/stmicro/stmmac/dwmac-sf19a2890.c
> new file mode 100644
> index 0000000000000..d53f8fbede71d
> --- /dev/null
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sf19a2890.c
[ ... ]
> +static int sf19a2890_gmac_set_delays(struct device *dev,
> +				     struct sf19a2890_gmac *gmac,
> +				     struct plat_stmmacenet_data *plat_dat)
> +{
> +	char str[SF19A2890_DELAY_CAL_LEN + 1] =3D {};
> +	struct nvmem_cell *cell;
> +	size_t len;
> +	void *buf;
> +	u16 cal;
> +
> +	cell =3D devm_nvmem_cell_get(dev, "rgmii-delay");
> +	if (IS_ERR(cell)) {
> +		if (PTR_ERR(cell) =3D=3D -ENOENT)
> +			return 0;
> +		return dev_err_probe(dev, PTR_ERR(cell),
> +				     "failed to get the delay calibration\n");
> +	}

[Severity: Low]
Does sf19a2890_gmac_set_delays() fail probe when CONFIG_NVMEM is disabled?
The !CONFIG_NVMEM stub for devm_nvmem_cell_get() returns
ERR_PTR(-EOPNOTSUPP), so without checking for -EOPNOTSUPP (or adding an
NVMEM dependency in Kconfig), probe aborts instead of falling back to the
bootloader's delay settings.

> +
> +	buf =3D nvmem_cell_read(cell, &len);
> +	if (IS_ERR(buf))
> +		return dev_err_probe(dev, PTR_ERR(buf),
> +				     "failed to read the delay calibration\n");
> +
> +	memcpy(str, buf, min(len, sizeof(str) - 1));
> +	kfree(buf);
> +
> +	/* An uncalibrated unit reads back erased flash */
> +	if (len !=3D SF19A2890_DELAY_CAL_LEN || kstrtou16(str, 16, &cal)) {
> +		dev_warn(dev, "no valid delay calibration, keeping the bootloader's\n"=
);
> +		return 0;
> +	}
> +
> +	writel(FIELD_GET(SF19A2890_DELAY_CAL_TX, cal),
> +	       gmac->cfg + SF19A2890_GMAC_TX_DELAY);
> +	writel(FIELD_GET(SF19A2890_DELAY_CAL_RX, cal),
> +	       gmac->cfg + SF19A2890_GMAC_RX_DELAY);
> +	/* With RX_DELAY_EN clear, the RX delay line is bypassed */
> +	writel(1, gmac->cfg + SF19A2890_GMAC_RX_DELAY_EN);
> +
> +	/* The MAC adds the delays, so stmmac must not ask the PHY for them */
> +	plat_dat->has_internal_tx_delay =3D true;
> +	plat_dat->has_internal_rx_delay =3D true;

[Severity: Medium]
Should plat_dat->has_internal_tx_delay and plat_dat->has_internal_rx_delay
also be set when falling back to the bootloader's delay settings on an
uncalibrated unit?

When the calibration cell is invalid or erased, returning early leaves
both flags false while the MAC's delay lines remain enabled with the
bootloader's configuration.  stmmac_pltfr_probe() then skips
phy_fix_phy_mode_for_mac_delays(), so plat_dat->phy_interface keeps the
RGMII delay mode from Device Tree and the PHY adds its own RGMII delays
on top of the MAC's.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-sf19a2890-=
gmac-v2-0-8d2c513db496@telaak.dev?part=3D3
