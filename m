Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655766;
	b=X/99xSPLnoWN5AhB0Q3ODIVuldL9Jg93gLbFgcjIXq+GurMe8KirLeVnppG0eyLCzEXn
	 ZZpIM8nnKiFkQ335nvHgq6mKNTr/YWDQxTkRYxWbhvW1Ocr66Od3q1a/vdWRX0CCqJbyE
	 Pgf/4qJiA+prV+/1ujgw5cXDK+4a9OE1gayklgGwev9fPFFnVynD+MlBEwayuw+8OuChp
	 Crv9XH9mvSibgIrFoayMf3sVm2xuzief9jNKGmpE4RcC5PMl/4qrbXR8jEmUEG+LnAbxb
	 GmMPJuIH8tAJtuem9wlWqMNZ4dYgMzk+tEsCwYmMQXXHrwIyz7mIGW12qExvbs4ARmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jMnEaTwoA+fcbZCqjj3BQuMne8pwxtkRGmVUx+0bTUU=;
	b=f+UGO2omoNLiaZn+4i5dW/OSL7/IXGQYUxxFJSq7IAKeJkiKrjd5r2urXFy3v4ZOSpcW
	 PZWctC1Q8qLTlNotJzjJtD4QW1cTNFBJaR810wj4X+haT4EUMhMDNTup7hd3gHBXnvxp+
	 ilMWpNGRQLjZ+lp6LH8kO3d0echkf917LyM98YQyPyKjuG0u9SHeVLfYZ7kZI1XnAomgQ
	 Hz04VyZMbJcbu6eQH0rsUZQkFPVnyx/BDwpKVmrIvwqyWYyHJrB0Ct/2W7cCAyR38llz5
	 PpvvxeUmk3ZdPA5vFuUC5MG47ic6tbRG9HYNTYiYn9+z7+MqRt/uG/6WNeJI5cf2A8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4VT+Amb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C50D606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4VT+Amb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4CA1F000D9;
	Sat, 19 Dec 2026 04:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655766;
	bh=jMnEaTwoA+fcbZCqjj3BQuMne8pwxtkRGmVUx+0bTUU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V4VT+AmbTrJL0tYgU21H7+T6drnUx4dO8PTjblos8eruZcfDY1gQWksvtobPM4PEX
	 Dsog5fOaDDeTWJdWg8Q3KbE8l2nDpjFQl6uqzuigo/pRkqLgjDeFJe9IL2I2mtIaek
	 MNbGURTh/XQpfJfwfK3ZOTYqvTdCDddHO0QNfUaeC0cUbct13MtP4XmHAkhCTMFV5x
	 Y2WZs6Z7JopdkDeeTpriAt4DuJfyO56KajUnncfWvkl+QbOH9ZDuh9Mf5rMkDLJv2k
	 9q6KbFe+OGf7yXfXMvObWh1iofjaHMmWTY4hEkSGyZEjfPySO65DZFsaiEwtqpMoJT
	 hEfYbWbjAgiIw==
Message-ID: <sashiko-outbox-279010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 02/12] arm64: dts: qcom: ipq5210: Introduce RDP504
 common DT file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varadarajan Narayanan" <varadarajan.narayanan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219-08-dts-v10-2-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
 <20261219-08-dts-v10-2-bb55f6058f9b@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 04:49:25 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] arm64: dts: qcom: ipq5210: PCIe probe fails due to missing gcc
  ICC provider
- [High] arm64: dts: qcom: ipq5210: undefined PCIe ICC macros break DTB
  compilation
- [Medium] arm64: dts: qcom: ipq5210: unwired ssphy_0 pipe clock orphans
  USB pipe clk
- [Low] arm64: dts: qcom: commit message contradicts diff on QPIC BAM
  and file rename
--

commit 4b60716c2b28da9b6a6da29fec1233f5cef286c3
Author: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

