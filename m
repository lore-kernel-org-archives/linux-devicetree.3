Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984409;
	b=TMCACw4UBb+p/yoe/MOAZIQtTfXFS70cGBKWfe6VAz19662BRJ2MgtVmZTz2xkXAJO8R
	 EGUY6u6TEHTuGwGurXn44ynoWlVpmVnvVNjEmvpt9fnmR7xlKSFl6leg/NyP0c5WtvEHl
	 aDu4p0Tnz4LX73QLgt8leZk3AN/k0Jyqp3E6Jdo0vLu9uvcEC2pXAEWlvLGcU0fmfAlEF
	 TqLF0M6yIqYJnwhaG2KftAgXYh/UoMJ0sryAeYbwL6QAQKNuynJLlmJ6Lx83NStXheOPq
	 47KsaOIcbMjVd64gdt3o6ImjNZ86Ut9NRpwEHUJdf1+x6DJh1b1lb6eRmIk1odMwXig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aGu0U1G5c3jiwHF1lTUPPTKvQ1tEiRYoqHTqrQj6Fsg=;
	b=QzkDbShjV++GIUdo7jwuPF3qLwvpMn24R9KrL2p8dJOkqvKranUbS3blO9xYxhP4MQrg
	 DrVxXLR2BVvflbG/xRtRkbb1d8zO9o4eDAAkVIbKMkeqMihugGlqlKF6FnTKHfRISny7d
	 8UaqyJvEuut1tU0WbweGCE/+JHug+E370D9/98gPvTLOUjPV6vMR7gkmMbdBD6ycWOtB+
	 GQUFjkcurQwdc21WF8WTTqSyHqFc7Y+Hi1ziJOH7qfLPhDy3C8kpsKwEfgfmNGXeQb0Na
	 2VQ5HSpLqpIj4pruNhnUsMi/ELaVpAinKpTXEWuBMcq/EdlWJqPo8jtfW/sVud8FuZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j297DfgI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D17606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j297DfgI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7651F0093B;
	Fri, 11 Dec 2026 10:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984408;
	bh=aGu0U1G5c3jiwHF1lTUPPTKvQ1tEiRYoqHTqrQj6Fsg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j297DfgI00cskwhbw/QlYka2XNQvvvJ3MCo+1oCNlgIoXrFRlTvsvlm7lYmDqHPGf
	 QRjC3APIDrxNWT/i9M4bPZoOvDDC2Mr5/cbZ5rY8A92f2tXxmBmGgSzcUyBv0FzSis
	 GV0HiRceldw/N439Wy8NhGrkQtcWuqwc2sgCjwGva1Fi4uNZ855i8+ABMjso4Lknta
	 JfCd6Lts9v2ZrpkwkFLMqEZtNoia0RmbzhuhtEx8OWeNUpyR8+/G+0NIcp5kDbvTXT
	 uo9kfJU5goz6b/cOOTmtcpN/0vs3aFiauKIWzDocKL3sdWKU9See9rqc5RUl/Sad14
	 KxFXk94oYm07A==
Message-ID: <sashiko-outbox-263077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/3] dt-bindings: edac: cdns,ddr-edac: add Cadence
 DDR EDAC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Louvel" <paul.louvel@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261211-paul-v7-3-rc1-edac-v10-1-675d2252772a@bootlin.com>
References: <20261211-paul-v7-3-rc1-edac-v10-0-675d2252772a@bootlin.com>
 <20261211-paul-v7-3-rc1-edac-v10-1-675d2252772a@bootlin.com>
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
Date: Fri, 11 Dec 2026 10:20:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: edac: non-canonical property order in
  cdns,ddr-edac.yaml
--

commit d782415b54dbba1ce46a3b29efe13b3622f421cf
Author: Paul Louvel <paul.louvel@bootlin.com>

dt-bindings: edac: cdns,ddr-edac: add Cadence DDR EDAC

This commit adds the Device Tree binding schema for the Cadence DDR
EDAC controller and registers a corresponding MAINTAINERS entry.

> diff --git a/Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml b/=
Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml
> new file mode 100644
> index 0000000000000..9414cb9c59b9a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/edac/cdns,ddr-edac.yaml
> @@ -0,0 +1,61 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: DDR controller clock
> +      - description: APB internal bus clock
> +
> +  clock-names:
> +    items:
> +      - const: ddrc
> +      - const: pclk
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/clock/r9a06g032-sysctrl.h>
> +
> +    memory-controller@4000d000 {
> +      compatible =3D "renesas,r9a06g032-ddr-edac", "cdns,ddr-edac";
> +      reg =3D <0x4000d000 0x1000>;
> +      interrupts =3D <GIC_SPI 76 IRQ_TYPE_LEVEL_HIGH>;
> +      clocks =3D <&sysctrl R9A06G032_CLK_DDRC>, <&sysctrl R9A06G032_HCLK=
_DDRC>;
> +      clock-names =3D "ddrc", "pclk";
> +    };

[Severity: Low]
Should clocks and clock-names be ordered before interrupts in properties,
required, and the example DTS node?

The canonical DT binding property order places clocks and clock-names
after reg and before interrupts (compatible, reg, clocks, clock-names,
interrupts).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-paul-v7-3-=
rc1-edac-v10-0-675d2252772a@bootlin.com?part=3D1
