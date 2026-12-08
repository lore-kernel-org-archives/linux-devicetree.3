Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712184;
	b=uiCBi31na4h60CpmrL7NhHec1GW3oDFMWo9uqp0t2IJ7Cd40VMdx5tJhXtcaMADutGyS
	 IpAEEVYZS1Gas5WEQarXh/G5O88z8gD7FuvQUBhOHUX2AY6rYRzXFjkT2BfL+LyL1pMgY
	 uiI3ir3BA9040oEGHZ+K6fkjtHS2VmAKCmMUarIZFlMCBpV7DGZ5bZGMpzxbApAyplZ1o
	 HNXXDwB6bU6h5BVdgOHI0TC/ybaLVBAMP7pjPFI/BS+5YDaegFYcaK4DB5lZRVwKy/6Am
	 5Vr/uKb7s6zG2RakvpIktYTHAhi0orM0Y1sxz5eOWKyozs62ndIK3DsDCsef7PWs2xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712184;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NU+cXX1iEIgrXp7N5nh1U9xAEKAiNHv5kG1ZGu3BBm0=;
	b=cI03EFkTYmLPhpSEHbLg/7Ihn5wvQRuDKRlhF1/n3zjlzhpIXSP4PGAUV6OFNbWDllfA
	 IsGVnQntIivQEJrlqLZ810X1hdDPErmFYQ4XPnwHBTaPlZ5Ndk3vuHZ08aReG3vIu1Uoc
	 Y9tn2a8Q9wqhUdPzlOUeSHFSnUap9m1fdBeM4JItiJKM5MqAEeK7e+BQdiSs6Tim1nQzE
	 0TmRi00ClDl0ssFSSW2qSGkB4ygFhEsd/J1i5CUisze6L5h1TI+iw9fYnRqUG9elHESwK
	 1dEJktYptzodY5tqCCM+QvqQBXhXDmitqXSnBlG6fJWmO/DemlPjhc9b2o88lDXvYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXawgpsq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002D5606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 06:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GXawgpsq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DC441F0092B;
	Tue,  8 Dec 2026 06:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712183;
	bh=NU+cXX1iEIgrXp7N5nh1U9xAEKAiNHv5kG1ZGu3BBm0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GXawgpsqCB6MxeguQNJW5LH8Jokc+8hJJjswn5An/ZwlqfN3rSav0D5b/CmFOe6em
	 HPjhwJIgKiPgEzHKoYYI2VdTUCU1ve7hM635pYD8WCGZwYIY51R0aqYKZZCmI2X8ew
	 bzqgCQEc0AoaqIi8YAiZagkQgOyb4h+VoeM6yBMqfGJPc248hF4cTI/uirUAG2AzeR
	 xiIBKVKIbsqOAlfRL+FWEAnDYRqLb4eeBeEp8gxK4jCDuaaboS/kNGYpuxuobwQMvN
	 3f7LTrlBHp1UkO49nFW/IAUIs+AT1nsRbyLa70lp2+fthCdzMiSZh9nxxDVzOfzPcW
	 ZNOPbrLQlpFQQ==
Message-ID: <sashiko-outbox-255881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 2/4] dt-bindings: mtd: Describe the Cortina CS7542
 flash controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, "Markus Elfring" <Markus.Elfring@web.de>, devicetree@vger.kernel.org
In-Reply-To: <20261208-b4-cs7542-nand-v12-2-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
 <20261208-b4-cs7542-nand-v12-2-b28d2a8032e0@gmail.com>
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
Date: Tue, 08 Dec 2026 06:43:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: mtd: cs7542 nand-controller fails to constrain
  nand@2..f
--

commit 02467e7de394de34224e1c2d99e201fd4966fe7b
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: mtd: Describe the Cortina CS7542 flash controller

This patch adds the Device Tree binding schema for the Cortina Systems
CS7542 flash controller, covering its shared registers, banked data
aperture, and NAND, parallel NOR, and SPI flash child interfaces.

> diff --git a/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.y=
aml b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml
> new file mode 100644
> index 0000000000000..8e3a08a81cdf8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mtd/cortina,cs7542-flash.yaml

[ ... ]

> +  nand-controller:
> +    type: object
> +    $ref: /schemas/mtd/nand-controller.yaml#

[ ... ]

> +    patternProperties:
> +      "^nand@[01]$":
> +        type: object
> +        $ref: /schemas/mtd/raw-nand-chip.yaml#
> +        properties:
> +          reg:
> +            minimum: 0
> +            maximum: 1
> +        unevaluatedProperties: false
> +
> +    unevaluatedProperties: false

[Severity: Low]
Can nand@2 through nand@f child nodes bypass both the reg maximum and the
chip-level unevaluatedProperties: false here?

nand-controller.yaml matches ^nand@[a-f0-9]$ against raw-nand-chip.yaml,
which has no upper bound on reg and sets additionalProperties: true.

As a result, a node such as nand@2 with reg =3D <2> skips the local
^nand@[01]$ subschema, yet is still marked evaluated by
nand-controller.yaml.  The parent unevaluatedProperties: false then
accepts it along with any unrecognized properties inside it.

Matching ^nand@[a-f0-9]$ here (and rejecting ^nand@[2-9a-f]$ with false)
would enforce the reg limit and chip-level unevaluatedProperties: false
across all NAND child nodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-b4-cs7542-=
nand-v12-0-b28d2a8032e0@gmail.com?part=3D2
