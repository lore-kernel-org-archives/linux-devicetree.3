Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189958;
	b=XZ5pF+hskp1MHR5UrW6JnuoWhMWheaLHmwqrwumRSphJhaMLfmz2J/gM90jBzdG6S37L
	 zZ8dowE7QSjljYEPbcb+GvCUeUOhiQDF3JalJyw6NKO/yGYOZQWi40wJjo+Wq3cGHQIor
	 547XusGV1XNnPYHGYgQOY37K0bF1D5E8XhZafmeheu/7QGiJbwNhhDc+Z+8V1BHqLTJtU
	 Xp0mzXFEmse2utuNPhUCs49YMgOnHqS1hDVwHGaUw8z6BpjQKdzs5jccZU4cwz+weti4v
	 Db81D+u0tgeXrpfS8twqABc5MWikm/AL/O+/hXw/OOjfxlcWN51g/TAl03QmNBnCGOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7H5ZVZ6LH65Qpu5KsQi6jO7+fvhv44518pBi5gqnDC8=;
	b=dNxfFJdXF9LAkO8sbRBc7bKmiACcR7lIkjLh/h6YpYr7PGQ9IkZi2YNTDWJJloTXzplm
	 KvnxcXRxyk4kvRETQYHjcoIBvq+zSCXk8Rrug1QX5dCTotI8AMR+3YU7btTXaDxElkOiA
	 ChtyJCsZzb1w1Ps+0FSnckPw3A1hwqULDTMkr+DAougDxpea3RPO5KUVSF/K0eaFnm9DD
	 AQan5CsWBltXuP4VngMqrUZW6Fb6i7VBuc1JaqXWrreIULI9vaTv0V1cobHqRIhIzBYrK
	 KgduP59KJn/BxFzWmHe/s38qCluEHykiU7X82/7oY4jdpzwY/fqUbujZIQXxQfUqLRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhAggvH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC76606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 19:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhAggvH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8AEC1F01567;
	Sun, 13 Dec 2026 19:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189957;
	bh=7H5ZVZ6LH65Qpu5KsQi6jO7+fvhv44518pBi5gqnDC8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mhAggvH4ovUpEemTwZLFuz31o0zT1SwHlaXxC2U5LgXScNermOOIzl3MwfQ009gSp
	 tABO0t0pNceTuJNAkW6W2ATOdvvlfXhXgG08I8aYfRYLMYmOK3GeVEBhI2l/xPzuLT
	 fyw4j7f3i0WxdHb2ne+8zIzVAfEjVE9rEJisZLdYg0NyrBO7868OoXiybp3uXIbxeb
	 M6fYGCtMdh6V33qnsjRC1NxTWjH6V0fE7ucWZsosxi5jW0YU7K8LfTS52SVSOyXPlL
	 9QiigipEU4uOo1WP8iSStwcddjK+0ZcExTIFORQ4t5y2bT5vZVUj8uK0E4QwePk7Fw
	 q+l/uQGtKgBgQ==
Message-ID: <sashiko-outbox-267190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: reparent the DSI link clocks at
 runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213191501.29151-1-zy349931@163.com>
References: <20261213191501.29151-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 19:25:57 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: DSI link clocks left unreparented on
  SM8550/SM8650/SAR2130P
- [High] arm64: dts: qcom: bonded dual-DSI slave clock reparenting
  missing on SM8650
- [Medium] arm64: dts: qcom: DSI nodes violate dsi-controller-main.yaml
  DT binding
- [Medium] arm64: dts: qcom: dropping assigned-clock-parents breaks DT
  ABI compatibility
--

commit 0542c2827caa27e05d5d579b8092c53c0816bece
Author: Yong Zhang <zy349931@163.com>

arm64: dts: qcom: reparent the DSI link clocks at runtime

This commit drops assigned-clocks and assigned-clock-parents from the DSI
nodes of sar2130p, sm8550, and sm8650, passing the PHY PLL and DISPCC RCG
clocks to the DSI hosts instead.  It also drops the slave
assigned-clock-parents override from sm8650-ayaneo-pocket-s2.

> diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts=
/qcom/sar2130p.dtsi
> index cc4077005e666..60f99ae21b82c 100644
> --- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
> @@ -2228,20 +2228,24 @@ mdss_dsi0: dsi@ae94000 {
>  					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
>  					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
>  					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
> -					 <&gcc GCC_DISP_HF_AXI_CLK>;
> +					 <&gcc GCC_DISP_HF_AXI_CLK>,
> +					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
> +					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> +					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> +					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
>  				clock-names =3D "byte",
>  					      "byte_intf",
>  					      "pixel",
>  					      "core",
>  					      "iface",
> -					      "bus";
> +					      "bus",
> +					      "dsi_pll_pixel",
> +					      "dsi_pll_byte",
> +					      "byte_src",
> +					      "pixel_src";

[Severity: Medium]
Does adding these four clocks and dropping assigned-clocks and
assigned-clock-parents violate the DT binding for sar2130p, sm8550, and
sm8650?

Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml
still restricts qcom,sar2130p-dsi-ctrl, qcom,sm8550-dsi-ctrl, and
qcom,sm8650-dsi-ctrl to six clocks and requires assigned-clocks and
assigned-clock-parents, so make dtbs_check fails on all affected DTBs.

> =20
>  				power-domains =3D <&rpmhpd RPMHPD_MMCX>;
> =20
> -				assigned-clocks =3D <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> -						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
> -				assigned-clock-parents =3D <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> -							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;

[Severity: High]
Are the DSI link clocks left unreparented on sar2130p, sm8550, and sm8650
without driver support?

Despite the commit message stating that the DISPCC byte and pixel RCGs are
reparented at runtime now, the MSM DSI driver still binds
msm_dsi_6g_v2_host_ops for these SoCs:

drivers/gpu/drm/msm/dsi/dsi_cfg.c:dsi_cfg_handlers {
	...
	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_7_0,
		&sm8550_dsi_cfg, &msm_dsi_6g_v2_host_ops},
	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_8_0,
		&sm8650_dsi_cfg, &msm_dsi_6g_v2_host_ops},
	{MSM_DSI_VER_MAJOR_6G, MSM_DSI_6G_VER_MINOR_V2_9_0,
		&sm8650_dsi_cfg, &msm_dsi_6g_v2_9_host_ops},
	...
}

Under msm_dsi_6g_v2_host_ops, dsi_clk_init_6g_v2() never requests the new
clocks and dsi_link_clk_set_rate_6g() never calls clk_set_parent().  On a
cold boot or after display power collapse, DISP_CC_MDSS_BYTE0/1_CLK_SRC
and DISP_CC_MDSS_PCLK0/1_CLK_SRC remain on bi_tcxo (19.2 MHz), causing
clk_pixel_determine_rate() to return -EINVAL during
msm_dsi_host_power_on() and breaking DSI display bring-up across all
sar2130p, sm8550, and sm8650 boards.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/q=
com/sm8550.dtsi
> index 03f6d40edea71..0b4d3abd67b59 100644
> --- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi

[ ... ]

> -				assigned-clocks =3D <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> -						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
> -				assigned-clock-parents =3D <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> -							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;

[Severity: Medium]
Can removing assigned-clocks and assigned-clock-parents from sar2130p,
sm8550, and sm8650 break DT ABI backwards compatibility with older
kernels?

Unlike newer SoCs introduced with runtime reparenting from the start,
existing kernels for these platforms depend on those properties to parent
the DSI link RCGs.  Appending the four new named clocks is compatible with
older drivers, but deleting assigned-clocks and assigned-clock-parents
breaks DSI display output when a newer DTB is booted with an older kernel.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts b/arch/=
arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
> index 48fbf0650f0ea..ac3621e2e8a41 100644
> --- a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
> @@ -1229,9 +1229,6 @@ &mdss_dsi0_phy {
>  &mdss_dsi1 {
>  	vdda-supply =3D <&vreg_l3i_1p2>;
> =20
> -	assigned-clock-parents =3D <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> -				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
> -
>  	qcom,dual-dsi-mode;
>  	qcom,sync-dual-dsi;

[Severity: High]
Does deleting this assigned-clock-parents override break the bonded
dual-DSI display on sm8650-ayaneo-pocket-s2?

drivers/gpu/drm/msm/dsi/ currently has no logic to reparent a bonded slave
host to the clock master PHY: dsi_mgr_bridge_power_on() powers on
msm_dsi1->host without redirecting its PLL clocks, and even
dsi_link_clk_set_rate_6g_v2_9() unconditionally reparents each host to its
own dsi_pll_byte and dsi_pll_pixel clocks from DT.  Because sm8650.dtsi
wires mdss_dsi1 to mdss_dsi1_phy rather than mdss_dsi0_phy, mdss_dsi1 will
not be driven by the master PLL0 even once SM8650 gains runtime
reparenting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213191501.2915=
1-1-zy349931@163.com?part=3D1
