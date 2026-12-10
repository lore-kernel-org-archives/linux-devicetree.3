Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902889;
	b=Aah5jtr/G3SB1wDqA2uuzo729RmH4dfMswEFXwOw8RRgo/V5rJELzIq2U5ejnvqfwrS9
	 Mk9Y1I0svvGNyVcraOLdoNi8q+X4LY1TdZCA9vet66zfWAvF3QfN09Z90EIWpeYkjEtnm
	 yy6XpSzVZIGVd7i5HymMsHiEwalQFQkOSkxyCZo8w3b7SBQmYa2cXa604FYDf8k5cxOrJ
	 hWDI1I5gpqcESlbotFMV1QJJGnC6IWdXIFj0kUqxYSM353O20+GkXk1jvPKfZqJeuPyug
	 9WEx2Z25wlIaqOpQKkoYJ0qe3uMwhr9DdOZ2Is5wKf2h+0DFzTK7IwgMvGI0ul0k4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902889;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RXBT4/fnDAN3kR3tyJuTlAMtPaXeHMXpGYwSdN+sUuU=;
	b=Wqutgpjlz8DTssliUmLtl/M7KkHUL0b6U+EowPgToNwRyWvAQtG1xWn3dtmRn+sOXm1V
	 c/0CnZbXKxg7f4G9hhBO8HveTMURDT2hXImRIH20J6KGT9Yeqf+ibj/oOahV+xpqeZCZy
	 wvduPxXVnwrGyE4EhkItW4/6sOR/FW3ECdR0oo5R6hzB4E25ShPt7ypn1Tq5ARxTUxuIY
	 yd5QZ6ThSjYZhbeihLAQBQqpwDUxx/fVgs8wvIgpZtEuGm88cAkTIkQ2iYbAzPCj61zkM
	 T8qoUDFIrh0fUaBM3yYN60PMdox2+bTxSRyPYSp8WLhcGZMFkoHyLe0G2lNG1D7/o6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kcS/3z7k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C81606A6A7
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kcS/3z7k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD7FF1F0092B;
	Thu, 10 Dec 2026 11:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796902889;
	bh=RXBT4/fnDAN3kR3tyJuTlAMtPaXeHMXpGYwSdN+sUuU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kcS/3z7kaVboqamXZVQSeaRUtZI3f7vxf8U9MYZXtxWKUeHlgeIQuwEK70U/4cVyt
	 f/Rxy/A9/hD2PaVCmeIgDIx4jxXNKq2yrZNyQO7VkLpCYPog4ReEUUQUsS/0e7bLjJ
	 3NCF4t2/8/9JNeYcdGnUMvUGCj7SlcciKuw/MjxR2uOrgElzDa2E0gpF2EGDdhkWex
	 7GZF6oKXdY4KlFdUwniTEEx11BDXRRk6Z5tpvLyJwREC/jUDnpvebsyUvkL9OoXuw7
	 P+X3D6XkNQDxDeIzTfkZIL2XY6/oxoM1NV8uMaTJ+wDpdxnT5v5DbuzOiUSnAta8Qx
	 puv6so5olrXlA==
Message-ID: <sashiko-outbox-260932@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] dt-bindings: mailbox: add Marvell MHU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Cercueil" <paul.cercueil@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210112412.65012-1-paul.cercueil@bootlin.com>
References: <20261210112412.65012-1-paul.cercueil@bootlin.com>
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
Date: Thu, 10 Dec 2026 11:41:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: mailbox: marvell,mhu rejects standalone
  pci177d,a067
- [Low] dt-bindings: mailbox: marvell,mhu.yaml references driver and
  omits CN10
- [Low] dt-bindings: mailbox: non-canonical property order in
  marvell,mhu.yaml example
--

commit 6f55dc8a7a222b65f7ad60bd30ffb6591238f2c3
Author: George Cherian <gcherian@marvell.com>

dt-bindings: mailbox: add Marvell MHU

This commit adds the Device Tree binding schema for the Marvell Message
Handling Unit (MHU) mailbox controller and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml b=
/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> new file mode 100644
> index 0000000000000..fdd1ca18f95bf
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mailbox/marvell,mhu.yaml
> @@ -0,0 +1,67 @@

[ ... ]

> +  This driver exposes AP-SCP Message Handling Unit to the system, provid=
ing
> +  the mailbox communication mechanism to the system, with the intention
> +  of plugging into the SCMI framework. It is designed to work with Marve=
ll
> +  OcteonTX and OcteonTX2-based platforms.

[Severity: Low]
Should the description describe the hardware rather than the driver and
SCMI framework?  Documentation/devicetree/bindings/writing-bindings.rst
asks bindings not to refer to Linux or device drivers.

The description (and commit message) also only mention OcteonTX and
OcteonTX2, omitting CN10 even though marvell,cn10-mhu is in the
compatible list and example.

> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - marvell,octeontx-mhu
> +          - marvell,octeontx2-mhu
> +          - marvell,cn10-mhu
> +      - const: pci177d,a067

[Severity: Medium]
Will this schema reject standard PCI device nodes that only specify
compatible =3D "pci177d,a067"?

Without a custom select block, this schema matches any node whose
compatible list contains pci177d,a067, so dtbs_check will fail on a
standalone pci177d,a067 node.  Using oneOf to permit standalone
pci177d,a067 (or dropping the extra strings) would allow standard PCI
nodes to validate.

In addition, marvell,octeontx-mhu, marvell,octeontx2-mhu, and
marvell,cn10-mhu are SoC family names rather than specific SoC models
(compare watchdog/marvell,cn10624-wdt.yaml), which writing-bindings.rst
advises against in compatible strings.

[ ... ]

> +examples:
> +  - |
> +    pcie@0 {
> +        device_type =3D "pci";
> +        #address-cells =3D <3>;
> +        #size-cells =3D <2>;
> +        reg =3D <0x0 0x0>;
> +        ranges =3D <0x03000000 0x0 0x0 0x0 0x0 0x100000>;

[Severity: Low]
Should reg and ranges appear before #address-cells and #size-cells in
this example?  scripts/dtc/dt-check-style --mode=3Dstrict enforces
dts-coding-style.rst ordering, where reg and ranges precede standard
properties like #address-cells and #size-cells.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210112412.6501=
2-1-paul.cercueil@bootlin.com?part=3D1