arm64: dts: qcom: ipq5210: Introduce RDP504 common DT file

This commit factors common IPQ5210 RDP504 board nodes into a new
ipq5210-rdp504-common.dtsi file and adds USB, PCIe, and QPIC SPI NAND
descriptions for the board.

> Rename ipq5210-rdp504.dts as ipq5210-rdp504-common.dtsi
> and include it in variant specific DTS file.
>
> Describe the fixed USB regulators, PCIe reset GPIOs, QPIC SPI NAND flash
> and required pinctrl states. Enable QPIC BAM, USB and PCIe for the board.

[Severity: Low]
Does this description match the diff?  ipq5210-rdp504.dts is kept in place
rather than renamed, and qpic_bam is already enabled in ipq5210.dtsi; the
only qpic_bam change in this patch disables it in ipq5210-rdp504.dts.

> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/a=
rm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> new file mode 100644
> index 0000000000000..d8b6a8e412d70
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> @@ -0,0 +1,231 @@

[ ... ]

> +#include "ipq5210.dtsi"

[Severity: High]
Does compiling ipq5210-rdp504.dtb fail due to undefined PCIe interconnect
macros in ipq5210.dtsi?

pcie0 and pcie1 in arch/arm64/boot/dts/qcom/ipq5210.dtsi reference
MASTER_CNOC_PCIE0/1, SLAVE_CNOC_PCIE0/1, MASTER_SNOC_PCIE0/1, and
SLAVE_SNOC_PCIE0/1, but include/dt-bindings/interconnect/qcom,ipq5210.h
only defines MASTER_NSSNOC_* and SLAVE_NSSNOC_* IDs, leaving those tokens
unexpanded for dtc.

In addition, pcie0 and pcie1 list the CNOC interconnect pair before SNOC,
which is reversed relative to interconnect-names =3D "pcie-mem", "cpu-pcie"
(compare ipq5424.dtsi and ipq9650.dtsi).

[ ... ]

> +&pcie0 {
> +	pinctrl-0 =3D <&pcie0_default_state>;
> +	pinctrl-names =3D "default";
> +
> +	status =3D "okay";
> +};

[Severity: High]
Will qcom_pcie_probe() fail for both pcie0 and pcie1 because gcc has no
interconnect provider?

Neither pcie0 nor pcie1 defines operating-points-v2, so qcom_pcie_probe()
calls qcom_pcie_icc_init() -> devm_of_icc_get() -> of_icc_get_by_index()
on the &gcc interconnects in ipq5210.dtsi.  Because gcc omits
#interconnect-cells, of_parse_phandle_with_args() fails with -EINVAL and
aborts probe.

Even with #interconnect-cells =3D <1>, gcc_ipq5210_desc in
drivers/clk/qcom/gcc-ipq5210.c does not populate icc_hws or num_icc_hws,
so probe would defer indefinitely with -EPROBE_DEFER.

[ ... ]

> +&ssphy_0 {
> +	vdda-pll-supply =3D <&vreg_misc_1p8>;
> +	vdda-phy-supply =3D <&vreg_misc_0p925>;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Does enabling ssphy_0 and usb3 leave gcc_usb0_pipe_clk_src and
gcc_usb0_pipe_clk permanently orphaned?

In drivers/clk/qcom/gcc-ipq5210.c, gcc_usb0_pipe_clk_src specifies DT
index DT_USB3_PHY0_CC_PIPE_CLK (index 4) as its sole parent with no
fallback name, but gcc in ipq5210.dtsi leaves index 4 of clocks as <0>
instead of <&ssphy_0>.  As a result, gcc_usb0_pipe_clk_src and
gcc_usb0_pipe_clk remain orphaned with a NULL parent and 0 Hz rate instead
of 125 MHz, and usb0_pipe_clk is never prepared or enabled as their
parent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-08-dts-v10=
-0-bb55f6058f9b@oss.qualcomm.com?part=3D2
