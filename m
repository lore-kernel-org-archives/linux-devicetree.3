Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058150;
	b=HSBgemEqCxxyTZvRu+6hGI53J1EWvnOxNDKuOHCJgM1TWwXcH+z1DU2L9V2ltxUbC0hs
	 lOF38t8h23myi5shDj0nu+yrUwdQZIPpSyW087b7hfXQq/4ZivQtEw7l5YDQBHRlLOTSb
	 Lj6oO1HTLlTExrDydaQEaWD2+Xp816U7KpyvbT3YKadl+wx8gEj0NmGvt1dP+AAXCpASG
	 pkZgiVKWROaabPiRihEBvLOKvygm290/ETyJzuJmd1VLlV+/4YKjXm0a7mwOfG9AEufy8
	 So/kpUmW+h47uDF66wFYKa2leQRego2iJXWo63SBT+6MYOaFHbL+B7A/8JrpVBqM3uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sJiUj+EguKgG5+2NATknbzknfe2KAViYSA8fb9zP1A4=;
	b=YObPkrJQRs+mDkQfPn85Xy5BVb0Tlsi0+UzAbxsfQIuBvYDtDnHOV5QeHEekZ6GS6XV1
	 D6aphIGZ+UGSPrVPeLrom1EAxWD8hukI8biG7AmXJ0lGfMwnBsa6ZlvJ/4cOxD2NTDyNv
	 8MEHVDZy8o89NYcW5LmVUO3MkGjymSZmiWSroufbOpLSjAKR0mMtcRnTIn3/IahCCIR52
	 b4ACXA6r2LRUzJEgks7WvgkjU6MkDmi+3hH+2FvzWEw7qKj9Ibx36fG95YZ/Hq4nnE0Dt
	 73Nc8hUE+Ly7SacaUKYpBbZMkpMX0mYEF+OXqwxlVcdAZPuigdBlg/2Xqo1W3dakhjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juMPQaqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB60606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juMPQaqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E221F1F01564;
	Sat, 12 Dec 2026 06:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058150;
	bh=sJiUj+EguKgG5+2NATknbzknfe2KAViYSA8fb9zP1A4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=juMPQaqMaBHJn4Et9AUuwF1+8QJWBmqMk9kmrJbpu0qAWuZCSgR9up4WbKcXziJVL
	 DQcVWWi2TaDeqj8JX3ss+vgZgRIk2peIMxesoLvltov4MxQ78mKXxLjz5OCMT+0PRg
	 yfjL2UAiFudywI8WFv/I0V7NNfDmW/extU9+Nh5DKiHUIidcAww48kLZI6xfjZx+AD
	 7oZwRW8gmdilLOACnH4mPhb/0pTTIkH5uPwwQFNhPz8UqaWP6+RfFHR7WgdSxi/Dqr
	 o3chadLoZzu1zVra9XywEqvZXTDZ4vTQZDH0i3pjro4QWuyyRxILK0HjomjeV2EVUt
	 O7ilFnCwVRhQA==
Message-ID: <sashiko-outbox-265138@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261212-b4-cs7542-nand-v15-2-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
 <20261212-b4-cs7542-nand-v15-2-178a2b9d060e@gmail.com>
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
Date: Sat, 12 Dec 2026 06:49:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mtd: hardcoding jedec,spi-nor.yaml ref on spi flash
  children
--

commit 39768e695742b50284d982ceb0364e933db49d3f
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: mtd: Describe the Cortina CS7542 flash controller

This commit adds the Device Tree binding schema for the Cortina Systems
CS7542 flash controller, covering its shared registers, data aperture,
clock, interrupt, reset, and its NAND, parallel NOR, and serial flash
subnodes.

> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.y=
aml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> new file mode 100644
> index 0000000000000..0a1df3e626131
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> @@ -0,0 +1,221 @@

[ ... ]

> +  spi:
> +    type: object
> +    description: Dedicated serial flash command and data interface.
> +    $ref: /schemas/spi/spi-controller.yaml#
> +    additionalProperties: false
> +
> +    properties:
> +      '#address-cells':
> +        const: 1
> +
> +      '#size-cells':
> +        const: 0
> +
> +    patternProperties:
> +      '^flash@[01]$':
> +        type: object
> +        $ref: /schemas/mtd/jedec,spi-nor.yaml#
> +
> +        properties:
> +          reg:
> +            maximum: 1

[Severity: Low]
Should '^flash@[01]$' avoid referencing jedec,spi-nor.yaml directly?

jedec,spi-nor.yaml is a standalone leaf device binding that requires the
jedec,spi-nor compatible and closes the node with unevaluatedProperties:
false.  Hardcoding that $ref here causes dtbs_check to reject other valid
serial flash bindings such as spi-nand under this interface.

Setting additionalProperties: true on '^flash@[01]$' and constraining only
reg, as in Documentation/devicetree/bindings/spi/rockchip-sfc.yaml, lets
the matching leaf flash schema apply automatically by compatible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-cs7542-=
nand-v15-0-178a2b9d060e@gmail.com?part=3D2
