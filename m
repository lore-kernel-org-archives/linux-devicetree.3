Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762869;
	b=pauVMN6HdJjJLnhBwu4jra2LdPozQaCXTJOkVpjQLloilMtRUp11+xVTXlAvXlptY3uH
	 MayYKbsE5I/gcOlGYef3RKgyMtmACbhMmY2RlPHlxL+OPHsT4x0hmFY0ioVID+2k6UZG/
	 9cpnTml/HvkvN+jyE3jUF6EotS7oP8Rlywf3Ontjp5+1Sfz2HGDPnyDDgF8vtlWRn4Y+Q
	 54US3x+C0+tw27pCVb2ihbj6hyTOp/c3n86afEh+RdIzNT2XxHC6lAECnIh42aVB8numS
	 Akhc23VGCKsTRxMGdZ94ChZ73LLhYy2nJsIawB+2ve7555pAnogf2Hs81+TubTZpq0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762869;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zIhzjIypAj3qkT2UsATf7lfpsxA5ccYo1UITDGOnN2o=;
	b=EilIl1A0iJAIcgsSFMQNjw94Y2k95jWskXxHEd5Dvt0BtRLwyvI4ui6k65kf2MeTpkyH
	 JA35gfuJiuDHhMjUS0blxWXuznzJFyn8/d2HbvEZo+EL/JpYjX2FrZddTcwb9RfnESYna
	 22fhVkRYAT7/iQHaZLZU3BeeDJIlVZ89PQ2j+UuZPykDEHmlH21wDw2f06uxvm0ygcj8Z
	 eXyHhUnpC24c2Ems95Q0BOH2YxYja02ZcFtomE2lHY+ABTAQpFDs3j11oo54GucSIuba5
	 G756dRL2JvDx8KeLwQMNhJVlQO+hCoVLV1DpE3guyQgk2PRDdAbuSpSfFTz4/bTKriA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOKWgt9e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A51606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 00:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOKWgt9e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768211F000C4;
	Fri,  1 Jan 2027 00:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762869;
	bh=zIhzjIypAj3qkT2UsATf7lfpsxA5ccYo1UITDGOnN2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZOKWgt9ee1fdGVAEglQ6W3FpaGPqEVmhG0+TDijmeHbxma5zqSn55Dwnc+gedyrd0
	 bHCsu4edqWyVr+eHS+M3FhCx07NvX23eFJs/AHpopPpVuVk98CQ9kHPyNFspxckriZ
	 exUxkOaEb0mV3NeNfLpxMJRtpr2Gor7PMnOe98sUaN3etQi6US7NPZXUUuJZbdSmNh
	 z82huowEu77s3aoG5TaND7zHxyIOnp4LwzdJVtkht6Xdz3QsIR0V4Cv6HkTwu2m/DX
	 XyqV4ifLBLd5MzPXh/x84B331ftOZ7AYHxFFeYlkdltS2Asm/OkPSyk7/Ichl29Ptd
	 xBF5Z4SxMr1Zg==
Message-ID: <sashiko-outbox-294360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 08/10] arm64: dts: mediatek: Add initial MT6763 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erik Inkinen" <erik.inkinen@erikinkinen.fi>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-mt6763-initial-v1-8-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-8-5511d03af302@erikinkinen.fi>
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
Date: Fri, 01 Jan 2027 00:21:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: mediatek: mt6763 GICv3 node omits GICC, GICH, and
  GICV regions
- [Low] arm64: dts: mediatek: mt6763 sysirq adds disallowed
  #address-cells property
--

commit be654a35c6cf731f7a350a4ffe4db9bc69710be1
Author: Erik Inkinen <erik.inkinen@erikinkinen.fi>

arm64: dts: mediatek: Add initial MT6763 support

This commit adds the initial devicetree include file for the MediaTek
MT6763 SoC, describing its two Cortex-A53 clusters, caches, PSCI, GICv3,
SYSIRQ, timers, watchdog, and UARTs.

> diff --git a/arch/arm64/boot/dts/mediatek/mt6763.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6763.dtsi
> new file mode 100644
> index 0000000000000..45b42038b7cb7
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6763.dtsi

[ ... ]

> +		gic: interrupt-controller@c000000 {
> +			compatible =3D "arm,gic-v3";
> +			reg =3D <0 0x0c000000 0 0x40000>,
> +			      <0 0x0c100000 0 0x200000>;
> +			#address-cells =3D <0>;
> +			#interrupt-cells =3D <3>;
> +			interrupt-controller;
> +			interrupt-parent =3D <&gic>;
> +			interrupts =3D <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH>;
> +		};

[Severity: Medium]
Should the gic node also describe the GICC, GICH, and GICV register
regions?

Documentation/devicetree/bindings/interrupt-controller/arm,gic-v3.yaml
requires GICC, GICH, and GICV to be listed when the CPUs support them,
and explicitly names ARMv8.0 Cortex-A53.

With only GICD and GICR in reg, gic_of_setup_kvm_info() cannot find the
GICV entry and leaves gic_v3_kvm_info.vcpu unset, causing
vgic_v3_probe() to disable KVM GICv2 emulation on GICv3.

> +
> +		sysirq: interrupt-controller@c530620 {
> +			compatible =3D "mediatek,mt6763-sysirq", "mediatek,mt6577-sysirq";
> +			reg =3D <0 0x0c530620 0 0x20>,
> +			      <0 0x0c530690 0 0x10>;
> +			#address-cells =3D <0>;
> +			#interrupt-cells =3D <3>;
> +			interrupt-controller;
> +			interrupt-parent =3D <&gic>;
> +		};

[Severity: Low]
Can #address-cells =3D <0> be dropped from the sysirq node?

Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysi=
rq.yaml
sets unevaluatedProperties: false and neither it nor
/schemas/interrupt-controller.yaml# declares #address-cells, so this
property causes make dtbs_check to fail on boards including mt6763.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-mt6763-ini=
tial-v1-0-5511d03af302@erikinkinen.fi?part=3D8
