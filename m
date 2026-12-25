Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798177787;
	b=qcNYFnZ3Hv6xuTT7JFOfIu4JlVdqzI1k79+PM32khC1HSEbjhOOhOI0042Y/H27siunB
	 Vua5cXgEy7qVgrie0YkniIvY4M9yJDbc88xdquNpAM1HbNG4A+0+Rct9KA+1ymlGCc8+Q
	 GL3RNIuV1ObKTSbX/prJAsc2YY5cLWAV6JPgIAdZTUwAmK/14A+8TVLHIfeYNOO4ocO+i
	 GaUr1Dsc/M5s2soT3SFE1kNig6GSNldbMXGldlnIS3KBFSRFcztkWSvlQWgit08UbIWTZ
	 lvzjEHzDq1Z8IK0u9jy4kXmE9X36uISNL15Om4Jm2uXQemA768nddiXE/0l0iZOxulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798177787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QLeZ9vlQjRbvW/hOrOB7UkEiIRcB9Ew8fZ43vn/LJgM=;
	b=2x3aFQnXGKopZ3hkHtN1NJeYOEW1zFDkVwKVktcbjTJUtlcwOG4MYoRkZt7B7zQBkPYQ
	 xWcsKm7h+M4fbFGTwBrqtmmnef8WE1qmt9iaRpKPXWi5sanbtCk3UJE0WwlkpMWL0fitI
	 3ztNo7ZTvgraHhLf9Mosc1hFDqiRUZpc8UxLHOhXG13rA6JCuBkoC1MPJ/eqeFT55w3AA
	 sD4SiHeeADxojWBO3yffFIWUX0RL6D/F9FXg3CnGwBYsAz0P3o7OKkyHmHcZgZ5DIUL0z
	 ivCaQoL5uZHa0sDqMqd7Uozj1wvB7kvHIqNhGHQVlYVwDW4iEl9UBDVqaHTy+exBzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctYILTx7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80592606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 05:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ctYILTx7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312811F000D9;
	Fri, 25 Dec 2026 05:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798177787;
	bh=QLeZ9vlQjRbvW/hOrOB7UkEiIRcB9Ew8fZ43vn/LJgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ctYILTx7CkxQjqksMNK39xxLDM+G6JtUI4wmllk4weDHG3aeUx6hEgv+ilL44pwuE
	 jPbdUeysCMbJVk2oDL/BZpvLw2RDPtAzFSiIGXs35ZBv8MuWeH0Te5XW7ZfP9mxJUq
	 ugDDmq15GHNrLltJtRGiqaJ4sJtrmaHT51asrM//O1ti2F7ITo2ZFG5ediHb/06+jW
	 NWiNdxzJmZ8Z6UVG7IWpPxcrrCncLM0C8UpkpCCJRYPwO99oSOwHb0vg/B2bfN4LeT
	 FxbaF/R8O/9SNvPg4ml3R5790yu2UfrI9GpyFCKK6PaFK2KuJDp9MaVINMZcynq41W
	 UTq8NMtrpBNEQ==
Message-ID: <sashiko-outbox-287935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC
 SSI v2.02a controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prakriti Sharma" <Prakriti.Sharma@synopsys.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225045916.410247-2-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-2-prakriti@synopsys.com>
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
Date: Fri, 25 Dec 2026 05:49:46 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: spi: snps,dwc-ssi-2.02a: generic fpga compatible
  mandated
- [Low] dt-bindings: spi: snps,dwc-ssi-2.02a: missing per-entry items in
  interrupts
- [Low] dt-bindings: spi: snps,dwc-ssi-2.02a: raw interrupt literals in
  example
--

commit 5c8b988bf35ff4e976af0deee7845b8a34115082
Author: Siddhant Kumar <sidkumar@synopsys.com>

spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller

This commit adds the Device Tree binding schema for the Synopsys
DesignWare SSI Gen2 (DWC_ssi v2.02a) SPI controller and registers it in
MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yam=
l b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> new file mode 100644
> index 0000000000000..7596bf56aba8f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
> @@ -0,0 +1,134 @@

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: snps,fpga-dwc-ssi-2.02a
> +      - const: snps,dwc-ssi-2.02a

[Severity: Medium]
Should this schema require a generic snps,fpga-dwc-ssi-2.02a compatible?

Compatible strings are expected to identify a specific SoC or board rather
than a generic placeholder like fpga, and neither the schema nor the commit
message identifies what platform snps,fpga-dwc-ssi-2.02a represents.

Mandating it as the sole primary compatible also rejects standalone
snps,dwc-ssi-2.02a nodes even though the driver matches only
snps,dwc-ssi-2.02a.  Consider replacing it with a concrete platform
compatible (and updating examples) or allowing standalone snps,dwc-ssi-2.02=
a.

[ ... ]

> +  interrupts:
> +    description:
> +      Either the combined interrupt, or the four per-source interrupts
> +      (RX FIFO full, TX FIFO empty, TX FIFO almost full, write status fa=
il).
> +    minItems: 1
> +    maxItems: 4
> +
> +  interrupt-names:
> +    minItems: 1
> +    items:
> +      - enum: [combined, rxf]
> +      - const: txe
> +      - const: txaf
> +      - const: wsf

[Severity: Low]
Can interrupts define a positional items list with per-entry descriptions
instead of enumerating the entries and counts in prose?

interrupt-names already defines the ordered four-entry layout, and the
allOf branches restrict nodes to either 1 or 4 interrupts without
describing each entry there either.  Listing per-entry descriptions under
items matches the DT binding conventions in writing-bindings.rst.

[ ... ]

> +examples:
> +  - |
> +    spi@20100000 {
> +        compatible =3D "snps,fpga-dwc-ssi-2.02a", "snps,dwc-ssi-2.02a";
> +        reg =3D <0x20100000 0x1000>, <0x60000000 0x10000000>;
> +        reg-names =3D "ssi_base", "xip_mem";
> +        clocks =3D <&ssi_clk>, <&apb_clk>;
> +        clock-names =3D "ssi", "bus";
> +        interrupts =3D <0 42 4>;

[Severity: Low]
Should this example use standard interrupt defines such as GIC_SPI and
IRQ_TYPE_LEVEL_HIGH (via dt-bindings/interrupt-controller/arm-gic.h and
dt-bindings/interrupt-controller/irq.h) instead of raw numeric literals?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225045916.4102=
47-1-prakriti@synopsys.com?part=3D1
