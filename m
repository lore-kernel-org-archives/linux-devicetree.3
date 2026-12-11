Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977984;
	b=sFCecYZCwSkAuDXvcANrjWit/LnDRd7LDvzoupXzMI2KXNRUUPl5yzL1IjKdddcSCEKi
	 v/fygihSXIZGIdUtD3Zkujzbkw0EA5wv01MGbSOffkeOu91g3fJG2BPFX1xDoEY4FADcr
	 Id9jrUhY8Y9Wde8+18Nft/sPpPtUPAHmHU8SUOSl0pShBPLN5nyligVSFNYqV9blEb9x0
	 HqMkM/TVpIYsJ+fiv//cTYBOQHP5E8LuwcnFUeXB23VToPcgu4CYTdUCDHiZ7HGw8WNBn
	 WkhiCQfPCRWFM+HgOCiwVYkEGvm+xkGJbufXY3f2NO0k05PVKvp5gRh1FDXX83YiL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=58W856WbcLaoKTgq8VkbjOXiUYeyWIoONq6EDXXEdpM=;
	b=a7UphnhI4jE1dvqyYcbftkbARCBAAWGUsufbZnoJGGmovNw1pDXW4GwEVAwh5eqqdleM
	 mK/dB8NtmAVAXkHhurOzfR4HwisGf4JRMcSfVH3XsgHtEjeNSQHAkfQmy7x0a7BqSsFyi
	 h4RQ/OvcvgSjI1aRjQnmyvon4m7M4S1PdJQYiuw3ciWyOp7jllAdjOfjBnvzj5oyAO16H
	 kxprLr4KeCI+kcRrWHT5flFeTgZGzhSKF8oH7LT8+8R8SJl9NFuWRkYLxTs2AKW923mhB
	 TxQXA1UTndTxkQS4Ex2/8hXB56O7x+HCIejPsLKcF6sGC7pJRfcqDNaM3l+YfOyAQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/R+uZlj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C4B606A6AE
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/R+uZlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7811F00A04;
	Fri, 11 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796977984;
	bh=58W856WbcLaoKTgq8VkbjOXiUYeyWIoONq6EDXXEdpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d/R+uZlj3RP22XUnqOr5L4NH1q0zU8EnajC8X2kxHJgGU1cNnBTt6LCYybw/uq4oT
	 4wfuoBNbrQQu1ol7qwcQAqexo98XHb5pW4fuPJRWcsBB1VaeTG4vMo9TdxdFdobEAU
	 oG3YrNjxyQvwB6UbgDvkJstsICYTwzC84vtMGSl0V/uacqmVk2yJjLkfSmQf2sWkYM
	 D84W+YBTx81Eki0UgPP4k8XNUMUt7plWPHSxqR+eZlzx+XLyOy0sZ74rVFeIvy7lJ1
	 v8FRwEAgEdJ4U71kFCrbOGZjNzNiHmwzFFtJYz5ICLjRqPcDh08QogOo5xp/llOoEX
	 uSkDUboynwE1Q==
Message-ID: <sashiko-outbox-262886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3 DON'T MERGE] arm64: dts: rockchip: rk3588: add
 PCIe3 PHY ref_alt clocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211080311.4020096-4-shawn.lin@rock-chips.com>
References: <20261211080311.4020096-1-shawn.lin@rock-chips.com>
 <20261211080311.4020096-4-shawn.lin@rock-chips.com>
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
Date: Fri, 11 Dec 2026 08:33:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: pcie30phy ref_alt clocks enabled
  unconditionally
--

commit d03ca0c61150d913dca918670dcf48d259f1bf72
Author: Shawn Lin <shawn.lin@rock-chips.com>

arm64: dts: rockchip: rk3588: add PCIe3 PHY ref_alt clocks

This commit adds the PHY0/PHY1 ref_alt_clk gates to the RK3588 pcie30phy
node and lowers the assigned PPLL rate in cru to 100 MHz.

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
Will listing all four ref_alt clocks here cause phy-rockchip-snps-pcie3 to
enable them unconditionally on every RK3588 board, even when an external
reference clock is used?

rockchip_p3phy_probe() still acquires every clock in DT via
devm_clk_bulk_get_all(), and rockchip_p3phy_init() enables all of them with
clk_bulk_prepare_enable() regardless of port0_use_internal_refclk and
port1_use_internal_refclk.

This contradicts the commit message and ungates all four PPLL-sourced
ref_alt clocks for the lifetime of the PHY on every RK3588 board that
enables pcie30phy, adding unnecessary power draw and active enable
references on PPLL.

Updating commit "phy: rockchip: snps-pcie3: support per-port internal refcl=
k"
to acquire pclk separately and only request and enable phy0_ref_alt_p/m or
phy1_ref_alt_p/m when the corresponding port uses the internal refclk would
match the commit message and keep unused ref_alt gates off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211080311.4020=
096-1-shawn.lin@rock-chips.com?part=3D3
