Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009303;
	b=RF626kU5m6JPIdYY0TZbUR/+zZN5NRtwCB/Q0VXyexXGkm5XNEQrMxVBjh776BZyUeMV
	 DhJNZtqygNur6tAmv4F2XnqejZj5ukE4mVkdgj+c09yV31MxBuXc8uyxeYLAF0ElzHWvr
	 5KhMaopDFWUA8jcsjXXFfIAnSUGJ7p2Zcgq+h2qb6lUPCY1c575GaO0EJjZzAMk5cQ6A8
	 XW55IvfO/g8unv5fwFAinAGYVNiBgn17TakRimblqksk2SVKjkn308ipT+/5cEO0cP6sw
	 xe1a0lA+lL7JWorG2zlonG/7pgrHa4dzd8HsCgBCMZmJ1ma/NX5mNuf63KFtdu6MVOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009303;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ragxrD2oIpoKb8WHeqQ+Xr60lnL+aHjcDqdWUDMLPlE=;
	b=QVGxyeluL+xIiTMjeov0yre40Sv0KLS35ySHXH+MJJyl8TsWpXo1UrKBu9GhIqP3cieL
	 OROGVsiB62W5RVLngNLgK7zkxsHKZEuZ3HX5Is9LsqcfPLItjHkig1WPhwCRj0JT8BCzn
	 Gb0sJqMeK7yldyM83Vbwh4/l/+3t/n1TVBzWzeXLkmrmOkjmTxIWsnn66PfTyXsL0lQB2
	 IVRCqNwvyI7wM+M806aFwQkbrPuZzKldTxac5TQg9lGmEayj1z6L7ApNG27KUFsmXcQwX
	 Gt7y4dMyciDDgBSCa7DHM+1FTZsbiqKpscBhoYNHu/T/1363uxJFCVULqnheANunXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7hsCmFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51A4B606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J7hsCmFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAF5E1F000C1;
	Mon, 30 Nov 2026 03:28:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796009302;
	bh=ragxrD2oIpoKb8WHeqQ+Xr60lnL+aHjcDqdWUDMLPlE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J7hsCmFwwxh9iU9llmGDGIJkr5HCobSkiw9xnIyqqVIXLS33iK9nIXYNDyfoEvWH9
	 ip4PcWf5qMX10xc4GlpqdnLGa8tZUcAveIhZ+1vG1KebFJNO/WxCoPfMKQeuZa90+A
	 JX18XsVcwHcVX2pnEXlCfxRQU1fV/i8ApR7fMxLKWcv4K5xKnMMhIeqBdurK6SOvLe
	 X0Gc/tDz1I5VytS5eTmma0Pv+tiVVjaVYuRsqDAlVxPNvTvUCdTCYeRIdeabWBjNmQ
	 KFbeS6U9xyyGxEuDhOeJwUM2C/I33ROV1aUANp+mUcItiLz0rIft3XsHgAmROTBP/c
	 IO9hXWsy9Xlfg==
Message-ID: <sashiko-outbox-240315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v12 1/3] dt-bindings: i2c: nuvoton,ma35d1-i2c:
 Add MA35D1 I2C controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zi-Yu Chen" <zychennvt@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130032346.1720769-2-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-2-zychennvt@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 03:28:22 +0000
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
- [Low] dt-bindings: i2c: ma35d1: interrupts listed before clocks
--

commit 2066300098d16c8d475b20ab2c4f0d189c765526
Author: Zi-Yu Chen <zychennvt@gmail.com>

dt-bindings: i2c: nuvoton,ma35d1-i2c: Add MA35D1 I2C controller

This commit adds the Device Tree binding schema for the Nuvoton MA35D1
I2C controller.

> diff --git a/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yam=
l b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
> new file mode 100644
> index 0000000000000..0713e1c1ecb8e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/nuvoton,ma35d1-i2c.yaml
> @@ -0,0 +1,63 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: nuvoton,ma35d1-i2c
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  clock-frequency:
> +    description:
> +      Desired I2C bus clock frequency in Hz. The absence of this property
> +      indicates the default frequency 100 kHz.
> +
> +  resets:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - resets
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
> +    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
> +
> +    i2c0: i2c@40800000 {
> +      compatible =3D "nuvoton,ma35d1-i2c";
> +      reg =3D <0x40800000 0x1000>;
> +      interrupts =3D <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
> +      clocks =3D <&clk I2C0_GATE>;

[Severity: Low]
In properties, required, and the i2c0 example node, interrupts is listed
before clocks.  Under standard DT binding property ordering (compatible,
reg, clocks, interrupts, ...), clocks should precede interrupts in all
three sections.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130032346.1720=
769-1-zychennvt@gmail.com?part=3D1
