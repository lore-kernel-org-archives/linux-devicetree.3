Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943788;
	b=anD6ZMOzF/Q4+hUl34xgQHB/JaHR/QhVC2mTFcXDRp+XPwSWhva1MKbUGfli5p20yDGw
	 Pheafj3cwJKubTeQoz1n6AYr/ZLnXB02UdysR6yJC8Uq9cyCjWwBX5GohLb/MKPnz44ei
	 p7EmpGamMe73BKP1AJ0oHesukhxQHYnUIq/6xu04zBUgQ1uzPFhc/UwmrYse9ji+MECNT
	 xaVioQ9i7PDBWsJi97Yl4DDzMLyioUxak69xRqDbWcLdwRIcgmJzGwDxEyk7sEiWAEwmS
	 njoOFGRte2ol4uvKpf3+FuS1aM/SsziOdGgOIf58uS6uIuIkRsqmW6yBO91QA3GSx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E2tsiL0lLSay6Vv0pAlZyjD5Bk9Ge9oi4krHBeSuwt0=;
	b=roQYSEkt3JoydixQB9MWVwVr59lS7lg1ZSwavFEF/ISqiFemSWLuZBsKW6Gg834QB1vw
	 UfvsrMRhO0+Hu/cDHsUYO2C6joK0ghtPjODVWYSxOKIWc7lYeMr8kHGz2aijjt1c85/Bf
	 dJDzURuT1zzPCyVWq677+LfJKRkJ3uLimAlXn1bL7uWZpAyfmC4C6VxnZFP4pR/XmD5+n
	 YxBHmOZqiy12mHL86nhbpcQkFEM/WCP+I4JPpAoLwYSyzctHOJIpgTA9A0GlZw/Z5CIBE
	 EEaYV/55dJB1iPd/7/uVWtgRrVgljxn6mlBP8a0YcVu+aOc/yzI5Gyq5Zgogt6FbnVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEFpkzb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4873D606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEFpkzb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A3DF1F000D9;
	Tue, 22 Dec 2026 12:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943787;
	bh=E2tsiL0lLSay6Vv0pAlZyjD5Bk9Ge9oi4krHBeSuwt0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEFpkzb02Vt8ZlMHkSyGwq5WY1YNrUmYyd8Qq6mAUkLSSdjGKhJUFSAlUFFl99W9i
	 hTaMtrciiYTwNBUhMPS3B7l4odOni1ziLyUa431ycK/27rtV5iIpnuNahgIiqdc2DI
	 YiOWSx5OCJvqQCew5qn9DAdkmwMEVG5gwDK/gHkrvZagBzBR1gpjhcR6bw16fZC8Sr
	 OvXyO+EvBmoFS46qc5nzxF7oLoYWrjNt3nENjo6tZ3Dbnarz+nrMlSd2HJHt2ZzUsW
	 4KFt+TEWQKxJr+NNRkTSMhS3mJUosJrPhz1mp6y3+SpQBb0xutPKEAjS0whaJIcFdY
	 37QfwgkiFGt+A==
Message-ID: <sashiko-outbox-284307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 02/05] arm64: dts: rockchip: rk356x: Add the NPU and
 its IOMMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222123354.89289-3-midgy971@gmail.com>
References: <20261222123354.89289-1-midgy971@gmail.com>
 <20261222123354.89289-3-midgy971@gmail.com>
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
Date: Tue, 22 Dec 2026 12:49:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: assigning CLK_NPU clobbers PVTPLL mux
  on probe
--

commit 30cc225a89c0a09234a7a6476b3e9e2579009b2e
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU

This commit adds the NPU and IOMMU device tree nodes to rk3568.dtsi and
the NPU power-domain node to rk356x-base.dtsi.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 2f42bf26fd9bf..94ee0c6f757ad 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -8,6 +8,44 @@
[ ... ]
> +	rknn_core_0: npu@fde40000 {
> +		compatible =3D "rockchip,rk3568-rknn-core";
[ ... ]
> +		clocks =3D <&cru ACLK_NPU>, <&cru HCLK_NPU>,
> +			 <&scmi_clk SCMI_CLK_NPU>, <&cru PCLK_NPU_PRE>;
> +		clock-names =3D "aclk", "hclk", "npu", "pclk";
> +		assigned-clocks =3D <&cru CLK_NPU>, <&scmi_clk SCMI_CLK_NPU>;
> +		assigned-clock-rates =3D <200000000>, <200000000>;

[Severity: Medium]
Can assigning CLK_NPU before SCMI_CLK_NPU still leave the NPU clocked off
the CRU divider instead of PVTPLL?

In clk-rk3568.c, CLK_NPU is a writable mux on RK3568_CLKSEL_CON(7) bit 15
whose npu_pvtpll_out parent is not registered in CCF.  When firmware has
selected PVTPLL, CLK_NPU is an orphan with rate 0, so __set_clk_rates()
reparents it onto clk_npu_pre_ndft and clears bit 15.

The following clk_set_rate() on SCMI_CLK_NPU returns early in
clk_core_set_rate_nolock() without calling scmi_clk_set_rate() whenever
its cached rate is already 200 MHz (such as at boot), leaving the NPU off
PVTPLL until a rate change to a different frequency.

Assigning <&cru CLK_NPU_SRC> instead of <&cru CLK_NPU> would set the
upstream CRU divider to 200 MHz without touching RK3568_CLKSEL_CON(7)
bit 15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222123354.8928=
9-1-midgy971@gmail.com?part=3D2
