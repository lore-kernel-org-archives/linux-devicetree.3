Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515199;
	b=truTl4uPvzZwaob7g/YhfVlL+alEiDirqHPmL85jG4EYfk0WTyXHXaNirGxvGKqFgzva
	 BEE5ZMIC1x6UJMQq3CUr8b5aVcQKv3AKoMh3FYshXEKvcn8NtQoAiN6F5fp/ZtwTvPS4K
	 yr6GGSB/kH9FCDEBrXWPZvErOTPrnGKi2vvEp1KcIybtO3lxNuaXmjuPDG9u8EmC6xBnp
	 h/xLuxZY/tp6FvyJxafrxf+SORmUC2w1X+gCgJ7rJzrkXYM6yfBCE0ss9i6EPBInoXsju
	 mTiO51wQgp7ljtZcDpM85o8xBfpkiWGpIvRG8HaO+tSxmQvXP6tPgvWH3Ux8mNAR4QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/aP0PQqjbHB+0jL8WLJbeJOvBlW+mpHKYHYBOyXppiA=;
	b=Oxtak6w+r+ih1pO0PTJANnAuE8PXAV1g9f+vcy2JkBViBfj4QKFwiGYfrP/8VNXD274H
	 /fXKdx6yx4fLY9zRE0tqcXFdHqcgIG82B6StWdO3koUYKG8qMDQNaRRmiv7bfixstT779
	 Xm4GlxEBLJis5gHt14r9ef0t1uSeWiNkCz3AteijlJ174MgxqyJqIntgwZdvZubVaa91Q
	 YGIpIKu9ezuDyzPvobNL5XB/7Kr7ZVCrpZBmZ+gMVosackRb7L7Q7n2voP6KRx8Wft1eh
	 INE9ZpGNoayLVokHOY3nfLdeIO+nekRE3UHcZkg+ncJLgPr8KxE3RIn7LwEmVKq28Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBHiJCHR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873A5606A323
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBHiJCHR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 344381F00936;
	Thu, 17 Dec 2026 13:46:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515199;
	bh=/aP0PQqjbHB+0jL8WLJbeJOvBlW+mpHKYHYBOyXppiA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LBHiJCHR1m9XMdMughESjQ0e99i6k6R0EIUmGvqclgf8KUKqknytsx06o6zWE5Cr6
	 T0DCkHbqa+fNASBtN5V1BQ+2C9rfe2RoAJL9tT0+em+GJUwHHLZzd4IF/v0lSo6u6y
	 IuAh1jO7lZlSacQt4oNxD9TgUm2CgDthk9VtXJ16k9rUZyNMavqSn1R/36KnC3796q
	 hAWv0aNaVzIKBxc78IQ9GECPFtzb1TCQmmqZtcjzhoO0Vbn/RCaIHWGdJ/0SvXjLOf
	 bqZOeiXXR6oGXf7iEAdzsNT4Q4CrKNeNKQr2eeeLqWL064cPI7gwvXQJiWG2wG12IW
	 K/Js3BV/FvfeA==
Message-ID: <sashiko-outbox-275398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/4] dt-bindings: i2c: Add support for Andes
 ATCIIC100
Reply-To: sashiko-reviews@lists.linux.dev
To: "CL Wang" <cl634@andestech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217134125.370158-2-cl634@andestech.com>
References: <20261217134125.370158-1-cl634@andestech.com>
 <20261217134125.370158-2-cl634@andestech.com>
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
Date: Thu, 17 Dec 2026 13:46:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: list clocks before interrupts in
  andestech,ae350-i2c.yaml
--

commit 2c363b0c5e5a7d455b0edbb53d1a9e8a86b8c1b3
Author: Ben Zong-You Xie <ben717@andestech.com>

dt-bindings: i2c: Add support for Andes ATCIIC100

This commit adds the devicetree binding schema for the Andes ATCIIC100
I2C controller used on the AE350 platform and QiLai SoC.

> diff --git a/Documentation/devicetree/bindings/i2c/andestech,ae350-i2c.ya=
ml b/Documentation/devicetree/bindings/i2c/andestech,ae350-i2c.yaml
> new file mode 100644
> index 0000000000000..ced5f2d875148
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/andestech,ae350-i2c.yaml
> @@ -0,0 +1,51 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: APB bus clock
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    i2c@f0a00000 {
> +        compatible =3D "andestech,ae350-i2c";
> +        reg =3D <0xf0a00000 0x100000>;
> +        interrupts =3D <6 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks =3D <&apb_clk>;
> +    };

[Severity: Low]
Should clocks be listed before interrupts here?  Devicetree binding
schemas and example nodes follow the canonical property order of
compatible, reg, clocks, interrupts, so clocks should come ahead of
interrupts in properties, required, and the i2c@f0a00000 example node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217134125.3701=
58-1-cl634@andestech.com?part=3D1
