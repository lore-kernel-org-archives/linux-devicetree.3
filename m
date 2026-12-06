Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582049;
	b=D65AS22ILTmq/k0Jqm85fPhLePvkc1XAFviywpeGT0hXyj5SDS53RZqgfxOGG0xqQyZa
	 c3+SZawqVArSr7H2v29rqxYiOy/cSkqDeniJBrLEg4siOV7P9MSXLBtGZbpaTnpnznPaA
	 MeiHFNl6fIiBcYbw54M2drCdLq4pvAUzj32LxIv6zhykkc5PPhAkN68HqlMlu+HilNa5x
	 eFv4CJWIn23wdP3oqyLXigqnvD2Nn98bGHEukmuWGNVBsNKfP8QDE/73jJO6to1C5JgBz
	 in2DVMyF2Io4JRbP3vBRtvitwtAF8ZBHHRjgj3L8Xah0P9rdEaQS5PxH6GfCx77R7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582049;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VP+R8ISR0htR+mUGtF7u9dZ3fbJZGmHjNiTxjUv75G0=;
	b=GOlrkEeHp/wz2Wp+2EeDwMUYoE5F3yJNF+XLcY8VVDGoYfLd08m8cduPtosP3s/zoUWD
	 9tfRRIzuXY/rnO+KYUK+lr3Z+KtJfvfReUJ+BH9zeAY35S7n4RF24VWS8V0x2OPKbgJT+
	 xs4Zj/tDe0lWtqJGNl9ewXDaW60brTnCpyzhNZl5rkGdK05SMRilTVrKoJ/Id+nUIlBHf
	 s/6bvi6zwxoG6cmpBieUDUnLoHt6GcNLzshb2i4GaX8RtMpXBP6S37pwMmxQvKg7Pin9C
	 fYdDfbO1loXlSqdObM77SMCoBQTC+3IgDJB+KUOIdSUxEDok1nxI8PC1j3bUvwP1PYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig7K4cbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06435606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ig7K4cbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FC821F0092B;
	Sun,  6 Dec 2026 18:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796582048;
	bh=VP+R8ISR0htR+mUGtF7u9dZ3fbJZGmHjNiTxjUv75G0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ig7K4cbGZhBBB0nMi78uvXlM754Gm14zl6vswdP9WWSYvD13l4izy8usZsXww8YsI
	 4wwstfHhCVQG5jK28TItm1wQGRNIBmapZlX43NCaEMYK4EZ5kVf+PJgI1/NffrI8b+
	 aTlTCGlF9JLIVruvrYd5uqVoCcaujcNFMUY3wuz9PHWIGDQ6lQV/th/+SZgIeo8C/+
	 dO/+ro/CmmqS04tLWHYBBNa3YhwM6a7Br1OnDmrMUnjHLcuqT9oZo1Z3bHCzOJQqju
	 ZawtUUrfkVdKnVC8fLyBg3JKz88zzDWL4yxxoVH3snKPYtuTfMXtBWAW2IXfu1awnS
	 YtrrSMQ81KLVQ==
Message-ID: <sashiko-outbox-252709@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600
 SSP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasanth Kumar Padarthi" <prasanth.padarthi10@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 18:34:08 +0000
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
- [Low] dt-bindings: remoteproc: aspeed,ast2600-ssp omits examples
  section
- [Low] dt-bindings: remoteproc: aspeed,scu ordered before memory-region
- [Low] dt-bindings: remoteproc: commit message cites unexplained lab
  layout
--

commit 0be4865c89a740a44e9efa72681ca1f6f0f31f8b
Author: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>

dt-bindings: remoteproc: Add ASPEED AST2600 SSP

This commit adds a Devicetree binding schema for the ASPEED AST2600
Secondary Service Processor.

> Describe the SCU and reserved DDR resources required by the AST2600
> Secondary Service Processor. Keep the lab firmware layout and window
> size policy out of the binding.

[Severity: Low]
Could the commit message explain the hardware rationale in self-contained
terms instead of referring to "the lab firmware layout"?  It would also
help to note why an SCU phandle and a single memory-region are sufficient
to describe the AST2600 SSP without reg, clocks, resets, or interrupts.

> diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-=
ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.=
yaml
> new file mode 100644
> index 0000000000000..abc9496f022e2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
> @@ -0,0 +1,35 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: aspeed,ast2600-ssp
> +
> +  aspeed,scu:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: Phandle to the AST2600 system control unit.
> +
> +  memory-region:
> +    maxItems: 1
> +    description:
> +      Dedicated no-map DDR reservation for firmware and data. The DDR
> +      base must be aligned to 1 MiB.
> +
> +required:
> +  - compatible
> +  - aspeed,scu
> +  - memory-region

[Severity: Low]
Should memory-region be listed before aspeed,scu in both properties and
required?  Documentation/devicetree/bindings/dts-coding-style.rst places
standard properties before vendor-specific ones, and writing-schema.rst
applies that order to schema properties and required lists as well.

> +
> +additionalProperties: false

[Severity: Low]
Should this standalone binding include an examples section?  Without a
top-level examples key, Documentation/devicetree/bindings/Makefile omits
the schema from CHK_DT_EXAMPLES, so make dt_binding_check skips example
compilation, schema validation, and dt-check-style checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206182304.1051=
50-1-prasanth.padarthi10@gmail.com?part=3D3
