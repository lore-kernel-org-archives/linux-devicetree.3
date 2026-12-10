Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891418;
	b=xvncdG7f8i6A1IQI7dCSNa2XsFl3V38QYrY2mrvaaoOdOFaC++iLGQ/ro8CABSoaMWKu
	 TeZJabWrNqopXaAU0lT0vGJuMPnzZ3891b+mfWa4+bSuJFMrH92Ry8W4RYEe+LzAVrXpY
	 sZ/CHtIZ0VOdqoyUMwOgLrhXyRgPWmBVt3xyrBZMHEqTTh35bYfR8cX4gYTZDn3tc3qzY
	 w2B8VQSQLki2zI/ZP8t8/6FSF5ccr8/nzT665zF6DJ7FZXGDdq5NFnUwpHl2gWUXza9cV
	 QGm0cfqzTv+re8Q+Oihoc5Heu4pw3NfZ7TFoL0qXPUBAhpTDF8hf2ZaZHf/lC1NxryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PMZY2xMkYijHjwXEzxrchKOwfCCqSsj1cIctpvcckUE=;
	b=1Hng4XdiTq5NhMGMhshl/JT6V7J9ucaX5obCvxY3azRHjT7nbW1EofCvq5yU5f657qpl
	 J2K/mUmcKlRy9CO23scZdtvb2tulIfA8udIB+mRsUhETDzO15xhWzR1mJuN/ATZs9HTKc
	 4QI8xIw/YG/tVqsU5CD0yBvw9SFr0LrPDesvWtOLnMpSY4mAGgbKg2OLOhBrhAMuYYYh6
	 FdVjlv7rASsATZ1/BacoTrZlpnW7rdZhwD5uk8/y3mheuVD0IG9LO8sTJMW5weg3KQ5DD
	 +8u8Lz/J6rM0IXRpWqmyWUXWbNQPZaiym20RlbKKz/7HXM+SzHEqeOR41kGH7n6gKtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3J8lPn8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D92606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3J8lPn8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 007ED1F0092B;
	Thu, 10 Dec 2026 08:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891418;
	bh=PMZY2xMkYijHjwXEzxrchKOwfCCqSsj1cIctpvcckUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b3J8lPn8l0koRiOiUJ9XfdkUoRQaD9jhsTy1A6Q4zZuNywFM9+YEHORlCGT6RyWrz
	 jHwFMZoKUg3D3hjTji58Pmc88gmPDAUb0gXi0ThF6rwoRKItOJEz8H9tyPrVMvaGLL
	 Dh+E1+f/9l8l8FJPOCczr1eluSk27hKumhkNt61N6zMXw/KaCd0NFiNC7rLEOB07/f
	 nZ4tqQAxWDLJ/iRLXhOvQnuC13WmmWkPBMrfy3EsjHgNu7VNoTkkzE0JVfIjZMrT13
	 hVdzjfwQ2HLHuDG38dUABIkDPXXoje4nPAptGcydkF8A06FD56BTJzgs7sdcHqStlG
	 bbsqsXcnZOrbw==
Message-ID: <sashiko-outbox-260533@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] phy: rockchip: snps-pcie3: support per-port
 internal refclk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210075821.3039234-3-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
 <20261210075821.3039234-3-shawn.lin@rock-chips.com>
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
Date: Thu, 10 Dec 2026 08:30:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: rockchip: probe rejects valid mixed per-lane
  rx-common-refclk-mode
- [Medium] phy: rockchip: rockchip_p3phy_rk3588_init() never restores
  ref_use_pad
--

commit dce75aaf7a0b9cedf75a9c2cc2bd5c0093a2f873
Author: Shawn Lin <shawn.lin@rock-chips.com>

phy: rockchip: snps-pcie3: support per-port internal refclk

This commit adds per-port device tree properties on RK3588 to select the
internal ref_alt_clk instead of the external pad reference clock by
clearing ref_use_pad in PCIE30PHY_GRF_PHY{0,1}_CON6.  It also requires
both lanes of each port to agree on rockchip,rx-common-refclk-mode.

