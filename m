Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631934;
	b=rpoHTg1MzQ7HTpvPekJffC7CMhI62YqyZE8fCgadEl9hgYFkuMv96dm6vrbVU0BYcKdv
	 RfOpNfsQSdBKx5rbMTSPuCaXJ26eECFq2emtiaRxaQ6OvZLh6CRhQQTLB1VdyPGuCgDlP
	 RtRZcY/rR9wRqa4V2FZK14gp5cvot3+u6fIAT8wnbXiigKXzgNCj2yWreP/ex/2pNih2l
	 BYDsyxe3L2/Oh7l5Z92Jr28dliFDR05It9kfUBk9CeHR9D/X9IhzWwrJeWVUERpsmjzSL
	 fOvSewuaK6sutMzCjVkq/d1IgnaINxkSzzJ1Qz6cFct1DvcERUEmM9VHnoR2VLBJQtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xCm4Fy2VkZaMkFag8eGy2mkviewYG5GX5Nj7rU8UxOg=;
	b=5muyZDlUXa63cE9aU4xZzc38gNiRWOUGrCdmnSquT98Rh/6DZJNps1oR1fJ0Kk5OdoBF
	 0H7UOalhY+ewd1VwZC/Zk6WCnwXwEypIEK7nYUowVZSJVaMH+Q/VGK5NSdz4RUoP1piqT
	 zuuk6bQYnGgteNrNCU0whcA1D0Cx4b+CL6QZIRoDynGwmi0Np+RIRr7H7GK8IsEnLRKJk
	 wuIQnPFNls6/wqox++VG414VT3xUSVaMZ3K6UsJU1gMjmIz5jnlrEsL+WelGDfw5wYnHM
	 cETHEqcnkgAoD1b3uUSs+7hNfcwpsRuXqQT7pvXMwrpQWOVh0gafWuRs3qElyZDmT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmmhKqjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7809A606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmmhKqjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B17C11F00936;
	Mon,  7 Dec 2026 08:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631934;
	bh=xCm4Fy2VkZaMkFag8eGy2mkviewYG5GX5Nj7rU8UxOg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bmmhKqjROnlCN7JMBaBw8X+ye1Riv9goI1am8+2HZ0kXWDPSSAIbOhK2Fn0Dsj/0F
	 D5hoa3EAHAL1aKbTUUGLMTrcH9ZgombJXGroDGp0mHYzFstEiemJks52RQGpnU8Hai
	 E97/WaRfYW+xLOo3rBTWUr+203bgBsZD0IUlZ1oGmEzHiUkKFY11uiU4IMlGF5WdHi
	 u7xIdanlKG8WQFb53kY/RHPe3J2+ncqabWIbdoFThbn8yeFW40zv6X+J+BGWqTqqq2
	 X4IZgUyiyYHQHI3DgaMF/0gSCLOBEiOuxbvB1LNDfyFWXf6lOApSX5bR5efB4w8XWp
	 60d/6pUSB8ELw==
Message-ID: <sashiko-outbox-253560@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261207-b4-cs7542-nand-v10-2-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
 <20261207-b4-cs7542-nand-v10-2-cf1eeb051708@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:25:33 +0000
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
- [Medium] dt-bindings: mtd: cs7542-nand claims shared multi-interface
  flash controller
- [Low] dt-bindings: mtd: cortina,cs7542-nand omits hardware DMA
  properties
--

commit 139458065f2b1f34a807d871295e0e0d089a8a86
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: mtd: Add Cortina CS7542 NAND controller

This commit adds a Devicetree binding schema for the Cortina Systems
CS7542 flash controller configured in NAND mode.

> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.ya=
ml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
> new file mode 100644
> index 0000000000000..552521c366440
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-nand.yaml
> @@ -0,0 +1,90 @@

[ ... ]

> +description:
> +  The CS7542 flash controller on the AXI peripheral bus can be configured
> +  for NAND, parallel NOR or serial flash. This binding describes the blo=
ck
> +  configured for NAND. In this mode it has two chip selects and supports
> +  8-bit and 16-bit devices, programmed I/O, hardware Hamming ECC with
> +  256-byte or 512-byte steps, and hardware BCH ECC. The controller regis=
ters
> +  select the bank exposed in the data aperture. The flash controller also
> +  has access to the shared SSP DMA engine.

[Severity: Low]
As reported by Miquel Raynal on v2 [1], should this binding also describe
the hardware connection to the shared SSP DMA engine, for example with
optional dmas and dma-names properties?

Because unevaluatedProperties: false is set below, any device tree that
describes the DMA connection will fail dtbs_check.  Bindings should
describe all wired hardware resources even if a driver only uses programmed
I/O, or explain why no DT property is needed for the SSP DMA engine.

> +
> +allOf:
> +  - $ref: nand-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-nand
> +
> +  reg:
> +    items:
> +      - description: Flash controller registers
> +      - description: Banked NAND data aperture

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +    description: Flash controller interrupt
> +
> +  resets:
> +    maxItems: 1
> +    description: Reset shared by the NAND, parallel NOR and serial flash
> +      interfaces in the flash controller
> +
> +patternProperties:
> +  "^nand@[2-9a-f]$": false
> +  "^nand@[01]$":
> +    type: object
> +    $ref: raw-nand-chip.yaml#
> +    properties:
> +      reg:
> +        minimum: 0
> +        maximum: 1
> +    unevaluatedProperties: false

[ ... ]

> +unevaluatedProperties: false

[Severity: Medium]
Should this binding model the shared multi-interface flash controller at a
parent or controller-generic node rather than claiming the entire register
block exclusively under cortina,cs7542-nand?

The description and resets property note that NAND, parallel NOR and serial
flash share the controller and its reset, yet this NAND-only schema claims
the full register block and interrupt while limiting children to nand@0 and
nand@1 with unevaluatedProperties: false.

On a board using NAND alongside parallel NOR or serial flash, a sibling
node cannot claim the same MMIO window without resource conflicts, forcing
a binding hierarchy replacement later (as with st,stm32-fmc2-ebi.yaml and
st,stm32-fmc2-nand.yaml).

If hardware strapping strictly limits a board to one flash interface at a
time, the binding should state that constraint and explain why resets is
described as shared across all three interfaces.

[1] https://lore.kernel.org/r/87pkvryiii.fsf@bootlin.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-cs7542-=
nand-v10-0-cf1eeb051708@gmail.com?part=3D2
