Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833867;
	b=qrBeY7Ghg7eHfWZSpXH46kUidUzJTtDHxN0UdlIOLgara73sJcrP3V/4FBmdI45zKe9V
	 Abf6/geJJo2l7l3ukdXmVOI32+y4NTFWlOBjXg8DerjntE3uGCm9kYGJ6T0gFN7NDrLuU
	 pwTHZAwAPrN8g3ETkODDftPTFmZkbaUrEq02dbxXyt+4VNHh9rv8vDZxuH7B0yRnis9zP
	 uHAUTVCc67dmfqsbmNwu9d96ak1fS+8OuCaOz6pGfswC8PBvJjSdphKAabkqgUuu8Y1Na
	 ZhcBYAKG3AbwVoi8vuSHehrLweNlc1Gcyu1qN8e4K/c5svNU7ydTZZoOzw72QBUGwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/5jiC4tSLUkPklUXIKCbOhO7ljyVYwv8gLEoqO+sPtE=;
	b=LgiEc14RJ/yz0iPulh3ZTaFy8V7tdhxQY2spw2AiPv0T0vVtfRAoCwmrfKrdg/ClqvvY
	 9elDxgXqg6SPToe58G8yhJp0FmOgPz1DBNM4WMdLwGv5a7+W9pEzFMxr8AtVQLWUS3dvG
	 RzlnlFkkauWG24ot4bSZ+Lzb1c7z8tiJAi2U3Z7OKCIlM8iykZGe8VyHbkUze0i4XgPvA
	 DOHI2GwOoCwQQlNdneFyy1odhHn2ovMAbFYzPQTyl0zRHyKlyjOqvwOYPdjcD6yHXqIBz
	 nruPVYfuP9PcGj388X0WeJvl69W+F4EIj/zkf0LQm53MUoS2uSsvZkRQM5WiyELU2lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0AShega;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F6C606A681
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0AShega
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27751F00A10;
	Wed,  9 Dec 2026 16:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833866;
	bh=/5jiC4tSLUkPklUXIKCbOhO7ljyVYwv8gLEoqO+sPtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E0AShegacW8ZbZBbZMUkYAgMKx4ijd/3Z4OvRLlncDQMlm7yFIl20VfYstOK08Yg4
	 aJHP63BDL7ULEenPsltkgE8PqrXcxZnjHVnk9aWOAUpMwiBQG7/Ifp8E90brCmBRIZ
	 qtJVaprVQrJSEMv3NHXNHxJipUpXdnEY55uiwjqSX7v/PtFe1AmrIP88fBauNxeuBR
	 APSrEVIGTBqw3RoCT6nQJWj7W17nOjAOqHzqQT5JA6vv7V7dfqTpBFaKSmFbhPfROU
	 u1xfvroAyyD2qQk/Wj9R+DedvU6d6Qe9wDUQr7z+hN3IvN9wAB22epaQZX4oahJ3cp
	 6cR1dyV7ZX4Gw==
Message-ID: <sashiko-outbox-259162@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/17] dt-bindings: gpu: panthor: Add v15
 virtualization driver schemas
Reply-To: sashiko-reviews@lists.linux.dev
To: "Karunika Choo" <karunika.choo@arm.com>, dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209161518.3540772-2-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-2-karunika.choo@arm.com>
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
Date: Wed, 09 Dec 2026 16:31:06 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] dt-bindings: gpu: panthor: interrupts listed before clocks in
  bindings
- [Low] dt-bindings: gpu: panthor: DTS examples fail dt-check-style
  strict ordering
- [Low] dt-bindings: gpu: panthor: consecutive blank lines fail yamllint
- [Low] dt-bindings: gpu: panthor: reg uses maxItems prose instead of
  items list
--

commit 2eba91c526f6711d3da463664879a4faf92ca533
Author: Karunika Choo <karunika.choo@arm.com>

dt-bindings: gpu: panthor: Add v15 virtualization driver schemas

This commit adds Device Tree binding schemas for Mali 5th-Gen AM GPU
system, arbitration, and hardware resource assignment nodes.

> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbit=
ration.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitr=
ation.yaml
> new file mode 100644
> index 0000000000000..c827197fe0d2f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.=
yaml

[ ... ]

> +      required:
> +        - "#address-cells"
> +        - "#size-cells"
> +        - ranges
> +
> +
> +additionalProperties: false

[Severity: Low]
There are two consecutive blank lines before additionalProperties, which
causes yamllint to fail during make dt_binding_check (empty-lines max is
1).

[ ... ]

> +    gpu-arbitration@50000 {
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +
> +        compatible =3D "arm,zena-css-mali-arbitration",
> +                     "arm,mali-gen5-am-arbitration";
> +        reg =3D <0x50000 0x10000>,
> +              <0xc0000 0x10000>;
> +        reg-names =3D "pc0", "rg0";
> +        interrupts =3D <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names =3D "pc0", "rg0";
> +        arm,partition-assignments =3D <&pc0 0>;
> +        ranges;

[Severity: Low]
Should the properties in this example be reordered for
scripts/dtc/dt-check-style --mode=3Dstrict?  #address-cells and #size-cells
precede compatible and ranges follows arm,partition-assignments, instead
of compatible, reg, ranges, standard properties, then vendor properties.

The same property ordering appears in gpu-system@650800000 and
gpu-arbitration@40000 in arm,mali-gen5-am-system.yaml, and
arm,partition-assignments precedes #address-cells, #size-cells, and ranges
in this schema's properties block.

Two examples also fail strict child-name ordering: in
arm,mali-gen5-am-assignments.yaml, resource-group-* precede partition-*;
in arm,mali-gen5-am-system.yaml, gic: interrupt-controller precedes
gpu-system@650800000 under /.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-syste=
m.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
> new file mode 100644
> index 0000000000000..69e4e71aa2062
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml

[ ... ]

> +  reg:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      The "system" register region contains GPU system control registers.
> +      Partition-capable GPUs additionally require the "assign" register
> +      region for hardware resource assignment.

[Severity: Low]
Could reg use an items list with per-entry descriptions instead of
maxItems: 2 and a free-form description?  Since reg-names defines a fixed
positional set of entries (system and optional assign), documenting each
entry in an items list with minItems: 1 matches DT binding conventions.

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1

[Severity: Low]
Should clocks be listed before interrupts here to follow the canonical DT
property order (compatible, reg, clocks, interrupts)?

The same interrupts-before-clocks ordering appears in the required list
and both examples (including the child gpu nodes) of this file, as well as
the gpu@100000 example node in arm,mali-gen5-am-arbitration.yaml.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209161518.3540=
772-1-karunika.choo@arm.com?part=3D1
