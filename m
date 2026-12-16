Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430075;
	b=0XiP0S1ylzGbczvwVFMJaimn2/2gkzefgQ+Y7MzHotEzSCI/9pAZoke78OOW/5bLSjil
	 qDwGn4rNkfKDWpuAVYynYc9fLudnRtySSq8VM6ZFSgaR9xMHwjVyN9D/44NN0PP/b8SdM
	 vi/9BCfBO75n/VH/VSQ1dz8eKfU9TW+PAXA/FRh7qWHOWnk0ID1tjqE34sQXlkslplRtW
	 MF4CO2QR19pNH4aQTQkIT4ZXU86vAp3QJgZbqfGD6mSt9h0kDOdrN8kpBTaHc8jiJMLir
	 UzyXOO19/Z+e9mvpwTlI2FWPJ/FT1lHhwAadHCbkflTvi9s1bJpgRwNT0AG9QUOoUJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430075;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lLhcdKJWWcRFnsaZaQhLGWVr7gfnWy1pLnbXfQDf3Dc=;
	b=Ak1gwENknYppM+I8JW4I0cR38yx1qQol6h+0FwwhagG5cfUvsiQqThS+DIYwJpeMMPdH
	 O5FClBacf9/dt8Euf2oTfUle9FhvMjG3/7OTHJ0t6kCOC3VVtnaEapKxBZDcQROWN+X7u
	 3liqH08+K284p0dgUe/8N5T8h4/AkJPNMOEUXo+gP2bI9mhUCxg+A2tR1xiqQxyn/z2CR
	 pIEJEfFfxrqAfNO5b9LfJYbJGdciSd84KvJXoGdsicA+Af974ref7oufaAhOQlhoC3PX+
	 x0doIJOTc+vGOsnzrPmoaSwUAGZ3213LL75VlK/VI7aEl/tT+d/KORp0lPR/OcPrvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJvED3m0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7E7606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJvED3m0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFC361F00936;
	Wed, 16 Dec 2026 14:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797430074;
	bh=lLhcdKJWWcRFnsaZaQhLGWVr7gfnWy1pLnbXfQDf3Dc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YJvED3m0lu7hAwkJvdL9em0Mv8gIt5BHw7hJRARrosZ8S8noO8audbudEfSSJkKpl
	 52nSLqqvwPsjGKzm9rR5mSBCvAMdrwO4kHNd76yWGDXTQEu0x+x0gtz+7Z6iN3lh/I
	 ZWPuc8qlvPCGdIo6ePRO+wESLfZrbw5SqT1D8r4V7f7BBjww4kDASlGAjG3G0fbxFU
	 I1pHPrW2txBnST5XMQ8HG8IQi8cmBR9k8S/Ld5MbVvQVevYRaEr2mmEdO86Eb+HWOW
	 QehyeGDZg0QUGfZZpobtWVPDfTxPE1xWAp8/n+eWXHE8dvLI6XMhwgB2vdmJuv8gut
	 nOtP+bX7Zywlw==
Message-ID: <sashiko-outbox-273160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] arm64: dts: qcom: add base devicetree for the
 Seca SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-seca-base-dts-v4-3-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
 <20261216-seca-base-dts-v4-3-2a286681f848@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 14:07:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: sram@87608000 overlaps no-map DRAM with WC
  attribute alias
- [Medium] arm64: dts: qcom: qcom,seca-smmu-500 missing from SMMU-500
  TLBIVAL errata
- [Low] arm64: dts: qcom: GICv3 redistributor reg size spans 18 CPUs
  instead of 12
--

commit 9edda613627693c002bb60aa2fdb016003359a4f
Author: Yadu M G <yadu.mg@oss.qualcomm.com>

arm64: dts: qcom: add base devicetree for the Seca SoC

This commit adds the base devicetree include (seca.dtsi) for the Qualcomm
Seca SoC, describing its CPUs, interrupt controllers, SMMUs, QUPv3
controllers, thermal sensors, reserved memory, and other core peripherals.

