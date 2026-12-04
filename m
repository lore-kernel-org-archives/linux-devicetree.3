Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796355112;
	b=pGB5kHM+a4k3Yb4R+/fpGdA4NP5EE49Ad7gJx7uSJyedtEKcJhp8ZXybhm/3an2l8fUY
	 LR30EOVE9DySDQ5sHJMcaexr49x3uV26GnUxHJO7mDFsf8koQKoa1q0/dV6hlR6j1gyQJ
	 AlzXiTkNjH3EWiyf7nhF+bExgA5HLj5hc5zmQEvqjvNQ79YZKXRhHVM1AW87A4HBS1G0H
	 VGwBCctHpDH/WK6GUwf5laYRGc9fpnUnkQwyLmjJ/LQbTrK/zsWlB/esFl/JazoLjsjMx
	 pHpIwngvSNEs8ESemzGh1Ao/zLSQrYrpGpgDVMYLBQaVtP2f39r7sxjmygpF71tZIrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796355112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LODa5g2FeRhhzmh5LdWXYCW5sFlIXXX/Q4mXPxnaR6U=;
	b=HGleUyfc3e64JMBGrwEJWLzp/QCK2sV7J9zd5V+y35ne0G5nCZhbZay+sF5z1cOEupS3
	 GLH/ibl3+oCYCi2Jlf1IdHkveS03CDW+cZ35b68Wuc/PC9x/6dJtVP88B7vokdSpNPgn9
	 8nI38rCJjcyxp6uiF3csfDV7UmDSIc/VweWJ2xBdyA+bIadHdah9hHUSEDuXPZEcYxgGn
	 2XFxh/7vh5kpmLycY9Vf6Xpwi6QNYuOZD1vu63P3KPe8NdHoxgpFo2SYqQXBGPkDU5h7t
	 /3B6OBNCfvPKhlDyid1swvIc5MXrdlel7RKCsZggeDOGTeZTZEs872A6UFWgSvqenSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSgbaixT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240F0606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 03:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSgbaixT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BBD1F000CE;
	Fri,  4 Dec 2026 03:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796355111;
	bh=LODa5g2FeRhhzmh5LdWXYCW5sFlIXXX/Q4mXPxnaR6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSgbaixTxEgdxUZVpvAT5sAYz1IjEZ+mv3ITtdmrTJhakvXo+CZRkW3Wpt6CwSx8V
	 zRdptYMv8EPkL0bE1XzOmf0YuJVyVD5PXK1o1JmVApvSVrflM8eyILN4Vs1/xmhWgp
	 lUVsd1IiwJSJy32odUvYHF65EEwm66wp7XS7HEvOcfrLJPJoziU1AoDXr5rco/Hgc7
	 OqFkyndneNhAGjkmyYvmYWUMRBdGgulmOkNMXmUeCdfS3YsJJK8X0QoNAGh18j+PcC
	 zmVUdzGYPTQZc6SDKKiifNZPRFMJHlOpDZifP7Sw7HpquKN3XUzXL2WT0YnI2gmqw2
	 J+OXiKb7tZXyw==
Message-ID: <sashiko-outbox-249053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 03:31:50 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: rockchip-samsung-dcphy: clear PLL SSC state and SSCG_EN
  below 2.5 Gbps
--

commit 1503524fe645c160460f272aa74ab178cc242be5
Author: Jason Yang <jason98166@gmail.com>

phy: rockchip-samsung-dcphy: Always write the rate-dependent registers

This commit updates samsung_mipi_dphy_clk_lane_timing_init() and
samsung_mipi_dphy_data_lane_timing_init() to unconditionally write the
rate-dependent ANA_CON1 and DPHY_MC_DESKEW_CON0 registers, programming
zero when below their data rate thresholds.

> diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/=
phy/rockchip/phy-rockchip-samsung-dcphy.c
> index ce1bc62497c50..7a009d87a6656 100644
> --- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> +++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
> @@ -1228,7 +1228,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct sams=
ung_mipi_dcphy *samsung)
>  	regmap_write(samsung->regmap, DPHY_MC_ANA_CON0, val);
> =20
>  	if (lane_hs_rate >=3D 4500)
> -		regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, 0x0001);
> +		val =3D 0x0001;
> +	else
> +		val =3D 0;
> +	regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, val);

[Severity: Medium]
Should samsung_mipi_dcphy_pll_configure() also clear SSCG_EN in PLL_CON4
when SSC is disabled?

samsung_mipi_dphy_power_on() calls samsung_mipi_dcphy_pll_configure()
right before the lane timing helpers, where PLL_CON3 and PLL_CON4 are
only written when samsung->pll.ssc_en is true:

drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c:samsung_mipi_dcphy_pll_co=
nfigure() {
	...
	if (samsung->pll.ssc_en) {
		regmap_write(samsung->regmap, PLL_CON3,
			     MRR(samsung->pll.mrr) | MFR(samsung->pll.mfr));
		regmap_update_bits(samsung->regmap, PLL_CON4, SSCG_EN, SSCG_EN);
	}
	...
}

In addition, samsung_mipi_dcphy_pll_calc_rate() sets samsung->pll.ssc_en
to true when fout > 2500000000LL and
samsung_mipi_dcphy_pll_ssc_modulation_calc() succeeds, but never resets it
to false for lower rates or on calculation failure.

When a DSI2 modeset on RK3588 transitions from above 2.5 Gbps down to
2.5 Gbps or below, SSC remains enabled with stale mfr/mrr values from the
previous PLL configuration, risking incorrect clock modulation or link
instability once the APB reset moves out of power_on().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-dcphy-rx-v=
1-v9-0-fad1cfe7f536@gmail.com?part=3D4
