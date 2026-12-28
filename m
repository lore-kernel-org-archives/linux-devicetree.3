Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459513;
	b=gdMuUCnZvS+0dsFkVK4dtEQGxtJxYz+32HrevTlFsTnti5LcAlm1zX+GGE7K5oDHFchV
	 rFgSqSjCNZMg/JxV5JyThD9+l/HHDqCahLfjboAx7DMUZIEZhW6SGKd6pdDFhrgdKFAAf
	 4JeENQO1uqgRaF7hZL/vpHzemzOD7oLl4jd2eaiNgk/LkWGCIldtqPGrjcFfiTwT61CxA
	 QrICsdjoDtN44gIQtUogWU98LtEbhdTpybyx0wY0QzigE+iERNZkFPW/d0gpODtprw163
	 57D+4+OqIOR25rt12aKhDCKZUkfGbRnGQ4X7eZSsEFq3wqI0yw5U+EL43cszUJHIpgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o3Uj3HHcy95Hepo7H//hoQiZZ5Ucvz4LVeiZKs9PO4M=;
	b=JYkvgSEmObC4bE5D2r1XYACccmQySiMHti5lPZfLju1s5edBsi+BzphmdqLb1u7XHTQ1
	 5jJ7k9zlcReU6cmPdbxSCCZYkZnX43ol80Ctpt0eKIWFdpCIyaMGicu12g1n3FzZdB3+3
	 mMpMqG3iZZDLMcDEsNyNU7t9SCWYSFuBOccmcJy43mgu7TWtw7eS/36mWssn5DlcWx4Jr
	 rMa7m6gl7wW9yeCTTA9zh+Wdj2TZTgKk9AQvuMbYLxSbg3jrtn02nEqlTH2csQc+RNHKI
	 AMKWc+/57oUHumOkVEAGdeV0aEdkSNhLooOeTNgIQF7nChdP1otGbBENbkEj6Vo9+LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jH/q9bip";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2290606A690
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jH/q9bip
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156511F000DC;
	Mon, 28 Dec 2026 12:05:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459513;
	bh=o3Uj3HHcy95Hepo7H//hoQiZZ5Ucvz4LVeiZKs9PO4M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jH/q9bipDHKSxGSWJoCAT248J3rokoKcXr5JaJxKnfcDmSz9QCRFilFCUsU0RKALd
	 z74SKLR/E+ka+gX9Gy897U101PkowJ/zzT6o+cXKfRD4ywbja2Z8Xrjw5EDhPXcnl6
	 2iZvJ7lDkABrmld7Bl4x22u2uCzxKhE0+Y5i1KC0ON0Y8n5PmarkNXqDngPHU27Z0a
	 9OE5qGlA7LmM4Y3KDFQX2zo3uytU63whRPUzwKcxBVPPru4hq3TF51nEIiSerGy7RT
	 7WiWPu/wV6CMjaGTEuqwUrL3iKO/IizeHfixY+o7vf2LFmzdVS8j6eTWXFKX3JJBz2
	 VMC7259mtsAmw==
Message-ID: <sashiko-outbox-290350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: xilinx: Route Versal NET SMMU interrupts
 via the CSR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanna Kumar T S M" <ptsm@linux.microsoft.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228115812.1124767-1-ptsm@linux.microsoft.com>
References: <20261228115812.1124767-1-ptsm@linux.microsoft.com>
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
Date: Mon, 28 Dec 2026 12:05:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: xilinx: smmu_irq_csr dependency breaks default
  arm64 SMMU boot
--

commit 2a3481ef1b1cbbbbaecc9d83a73d244c1e7a761c
Author: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

arm64: dts: xilinx: Route Versal NET SMMU interrupts via the CSR

This commit adds the Versal NET SMMU CSR interrupt controller node and
reparents the SMMUv3 eventq, gerror, and priq interrupts through it
instead of using the combined GIC SPI directly.

> diff --git a/arch/arm64/boot/dts/xilinx/versal-net.dtsi b/arch/arm64/boot=
/dts/xilinx/versal-net.dtsi
> index 09717d120f018..adf86fd3f2561 100644
> --- a/arch/arm64/boot/dts/xilinx/versal-net.dtsi
> +++ b/arch/arm64/boot/dts/xilinx/versal-net.dtsi

[ ... ]

> @@ -1000,13 +1003,25 @@ serial1: serial@f1930000 {
>  			clock-names =3D "uartclk", "apb_pclk";
>  		};
> =20
> +		/* CSR interrupt controller: one GIC SPI in, demuxed children out */
> +		smmu_irq_csr: interrupt-controller@eca10000 {
> +			compatible =3D "xlnx,versal-net-smmu-csr";
> +			reg =3D <0 0xeca10000 0 0x1000>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <1>;		/* single cell =3D child ID */
> +			interrupt-parent =3D <&gic>;
> +			interrupts =3D <GIC_SPI 169 IRQ_TYPE_LEVEL_HIGH>;
> +		};
> +
>  		smmu: iommu@ec000000 {
>  			compatible =3D "arm,smmu-v3";
>  			status =3D "disabled";
>  			reg =3D <0 0xec000000 0 0x40000>;
>  			#iommu-cells =3D <1>;
> -			interrupt-names =3D "combined";
> -			interrupts =3D <0 169 4>;
> +			/* Route SMMUv3 interrupts through the CSR instead of straight to GIC=
 */
> +			interrupt-parent =3D <&smmu_irq_csr>;
> +			interrupt-names =3D "eventq", "gerror", "priq";
> +			interrupts =3D <0>, <2>, <3>;
>  			dma-coherent;
>  		};

[Severity: High]
Does reparenting smmu interrupts to smmu_irq_csr break boot on arm64
defconfig and existing ARCH_ZYNQMP kernels?

CONFIG_IRQCHIP_XILINX_SMMU_CSR in drivers/irqchip/Kconfig has no default,
is not selected by ARCH_ZYNQMP, and is not enabled in
arch/arm64/configs/defconfig (which enables CONFIG_ARCH_ZYNQMP and
CONFIG_ARM_SMMU_V3).

Without that driver, smmu_irq_csr has no irq_domain and fw_devlink stalls
probing of smmu and its IOMMU consumers (gem1, ospi, and sdhci1 on
versal-net-vn-x-b2197-01-revA.dts) until deferred_probe_timeout expires.

Once arm_smmu_device_probe() runs, platform_get_irq_byname_optional()
returns -EPROBE_DEFER and is ignored, leaving SMMUv3 with no wired
eventq, gerror, or priq interrupts.

Should CONFIG_IRQCHIP_XILINX_SMMU_CSR default to ARCH_ZYNQMP (or be
enabled in arch/arm64/configs/defconfig) before routing smmu interrupts
through smmu_irq_csr?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228115812.1124=
767-1-ptsm@linux.microsoft.com?part=3D1
