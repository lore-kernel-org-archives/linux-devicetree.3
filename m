Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904441;
	b=u8c3hxPlWeEJq3TZ7T86INW5ipJPq3PA5f6Lm6MiSynd83y3Z0RZNeM+tXxdoHAcXZ5T
	 4DL5UsmFUy9rshmdeSk8sZ4JMQljpLxoyEc3/6m3s7FWvnbG41EeEqynJPZcId7a702su
	 mqXRvBhLVUoBKJp4i625ol1jeTJFmKuoteU4zR1wHqSXgZBpfic8gvX6v5tvzDKn7/mUM
	 hQCy4lmJIqtPiTvaSJr6IC7igGvHbhuTLO3Z9Azzp3Q9febSBAEGVg058CW6wd8jNFVZW
	 MAQH41P2w58uZpGZ3jprsdDh24rvSYraqcTFV4qGGgzWN2ZFf0hN1tg7yKWr/pO4q6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XJAAgwraWtT736CDTPP0ortKrSV/i1p/+mI+vrAECYU=;
	b=l+1nFc1vjA7MJHW+t9f3t9T9iKe1ROPrPkDqUAABQA6o5cbrykGmbbUfthIOdXS/k7Kw
	 PuJIvqvrKX9BFhpfm2jy4/48YgSBwLhKtNpa2nbC06JF2t+QFAT4bD0WmTarb1t0FB9hU
	 SW/1woMiRczIj/TuTzY0dqxiz+x8WRbMw5RzBIBdFKC3MMdZacnuQY5o8oxJpom5qdVYD
	 AwgiXsAklGq5PLOZHSOxeHgkYBYfQb81G+AoM/UC0NwU1Hm17V71x27bZXGdoNox/IH6X
	 P1j7RwlwUKXn40ilg6Ht5lIGfW/YWuKuQXGWPtKN5L/vvoDKTAnSnJN5lZFKQe1FI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZCXjWY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4638606A31C
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZCXjWY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFB841F000C1;
	Sat, 28 Nov 2026 22:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904441;
	bh=XJAAgwraWtT736CDTPP0ortKrSV/i1p/+mI+vrAECYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RZCXjWY4hEy3AGfqBh3kNDQ5xldutMURgMiccqFszEKGVsIWrwP2GqTHhmbpYY80D
	 1ZTYE/TB4C3tQhvm+mjXCWc5jlorI790eBQo3ny2WeBpH7vXsNfNVFRlgkY+Llxw27
	 AC2xhdm24MImwfwOunOHh2e3xpRKt3pDpT/HAZwwXzqo6Rq26KSmD9pWxjC1mYXmkQ
	 ruNv02lcGGceregBTI/XrgA6EIW4XT88Y+HSs4nU4ItXO0kmOnP1YNlaA1rjxtZYJE
	 TSOrdPVsKbj/bVNdIC++9Xo0AUrfBlp7uf7aHV3+dGUKsXY1HwbHEDK+hZgDl8PVSj
	 uRIxqPSHs3TtQ==
Message-ID: <sashiko-outbox-239087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/17] arm64: dts: apple: t602x: add avd nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofus Forstreuter" <sofus.c@icloud.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261128-avd-v4-15-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
 <20261128-avd-v4-15-35ad7d52c842@icloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:20:39 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: apple: undocumented dma-coherent property in t602x
  avd node
--

commit 7082a27a7eaf587260f0d96194b647ed6fbfb7ed
Author: Sofus Forstreuter <sofus.c@icloud.com>

arm64: dts: apple: t602x: add avd nodes

This commit adds the Apple Video Decoder (AVD) and its associated DART
IOMMU device tree nodes for Apple T602x SoCs.

> diff --git a/arch/arm64/boot/dts/apple/t602x-dieX.dtsi b/arch/arm64/boot/=
dts/apple/t602x-dieX.dtsi
> index 4044c4f21795f..3cccf103375ca 100644
> --- a/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
> +++ b/arch/arm64/boot/dts/apple/t602x-dieX.dtsi
> @@ -24,6 +24,39 @@ DIE_NODE(cpufreq_p1): cpufreq@212e20000 {
>  		#performance-domain-cells =3D <0>;
>  	};
> =20
> +	DIE_NODE(avd_dart): iommu@287010000 {
> +		compatible =3D "apple,t6020-dart", "apple,t8110-dart";
> +		reg =3D <0x2 0x87010000 0x0 0x4000>;
> +		interrupt-parent =3D <&aic>;
> +		interrupts =3D <AIC_IRQ DIE_NO 1095 IRQ_TYPE_LEVEL_HIGH>;
> +		#iommu-cells =3D <1>;
> +		power-domains =3D <&DIE_NODE(ps_avd_sys)>;
> +	};
> +
> +	video-codec@287070000 {
> +		compatible =3D "apple,t6020-avd";
> +		reg =3D <0x2 0x87070000 0x0 0x4000>,
> +		      <0x2 0x87080000 0x0 0x10000>,
> +		      <0x2 0x87090000 0x0 0x10000>,
> +		      <0x2 0x870a0000 0x0 0x4000>,
> +		      <0x2 0x87100000 0x0 0x10000>;
> +		reg-names =3D "piodma", "code", "sram", "mbox", "ctrl";
> +		interrupt-parent =3D <&aic>;
> +		interrupts =3D <AIC_IRQ DIE_NO 1088 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1089 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1090 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1091 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1092 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1093 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1094 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-names =3D "mbox0", "mbox1", "mbox2", "mbox3",
> +				  "flag0", "flag1", "piodma";
> +		iommus =3D <&DIE_NODE(avd_dart) 0>, <&DIE_NODE(avd_dart) 1>;
> +		power-domains =3D <&DIE_NODE(ps_avd_sys)>;
> +		resets =3D <&DIE_NODE(ps_avd_sys)>;
> +		dma-coherent;
> +	};

[Severity: Low]
Should dma-coherent be dropped from video-codec@287070000 (or added to the
binding schema)?  Documentation/devicetree/bindings/media/apple,avd.yaml se=
ts
additionalProperties: false without declaring dma-coherent, so dtbs_check
fails on the T602x device trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-avd-v4-0-3=
5ad7d52c842@icloud.com?part=3D15