> diff --git a/arch/arm64/boot/dts/qcom/seca.dtsi b/arch/arm64/boot/dts/qco=
m/seca.dtsi
> new file mode 100644
> index 0000000000000..79172a2ad20b1
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/seca.dtsi
> @@ -0,0 +1,3521 @@

[ ... ]

> +		apps_smmu_0: iommu@15a00000 {
> +			compatible =3D "qcom,seca-smmu-500",
> +				     "qcom,smmu-500",
> +				     "arm,mmu-500";

[Severity: Medium]
Is qcom,seca-smmu-500 affected by the Qualcomm SMMU-500 TLBIVAL granule
erratum?

Commit e1fc47d7e665 ("iommu/arm-smmu: Work around Qualcomm SMMU-500
TLBIVAL granule issue") added qcom_smmu_500_tlbival_errata[] in
drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c covering recent Qualcomm
SMMU-500 SoCs including qcom,nord-smmu-500, but omits qcom,seca-smmu-500.

If Seca silicon shares this erratum, large DMA unmaps on devices behind
apps_smmu_0, apps_smmu_1, and apps_smmu_2 (such as UFS and QUP) will
leave stale TLB entries, allowing DMA use-after-free.  If affected,
qcom,seca-smmu-500 should be added to qcom_smmu_500_tlbival_errata[].

[ ... ]

> +		intc: interrupt-controller@17000000 {
> +			compatible =3D "arm,gic-v3";
> +			#address-cells =3D <2>;
> +			#size-cells =3D <2>;
> +			reg =3D <0x0 0x17000000 0x0 0x10000>,
> +			      <0x0 0x17080000 0x0 0x480000>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <3>;
> +			interrupts =3D <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH>;
> +			#redistributor-regions =3D <1>;
> +			redistributor-stride =3D <0x0 0x40000>;

[Severity: Low]
Should the GICR reg size be 0x300000 instead of 0x480000?

seca.dtsi defines 12 CPUs with a 0x40000 stride (12 * 0x40000 =3D 0x300000),
while 0x480000 spans 18 redistributors.  gic_of_iomap() requests and maps
the full DT size, so unless Seca physically has 18 redistributor frames,
this overmaps 1.5 MiB beyond the 12 redistributors.

[ ... ]

> +		sram@87608000 {
> +			compatible =3D "mmio-sram";
> +			reg =3D <0x0 0x87608000 0x0 0x200>;
> +			ranges =3D <0x0 0x0 0x87608000 0x200>;
> +
> +			#address-cells =3D <1>;
> +			#size-cells =3D <1>;
> +
> +			pdp0_p2a: scmi-sram-section@0 {
> +				compatible =3D "arm,scmi-shmem";
> +				reg =3D <0x0 0x80>;
> +			};
> +
> +			pdp0_a2p: scmi-sram-section@180 {
> +				compatible =3D "arm,scmi-shmem";
> +				reg =3D <0x180 0x80>;
> +			};
> +		};

[Severity: Medium]
Does sram@87608000 create conflicting memory-attribute mappings for the
same DRAM page?

This node lies inside pdp-ns-mem-region@87600000 (no-map) and omits
no-memory-wc.  sram_probe() maps the 4 KiB page at 0x87608000 with
devm_ioremap_resource_wc() (PROT_NORMAL_NC), covering surrounding PDP
firmware DRAM and allowing speculative reads.

Meanwhile, shmem_setup_iomap() maps pdp0_p2a and pdp0_a2p in the same
page with devm_ioremap() (PROT_DEVICE_nGnRE).  In addition,
sram_reserve_regions() adds the unreserved 0x80..0x180 gap between the
two child nodes into sram->pool.

Setting no-memory-wc and accounting for the gap, or placing the shmem
nodes under reserved-memory with non-overlapping regions around them,
would avoid the attribute alias and pool exposure.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-seca-base-=
dts-v4-0-2a286681f848@oss.qualcomm.com?part=3D3
