Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194845;
	b=1l/SketzkmJ8bwmHvCETRT1tc7jouhgdiru3a+zex/UW+bnWYMFYjbUuxcQ3tLNSs+EI
	 gCD+5TRHWMB761TYdy5sufSWmeiy12wPS927KzOaC2eLqjYcx34ITXDUH0mojsXeW8gJZ
	 XBQayavV+CjoQGoIjiSfkpRqZ6HxLFiqlp2IH6mZzl+JDNhnm2s5Y73zQRXX0YR1osF6P
	 6bQue4dIaXBj/UvWxtu3RZyMHVUgrW6F7Mtr/549akUp8r/2WSKyJJFqkLNCAK78G6Bot
	 mjTLioo7Zj/K4L9ovPLg0QmQzuhFj37Cz4Y3eg1QhJEkmuk8Q+c+JDKzuvKnnl13qWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194845;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=s1YQbp/33Y/nMe+ADZ5qfbLdyiBVvabmWM+Yl433YZM=;
	b=VlOHAPU6VWlziBKISQtbc2YbIO4HYBtoxzAhDLR9Za/kdc2asLNSUKvYfmCQfHuvaNb9
	 hO2fvnrbo2IjQEfvJP17HqDEXa1dILlrSzqOQNCp0Rd6hHpc1KEr7wLLnFfFvqPytT8Tb
	 2AmoUTOd19IiiGV+LhgXfI8GAb/r/FapBkZpXpDUhmPz2BhdVD3dpnuRcV3ijkyWtgfpy
	 3n6C9HB4WzSThhJwnkkZQGAPOJIAEBPsfKnKfNMdc5QUdb0pkVJc8pKrAjBc1BaVghLtv
	 SJyfJ6UqsmTL1Jnepf5TPeFl8vRFPJ4f68bnWGx8gragSkCH/efzpBTLYPCp575sSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nh3SerIq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D06606A325
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nh3SerIq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4A71F00893;
	Wed,  2 Dec 2026 07:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796194845;
	bh=s1YQbp/33Y/nMe+ADZ5qfbLdyiBVvabmWM+Yl433YZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nh3SerIq7VbL6zz8qh1OMP7W8RLiNCjdXpTN4emyQj1KnVA+h2wdWS+bm022/ofIy
	 rKP+NxWuq+3CKKSx90O9RG7grtffzChPKdvzqHsTlX/yq7V2dKy1Nujq2+vnVWY+uw
	 hEV19Pk7K9E1htu/JDUnFI5GXYNkm19ttGfylWhcTJMQu8hs3HqmKXDiS9chX62WHP
	 KoBHsC+e2Wm7sINvJxli7lu7Kdue9iHD3GbXcrJ4LPf2hlrlYkjaEQoRkKjNY/OYPp
	 WAjkLUFMOBj1kcCWvZuQDInWMh+ZMR0TPac4pnjT0j/bcIMZgdjSdJZRq5SkCWS8ww
	 tLVe8sC5OU2rA==
Message-ID: <sashiko-outbox-245014@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/3] dt-bindings: net: Add Siflower
 SF19A2890 GMAC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-sf19a2890-gmac-v2-2-8d2c513db496@telaak.dev>
References: <20261201-sf19a2890-gmac-v2-0-8d2c513db496@telaak.dev>
 <20261201-sf19a2890-gmac-v2-2-8d2c513db496@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:00:44 +0000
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
- [Low] dt-bindings: net: interrupts listed before clocks in siflower
  gmac schema
--

commit d2097ff7a7311ba82971480e440cd1970e535dc2
Author: Joseph Telaak <joseph@telaak.dev>

dt-bindings: net: Add Siflower SF19A2890 GMAC

This commit adds the Device Tree binding schema for the Synopsys DesignWare
GMAC on the Siflower SF19A2890 SoC, along with the corresponding entry in
snps,dwmac.yaml and MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/net/siflower,sf19a2890-gma=
c.yaml b/Documentation/devicetree/bindings/net/siflower,sf19a2890-gmac.yaml
> new file mode 100644
> index 0000000000000..f42276c25d2c2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/siflower,sf19a2890-gmac.yaml
> @@ -0,0 +1,119 @@

[ ... ]

> +  interrupts:
> +    maxItems: 3
> +
> +  interrupt-names:
> +    items:
> +      - const: macirq
> +      - const: eth_wake_irq
> +      - const: eth_lpi
> +
> +  clocks:
> +    items:
> +      - description: GMAC main clock
> +      - description: Peripheral registers interface clock
> +      - description: PTP reference clock
> +      - description: RGMII transmit reference clock
> +
> +  clock-names:
> +    items:
> +      - const: stmmaceth
> +      - const: pclk
> +      - const: ptp_ref
> +      - const: byp_ref

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - clocks
> +  - clock-names
> +  - resets
> +  - reset-names

[ ... ]

> +    ethernet@10800000 {
> +        compatible =3D "siflower,sf19a2890-gmac", "snps,dwmac";
> +        reg =3D <0x10800000 0x200000>, <0x19e04440 0x10>;
> +        interrupt-parent =3D <&gic>;
> +        interrupts =3D <GIC_SHARED 32 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SHARED 34 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SHARED 33 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names =3D "macirq", "eth_wake_irq", "eth_lpi";
> +        clocks =3D <&gmac_crm 0>, <&gmac_crm 1>, <&gmac_crm 3>, <&gmac_c=
rm 2>;
> +        clock-names =3D "stmmaceth", "pclk", "ptp_ref", "byp_ref";

[Severity: Low]
This isn't a bug, but DT binding schemas and examples place clocks and
clock-names before interrupts and interrupt-names (following the canonical
order compatible, reg, clocks, clock-names, interrupts, interrupt-names).
Could clocks and clock-names be moved ahead of the interrupt properties in
properties, required, and the example node?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-sf19a2890-=
gmac-v2-0-8d2c513db496@telaak.dev?part=3D2
