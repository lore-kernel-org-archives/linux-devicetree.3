Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267659;
	b=rTpaPoMYPcJFwDMKmnCm6Xfwcnxv4HLNnisnl3eQwjjT2AjDjeZxcVgzGeYYJ6xmRLY+
	 7FlAp5G/t5hPIKmwC93Bcug4ZPlGOKQRmHPzy4IvL300h4+KfeaA7QWE/ux35Tx8KjMI2
	 LJdvVKw/hFt5/sSfrOj69RNaYf7+tXy/Xlyc62N+JGzkriecLDv2RP7UBZrOQPj6goWeq
	 QCSzLoFXc9wtjW2Q5aPPXS47SlDpZyzOqxf8seUQZhdTdNxa2bxCewMXs0cjS2DRVgSsg
	 Twqem7HjLw9Xyg5Y8Smwjq/KofMELd7gHVPg1rUECPdNndsmIe+4pcHTRoWUgqPin4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HUUiE1HnQ80mrPFyDzWRebKif7S0Z0n9b+iPKxx2QfM=;
	b=vKUwJxXfejGrDTHx9KZ52kiHF/2gzjPf8y2V4AoB43JXhBg6rUa0CFD9f1e8BNOxXjr2
	 OmgTfNKdgeXKyLSAdaIfRM2g/OkLDtw45YXqVNgdv+UfP4BHe1sQkcY0iooQ0ArmUUqvL
	 fMebVQXw3UM/REPXuP1p8Ek66zH1tVX6wcDDiWv9gWbbv0k962hzgj+yCInFHkd+VwrKI
	 FpV9Pon9zS+BJe4OqWPnE+3kQsC1IVBnVGavpq7++b7PrWgG5CdGC6duE7h3COn651nC2
	 rzYH/hFyb3RQQZwMewqxY/XvT7vEgV8Mk2NlxhfnHEoBP1xTpKKtWkV8AGs19tM955g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5RwE44J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA192606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 03:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5RwE44J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5D51F000C1;
	Thu,  3 Dec 2026 03:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796267659;
	bh=HUUiE1HnQ80mrPFyDzWRebKif7S0Z0n9b+iPKxx2QfM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M5RwE44JpFOyCJPV1wJFMk4TQaJb6U/Ib0W9dGcq5gD0mpTpovuy2ZBYPA6NBG8RQ
	 94TacJxxXnD4jLC9gV2l4NeFCIYkSp0UAO8TWt6Zl/GG8jI5AIISBlFzLp9fd65Fal
	 d+WCi18AY6vcbJxLm0AhQmRk1SbZEnLIa6RSIa6hWs4rnakE/yBGEf6rdvjXotfQAP
	 47l/4sH24cT2OhAMM+U/Azo8XVI0mAN6/TPSz7EhCTVmcP1uzofcNKf2sFwcXDW6sc
	 6DnwXmPDL9Fcij4csNkI6vb1y27eFl0TPw3YukR6jXcQO92ziS6tSllahiqzwu8rWJ
	 CA5JDdry1uPXg==
Message-ID: <sashiko-outbox-247043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] dt-bindings: i3c: Document the AST2700 I3C
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Billy Tsai" <billy_tsai@aspeedtech.com>
Cc: linux-i3c@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261203-b4-i3c-hci-ast2700-v3-2-e8b9553560ed@aspeedtech.com>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-2-e8b9553560ed@aspeedtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:14:18 +0000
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
- [Low] dt-bindings: i3c: interrupts listed before clocks in
  aspeed,ast2700-i3c-hci
--

commit 8512455f950c53765e61398c2556652092a8f511
Author: Billy Tsai <billy_tsai@aspeedtech.com>

dt-bindings: i3c: Document the AST2700 I3C controller

This commit adds the Device Tree binding schema for the ASPEED AST2700 I3C
HCI controller.

> diff --git a/Documentation/devicetree/bindings/i3c/aspeed,ast2700-i3c-hci=
.yaml b/Documentation/devicetree/bindings/i3c/aspeed,ast2700-i3c-hci.yaml
> new file mode 100644
> index 0000000000000..873398cbbcf69
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i3c/aspeed,ast2700-i3c-hci.yaml
> @@ -0,0 +1,89 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: aspeed,ast2700-i3c-hci
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - resets
> +  - reset-names

[ ... ]

> +examples:
> +  - |
> +    i3c@14c24000 {
> +        compatible =3D "aspeed,ast2700-i3c-hci";
> +        reg =3D <0x14c24000 0x1000>;
> +        interrupts =3D <100>;
> +        clocks =3D <&syscon 20>;

[Severity: Low]
This isn't a bug, but standard DT binding property ordering places clocks
before interrupts in properties, required, and examples.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-b4-i3c-hci=
-ast2700-v3-0-e8b9553560ed@aspeedtech.com?part=3D2
