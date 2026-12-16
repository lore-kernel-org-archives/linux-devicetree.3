Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418537;
	b=dH/z05jtx/13yKOgL9iFRHVRQhEbALF264dx9I/jN38YYMENCeqFVyVSZB8u2x3TYJ/A
	 MG5VEpGTTZU46jWa9o77EqcgjOx5diBXnGjrLNi8rmvl2WDRUsgth6TCLXJSdYnLUDbVk
	 NA5U7o8EZ2NgC1n1k/JChk9hO750jZ0fEzOUMhRxk2pB81Vetw9/R+YX19G6uR6mP9cuh
	 x9b796K5xIqzloZcnWrCXqAbS+TeEvgJLgKamDQdsQbmWZVUi24aKXAAaWwRDJjD3jsqA
	 KzDDPLMUedmOH/hr7yR/CuuSGpdkBtzuDRg4S4lQDlt4xy+isWZSH/d+26Ga+IOK8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418537;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=stTEpDvi82sOscOf/HEt42WTbPFNLax3ZzydfGIOIpM=;
	b=aqSNhUCWvKTJSyv4aFZgMfI0HQtsaMOK3hT6k3cZIPL6uCzrOVjtu2SDYpLR6VihNBww
	 C+r2i9PrUerU7O2uCLqif042Ak+stv2H/bRd4zB6VsSmBPlTSYJ6eu88du8KWuX6PlFHn
	 9qqJDzveQE8maObesPz61S5yG3UqKGfMADbtp/aUCNjuUIG1uveJuxn6kAdBOyKeVO+F8
	 oU4NfjcwxS1PCfHgpu37EeYcGsG5Uf7PowI4SSh+3ySFuyv4KUHN53vfGgjeQ3jMkg0ZJ
	 EyYJpg/AB1PGOvAGROOOd1lh/Cd4Xr2BnnmIG4H99c5D25vHDvZLVHBRunwmx8N9e5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0YcaLWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B8D606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0YcaLWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3461F00936;
	Wed, 16 Dec 2026 10:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418537;
	bh=stTEpDvi82sOscOf/HEt42WTbPFNLax3ZzydfGIOIpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F0YcaLWPoTmx8O1Ru7ByWhI3I+RlCRTBcoFCgBlbTGXSWXzssXo9MzWghBbLhmR0J
	 ML1DQWjBpW592T/bekEfva9C6Ee7BlMv7AYYt/YzTPvt3f7Uyk7fbY7Y3bsQkaw/cd
	 7jtw3arsRQjghwF8FgfD+CuKi9Y7kVl77BjQyaszni8Bia5FgbFkWdxYzLQjKdOa1E
	 v7DMYr83mRLnB0nnrqCO8VgutVj3HnAxhQV1RikZJQEqci3yWVykDMJRsmnLCjBUeM
	 4jDg0cGjOrPoPcIRDirRij6sg9PDmCWyUgXdCcA/pCKQ+GfISTxi+LIwyUYedMVZjM
	 wUc+vCCZcXSqg==
Message-ID: <sashiko-outbox-272809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: qcom: kaanapali: Add the second DSI
 controller and PHY
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maksym Holovach" <nergzd@nergzd723.xyz>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-5-2476ee171ea2@nergzd723.xyz>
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
Date: Wed, 16 Dec 2026 10:55:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: kaanapali: mdss_dsi1_phy uses 38.4 MHz ref
  clock
- [Low] arm64: dts: qcom: kaanapali: mdss_dsi1 uses deprecated phy-names
--

commit c1e057216af62b29ac47f6e55183b33a0f8ea100
Author: Maksym Holovach <nergzd@nergzd723.xyz>

arm64: dts: qcom: kaanapali: Add the second DSI controller and PHY

This commit adds the mdss_dsi1 controller and mdss_dsi1_phy nodes to
kaanapali.dtsi, links INTF2 of the DPU to mdss_dsi1, and wires the PHY's
byte and pixel clocks into dispcc.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index cf17ccd20d3a1..4de925ee43550 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi

[ ... ]

> @@ -4363,6 +4364,91 @@ mdss_dsi0_phy: phy@9ac1000 {
> =20
>  				status =3D "disabled";
>  			};
> +
> +			mdss_dsi1: dsi@9ac3000 {

[ ... ]

> +				phys =3D <&mdss_dsi1_phy>;
> +				phy-names =3D "dsi";

[Severity: Low]
Should phy-names be dropped from mdss_dsi1?
Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
marks phy-names as deprecated, and dsi_get_phy() parses phys by index 0
without reading phy-names.

[ ... ]

> +			mdss_dsi1_phy: phy@9ac4000 {
> +				compatible =3D "qcom,kaanapali-dsi-phy-3nm";
> +				reg =3D <0x0 0x09ac4000 0x0 0x1cc>,
> +				      <0x0 0x09ac4200 0x0 0x280>,
> +				      <0x0 0x09ac4500 0x0 0x400>;
> +				reg-names =3D "dsi_phy",
> +					    "dsi_phy_lane",
> +					    "dsi_pll";
> +
> +				clocks =3D <&dispcc DISP_CC_MDSS_AHB_CLK>,
> +					 <&rpmhcc RPMH_CXO_CLK>;
> +				clock-names =3D "iface",
> +					      "ref";

[Severity: Medium]
Should the ref clock of mdss_dsi1_phy be <&bi_tcxo_div2> instead of
<&rpmhcc RPMH_CXO_CLK>?

On Kaanapali, xo_board is 76.8 MHz and kaanapali_rpmh_clocks maps
RPMH_CXO_CLK to clk_rpmh_bi_tcxo_div2 (38.4 MHz).  bi_tcxo_div2 divides
that by 2 to provide the 19.2 MHz SoC CXO clock.

pll_7nm_register() parents dsi1vco_clk to ref while the 3nm PHY expects
19.2 MHz, exposing twice the rate to the clock framework and misprogramming
the PLL if the driver uses parent_rate.  See f4d7c5875a21 ("arm64: dts:
qcom: sm8750: Fix DSI1 phy reference clock rate").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-iceland-up=
stream-v1-0-2476ee171ea2@nergzd723.xyz?part=3D5
