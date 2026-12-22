Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929089;
	b=cH5I6CSwd/fnU4HWG/3EZus5hAqYAo8PFOrxFPNunhtuvAvgpK2hLw1NSFj6WJkwcarg
	 4yHio5fdYI1Xo1eg+XOJ+VV3XL4M7GRUFAYVUqmo/fp6gpNzxf9h78nFmmewd8bFUz77B
	 6LPUAXOdL4yiyE+HP4ipTLfz8rMERxh72pwd+Vt6+gc1OXtmWEzajjHvjFytoVnTqm/lX
	 lPwOXTV0IVFHOK9U7w5hra+mXo6HJR+JWR2eeioEq6MPzT5vzRgYG0ZcNMWS89xViNayr
	 vSlL9ee1cCG4UXnz9jrGnxed35IalRyWEFOz2YWf5YjA4/fWPGKDf4mcfEXH2kiyXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929089;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p+SQll0Ja/EpIsV8pdGUu4MB3ruUnCCBAkehAZkv8Ao=;
	b=Gw9luN5RfUGbTkt9crdW98Ycv/cxwDgmxJlcQEtvK06b2KXXriSXmUqcQN+HSlJQKb0D
	 FcvSvhJOG1zaxGJ94PsJWIzytOsOpqFqehIiLBhwNJGeb2s7Fe4GOIpPjMbfPpfyDvwUW
	 qzuFKBT9N4dmrU7l8rhuEH/QB3jqhQsEVvy55bgvD6vfBgk7HSuhNIYN1wyda2z4bh9Fc
	 vV70oRZDRxVhIpnGHnjXLPtP8bYCIHorQHDXkLpSICLsHPwgaw4TVlVIPN6QIL2RAxpF3
	 KMFyd3Vg8ocebpysdyrjOrAEBi+nYP97dR4sfVP1RZLI0qvA0QW9GvqsVvQlLfr4C/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNgk4pH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A202606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aNgk4pH0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5701F000D9;
	Tue, 22 Dec 2026 08:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929088;
	bh=p+SQll0Ja/EpIsV8pdGUu4MB3ruUnCCBAkehAZkv8Ao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aNgk4pH0y3eG7/Enm0p8zxrAWKknu3E/gFa24NJ1/rwAReJFgOKMxEkMJHMZhAZOC
	 tQjKZYIEEK07J1HvTaxnCFp5TkMlGoExukC9bXFlyKUyQVUne0wRAj9uJhcP/g95sg
	 G1vjthFSIXpzDtEpAUg99QeKElXcx5G7jLqoG0Eo21FT4dC6JxyB2DO6zgpWf0ZL8d
	 5Dkd3x2FYA1sXTfsITJx4byaTlr81uW7xyQRa1J9SGru3m7FSgfXSKHnNQ/7GJLjP7
	 KV9L0qf+cwW4KIvzETB/xbY+aKfYYOvrhlBw5AEcKs0nLdkGtQDuBOojWX6zU7ek5g
	 qBHQUnnsLTHkw==
Message-ID: <sashiko-outbox-284013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] arm64: dts: renesas: r9a08g046: Add MTU3a node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramesh Shanmugasundaram" <ramesh.shanmugasundaram.vt@renesas.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261222083516.148366-3-ramesh.shanmugasundaram.vt@renesas.com>
References: <20261222083516.148366-1-ramesh.shanmugasundaram.vt@renesas.com>
 <20261222083516.148366-3-ramesh.shanmugasundaram.vt@renesas.com>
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
Date: Tue, 22 Dec 2026 08:44:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: renesas: r9a08g046 mtu3 bypasses ICU INTPMSEL
  interrupt mux
--

commit d727c3aa84d3161a1e5f33c191dd855f30e267e6
Author: Ramesh Shanmugasundaram <ramesh.shanmugasundaram.vt@renesas.com>

arm64: dts: renesas: r9a08g046: Add MTU3a node

This commit adds the MTU3a timer node to the RZ/G3L SoC DTSI with 43
interrupts bound to the inherited GIC interrupt parent.

> diff --git a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi b/arch/arm64/boot=
/dts/renesas/r9a08g046.dtsi
> index 16c84a717b5fc..8454e728a3f66 100644
> --- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> @@ -277,6 +277,75 @@ soc: soc {
>  		#size-cells =3D <2>;
>  		ranges;
> =20
> +		mtu3: timer@10001200 {
> +			compatible =3D "renesas,r9a08g046-mtu3",
> +				     "renesas,rz-mtu3";
> +			reg =3D <0 0x10001200 0 0xb00>;
> +			interrupts =3D <GIC_SPI 205 IRQ_TYPE_EDGE_RISING>,

[Severity: Medium]
Should mtu3 route its interrupts through &icu instead of inheriting
&gic from the root node?

With direct 3-cell GIC specifiers, any consumer requesting one of these
43 interrupts bypasses drivers/irqchip/irq-renesas-rzg2l.c, so the ICU
INTPMSEL{0,1} mux is never programmed, none of the interrupts can fire,
and the 29 SPIs shared with GPT have no arbitration.

Migrating mtu3 to &icu later (which uses #interrupt-cells =3D <2> and
already arbitrates shared interrupts in rzg2l_irqc_alloc()) will require
changing both interrupt-parent and the interrupt specifiers, breaking
DT ABI compatibility with DTBs built from this patch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222083516.1483=
66-1-ramesh.shanmugasundaram.vt@renesas.com?part=3D2
