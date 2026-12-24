Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105547;
	b=IpZngEeweNvTLW06wbJxbyZtSsgGH9x9cIc5JMeYEGqP5vVz0HoDLCWU1PAs05E4O2S0
	 8MVMb4RVTf8dDhedgHxxkzi4ZBYqSxO7Fo0SnEMccBdA5DNBY0nzNlb3Ekr5nz/wwxeGE
	 z/Thpe8mKFUTTtZ97+rCdmLQB/j5/kKIkUnKuNkv/VwD91elVueY3Qz3DuUXZMERL60ew
	 ADkE5WjUR6PPESM43kDPMjFVNEp0FFgxx47YvpnU1o9no8Q2eRGcZKoJcqvcgVFB+IVSB
	 7kkfdppXvqchWsyyvGSTQmzK9LG+fSqQA3jyKPN/GvcxszFl5jHjUSgyDNg30OZ+yMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IyPbAU8d3wJ9vP/QK2VkOR5XMl4eH/JHBH8z5NKNGg4=;
	b=USItYogx/oKyiOzUTcOT8rAr/bkyBzkZ/zdAGgK8JhLUfm3PBdo5xiYuNy/6u3qBe7xK
	 WhZ78YaEhiJLnE+SI0+ndxCHtrtzivrW0Ugmc2P8jgpngpRR1DHiggcQ/umDcvgMEDWpo
	 oCNLhgmR7/bWZncVPB8CImcHsQ544Ai1sjY6w9ugjVh+s/wHV+c8DUmnUHweELXHQHsad
	 xDoiM0TV4Ea4qOOo2K+RdWSw6YhRIxJVW/vZl8d7ne+HObpPZRitjIWrjxZl+DULOcsON
	 wyY26VTnRdHC+tm+dMu1IM9la/GGadEUrErJGMz7w+K7ccY9DbyKiU9llKMA+VGj4ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2+iF5Q8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84D1606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 09:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2+iF5Q8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27FCE1F000D9;
	Thu, 24 Dec 2026 09:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105547;
	bh=IyPbAU8d3wJ9vP/QK2VkOR5XMl4eH/JHBH8z5NKNGg4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k2+iF5Q8OZ0T+27zsShxqFK+lhMSadgiBilDbZm5Xro6ZqcFB6Qkukf//QVbccBVp
	 ljS+hq+T/NZhoKTt8aa/5ayDzFRanqdFWDA/GkeiX7BYV5sgi+R8EoSy69GsUrXyBg
	 D0l6rcN5UvTebbPwTUCL/9CFhyxaTxDR5yW9lSz/YzkYI87AXI6GdvvOmagsbzBAt3
	 nkTEo8a/Y7uah5T91gFl4XRPviQby7LfOHILDcwBfF3N3R523qhzeiAk/sGiwuxcbc
	 Jp7q1Hz0L7FwEjmCQD/AFcrNfWxXt54xZd8Uo/mszeuaqjT9g3O/Kx/W4skaKyArd5
	 VyUYDJBWFfXXQ==
Message-ID: <sashiko-outbox-287155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vyacheslav Yurkov" <V.Yurkov.EXT@bruker.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-feature-timeout-ip-v4-1-aa195b1a6542@bruker.com>
References: <20261224-feature-timeout-ip-v4-0-aa195b1a6542@bruker.com>
 <20261224-feature-timeout-ip-v4-1-aa195b1a6542@bruker.com>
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
Date: Thu, 24 Dec 2026 09:45:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: bus: hardcoding address/size-cells to 1 blocks
  64-bit SoCFPGA
- [Low] dt-bindings: bus: child patternProperties rejects nested buses
  without reg
- [Low] dt-bindings: bus: non-canonical property order in
  axi-timeout-bridge example
--

commit 33d493fd130ef0c298a281da4809b957e2d303db
Author: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>

dt-bindings: bus: Add Altera AXI Timeout Bridge

This commit adds the Devicetree binding schema for the Altera AXI Timeout
Bridge (version 22.2) FPGA soft IP.

> diff --git a/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridg=
e-22.2.yaml b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge=
-22.2.yaml
> new file mode 100644
> index 0000000000000..b9dccaf28bacb
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/bus/altr,axi-timeout-bridge-22.2.=
yaml

[ ... ]

> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1

[Severity: Low]
Should #address-cells and #size-cells allow 2 cells as well?  64-bit
SoCFPGA platforms such as Agilex use 2 address and size cells for FPGA
fabric regions (as in arch/arm64/boot/dts/altera/socfpga_agilex.dtsi).

Fixing both to const: 1 causes dtbs_check to reject 64-bit downstream AXI
topologies.  Allowing enum: [1, 2], like simple-pm-bus.yaml, would support
both 32-bit and 64-bit platforms.

> +patternProperties:
> +  "@[0-9a-f]+$":
> +    type: object
> +    description: |
> +      Device connected to the timeout bridge.
> +
> +    required:
> +      - compatible
> +      - reg
> +
> +    additionalProperties: true

[Severity: Low]
Will requiring reg on every child node reject nested sub-buses or
fpga-region nodes behind the bridge?  Combined with additionalProperties:
false, this causes dtbs_check to fail on downstream bridges that define
ranges without reg or lack a single-cell hex unit address.

Using anyOf to require either reg or ranges (as in fsl,imx8mp-aipstz.yaml),
or leaving child validation to each child schema, would allow nested buses.

[ ... ]

> +    bus@10000 {
> +        compatible =3D "altr,axi-timeout-bridge-22.2";
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        reg =3D <0x10000 0x10>;
> +        interrupts =3D <0 12 IRQ_TYPE_LEVEL_HIGH>;
> +        ranges =3D <0x0 0x10010 0x1000>;

[Severity: Low]
Can reg and ranges be placed right after compatible here?  Per
Documentation/devicetree/bindings/dts-coding-style.rst, reg and ranges come
before standard properties such as #address-cells, #size-cells, and
interrupts, so scripts/dtc/dt-check-style in strict mode warns on both.

The schema's properties and required lists also place interrupts before
ranges rather than in canonical order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-feature-ti=
meout-ip-v4-0-aa195b1a6542@bruker.com?part=3D1
