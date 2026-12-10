Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892943;
	b=yNmzn0H/xNBzbGLy9I2ZPSUy5MRBeYAlcLDq73tdvKrWYrkYMrpyEZkcORlwYlB+ekAr
	 fCO1gsE7cQNAp3a4B3rxR89YeWen16XH/66pKwAPyTreqHg9ewn2VJdLcb5ID9p2dPCNA
	 aFx4ubhd1Htm+u/Y7OAN4thdruzqPlbGC5wGlZpwocmQHJIVfQseSDfFgBV29c91vSr3T
	 DLg/x6/IYkusHx60hmeBZKaZsNMqJHQakC77iwLUtD7UWdGi1cgtgDKimLYs4rSEISs4j
	 KCYYguddUPlTVGPOxcJeCZx/1KxhGjyszaZw59iIV85HEb7gtSUZJfivB3oXWGb4rNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DzYp4jrDvnyjoLEekquHs3/4kxU6qNCIFpepEp99vHw=;
	b=PwNNtewfUtS5qi+GYyLCGarSy5PdlO5FDfUq7D/9XXW2S/oDvhhZuOgibBOIVxQP2Dkd
	 eCUr0GsC+Qz2KTiWc0QM9wALpaJhxuq3NJmbc0OhGW0KRoowsB3aN5KFaY+O8oo63u97A
	 lxpLgayHohShhawLQAIiBzcUbqM9M3ioZrAaYuSXx/TrOmmot+rRPU0ncwjLDymhCgzhU
	 eesslBFfXDmPdRMG0o0+dEu82kXriptn2E+LYRXG0oSgAfFi12TgjQs4APAiwwl+yIu6a
	 SsXn6BZ49GNGoWtibJBjVaRJNrbnJjFxEWickHcoIoX9IVy4fJOjtgJOFQb//EI7ryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="C/cuZpmt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58DA960A2628
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 08:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C/cuZpmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2B31F00A2E;
	Thu, 10 Dec 2026 08:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892943;
	bh=DzYp4jrDvnyjoLEekquHs3/4kxU6qNCIFpepEp99vHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C/cuZpmteKqv7DuwQxOBWEJ7N5+J/DcGEiw29kilcXqWEZxuGVVbnLjRwYqw1yzzD
	 dI7qOwpVDDxv+Tg4FOlwZoZyt+wRm1NpXBlmP+g6tcVY1HP3NHb1MG+Vb6kvASq2WQ
	 9l7h/CB1ZF/X59MQR47SLN4HwauHUUX1yv4OS/veTlSRRRFFGMK0JiB/OKimxlrXoj
	 qLKklCg9YOOi2pU0vSysmxGQ5c5895WsHiNX7t4V91E2Uza66c0+Qu1s3Qz6v5J3Gu
	 ul+mrlS88OGqI12s/bwLTF3AU907Q80z1hH08ycENrkDcKnwaqwdDeDQtOTTzge/D+
	 lKeZyaKNAanwQ==
Message-ID: <sashiko-outbox-260587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3 DON'T MERGE] arm64: dts: rockchip: rk3588: add PCIe3
 PHY ref_alt clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210075821.3039234-4-shawn.lin@rock-chips.com>
References: <20261210075821.3039234-1-shawn.lin@rock-chips.com>
 <20261210075821.3039234-4-shawn.lin@rock-chips.com>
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
Date: Thu, 10 Dec 2026 08:55:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: pcie30phy ref_alt clocks enabled
  unconditionally
--

commit ea116a3096b9e0cb3f5cb3e6d1b8bef578486905
Author: Shawn Lin <shawn.lin@rock-chips.com>

arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks

This commit sets PPLL to 100 MHz in rk3588-base.dtsi and adds the four
PHY0/PHY1 ref_alt clock gates to the pcie30phy node in rk3588-extra.dtsi.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi b/arch/arm64/=
boot/dts/rockchip/rk3588-extra.dtsi
> index 2bcf30d8a338d..341708b5b8c23 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-extra.dtsi
> @@ -663,8 +663,11 @@ pcie30phy: phy@fee80000 {
>  		compatible =3D "rockchip,rk3588-pcie3-phy";
>  		reg =3D <0x0 0xfee80000 0x0 0x20000>;
>  		#phy-cells =3D <0>;
> -		clocks =3D <&cru PCLK_PCIE_COMBO_PIPE_PHY>;
> -		clock-names =3D "pclk";
> +		clocks =3D <&cru PCLK_PCIE_COMBO_PIPE_PHY>,
> +			 <&cru CLK_PHY0_REF_ALT_P>, <&cru CLK_PHY0_REF_ALT_M>,
> +			 <&cru CLK_PHY1_REF_ALT_P>, <&cru CLK_PHY1_REF_ALT_M>;
> +		clock-names =3D "pclk", "phy0_ref_alt_p", "phy0_ref_alt_m",
> +			      "phy1_ref_alt_p", "phy1_ref_alt_m";

[Severity: Medium]
Does adding all four ref_alt clocks to the SoC-wide pcie30phy node cause
phy-rockchip-snps-pcie3 to enable them unconditionally on every RK3588
board?

In drivers/phy/rockchip/phy-rockchip-snps-pcie3.c, rockchip_p3phy_probe()
collects all DT clocks with devm_clk_bulk_get_all(), and
rockchip_p3phy_init() enables them all via clk_bulk_prepare_enable()
without checking port0_use_internal_refclk or port1_use_internal_refclk.

Boards using external ref_pad_clk on one or both ports will keep unused
100 MHz ref_alt gates enabled and hold active references on PLL_PPLL for
the PHY lifetime, contradicting the commit message's statement that the
driver enables them when a port uses the internal reference clock.

Conversely, because the driver never looks up the ref_alt clocks by name,
enabling rockchip,port{0,1}-use-internal-refclk on an older DTB with only
pclk silently selects REF_USE_PAD_DIS without enabling any ref_alt clock.

Should phy-rockchip-snps-pcie3 request pclk separately and acquire and
enable each port's ref_alt clocks only when its internal-refclk property
is enabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210075821.3039=
234-1-shawn.lin@rock-chips.com?part=3D3
