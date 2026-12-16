Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416013;
	b=MgIcmfSRO3PFSAJ6yGh2Ng6qHNkB487v9iLb1yoSs3AnKv4mr02IJFW65VsYYeCnu7nE
	 u1+T3hCS3VlEEp8BNzXYqcE4MPjU8Ri8qYAGRUiDtnuzx/uwIb+CgaRS/+uhjctiTfoTB
	 T7bTD/whBmvZ5/M4giHpG2Z2V6HlLRR3Nd9t78b9jvD0J+MsVhPjfHWX9CxgRlUVMdJT3
	 cxbhGSTH/5sAJRmEBRsqj4dPEuZroGYB3ZbER2f0WCaHT9WNueOy3zcaxhBrRqCngOtYs
	 nxPh4B/PMgJzFIF6WYqjsHpRx4PTK3vE9IBTaOKPY8Dcv4sRwkbdLrB1SVFCmspCSmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kPX+t3qqrL9/Qpj3s+eL0YZKDdcpOxxHQZcuFFgwHo8=;
	b=Hazi1mjhuSxgquzvaO7cjRgrCPyMOkaFsw/mEnbmRH2Fgs4bPOirQGPSd0x1t3oV20A+
	 CooqZrEjQCD5Pk04bwqwNMBlvuxOc8XVq2hhiRdthYpWPJIBjdaslmwU5TPwH1t/INPdX
	 YfKwXKN86hnGDRtVI6XFhqFNY7ijJP8ILp+GrL/J4AYINUczWWWTwwyss+uYb0bJbikGF
	 JUYj9pSxX4ooymsjK2db3CA8sANbt1pcdIee6vFN7gSg6yzOasaYZ2PxfOz3e46DM5pPi
	 KWE52UYx/yFana4xVGOJBWvIDff+2PYBjztOXyhHdEHp2YzLZBfKH8uMRaWAFzEnxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMz+phjY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD7D60A2603
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HMz+phjY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F48C1F00936;
	Wed, 16 Dec 2026 10:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416013;
	bh=kPX+t3qqrL9/Qpj3s+eL0YZKDdcpOxxHQZcuFFgwHo8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HMz+phjY9YEKcarZgpqZuhYd2twqfpxQBWNYRhGnE0oSJTy7/q+6EbAQHcPtVaBgg
	 SDvMF6xj7iZx+6fcLHIJHMrojrzWypkB+VvqMKvicfI+YwkSR5NpBkG8RcLS3UQrfB
	 TwktpGyAc0Rsscv+GWuLozcjPvboMPJAlwZb/wvHquo+XqwSQuIOFTbO5WFKutaPQg
	 NZj9Gfu8RIhmix+XLtIzCqdlBhRMe5GzFqv4S46UdWB66Iqe3EwmzI8KWDnt0elKad
	 WPJczGJRbAM6hQ1nUWIGuK9a8g4FcSqj/+9IpS9Aj38kQfnlPciQHvpqilCEW7Izuv
	 L6CT95J6IohdA==
Message-ID: <sashiko-outbox-272720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/13] arm64: dts: rockchip: rk356x: Add the NPU and its
 IOMMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-3-midgy971@gmail.com>
References: <20261216095343.2504526-3-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 10:13:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: rk356x NPU assigned-clocks clobbers
  SCMI CLK_NPU
--

commit ada1080b733688ecd6d168cdd3526da9422d415e
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU

This commit adds the NPU power domain, NPU core, and NPU IOMMU device tree
nodes to the RK356x base dtsi.

> diff --git a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi b/arch/arm64/b=
oot/dts/rockchip/rk356x-base.dtsi
> index 1a4562df20ee5..c366f9cd11811 100644
> --- a/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk356x-base.dtsi

[ ... ]

> @@ -572,6 +581,36 @@ power-domain@RK3568_PD_RKVENC {
>  		};
>  	};
> =20
> +	rknn_core_0: npu@fde40000 {
> +		compatible =3D "rockchip,rk3568-rknn-core";
> +		reg =3D <0x0 0xfde40000 0x0 0x1000>,
> +		      <0x0 0xfde41000 0x0 0x1000>,
> +		      <0x0 0xfde43000 0x0 0x1000>;
> +		reg-names =3D "pc", "cna", "core";
> +		interrupts =3D <GIC_SPI 151 IRQ_TYPE_LEVEL_HIGH>;
> +		clocks =3D <&cru ACLK_NPU>, <&cru HCLK_NPU>,
> +			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
> +		clock-names =3D "aclk", "hclk", "npu", "pclk";
> +		assigned-clocks =3D <&scmi_clk SCMI_CLK_NPU>, <&cru CLK_NPU>;
> +		assigned-clock-rates =3D <200000000>, <200000000>;

[Severity: Medium]
Does assigning CLK_NPU after SCMI_CLK_NPU clobber the clock configuration
that SCMI firmware just applied?

__set_clk_rates() applies assigned-clock-rates in order, so clk_set_rate()
runs on SCMI_CLK_NPU and then on CRU CLK_NPU.  In clk-rk3568.c, CLK_NPU is
the top-level mux on RK3568_CLKSEL_CON(7) between clk_npu_pre_ndft (from
CLK_NPU_SRC) and the unregistered npu_pvtpll_out, not a separate AXI clock.

Unlike CLK_GPU_SRC and CLK_GPU_PRE_MUX, which are marked read-only so Linux
does not fight SCMI_CLK_GPU, CLK_NPU, CLK_NPU_PRE_NDFT, and CLK_NPU_SRC are
writable with CLK_SET_RATE_PARENT.

Because CCF caches CLK_NPU's boot rate and does not re-read the register
after SCMI_CLK_NPU runs, clk_mux_determine_rate_flags() skips npu_pvtpll_out
and writes RK3568_CLKSEL_CON(7) directly.  This overwrites SCMI's mux and
divider settings and can reparent CLK_NPU away from its PVTPLL parent.

Should CLK_NPU be dropped from assigned-clocks (or placed before
SCMI_CLK_NPU if it is only intended as a fallback)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D2
