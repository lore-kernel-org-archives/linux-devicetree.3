Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656129;
	b=VNBcHN9liahrUeq37e3agepzZs2merlaCnGT6W6bRcGWN0kP5ek73bcv5Arvt+4nyq2L
	 KkinEN4MxOgoVkN2Ugjpa5fJK8YAFQHdJpenWF6co8QjqkqIPP+Oqh4blNZRJctEX8/j3
	 fK73dxY4dRagXELXvRtxiv6puztYzkeKW0AuPYlpi9mwdsNjIxBigOEroa0xGO898E1Bu
	 D+xiQM32Df2u5LgB7/U3c9iGE6mj3q1vm3rHQmZSuu2cgeJfe4iC9cqOvrPlOIw1SJ8qO
	 xYBOfsQI/kIjx4nHxWJTGnbqyytAXXBMs/2E1Sx2I5rhVs5jVQEjqAQTi4LmdO4a8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fZfxtDrmwGZ7ETf8fPGz8cvwUkalGhWcfeTcqDA6PZ0=;
	b=LXv4NOyGQu287P+vW4P9xmFq2CCxj/qBsH9/OEaFCL85WCVEb9kZUq4aRRMdFv2nW/8D
	 jeAcaayNwAZcCHdc3w++slStdTVwRBWK+emT7EdlvzjhYhQYIpjzaakEHux+6FeBaCeSv
	 ubmKKuXsKcF9r+jIvNFjkhoSiZJPxBSLZnG2+Jn3KlaiQQgDwEsPvYKlQW7cDWbSWviM3
	 hoUVRoebbgwsyTwJkOh+chFNTb2BaYDjY8MsxVVGpCjeZBXCOvUB/XyIcukJei1Dx2Siv
	 SAjHERhuZu1ggUwzfhuTK7IuEpKv2JyeXpRXkSbguRXUmd6d1aRDSJSKdZrVZ3bmqnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRLFwP1u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E356606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRLFwP1u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1631F000D9;
	Sat, 19 Dec 2026 04:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656129;
	bh=fZfxtDrmwGZ7ETf8fPGz8cvwUkalGhWcfeTcqDA6PZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DRLFwP1uEYDRRVFKD5bduy1q5LjtzNiNjHZwusoySNTwbFOHh/YWyPGPRom5lHyaa
	 qRY43cqsjLby29FpYN72eO6CZXrvnupXjBcp4ktGYLyRSRpX7EELmJWoNvlRpYA/bQ
	 AznZIFdQcxcLrhwMRD5TN3QQx6A8tlVx4vnR9QeLTDQ8H0wXFdRYpa/BwslD/S+MNk
	 yR5Fl/Fb1thJIyBxr+KxxM9neaTXd0dd/5VJH1Hy7lgM50PM9Y9GcsNYfBSYECdVvM
	 /wpJmTudOkmsrbgIT2/S60SH8p4Esp9lCT6qq/OONlD8He/AnWs6qdrhNNqbS7L4DG
	 nReZhy/QqdDuw==
Message-ID: <sashiko-outbox-279023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 01/12] arm64: dts: qcom: ipq5210: Add nodes for
 multiple peripherals
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-08-dts-v10-1-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-1-bb55f6058f9b@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 04:55:28 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] arm64: dts: qcom: ipq5210: undefined PCIe interconnects and
  missing gcc ICC
- [Medium] arm64: dts: qcom: ipq5210: swapped pcie-mem and cpu-pcie
  interconnects
- [Medium] arm64: dts: qcom: ipq5210: missing ssphy_0 pipe clock in gcc
  clocks
- [Medium] arm64: dts: qcom: ipq5210: incomplete passive cooling in CPU
  thermal zones
- [Low] arm64: dts: qcom: ipq5210: undocumented qcom,ipq5210-tsens
  compatible
- [Low] arm64: dts: qcom: ipq5210: stale 816 MHz comment in cpu0-thermal
  map0
--

commit a5b76307f8cd0b0b39694bcdfa36d806ed888df9
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

arm64: dts: qcom: ipq5210: Add nodes for multiple peripherals

This commit adds base SoC peripheral nodes for USB, PCIe, QPIC NAND/BAM,
QFPROM, TSENS, thermal zones, and CPU OPP/cooling tables to ipq5210.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/=
qcom/ipq5210.dtsi
> index 0bd878629fdab..73e7056caaef7 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi

[ ... ]