> diff --git a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c b/drivers/phy=
/rockchip/phy-rockchip-snps-pcie3.c
> index 6bbf4fdb034f3..ed1595ac2eb9a 100644
> --- a/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
> +++ b/drivers/phy/rockchip/phy-rockchip-snps-pcie3.c

[ ... ]

> @@ -207,6 +212,14 @@ static int rockchip_p3phy_rk3588_init(struct rockchi=
p_p3phy_priv *priv)
>  	u8 mode =3D RK3588_LANE_AGGREGATION; /* default */
>  	int ret;
> =20
> +	if (priv->port0_use_internal_refclk)
> +		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_CON6,
> +			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
> +
> +	if (priv->port1_use_internal_refclk)
> +		regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY1_CON6,
> +			     RK3588_PHY_CON6_REF_USE_PAD_DIS);
> +
>  	regmap_write(priv->phy_grf, RK3588_PCIE3PHY_GRF_PHY0_LN0_CON1,
>  		     priv->rx_cmn_refclk_mode[0] ? RK3588_RX_CMN_REFCLK_MODE_EN :
>  		     RK3588_RX_CMN_REFCLK_MODE_DIS);

[Severity: Medium]
Should rockchip_p3phy_rk3588_init() also explicitly set ref_use_pad to 1
when internal refclk is not requested?

priv->phy_grf is not cleared when priv->p30phy is asserted, so if the
bootloader or a prior kexec kernel cleared ref_use_pad, the PHY stays on
ref_alt_clk and fails to lock or runs on the wrong clock source.  Writing
both enable and disable values unconditionally avoids stale GRF state.

[ ... ]

> @@ -401,6 +414,30 @@ static int rockchip_p3phy_probe(struct platform_devi=
ce *pdev)
>  		return ret;
>  	}
> =20
> +	/*
> +	 * A port has a single reference-clock source selection, so the two
> +	 * lanes of a port must agree on the RX common-refclk mode.  Reject a
> +	 * mixed configuration instead of guessing which lane wins.
> +	 */
> +	if (priv->rx_cmn_refclk_mode[0] !=3D priv->rx_cmn_refclk_mode[1] ||
> +	    priv->rx_cmn_refclk_mode[2] !=3D priv->rx_cmn_refclk_mode[3]) {
> +		dev_err(dev, "rockchip,rx-common-refclk-mode must match for the two la=
nes of a port\n");
> +		return -EINVAL;
> +	}
> +
> +	/*
> +	 * An internal reference clock only makes sense together with a
> +	 * separate-reference-clock (SRNS) architecture, i.e. when both lanes
> +	 * of the port are out of RX common-refclk mode.
> +	 */
> +	if (!priv->rx_cmn_refclk_mode[0] && !priv->rx_cmn_refclk_mode[1] &&
> +	    of_property_read_bool(np, "rockchip,port0-use-internal-refclk"))
> +		priv->port0_use_internal_refclk =3D true;
> +
> +	if (!priv->rx_cmn_refclk_mode[2] && !priv->rx_cmn_refclk_mode[3] &&
> +	    of_property_read_bool(np, "rockchip,port1-use-internal-refclk"))
> +		priv->port1_use_internal_refclk =3D true;

[Severity: Medium]
Can this check break existing DTBs with mixed per-lane
rockchip,rx-common-refclk-mode settings?

The binding defines rockchip,rx-common-refclk-mode per lane with
minItems: 1, and RK3588 programs each lane independently.  On a
bifurcated port using external ref_pad_clk, one lane can use common
refclk while the other does not, so returning -EINVAL breaks the PHY.

Because of_property_read_variable_u32_array() accepts 1 to 4 entries and
leaves omitted entries at 0, valid 1- or 3-element arrays also fail
probe.  The check also runs on RK3568 and when internal refclk is not
requested, and this probe rejection is not in the commit message.

Since the internal refclk checks below already require both lanes of a
port to be 0, does the pairwise equality check need to reject probe?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210075821.3039=
234-1-shawn.lin@rock-chips.com?part=3D2
