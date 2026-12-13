Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151306;
	b=ixiELx2bz/Uuem1+dwOq6Y/J8lezjltaWxCivL+Y9BFM3dPtSfkYMhAWP6nCGpdusomd
	 3j7JqFRZLE7lQCkwnIPd9XU3ZHyJVYd5TmZy0WLmR3sAuV75LdflVuNAcnUO0+V7FFmjM
	 ZpUAgMzO/R0O6CAD7Y4QfkizKbXjavTMI5MceYki5jCpp8HqvUDfcUDDXd3Eis3uZj1Bc
	 8AwExciU+r/vHHiJb33IJUAMkw+v2E+PhnF159J8+8md0U0N5/chqmApr/ovT66MZLfmK
	 gOOSIBKmFt7H2xbVFCUa3tK/HwIqvoeAZ+QlL8RDLSMV05QbbU7Ujqu5TslKZyRGU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151306;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IWZ4WQFMBB1z8hN8rhv+oPVFNntGLQF7fbuBr7a1aZA=;
	b=vU5RfM29kV3QVMcU4jMiYEOmq0Mag+G9cybaQkvRQ9xsR10elXBqJKwtnGaqPDyu2K+X
	 AQ0roQnE+mKX16cZgm+N8FXyyhxEMq320tXp/sslo5GAVRImZaNg+tcg3BAVJKxwjQl2E
	 LQ+2IfWbYocvctUM8afzbZlcZIsUkWYGgXWRK/Trz7jy4qfAc3l/m2k6uBE1855/HBpV0
	 5OELkDFdCpi4o8kgSafDhWSziEZNJUUUplo+fWdGh4HcDiLkKbINjk8CSd8QM4KA7iqix
	 +KZ/k8qgod+zZCrL+1rMTmzVLk/W05fBb0JkkYPNWw7jJA11zKQTG4r9bmFub0lm2Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fQp/+heI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C91606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 08:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQp/+heI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97B2D1F01562;
	Sun, 13 Dec 2026 08:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797151305;
	bh=IWZ4WQFMBB1z8hN8rhv+oPVFNntGLQF7fbuBr7a1aZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fQp/+heIqiFLZD873Am+JavPlVNe9PXtW8JrSKmSFVufKyFqf5IpNitHOCksfCL1N
	 DdYYDshZLlkeS+cUhY0Zikm/TyV2pa1u6yj5+uieuDk8eiGL+LhZmfBWSteOgoYdhQ
	 iJK+THUYifH5HVL2dF+jB+JkQv9+WxLje8tUr6i0SmnpUymcf75QC04i5xP+sKYVO7
	 6aI7U2jV8p1uPmO/xYjIKNYjua/dFNPlbKuI3+FNpo8u/6RhLqefXvYrOQHgabd8Kx
	 MA9O1Q/fOplugsqRz6Fj2jBlfeaWJjGsIxwAHYBS5MrSSu0L/ST5HekFrsrsxsPDI9
	 0kAQgFSSGLfrw==
Message-ID: <sashiko-outbox-266442@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: i2c: i2c-mt65xx: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-aries-i2c-v1-1-2fb1592c46cc@yahoo.com>
References: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
 <20261213-aries-i2c-v1-1-2fb1592c46cc@yahoo.com>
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
Date: Sun, 13 Dec 2026 08:41:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: i2c-mt65xx: dma clock still required for
  DMA-less mt6983-scp-i2c
--

commit 2b1e3927081d19adeb82ad9e844a416f380b11ba
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: i2c: i2c-mt65xx: Add MT6983

This patch adds MediaTek MT6983 I2C compatibles to the i2c-mt65xx binding,
including a separate mediatek,mt6983-scp-i2c compatible with a single reg
entry for the DMA-less SCP I2C channel.

> diff --git a/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml b/Docu=
mentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
> index ecd5783f001b3..fd148429b21d4 100644
> --- a/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
> +++ b/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
> @@ -12,6 +12,18 @@ description:
> =20
>  allOf:
>    - $ref: /schemas/i2c/i2c-controller.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6983-scp-i2c
> +    then:
> +      properties:
> +        reg:
> +          maxItems: 1
> +    else:
> +      properties:
> +        reg:
> +          minItems: 2

[Severity: Medium]
Should this conditional also relax clocks and clock-names for
mediatek,mt6983-scp-i2c?

Both clocks and clock-names are required with minItems: 2, and the second
entry is fixed to "dma".  Since this SCP I2C channel has no DMA engine, a
DTS node that omits the DMA clock will fail dtbs_check unless clocks and
clock-names are relaxed here as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-i2c-=
v1-0-2fb1592c46cc@yahoo.com?part=3D1