> +		tsens: thermal-sensor@4a9000 {
> +			compatible =3D "qcom,ipq5210-tsens", "qcom,ipq5332-tsens";

[Severity: Low]
Does this fail dtbs_check against qcom-tsens.yaml?

Documentation/devicetree/bindings/thermal/qcom-tsens.yaml does not list
qcom,ipq5210-tsens, and only permits qcom,ipq5332-tsens as a single-element
compatible rather than a fallback in a two-element list.

[ ... ]

> @@ -171,8 +384,8 @@ gcc: clock-controller@1800000 {
>  			reg =3D <0x0 0x01800000 0x0 0x40000>;
>  			clocks =3D <&xo_board>,
>  				 <&sleep_clk>,
> -				 <0>,
> -				 <0>,
> +				 <&pcie0_phy>,
> +				 <&pcie1_phy>,
>  				 <0>,
>  				 <0>;
>  			#clock-cells =3D <1>;

[Severity: Medium]
Should the fifth entry in clocks be <&ssphy_0> instead of <0>?

Both qcom,ipq5210-gcc.yaml and gcc-ipq5210.c (DT_USB3_PHY0_CC_PIPE_CLK)
expect the USB3 PHY pipe clock at index 4.  Because gcc_usb0_pipe_clk_src
resolves its only parent strictly by that DT index, leaving it as <0> leaves
GCC_USB0_PIPE_CLK orphaned with a rate of 0 when ssphy_0 and usb3 are enabl=
ed.

[ ... ]

> +		pcie1: pcie@50000000 {
> +			compatible =3D "qcom,pcie-ipq5210", "qcom,pcie-ipq9574";

[ ... ]

> +			interconnects =3D <&gcc MASTER_CNOC_PCIE1 &gcc SLAVE_CNOC_PCIE1>,
> +					<&gcc MASTER_SNOC_PCIE1 &gcc SLAVE_SNOC_PCIE1>;
> +			interconnect-names =3D "pcie-mem", "cpu-pcie";

[Severity: High]
Does this break DTB compilation for ipq5210?

include/dt-bindings/interconnect/qcom,ipq5210.h only defines NSSNOC IDs
(MASTER_NSSNOC_PPE through SLAVE_NSSNOC_EIP), so the eight PCIe CNOC/SNOC
macros referenced in pcie1 and pcie0 are undefined and dtc fails to build.

In addition, the gcc node lacks #interconnect-cells =3D <1> and
gcc_ipq5210_desc in drivers/clk/qcom/gcc-ipq5210.c registers no icc_hws, so
qcom_pcie_icc_init() would fail or defer PCIe probing indefinitely even if
the macros were defined.

[Severity: Medium]
Are pcie-mem and cpu-pcie swapped in both pcie1 and pcie0?

In drivers/clk/qcom/gcc-ipq5210.c, the CNOC PCIe branch clocks are parented
to the AXI slave clock sources (cpu-pcie), while the SNOC branch clocks are
parented to the AXI master DMA clock sources (pcie-mem).

With them swapped, pcie-qcom clamps the SNOC DMA path to 1 KBps and disables
it via icc_disable(pcie->icc_cpu) during non-S2RAM suspend with an active
link.

[ ... ]

> +		cpu0-thermal {
> +			thermal-sensors =3D <&tsens 14>;
> +
> +			trips {
> +				cpu-critical {
> +					temperature =3D <115000>;
> +					hysteresis =3D <9000>;
> +					type =3D "critical";
> +				};
> +
> +				cpu0_thermal_alert: cpu-passive {
> +					temperature =3D <100000>;
> +					hysteresis =3D <9000>;
> +					type =3D "passive";
> +				};
> +			};
> +
> +			cooling-maps {
> +				map0 {
> +					trip =3D <&cpu0_thermal_alert>;
> +					/* Set maximum frequency as 816 MHz */
> +					cooling-device =3D <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +							 <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
> +							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
> +				};
> +			};
> +		};

[Severity: Low]
As reported by Konrad Dybcio on v4 [1], this comment says to cap the maximum
frequency at 816 MHz, which contradicts THERMAL_NO_LIMIT below.
thermal_bind_cdev_to_trip() maps THERMAL_NO_LIMIT to the full cooling state
range (0 to cdev->max_state) rather than pinning to 816 MHz.

> +		cpu1-thermal {
> +			thermal-sensors =3D <&tsens 15>;
> +
> +			trips {
> +				cpu-critical {
> +					temperature =3D <115000>;
> +					hysteresis =3D <9000>;
> +					type =3D "critical";
> +				};
> +
> +				cpu-passive {
> +					temperature =3D <100000>;
> +					hysteresis =3D <9000>;
> +					type =3D "passive";
> +				};
> +			};
> +		};

[Severity: Medium]
Should cpu0-thermal and cpu1-thermal set polling-delay-passive, and should
cpu1-thermal include a cooling-maps subnode?

Without polling-delay-passive, monitor_thermal_zone() schedules no periodic
polling.  Crossing the single 100 C passive trip on cpu0-thermal raises one
interrupt, so step_wise only steps down by one OPP (1416 MHz to 1200 MHz)
and never throttles further to 1008 MHz or 816 MHz before cpu-critical.

Separately, cpu1-thermal defines a 100 C passive trip without cooling-maps,
so crossing 100 C on TSENS sensor 15 applies no CPU throttling at all before
cpu-critical.

[1] https://lore.kernel.org/r/11f0df89-8bd5-41ed-85a3-b7164123f8f7@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-08-dts-v10=
-0-bb55f6058f9b@oss.qualcomm.com?part=3D1
