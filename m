Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856394;
	b=Dr8iOvMjD4U2+grR+YTKwMRtN8Si/lcuRnTuHRFmOXmClxIhY7+AbKYnIaLijWueNYL6
	 vZzlfWt0RIihJoSUVmx4/h/LXcU+FoHd+/WV60RTr1dvZfQ3AhzPhwxm3SUpH9L/PZ7TB
	 PRG8CK/wRAZzyn3DgeRY6e3aPA9RRFcLclAW6quLxT5pgj9hw+9YPt4Ug8im8uonlYD5j
	 YLeT/1u5DXwuB+BRnlMfuolovBbLQQXLAdvelwioy0x1mflvsK+MAvmSBkP3ISa9sHU3G
	 46ni+0zMQz/hviNHyDlogSkPsxMnE2DFU7HDJ+x3J5yBzh3tBVHm8HGmf4yec/vq4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856394;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JBrCJB6SLUHBmLPAzird/gzlayRIVrwhpmzHdVKS5wM=;
	b=oTG56p4yJD6DJwbEmIJAqjAu2HjsVW9ejbsaitRTCQbJEHYJ0GpqZctfGQZ+BTW69SWE
	 jMEBn/lrOLjLIox5rWYcMQsttZZjp/Or2Rgs7NIMeTPnn8YLxcW6KPJ75HseRfCTtASEy
	 Iq3rt59bYoJlORki9gubvllS8DnHM9nACqa7zao67YrNRroW8CFvKLTvuDDxwST15efZO
	 2ETQnXJVuaHxQr+Ip+qd1kajTjUE1f6qcNazu4ftoLGItaomiWbVswEN2MIguzjnf2NRI
	 8kfIRv4KPiEMoWfppW2zqFp9DfjOn1n5AYC8FmUJoB1Px3UY+prZ2nApP71CfQ1M93A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJ1e8IRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAFC5606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 12:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJ1e8IRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37B9E1F000D9;
	Mon, 21 Dec 2026 12:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856394;
	bh=JBrCJB6SLUHBmLPAzird/gzlayRIVrwhpmzHdVKS5wM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oJ1e8IRhipFZgBwvbeCbeJfudk4Dohh0uaC7eYL7NgBrY7dHtItF4KzwSG0sIWrp/
	 e8eglbDnl8keAXDgDrlFZd+lNGId06ekNsVqmg4deOrwpezNAE+oVKIIIassODK/uB
	 ttRr/IokAEHmt7IgC/xxiqBFSKPVeubhaMlRIm8Z+VAxqb8goI9GfumKrM85lbftnn
	 EwqI3pnUHeqt/pD0/W0EIUVa5RZqKrNqO6sXIX7sedVICzPUNN3iwdB5eDmIXvZR6o
	 uyrCBWRiMBfAkbVCzeHaM6mwKkMJCQSVVsz8mQEjNkz4MgCHX5y2PEyWOdlJTSFFfT
	 AtiJjBNa3JWjA==
Message-ID: <sashiko-outbox-281624@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 02/05] arm64: dts: rockchip: rk356x: Add the NPU and
 its IOMMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221115714.99826-3-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
 <20261221115714.99826-3-midgy971@gmail.com>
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
Date: Mon, 21 Dec 2026 12:33:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: rockchip: assigning CLK_NPU clobbers PVTPLL mux
  on probe
- [Medium] arm64: dts: rockchip: pd_npu in rk356x-base contradicts
  rk3568-only NPU
--

commit 71b157d907695409ccfdc683eda7e90b100455dc
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU

This commit adds the disabled NPU and IOMMU device nodes to rk3568.dtsi
and adds the RK3568_PD_NPU power domain to rk356x-base.dtsi.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 2f42bf26fd9bf..1801202f95811 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -8,6 +8,36 @@
>  / {
>  	compatible =3D "rockchip,rk3568";
> =20
> +	rknn_core_0: npu@fde40000 {
> +		compatible =3D "rockchip,rk3568-rknn-core";
[ ... ]
> +		assigned-clocks =3D <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
> +		assigned-clock-rates =3D <200000000>, <200000000>;

[Severity: Medium]
Can assigning CLK_NPU here leave the NPU reparented away from PVTPLL even
when listed before SCMI_CLK_NPU?

In drivers/clk/rockchip/clk-rk3568.c, CLK_NPU is a writable mux over
clk_npu_pre_ndft and the unregistered npu_pvtpll_out.  When
__set_clk_rates() sets CLK_NPU to 200 MHz, clk_mux_determine_rate_flags()
skips the NULL npu_pvtpll_out parent and switches the mux off PVTPLL.

Then clk_core_set_rate_nolock() on SCMI_CLK_NPU returns early without
calling scmi_clk_set_rate() whenever firmware already reports 200 MHz,
leaving the NPU clocked off the CRU divider instead of PVTPLL until a
later change to a different rate.

Assigning CLK_NPU_SRC instead of CLK_NPU would configure the CRU divider
without touching the PVTPLL mux bit.

[ ... ]

> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/b=
oot/dts/rockchip/rk356x-base.dtsi
> index 1a4562df20ee5..76ffb110b52fa 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> @@ -512,6 +512,15 @@ power-domain@RK3568_PD_GPU {
>  				#power-domain-cells =3D <0>;
>  			};
> =20
> +			/* These power domains are grouped by VD_NPU */
> +			pd_npu: power-domain@RK3568_PD_NPU {
> +				reg =3D <RK3568_PD_NPU>;
> +				clocks =3D <&cru ACLK_NPU_PRE>,
> +					 <&cru HCLK_NPU_PRE>,
> +					 <&cru PCLK_NPU_PRE>;
> +				#power-domain-cells =3D <0>;
> +			};

[Severity: Medium]
Should pd_npu be placed under &power in rk3568.dtsi rather than in
rk356x-base.dtsi?

Unlike the disabled device nodes in rk3568.dtsi, pd_npu is active and
inherited by rk3566-base.dtsi.  Since RK3568_PD_NPU has need_regulator
set in drivers/pmdomain/rockchip/pm-domains.c, rockchip_pm_domain_probe()
powers it off at boot on every RK3566 and NPU-less RK3566T board.

This contradicts the commit message's rationale for keeping NPU nodes
out of rk356x-base.dtsi, where RK3568_PD_PIPE already uses a per-SoC
&power override in rk3568.dtsi.

The commit message is also inaccurate in claiming that RK3562 and RK3566
share rk356x-base.dtsi and have no NPU: rk3562.dtsi does not include
rk356x-base.dtsi, and standard RK3566 has an NPU (only RK3566T does not).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221115714.9982=
6-1-midgy971@gmail.com?part=3D2
