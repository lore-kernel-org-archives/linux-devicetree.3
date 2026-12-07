Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634935;
	b=MRSRDOeEZWKAjdUEohjB5sokL9e4sGB2uiw0rMu27Zp4pu/ygygV4qF97u9CRDaHbiTa
	 T9UCoANl3m+ak1dcves5bIWDSkKn8Aoyx4C9aUthZfG1JLCpIFm8W3knVXey2rpNrfQX+
	 QLab9ONLG/Uz3u0PSP3/BB3rVP8bfv5WjskilPoNqTpAWpKkkEfrAhL/JZmwQVupL5Am5
	 N2tIgmj5/cIzhye9LsAKk7kEB+e83wAJ5W1HSsRMM7Fitx1rlxRitNAHJW0zfLpD5UmSZ
	 Mq3KOhntHXhQeGfhg6yqGxD2GMYy2MJRmtePsXVZMrhDHFeStqu9Ak/0n1kSg7PqZ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634935;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2JFzNw81CD8DSpv5FMn4l8CAFY2SvQIRo6k4wvmIzTw=;
	b=CsXvGZvp/U9SQ6JiWhTUTJeL+QW50xEw0R54n79JjiDcZ8TvrQ2sebUUyvOn/u7c3Bl9
	 UqrwUItfFOgUrYh4AlqjrPR0sgET7RlzKbPXXFSF/ACSBxN7oo8IbDrvGnurrhhmQygZc
	 NkY1xH8gTR8y7sKtDVZQTALMYBPyiKqb/OePo3dj6wlLo0jbQnC68Swoxt2IMF7X8rwr2
	 EffRJUi1t+p3OTnIExt7lX3SnH/GE+8tzYP7zYnNKpgqtwy0oBy0LJ6pPohnK+uBYqZXa
	 jYNVHp+guQ0BIPxoacdYlDnZdjVey6GYBBxUxkpge7o5mOnpQUtn/V8S1/Y0COgGN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsvWso1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF2C606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RsvWso1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A9001F0093B;
	Mon,  7 Dec 2026 09:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796634935;
	bh=2JFzNw81CD8DSpv5FMn4l8CAFY2SvQIRo6k4wvmIzTw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RsvWso1mRhTMofoGp+S2NRaO3sGLppUzPGKgh2m0ELc60oKzcQ76Bmb20hWiGtbYm
	 FVkzVf0+BF9atQjnsJlXx+sEjK2UnvW96OZ3mvvU98jFfYSDoV2f0GCJPAEXUPqOEL
	 IWkH5w4Nz/dYH0t11giUE+KQi0+beD7r9k2CuWzzS5/FHm8Uuc6/0RKNLmgaZdUuKx
	 twQoRj36uNC1koupbdFPyHKpNFIDmwXXIskbmcy22g0E0mey7g+vMUXOh42xQluFel
	 oAd1gpPVkQ81Fa//pvGBP4YG51eYSzNDeMxyJQExFnl5qWB3owBXeulLVDoJwCFkbU
	 nI47z2qOgv3fA==
Message-ID: <sashiko-outbox-253670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC
 SSI v2.02a controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207085728.190151-2-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
 <20261207085728.190151-2-prakriti@synopsys.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 09:15:34 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: spi: missing else in interrupt-names allows 2-4
  unnamed IRQs
- [Medium] dt-bindings: spi: reg-names minItems conflicts with allOf reg
  conditional
- [Low] dt-bindings: spi: DTS example uses 2-space indent failing
  dt-check-style
--

commit b24f9bf762896b4c7ced3fff292d037cc301db4a
Author: Siddhant Kumar <sidkumar@synopsys.com>

spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller

This commit adds the Device Tree binding schema and MAINTAINERS entry for
the Synopsys DesignWare SSI Gen2 (DWC_ssi v2.02a) SPI controller.

> diff --git a/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yam=
l b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> new file mode 100644
> index 0000000000000..2cc7d9f4b1049
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> @@ -0,0 +1,142 @@

[ ... ]

> +  reg-names:
> +    minItems: 1
> +    items:
> +      - const: ssi_base
> +      - const: xip_mem

[ ... ]

> +  interrupts:
> +    description:
> +      The DWC SSI Gen2 IP exposes per-source interrupt outputs alongside=
 a
> +      combined ssi_intr. Provide either a single combined IRQ with no
> +      interrupt-names, or all four named lines in the order below.
> +    minItems: 1
> +    maxItems: 4
> +
> +  interrupt-names:
> +    items:
> +      - const: rxf
> +      - const: txe
> +      - const: txaf
> +      - const: wsf

[ ... ]

> +allOf:
> +  - $ref: spi-controller.yaml#
> +  - if:
> +      required:
> +        - interrupt-names
> +    then:
> +      properties:
> +        interrupts:
> +          minItems: 4

[Severity: Medium]
As reported by Rob Herring on v2 [1], should the interrupt-names
conditional include an else branch setting interrupts maxItems: 1?

Without an else branch, a node that omits interrupt-names falls back to
the top-level minItems: 1 / maxItems: 4 and passes validation with 2 to
4 unnamed interrupts, even though the binding expects either a single
combined IRQ or all four named lines.

Also, the four interrupt-names entries (rxf, txe, txaf, wsf) have no
per-entry descriptions of the hardware signals they represent; moving
per-entry items descriptions into the then/else branches avoids
restating the item-count constraints in the interrupts description.

> +  - if:
> +      required:
> +        - reg-names
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +    else:
> +      properties:
> +        reg:
> +          maxItems: 1

[Severity: Medium]
Does this reg-names conditional conflict with reg-names setting
minItems: 1?

A single-region node with reg-names =3D "ssi_base" fails validation
against reg: minItems: 2, while a two-region node with only one
reg-names entry passes with an unnamed second region.

If reg-names is only meant for two-region nodes, dropping minItems: 1
from reg-names keeps both properties in sync; otherwise, conditioning on
reg: minItems: 2 can require two names in then and limit reg-names to
maxItems: 1 in else.

> +
> +examples:
> +  - |
> +    spi@20100000 {
> +      compatible =3D "snps,fpga-dwc-ssi-2.02a", "snps,dwc-ssi-2.02a";
> +      reg =3D <0x20100000 0x1000>, <0x60000000 0x10000000>;

[Severity: Low]
The DTS example uses 2-space indentation per nesting level instead of
4 spaces, which fails scripts/dtc/dt-check-style in strict mode.

[1] https://lore.kernel.org/r/20261130164106.GA872464-robh@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207085728.1901=
51-1-prakriti@synopsys.com?part=3D1
