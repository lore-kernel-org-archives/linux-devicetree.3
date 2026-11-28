Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904472;
	b=JM7Fu1mZxhJBMln8OMKRiioz6kDbelhWPpmyMUEMdQDjoOrt0YYe/bQayeRPNVOOKM1L
	 IbyX6UuDaypyIcVwCObfGF10npPSZSN5cX3xBzAYK0uWGHqQsx/mk5fuJmr45Kr1OdkRh
	 5YvD8IpbvV1lMsXRUhz2Wjtnn5JgDwVBS42CkQlr/xVymoQnmKJQ9028gCO/odHpcl29v
	 oQBqDl/eJ6NXQaIvb++2GaLiRgAh8DLT9PdOJuStIWEYckuMSoevgaBxMveTCzXvdYfrj
	 2/F4vr0gsdx3o88YSGsiztqrrhtNg+9FAhs7f+EcoUVDTMxVwVlgEyHjSCdBjIN9qJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Upyjk032zx+SKmfqAq1Qmpqf6AZkBQ4oJAoX5/boqkw=;
	b=0uax80vC9YKiXJZOcnStWqMUIcFZg2B9i8ba9oBMdjcnotRrWWRiuoZZgRUtMd7sXH6q
	 6LOczHWqjsiknTlXSRVgxB7JJ/3ichb7Vsbt0lvyPlD9H/KQwWH1e0NtA0eNMATiZgs4o
	 oWIvwkKkGIaQedK6j/ukPy6zv1u8osy0XCEa9N7j7jvGIPVCeYXI9jP8D9LsYlaVBc7JG
	 ppkLf50V6hDyCwvyGINuRrickI4QTnxkIMd3j4HvGZBacExc8zrsVnSDGhRk8aamKnxel
	 sPrYQQbTEfapVB84azw+ELBLUfakMbGJZv4zl7jA+BP/qKTMnQin2VeC35k81bfnRvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0lFKPus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6224C606A31C
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0lFKPus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08EB1F000C1;
	Sat, 28 Nov 2026 22:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904472;
	bh=Upyjk032zx+SKmfqAq1Qmpqf6AZkBQ4oJAoX5/boqkw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E0lFKPus6RrP/lmhYScSfssskYkO2QNbvZS7ju/cRtXkfvakWOy2WK3ir9o29eHkZ
	 4HFtY0jrzoOiHq8ScJ3iQvQNDCJG4P2obbq53BHRYJ4fA5AgQqwyOkSIvMU+ltx9oU
	 /VTaMpHg1E6FTjY+Etf4ZQziUaVEh62qfD6HBDe7QYFak4p6aiWK3xKxXjz9E73MtO
	 JMUWaFFqRdDYbHiHtTCYgVLESoqIgIqSLownTeCt6Qm9jmDG3InDT+DO4iXd+corMv
	 vaay+gY5NFAS3JzvrH6F9Mc8pZTegcw9nx2T2lFj9+yQEf9f6WU11Ri4MsJ9j1X5tI
	 m86oO2Mv3YKHg==
Message-ID: <sashiko-outbox-239088@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 12/17] arm64: dts: apple: t8112: add avd nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofus Forstreuter" <sofus.c@icloud.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261128-avd-v4-12-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
 <20261128-avd-v4-12-35ad7d52c842@icloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:21:11 +0000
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
- [Low] arm64: dts: apple: t8112: undocumented dma-coherent on
  video-codec@269070000
- [Low] arm64: dts: apple: t8112: empty commit description body in
  changelog
--

commit 049acf5b80b3a89829c61860b34a6e3252cf17fb
Author: Sofus Forstreuter <sofus.c@icloud.com>

> arm64: dts: apple: t8112: add avd nodes
>
> Reviewed-by: Neal Gompa <neal@gompa.dev>
> Signed-off-by: Sofus Forstreuter <sofus.c@icloud.com>

[Severity: Low]
The commit message has no description body.  Could a short changelog
explaining the addition of the Apple Video Decoder and its DART IOMMU
nodes for T8112 be added?

> diff --git a/arch/arm64/boot/dts/apple/t8112.dtsi b/arch/arm64/boot/dts/a=
pple/t8112.dtsi
> index ec248ca052cb2..bbf123c8e120e 100644
> --- a/arch/arm64/boot/dts/apple/t8112.dtsi
> +++ b/arch/arm64/boot/dts/apple/t8112.dtsi
> @@ -987,6 +987,39 @@ pinctrl_aop: pinctrl@24a820000 {
>  				     <AIC_IRQ 307 IRQ_TYPE_LEVEL_HIGH>;
>  		};
> =20
> +		avd_dart: iommu@269010000 {
> +			compatible =3D "apple,t8110-dart";
> +			reg =3D <0x2 0x69010000 0x0 0x4000>;
> +			interrupt-parent =3D <&aic>;
> +			interrupts =3D <AIC_IRQ 674 IRQ_TYPE_LEVEL_HIGH>;
> +			#iommu-cells =3D <1>;
> +			power-domains =3D <&ps_avd_sys>;
> +		};
> +
> +		video-codec@269070000 {
> +			compatible =3D "apple,t8112-avd";
> +			reg =3D <0x2 0x69070000 0x0 0x4000>,
> +			      <0x2 0x69080000 0x0 0x10000>,
> +			      <0x2 0x69090000 0x0 0x10000>,
> +			      <0x2 0x690a0000 0x0 0x4000>,
> +			      <0x2 0x69100000 0x0 0x10000>;
> +			reg-names =3D "piodma", "code", "sram", "mbox", "ctrl";
> +			interrupt-parent =3D <&aic>;
> +			interrupts =3D <AIC_IRQ 667 IRQ_TYPE_LEVEL_HIGH>,
> +				     <AIC_IRQ 668 IRQ_TYPE_LEVEL_HIGH>,
> +				     <AIC_IRQ 669 IRQ_TYPE_LEVEL_HIGH>,
> +				     <AIC_IRQ 670 IRQ_TYPE_LEVEL_HIGH>,
> +				     <AIC_IRQ 671 IRQ_TYPE_LEVEL_HIGH>,
> +				     <AIC_IRQ 672 IRQ_TYPE_LEVEL_HIGH>,
> +				     <AIC_IRQ 673 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "mbox0", "mbox1", "mbox2", "mbox3",
> +					  "flag0", "flag1", "piodma";
> +			iommus =3D <&avd_dart 0>, <&avd_dart 1>;
> +			power-domains =3D <&ps_avd_sys>;
> +			resets =3D <&ps_avd_sys>;
> +			dma-coherent;

[Severity: Low]
Does dma-coherent on video-codec@269070000 cause make dtbs_check to fail?
Documentation/devicetree/bindings/media/apple,avd.yaml sets
additionalProperties: false and does not list dma-coherent: true under
properties.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-avd-v4-0-3=
5ad7d52c842@icloud.com?part=3D12
