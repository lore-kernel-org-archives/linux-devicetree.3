Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200386;
	b=pH3rs8HM0jJ0mYCH/+7gHDGuvZ+akErytDQhRWqjgSFQxTOlliVWE1htqhh//MAHNFMu
	 saIbKjZiXZA0GgtOmo0ynGPbmFQrrzozSGtbivqMjIOIQieYure+1Hn6ovnkfUNUganIs
	 qjt9ApVus0/eWUAeuQQSiSIDd/GblNkbAEwKl+u63PtFaBkKp4Zv6jmWssEIhd1lddkOl
	 4txRjPfDI7YPrK90JqgK0D+2w6YBVcLOKNkgUQD1biNzrp3AApX/eweUNIYHMx1GxJsU+
	 TYoqPxe4vWjKbvKV7Nnb6v31s45UtwWLeZ+aOs1gslvpRZ0tlrOafaqF0lof9MjdkFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g22svzPRqptyCojVb/SwWWc/F/Wuf76FtWGwoA6cXL0=;
	b=NFcjXetU1wNlXiGtNbrQOFFUdYIU2c33bXzWXystvpezs6/JzrGitUCPXTOeGMtsRp3E
	 1LWUHpyN1aWvuYALt2iqYH+bmQHQR4DuNqW+rdcPkkUXuXBYqcOlYiVgDEWkPtVlrosg/
	 MQgwvCg6pNhWERxs58am+I/ZkvCCrWclA5VZv9UgkplFDlj2GrDNpvkciqIo5w35Hoouz
	 lDJWQ5/7pLL24hj34/uGgSRJk8X3961wKxeDG4vIp1FraTrzsBgpIgjc4Rlyiu97NqXza
	 TIDs3iNjFeou2aWbtR/vCvyrO+Q/5ZtLmvpwuZHy950xv0D93ht7RXxLIXAM7g8uE0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XJ3m/Y+V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE27C606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJ3m/Y+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 301451F00936;
	Sun, 13 Dec 2026 22:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797200386;
	bh=g22svzPRqptyCojVb/SwWWc/F/Wuf76FtWGwoA6cXL0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XJ3m/Y+Vd2jPkUPT/nNQP9XYuMQvJnMTjG9rCdyk0sDjUeNc9SkwRmkpY10I7KpIw
	 h5yB2l7UECC5NMasyT+PyvJjaZFglHpCziQzxkYEUTCIXUEPSFQZDRx6Vdu9TFDF1z
	 8pXiCwAvB/kRa0JAYS2e1JHokvU5MDXXDp5HJXzsiE9RVi3IqaQGFqpbnbo+/IHWqa
	 5qwP6MYEcnput8vTcvzsnNwaxT97Hyj2azqvQHP5tVFLlx5pNNM686iiZFrBctArv8
	 zrBj7ZMUc8UwP0jgSBpLdHKR8QoPxQv36PlsTJwiSY07/0riCpBXX20BFuG0sZESyc
	 4zHYEQONQMjXQ==
Message-ID: <sashiko-outbox-267349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: reparent the DSI link clocks at
 runtime
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213220821.14011-1-zy349931@163.com>
References: <20261213220821.14011-1-zy349931@163.com>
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
Date: Sun, 13 Dec 2026 22:19:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: DSI link clocks left unreparented on
  SM8550/SM8650/SAR2130P
- [Medium] arm64: dts: qcom: DSI nodes violate dsi-controller-main.yaml
  DT binding
- [Medium] arm64: dts: qcom: dropping assigned-clock-parents breaks DT
  ABI compatibility
--

commit 95fb9c6a6c3c54142b5cde641712e7a8b3c92a93
Author: Yong Zhang <zy349931@163.com>

arm64: dts: qcom: reparent the DSI link clocks at runtime

This commit removes assigned-clocks and assigned-clock-parents from the
mdss_dsi0 and mdss_dsi1 nodes on SAR2130P, SM8550, and SM8650 (including
the slave override in sm8650-ayaneo-pocket-s2.dts) and adds the PHY PLL
and DISPCC RCG clocks to those nodes instead.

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
Does this break dtbs_check against
Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml?

qcom,sar2130p-dsi-ctrl, qcom,sm8550-dsi-ctrl, and qcom,sm8650-dsi-ctrl
still match the schema branch requiring exactly 6 clocks (byte,
byte_intf, pixel, core, iface, bus) along with assigned-clocks and
assigned-clock-parents.  No branch in dsi-controller-main.yaml accepts
this 10-clock form, so make dtbs_check fails across all affected
SAR2130P, SM8550, and SM8650 device trees.

> =20
>  				power-domains =3D <&rpmhpd RPMHPD_MMCX>;
> =20
> -				assigned-clocks =3D <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> -						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
> -				assigned-clock-parents =3D <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> -							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;

[Severity: High]
Does removing assigned-clocks and assigned-clock-parents leave the DISPCC
byte and pixel RCGs unreparented on SAR2130P, SM8550, and SM8650?

In drivers/gpu/drm/msm/dsi/dsi_cfg.c, dsi_cfg_handlers still binds
MSM_DSI_6G_VER_MINOR_V2_7_0 (SM8550 and SAR2130P) and
MSM_DSI_6G_VER_MINOR_V2_8_0 (SM8650) to msm_dsi_6g_v2_host_ops rather
than msm_dsi_6g_v2_9_host_ops.  Neither dsi_clk_init_6g_v2() nor
dsi_link_clk_set_rate_6g() requests the four new clocks or calls
clk_set_parent(), contradicting the commit message's claim that the RCGs
are reparented at runtime.

On a cold boot without bootloader display setup (or on bonded dual-DSI
slave mdss_dsi1 in sm8650-ayaneo-pocket-s2.dts), the DISPCC pixel RCGs
remain parented to bi_tcxo (19.2 MHz).  Because clk_pixel_determine_rate()
only evaluates the current parent, clk_set_rate() on pixel_clk returns
-EINVAL and aborts msm_dsi_host_power_on(), breaking DSI display
bring-up.

[Severity: Medium]
Even once runtime reparenting is added to drm/msm/dsi, does dropping
assigned-clocks and assigned-clock-parents break DT ABI backwards
compatibility?

SAR2130P, SM8550, and SM8650 are already-shipped platforms whose existing
kernels rely on those properties (including the mdss_dsi1 slave override
in sm8650-ayaneo-pocket-s2.dts) to parent the DSI link RCGs.  Appending
the four new named clocks is backwards-compatible because drivers look up
clocks by name, whereas removing assigned-clocks and
assigned-clock-parents breaks DSI output whenever a newer DTB is booted
with an older kernel, and this ABI break is not noted in the commit
message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213220821.1401=
1-1-zy349931@163.com?part=3D1
