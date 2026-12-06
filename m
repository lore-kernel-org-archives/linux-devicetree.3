Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541798;
	b=L9eNZVuS1OAe64Qdn4+ZIaoIZU38Eb+dykdgcbxTn3QL0IhlPcUZQJV66d6Ppgo8kf2N
	 DvJHJVvYD9zwkx6uL5bE1q6k/FlyPNNBoIg0jvk0afhceHqyaC4wwFUCTFOmZNg8dvDfQ
	 ufKnOaqPZ4u/GIwXEUUajqNKXCMW2b4WJzJ4J16YAdbhW7M0HmX1BllLGP/uikRtkBwTo
	 kiaa5o2ngZ1BaFX/bxKjL1Lh5EyQKyF344QUIA1GdUAQPRCMpt5UQgs0NNFmw4Wa/Q26v
	 TKUWb7N15nn8ZeHI5tIk9TUyYMhwfTuRfHP5DJFMx9tuH+CZVM91Tcn1x3U+70PC0Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
	b=jH/A1q+JaxMBjN8gpiOqHFBarS2pyYajFLNJFGhuzGsGLhkpvXClx/BlFJJzGPgNSwD7
	 toLoMqZf+H5xrflDKxYdA0eiochBYkDOrbXdizuDAAzIrX5/6xVR8EnVcpCS1Pm9hoEwp
	 DTmgRBR+qVei4thg418S+aDG61WvkAVZsnc/YQi1+Ophs1CE+3kpmOIUDYNpN5u2+YFlb
	 z3Cj8MZHDiMEgTd2sK20x2KQJ0yf5CuN/5pD4C3MpyLVvODNGDZZJA76IjdExzxaEP4+J
	 2mfRaDB93Ex+Dlw/FLBZ9CfUnL2qu28Fh43alcA9X+BCOoWa2/uYhDnHbitqnzuElMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDk9K0a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342EB606A32F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 07:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HDk9K0a8
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3551503a34.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 23:23:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796541797; cv=none;
        d=google.com; s=arc-20260327;
        b=KOQa7nEQvIz9nQOyr2U6CF8Q/RVj+StZfxXha/WjpFEye2zT0KjLD+qK5wND+KOpq0
         YU9usm9WUmr4SFVB3ubyyStqfBWJTPL4PwMhEP38mXtWKRymLmxG3P8EQOfxiFEdVbro
         sE9QwlrWIxWz7raeQzE/hujQyGs5dgvvJj0B3aN19PisQG1LM/LeroJIvr7jjKdLfAKF
         6M9VCCW2mMwwk9Bn3MELwOV+UKtw49x0hB2iKZeTZk5TOUH8DdhFPs806S/RzMXmNQQk
         xqZOVMAJZMYrzOxzgkCWbXHnE4MvvexXx9y3ijGqzD714pgaiJurtTosm7GIXpA4G/xZ
         2KdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        fh=SStW/Lm7IYfyQKNVOmtDGXPIXgjKkWHmmTpmFdTJQxo=;
        b=WZOrOKkFhLBhPOhUM7y8On2a5UgbCHkxZo6jFNY7KP9NQOjiul6rwPsiL3ZqYwhVSO
         D7GnyzWBtqp1QNfGD7MecW7pglkLemxxFhPAIOdN55FVMZ08wGE/3fXGf8S0CsHzaCTS
         1UNWkErXH46gINQjrJT1zB/cJwN7hJhgUqX57TSgaW/hP1bN54ShRITNXLJRQ4AlvIgx
         RSBnAGeRXYHHTFtXkYcy3BXbktfYNmWQah3nk1swBWo0uB+QKm93IlEvlZnCuXFRg8us
         NJ0RlJGWADY8Grqzu6fgJNbV299w3yfflTTz1eSoUFLwrs3NopXZBYdTatzoURUZwREB
         OzBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541797; x=1797146597; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=HDk9K0a8QbKuY18N56pcud2wyWXIBHChmEhzOcnuKCD7carRgRMmbimkQsERA+g3po
         0WeYASoCzM3OQiwiT2ulCR+jv4TCbbEoAqpBgc+EZj27syf476+l2VY5AyYro87fOrBT
         TOxNpaOVlro6hkVYDsXoTxwFLN7PZ43+ZaH0KKVKJK1JB5UcDSbh1mHAtc1ObsONtLen
         ksaXU1KoZGH9qy6CoISzIQirW/b6z8Uv+aQMNNsOhRkG4ztB1yw3zDrLTqs7fLtuv2JE
         gTnFS0mxzoE7Rpqf1lO3wKtnSAPTG9wCfyLouLY0RHNPNoSaSxUV4COVSmWYqzG0psBG
         2u3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541797; x=1797146597;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oyh3V8K6vfZ2zEndFqWfNMWC4BbOqmfxTfj0X49zMGo=;
        b=jRN15nR8m9qD2A2uWskoElk4Q1NVbI8ASuQL1tYp6JZQOVHNESsu//d8D+KcwbZz5M
         7ma3dUsHPUjfHLdn4MIYQBIY/lIJk4kMVNr7ANTT9Sk6EIrjauDCUHEA5wPaxVOfv3Y+
         SU59ta1WZNZuV0tIrLpL5IDDNgb4te1ScKknENNDPRbO5//MPzXezh2KTyLVuL4rN+of
         kecRcA5zS3eIWXnqyDCd+yI4I23QPg2JAOrEhsMS24ez4StrZKWvrVYhIS5KJ+jAWU/4
         qGqSGtBDqnoSLk1zeM4OIlu/MvPW2cGQQCx/qp+nLH45s9CUtJG4oviNgK2QmhTKgeaE
         nU2g==
