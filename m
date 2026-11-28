Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905350;
	b=GKgUQyfStweR29HxUk8mjqyNX+jqDUI9+EVeBA685kM9PrPXpEY0Cl+jel+Q26y1TXDq
	 UJf0uJDPzSQbRtmxetFUQZvbRRjpiVskZ5M51lOLw8+RBsSqrA0jc5JjZR016rpWRKaGl
	 mHs1hjBSnjujOWv3H/63z9ydGSWsRWx8UBrsR0NW4HTpmPZRB+Io9HHFgx60obMbWVjN6
	 2TmaX9ne9zfP2dnsj5ojM45Khqx3yoIuSuzTpgaA6JHvC1zaOz8ZAYEBdrcfzIwfvJDRW
	 iL1p0yOckN4LeBRh6xF1JiwAvj3u6L0Ezj1CbDglsa55eIEep3/nqWXvtMBurqJH9qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905350;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nh1/ub84jzARnyQSNh8kVhUVljRl+oKUdcz8DWnocYo=;
	b=G2sPhwYm8htHtg91kBQdpuwzGMhf0XnVPSERz5YOS4xtBRbWKMmG3RcNEhttZnp28IwQ
	 mNYC5TJXrEbkF7ws3CT79XhZmYt3XhVoCzX1prtenxPiavU8GankM2OzS0gJIr2uUX2Bx
	 J6CFWSlxYF5r7Qa5veL0iaLYrkaLEv36dsbxV2JGorAVtSZVb/RX8mOvogNyXkvRTMcvj
	 viSAHTCu4aodPrlu9br0WpKM4oGg4P9ELVSomukumHx3rgjMi+c5XeHoLuXFu4MpY3VRA
	 uHu7d6RCIBztrUt5CVpHz0s+KnTY+r2YG58gIsEpfwjI+RgBqybQgrMYrEx19GIsJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNO9xcg9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51940606A321
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNO9xcg9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF931F000C1;
	Sat, 28 Nov 2026 22:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905349;
	bh=nh1/ub84jzARnyQSNh8kVhUVljRl+oKUdcz8DWnocYo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VNO9xcg9jUcGFB4liaahxLG6B7srcTeHfjk4IhhRgVgIw+tZnHXB//QLZZjPGjjDr
	 6PjuIeVo2tUhv1FRrnhNvC03wpLtwN9zFgMmqfrGzCO5vs0MXRt08pGkukr4QFCb1o
	 2jMJn3LOgBUtDaC8C7gHCfGgffyOuXkLIUmgNwsoaf9aAU5BjIov+IcbAtxdtJCCq7
	 7v8zoA9bHu79SvsS+4zidj0qNL87td0sRg7jjx9kOXnvfO4D++rn+B8hDZelyjD/h4
	 C0Zvy6onxgw4mlbeyZk8P8IgYtJc8rZWFicj+BH9Wml1tM0MAinqLhtmm394KRpCct
	 JzYhDCfsEHrbQ==
Message-ID: <sashiko-outbox-239103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 14/17] arm64: dts: apple: t600x: add avd nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofus Forstreuter" <sofus.c@icloud.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261128-avd-v4-14-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
 <20261128-avd-v4-14-35ad7d52c842@icloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:35:49 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: apple: undocumented dma-coherent property on
  t600x avd node
- [Low] arm64: dts: apple: empty commit message body when adding t600x
  avd nodes
--

commit 1de47f790c19eee753b43e41aaef969640800b84
Author: Sofus Forstreuter <sofus.c@icloud.com>

> arm64: dts: apple: t600x: add avd nodes
>
> Reviewed-by: Neal Gompa <neal@gompa.dev>
> Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>

[Severity: Low]
This isn't a bug, but the commit message body is empty.  Could a short
description of the added avd_dart IOMMU and video-codec nodes be included?

> diff --git a/arch/arm64/boot/dts/apple/t600x-dieX.dtsi b/arch/arm64/boot/=
dts/apple/t600x-dieX.dtsi
> index 7ab60873faf1e..77e2772e5a4e1 100644
> --- a/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
> +++ b/arch/arm64/boot/dts/apple/t600x-dieX.dtsi
> @@ -25,6 +25,39 @@ DIE_NODE(cpufreq_p1): cpufreq@212e20000 {
>  		#performance-domain-cells =3D <0>;
>  	};
> =20
> +	DIE_NODE(avd_dart): iommu@287010000 {
> +		compatible =3D "apple,t8110-dart";
> +		reg =3D <0x2 0x87010000 0x0 0x4000>;
> +		interrupt-parent =3D <&aic>;
> +		interrupts =3D <AIC_IRQ DIE_NO 1018 IRQ_TYPE_LEVEL_HIGH>;
> +		#iommu-cells =3D <1>;
> +		power-domains =3D <&DIE_NODE(ps_avd_sys)>;
> +	};
> +
> +	video-codec@287070000 {
> +		compatible =3D "apple,t6000-avd";
> +		reg =3D <0x2 0x87070000 0x0 0x4000>,
> +		      <0x2 0x87080000 0x0 0x10000>,
> +		      <0x2 0x87090000 0x0 0x10000>,
> +		      <0x2 0x870a0000 0x0 0x4000>,
> +		      <0x2 0x87100000 0x0 0x10000>;
> +		reg-names =3D "piodma", "code", "sram", "mbox", "ctrl";
> +		interrupt-parent =3D <&aic>;
> +		interrupts =3D <AIC_IRQ DIE_NO 1011 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1012 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1013 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1014 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1015 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1016 IRQ_TYPE_LEVEL_HIGH>,
> +			     <AIC_IRQ DIE_NO 1017 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-names =3D "mbox0", "mbox1", "mbox2", "mbox3",
> +				  "flag0", "flag1", "piodma";
> +		iommus =3D <&DIE_NODE(avd_dart) 0>, <&DIE_NODE(avd_dart) 1>;
> +		power-domains =3D <&DIE_NODE(ps_avd_sys)>;
> +		resets =3D <&DIE_NODE(ps_avd_sys)>;
> +		dma-coherent;
> +	};

[Severity: Medium]
Does adding dma-coherent to video-codec@287070000 fail dtbs_check?

Documentation/devicetree/bindings/media/apple,avd.yaml sets
additionalProperties: false and does not declare dma-coherent, so schema
validation rejects this property on all T6000, T6001, and T6002 device
trees that include t600x-dieX.dtsi.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-avd-v4-0-3=
5ad7d52c842@icloud.com?part=3D14
