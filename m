Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286432;
	b=Our8q3X0DcHcL/gJfn3GjZ63c2xP/ULZaR+zLU8F9E5CuyIp+4yh6flEILfBjVIW0FVN
	 423Be6orA3LliQieSekyl46DZNfEzUB1q5idiga2axkaCA1WJqIJz8dL87fDcvYZm/hlK
	 uynmESmiBT0mdhaj8Lu4nu0fvPJ0jzwj+pZNXBJ//HInejFO3QYEOEO/5ZSiqa7zEJOTR
	 7Dy8UPuN5NHLkD6ludJx+O8JAG7t+jfxlMvC5aS501q/BBBgaGRnMAp6zJDwNqYinqIS5
	 BuzYbxOeIPgeIy7xcHkt4h8V3wPA6pejFBA5DHJdTYbUecIO+oRItEQ09WbvRSi+zWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aKE8Od/6WSbxEhI9wHm81qulnvk7ilBHIerRcr6Q324=;
	b=1G8xbdyMbh/KjzTdbqCQgpVGuN3AuZ62b8+EhlhHzV1oy7i2l+ZQlpXxEUD2PDRjua0U
	 FWU7Tohf/+shDIlcblACUzADCNnmSkbyIXIpawxQkG82cxY7It78KO3Pro1lb0Qr9rcKV
	 F6f8xMOGv5K8Vm/VDykOEt7xqnVNcA0oG+5mZF1QAlhtEYNKo3ouVexsvOPiXTLhVwtEB
	 RGYO0wuDUaDyNYKkXL2yOanqSN758viUa9jdqCzVsPnHEUyg6tPjuQQQfG9CVXR9LEzQS
	 WdINhyjYg3TowfFYj4Q1F7U2sCBFM1M3x+6iONJ9Ahv2ASPG2zyLD1qT3HIr1IXdcHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdWzHAcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1ED606A31A
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 12:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdWzHAcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E38E1F000DB;
	Sat, 26 Dec 2026 12:00:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798286431;
	bh=aKE8Od/6WSbxEhI9wHm81qulnvk7ilBHIerRcr6Q324=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JdWzHAcMouFsZe/hbFZvTVJkcRk3+N6kRUQsQJLTjIJ4q4esgMdvisLcYSmZoJccp
	 d1SbbXYYhZhiVtcN0D7j5+F1OL9BL1e1kE/8ylnJ33Gsf0/0C2Bw/0xa04UoPyB4So
	 pOuLdmxbim0xPqJIqgn8QelkTE50yzY+MUZ/g3QeGIfk+v+8j1JBqva3nX3/cTaSxx
	 1uLDyow+zm1L0yFb2EmfBNrtvx4TkwKHI9r9TdzwMSjVCw57aJaSL9LSvMyI8QjLT0
	 sYYWQgfQzgtqAU/0M8joajGNE/q7gRa+VqZsNBkGA9WUZDvX+u3fhAkSQOFuDGKauH
	 65GBmpI++TPMw==
Message-ID: <sashiko-outbox-288891@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-1-e116e4d745e1@gmail.com>
References: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
 <20261226-phy-samsung-usb2-exynos7420-hsic-v5-1-e116e4d745e1@gmail.com>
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
Date: Sat, 26 Dec 2026 12:00:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: provisional host and bridge clocks locked
  in Exynos7420 ABI
--

commit 34e4cd3eead0dc80e8aaa474278fed5b646a7d6a
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

dt-bindings: phy: samsung,usb2-phy: Describe Exynos7420 HSIC

This commit adds the samsung,exynos7420-usb2-phy compatible to the Samsung
USB 2.0 PHY binding with nine required clocks, an allOf rule disallowing
samsung,sysreg-phandle and vbus-supply on Exynos7420, and an example node.

> diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml =
b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> index 7db7605a82e21..52acb9e462208 100644
> --- a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
[ ... ]
> @@ -32,17 +33,34 @@ properties:
>        - samsung,exynos4x12-usb2-phy
>        - samsung,exynos5250-usb2-phy
>        - samsung,exynos5420-usb2-phy
> +      - samsung,exynos7420-usb2-phy
>        - samsung,s5pv210-usb2-phy
> =20
>    clocks:
> +    minItems: 2
>      items:
> -      - description: PHY module gate clock.
> -      - description: Reference rate clock of PHY module.
> +      - description: PHY module gate clock
> +      - description: PHY reference clock
> +      - description: USB high speed AHB bus clock
> +      - description: USB high speed AHB to AXI bridge clock
> +      - description: USB high speed AXI upsizer clock
> +      - description: HSIC PLL output gate at 480 MHz
> +      - description: USB host clock at 48 MHz
> +      - description: HSIC free-running clock at 60 MHz
> +      - description: HSIC PHY clock at 60 MHz
> =20
>    clock-names:
> +    minItems: 2
>      items:
>        - const: phy
>        - const: ref
> +      - const: ahb
> +      - const: ahb2axi
> +      - const: axius
> +      - const: hsic
> +      - const: usbhost
> +      - const: free
> +      - const: hsic_phy
[ ... ]
> @@ -73,6 +91,25 @@ required:
>    - samsung,pmureg-phandle
> =20
>  allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: samsung,exynos7420-usb2-phy
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 9
> +        clock-names:
> +          minItems: 9
> +        samsung,sysreg-phandle: false
> +        vbus-supply: false
> +    else:
> +      properties:
> +        clocks:
> +          maxItems: 2
> +        clock-names:
> +          maxItems: 2

[Severity: Medium]
As reported by Krzysztof Kozlowski on v3 [1], should the bus bridge clocks
(ahb, ahb2axi, axius) and the 48 MHz host clock (usbhost) really be
mandatory inputs on samsung,exynos7420-usb2-phy?

The commit message notes that all nine gates come from downstream
duplication across the EHCI, OHCI, and PHY nodes while clock ownership is
still under review.  Enforcing minItems: 9 locks that provisional list
into a stable DT ABI, breaking DTB compatibility if clocks move later.

On Exynos7 FSYS0, arch/arm64/boot/dts/exynos/exynos7.dtsi places the AXI
upsizer clock on the usbdrd controller rather than usbdrd_phy, and
Documentation/devicetree/bindings/usb/samsung,exynos-usb2.yaml assigns
usbhost to the EHCI/OHCI controllers.

Could clock ownership be settled first so the PHY binding only lists
clocks that actually feed the PHY block?

[1] https://lore.kernel.org/r/20261221-educational-stirring-meerkat-a06aea@=
quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-phy-samsun=
g-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com?part=3D1