X-Forwarded-Encrypted: i=1; AL+hErG+gx1ks14e+tMpPQ5DNZGNWCFCG+Yh/qA1BTWqVxIavfSy1iY9HzhwMqdhga9f6LU7bMQdCmyqgPDk@vger.kernel.org
X-Gm-Message-State: APuU4Z+r9Zw5nFrSK4ZgxCAfeQDkUeVPS4S93lo4c+xhX+dcBiycVQHO
	StC4a4ZFOrYEE6/T8ehoE6qsuS95joqzIUblGa7BSegEQ7jRWk8oqvV8hT767YAhuXLLk6vOScL
	sFWlSlKUXUoeIFzTPzfzgncQhT40y7W4=
X-Gm-Gg: AZFdTZe9M/JMBTpxN6ouo74q9gJ+wOfexYrsJwvbBFK6yuWVvbDd3nxHcdPNfEQnO6p
	XU4PL6ajPYKeID93KT2zzDjQTmttw20agNTRfDRdaTrPQPE1S4xGRYvyhXxZZBpLiLaqGa8Z8Qg
	toMV5iTkxcjbdSSWQjTAFoo48rEpNqPw5P9EY9PYmbxSLWIi/HDA+OH144ABamqpTatIXJRk9fs
	XxJYiNYnXeoQB1j/H6vWoYq5jE3lGe8gmCTnIRMm+wOnzsImR2X3BGhDq9SysLDT9bafHUdMzmW
	8uG7lnU1ZHK/7rcKIKUClt3pOqt5FabHxtyNQeSeoXclli0pHFf05TpLRLtxWT+wLLgXxgm6Mmr
	Cgm4O5tYW1UJVbzZkZiVZhNKf9RZUESlFQ4WMC46yhM8dYnEQ8/w8P+5fQFtmLsIQehyfMH/kE+
	oHvhLKjX0Fh5kc6lPBgN/T0uRMibpiPXE=
X-Received: by 2002:a05:6871:54d:b0:491:a2d5:ab31 with SMTP id
 586e51a60fabf-4e3d4e69112mr6233969fac.12.1796541797081; Sat, 05 Dec 2026
 23:23:17 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204143652.386911-1-wafgo01@gmail.com> <20261204143652.386911-2-wafgo01@gmail.com>
In-Reply-To: <20261204143652.386911-2-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sun, 6 Dec 2026 15:22:41 +0800
X-Gm-Features: Aa3M54qfB2PDcEfG9OMQd4l5KDhjsFohIkjy43ggTjK-EeoWGI7bhf1GtUDuPHk
Message-ID: <CABOQOSVZ+NbE62q_3SNxzp1yXk5CH=ODVBk9JmzWukv0WKp0qA@mail.gmail.com>
Subject: Re: [RFC PATCH net-next 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Russell King <linux@armlinux.org.uk>, bcm-kernel-feedback-list@broadcom.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 15:17, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Add binding for the SYSTEMPORT Ethernet controller in BCM47622 family
> SoCs. It uses the same UniMAC as brcm,systemport but the DMA engine is
> different, so it is not compatible.
>
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
> ---
>  .../net/brcm,bcm47622-systemport.yaml         | 57 +++++++++++++++++++
>  1 file changed, 57 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
>
> diff --git a/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> new file mode 100644
> index 000000000..0fcb6d086
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/brcm,bcm47622-systemport.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Broadcom BCMBCA SYSTEMPORT Ethernet controller
> +
> +maintainers:
> +  - Wadim Mueller <wafgo01@gmail.com>
> +
> +description:
> +  SYSTEMPORT Ethernet controller in BCM47622 family SoCs (e.g. BCM6755).
> +  Not compatible with brcm,systemport, the DMA engine is different.
> +
> +allOf:
> +  - $ref: ethernet-controller.yaml#
> +
> +properties:
> +  compatible:
> +    const: brcm,bcm47622-systemport
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: RX
> +      - description: TX completion
The block does have more interrupts like the WoL interrupt. Based on
vendor sources:
SYSPORT0: INTRL2_0..4 on SPI 96-100, PHY/WoL line on SPI 101
SYSPORT1: SPI 102-107

Could be added later when more functionality is added
> +
> +  interrupt-names:
> +    items:
> +      - const: rx
> +      - const: tx
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-names
> +  - phy-mode
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    ethernet@80400000 {
> +        compatible = "brcm,bcm47622-systemport";
> +        reg = <0x80400000 0x10000>;
> +        interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "rx", "tx";
> +        phy-handle = <&phy8>;
> +        phy-mode = "internal";
> +    };
> --
> 2.56.1
>
>
