Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022558;
	b=kvenjVoM9SSQNeMyjTD1hUC3Ev4+Sv7NBZ4koQuIvkiPg2TRMB12XlSbZFin2RSZr9U7
	 +7U+1SfXu5NMhfJ4t0S8cRTKQo+1v0iOZ7qkLrGH2VRuQ0AKrlXs60/lSY2oUlyLkbSRA
	 poIzcNPxLnS7b3j62dekuTvUUUBBxldhdXV39bpcYHoPzdOp2rAxIhRO4Uk1ZuKoy3hWc
	 TT0nOsCTZkf81l3Fv2nyno3ts02yuEOz8DnOLrxsY108SDBQlbYuZKEKQyGUkXTpEUAng
	 ARW1gaKvjI8I4tVWTaWj57G6+I+cJWh9xP6RXo7DEx423Pc9eUCUEDkieK7Ubi9xKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022558;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9WB4wsvBQmtTF8gE4eUn/Mt7SdD2BxpDbgN0Ol6m79c=;
	b=a6oO6f7JSd3VR1YgNI1zhBwPMoQutUx5mOWyxU5/6cVpBJOF2JIohSocNROHiwr/xrYO
	 gBd5Im2lOVkIEHLKMFETKV7pkXAvzv1RUbRvdpFzCuPqj+1MIHtbtYtYw5gGqdow3nOms
	 Bf6pDdyKW4gkxz7+x26NwuJWUXGRhKg8Qli22tBkhkFYjEJOnh9NJVrp5A/d1jwCLojS0
	 Zlf+MqwGAVlUKVRfUx7OMFPGuDXIFxID3bsS0LVn1yoZBvWZWqjLXdJPdv2NVgRQIZUly
	 WvD3LUOLyOxBD7sGrbDAgumoGL7NiZYWiNntRA0QsKEx1UFzC2YlaTZf1XWkOaoDckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdJJc4Qf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42220606A32F
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 20:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdJJc4Qf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDEF61F01564;
	Fri, 11 Dec 2026 20:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022558;
	bh=9WB4wsvBQmtTF8gE4eUn/Mt7SdD2BxpDbgN0Ol6m79c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OdJJc4Qf/chx4LrDFjNetOX58/R2R1SUu+IWmbpdydoJfZg5jJn1mmwmht/lNBjLg
	 wqvR9Yn/fOV06u+8HEPlTR29WGfSsK+/u9vuq/A/yQzPA4Zimqmzuuy1r7UVu99Krf
	 3sDAlqN17WonXl93zixZmC0Uj2iQkyjiGUiNH+evFEUmA3NyDI8aY9lMwgoQQeEX7P
	 /DpNxOfDkkeFoob0WTjSsP1EIvV5Epg36fLqmhb0Tq8JJSRMaT8G1lt58kNPZA/Vr0
	 Wlvak+edEfZPqEfbdWDlliQ38z8QnMuo8gq/BkwYF+Tds5SKh8tzCyQ4zVjzoUlEOV
	 piqFeUwRyA+uw==
Message-ID: <sashiko-outbox-264588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Angelo Compagnucci" <angelo.compagnucci@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
 <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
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
Date: Fri, 11 Dec 2026 20:55:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: spi: order clocks and clock-names before interrupts
--

commit 7a26f460fc5e9d6006ea25d1d81ef67e3c5b0d5d
Author: Angelo Compagnucci <angelo.compagnucci@gmail.com>

dt-bindings: spi: Add SigmaStar SSD20xD QSPI

This commit adds the Device Tree binding schema for the SigmaStar SSD20xD
boot SPI flash controller and lists it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yam=
l b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
> new file mode 100644
> index 0000000000000..fd33dee946023
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
> @@ -0,0 +1,70 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: sstar,ssd20xd-qspi
> +
> +  reg:
> +    items:
> +      - description: FSP and QSPI registers
> +      - description: Memory-mapped flash window
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: SPI clock, the clock of the flash (SCK)
> +      - description: Clock of the memory-mapped read window
> +
> +  clock-names:
> +    items:
> +      - const: spi
> +      - const: mmap
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    spi@1f002c00 {
> +        compatible =3D "sstar,ssd20xd-qspi";
> +        reg =3D <0x1f002c00 0x400>, <0x14000000 0x1000000>;
> +        interrupts =3D <GIC_SPI 5 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&pm_spi_clk>, <&spi_clk>;
> +        clock-names =3D "spi", "mmap";

[Severity: Low]
Should clocks and clock-names be ordered before interrupts in properties,
required, and the example node?  DT bindings follow the canonical property
order of compatible, reg, clocks, clock-names, interrupts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211204902.2497=
797-1-angelo.compagnucci@gmail.com?part=3D1
