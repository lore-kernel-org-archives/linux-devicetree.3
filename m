Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105196;
	b=cZ5XGuHGFD3k97re1AoRB4xkbSSDK5NP6Isj5PpFs8Ind2is4YrDXZsIYnab+2pR9zv7
	 MOqZqFnh2Xhew82iQ1sT6/1n6dbHknPYKJ3lJug7Za2JGxF5G/arL8qV9C4lI4oGqzbbE
	 jKWU/Y0q3AFyxvo93Je3T8w7CV6mdKyaX4TaeaZqXPK8dE7bLoGclA+jmIAJnX2zaRBRI
	 nU5HiIGMg2Zt3F0T0sVMBuqU+c26myLSE0Ns8CF0N36Atwhpo3DGhKZ45izX//5I6TQMv
	 VefXj+slbwhPcI4qZsnqS1MPM9TUPLFEveWBF21y51SEJ3J4ttnwbv/AhQnbAAO5KRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uqA+6rei56kpugzik2dln5gMNSlGLX+kFvBcZeVR6oc=;
	b=m6GprMd7kjHqO0LSBXcENwAMtDEbb7sX/OS9y744ttMKwS0DX7a89Mo1EZoJisB7rmZI
	 Pob9l7lR5+WzDX9ARp0doPBzNXZJukhkuq4ledSasLoZ7jTGBtDqoOU8QVNBdqQ9Q4yjv
	 pQHoAxRnZUPJL1n4RMg527EK4bRceMgFvjdCy8HrryNm7mUkr4Hd5twyCHSDxrC36ilMi
	 SVPcAgIpd1wxdY9IHRZiH/rRfRsPKDRHql5TCmoT8f8NofJbvWEs4NOBee/RaEgvAL5//
	 NW7HHH2pUOC7GN2aijG1YztLzWNArDLz/F4SbcfRwSJctJpJI3uxU+XozVNCX/M1/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBuuwoX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46050606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:39:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBuuwoX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9276E1F000D9;
	Thu, 24 Dec 2026 09:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105195;
	bh=uqA+6rei56kpugzik2dln5gMNSlGLX+kFvBcZeVR6oc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBuuwoX1ghwbKt3UYE/KCncMVc/WDgmnGBjDr6+W4S+Tm2n26uZoqZH5buBQiXFT8
	 p7kHp1TyWDMj+0Z1nY1ke1HbW0AI80+tBY3J6fCobNOZQJ2WIO80t4vUcxhbXCSFk1
	 sSsgzHofuR9isdCgtlBtE4wQpVFdh5TBntg6EO4lWttHiC6Pt7cXsx5/bmFEvQ365J
	 qEV0rGYr/oMtQuYtXtwQ9p8zqxF7k1FNPlaM5r5y1UW2UMoUFDcrBeXgWtDgF2RR+k
	 ewAbyxtFcnc1G/LsOGjTqUIIaQmb0TTn3e/9PqvPX6BSFJwpLOmd3zSNfK7PBpbxX+
	 NdC2BbPRVzH2A==
Message-ID: <sashiko-outbox-287145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jason Yang" <jason98166@gmail.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-dcphy-rx-v1-v10-4-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
 <20261224-dcphy-rx-v1-v10-4-cbec238464e8@gmail.com>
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
Date: Thu, 24 Dec 2026 09:39:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: rockchip-samsung-dcphy: PLL_CON3 and SSCG_EN not cleared
  below 2.5 Gbps
--

commit 0120b69283afc90c0b380d9b045916e07ca521c8
Author: Jason Yang <jason98166@gmail.com>

phy: rockchip-samsung-dcphy: Always write the rate-dependent registers

This commit updates the MIPI D-PHY clock and data lane timing init functions
to explicitly write zero to DPHY_MC_ANA_CON1, the data lane ANA_CON1
registers, and DPHY_MC_DESKEW_CON0 below their rate thresholds instead of
relying on the APB reset.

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
> =20
>  	val =3D 0;
>  	/*
> @@ -1259,7 +1262,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct sams=
ung_mipi_dcphy *samsung)
>  	 * under 1.5Gbps or equal to 1.5Gbps.
>  	 */
>  	if (lane_hs_rate > 1500)
> -		regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, 0x9cb1);
> +		val =3D 0x9cb1;
> +	else
> +		val =3D 0;
> +	regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, val);
>  }
> =20
>  static void
> @@ -1284,12 +1290,14 @@ samsung_mipi_dphy_data_lane_timing_init(struct sa=
msung_mipi_dcphy *samsung)
>  	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON0, val);
>  	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON0, val);
> =20
> -	if (lane_hs_rate >=3D 4500) {
> -		regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, 0x0001);
> -		regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, 0x0001);
> -		regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, 0x0001);
> -		regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, 0x0001);
> -	}
> +	if (lane_hs_rate >=3D 4500)
> +		val =3D 0x0001;
> +	else
> +		val =3D 0;
> +	regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, val);
> +	regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, val);
> +	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, val);
> +	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, val);
> =20
>  	val =3D 0;
>  	/*

[Severity: Medium]
Should samsung_mipi_dcphy_pll_configure() also clear PLL_CON3 and SSCG_EN in
PLL_CON4 when spread-spectrum clocking is disabled?

samsung_mipi_dphy_power_on() calls samsung_mipi_dcphy_pll_configure() right
before the lane timing init functions, and it only writes those registers
when samsung->pll.ssc_en is set:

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

Once the APB reset moves to runtime resume, switching an RK3588 transmitter
from above 2.5 Gbps down to 2.5 Gbps or lower while runtime PM stays active
(such as in dw_mipi_dsi2_phy_power_on()) leaves SSCG_EN latched in PLL_CON4
with stale PLL_CON3 values, risking unintended SSC or DSI link instability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-dcphy-rx-v=
1-v10-0-cbec238464e8@gmail.com?part=3D4
