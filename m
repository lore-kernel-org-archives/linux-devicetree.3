Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229275;
	b=VBrabfUNgpNsqzAhDewmpUge6D13KRNAr6HwlW7p/wAgW2PDk/1Q5FPdzv2Qw3PqF9au
	 tY0fii7IRg/ez8Fm6nkX32MwuKS3dqisIyqauDJdEoZALjKJJ65GSXt3CyJqvSngmLQdy
	 /3tgmJUQexIINFcqktu/TA3IRxLth519ipOKsNF1C5ba0P+WFFjlgEPwYoQxg+bUob5Ud
	 K8nvhuNhC0JGBXPz+JfYEmodd7sOV77P91y60IXbbp3Rg1EkYw1BoNkIgFvQoHN24Lw9T
	 A0/Ip/eF3L1P11CkbrYWoPoX918FUEhJvx/4KQZBoiPZIemqxQYKN6fpDrGM9kFa6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229275;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iuiShBTOPgU0YIj90+GJuFA9a9tbtfH7tvED/48CD/4=;
	b=4qdqMbwScERfZbWBwb75/muaY81bPKzTyxKLXpmhW/hvDlHZdwUp0ziJAG+1kCKedH5a
	 gc8iMZamG0+o59nONRUKOEAS2g0Aj3ZUczSQ6GSefmvOLWXnOFBBKtL/dqiBu16YDXlD6
	 TfKr+OwJWvLxKniw2stQ8xOXqMr7ecy6qkx2OJGJXVT9D4vY5+xouO1yJFMIMlobbMcxu
	 hPpCFHbuyW2kJIqMw8lhURrqCjqH3wCbR2xvJRhtbkMF2qfISbGBpcVaUoIDT8wFIbisR
	 boVYjBcWm+NhlWB5etC76lTm7O9v5b9tXp8b1tQs7y9Ehi4tw1sCFb2m8OWp1sUaeFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjxyH2jm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EF8606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QjxyH2jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5CCB1F00893;
	Wed,  2 Dec 2026 16:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796229275;
	bh=iuiShBTOPgU0YIj90+GJuFA9a9tbtfH7tvED/48CD/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QjxyH2jmXqZcCEWenfpv46X+1GoB8EIUOmXAQvFlokaOCCTUDJ6SKlnlyB4EpMHJi
	 wr7uv53CnLQIlKTbBmn0jj+IPtzd2Q3vbE8nEtvTX3mq4go1kiBKpgpUHnAeh+NH1K
	 GVF52rd89LkclHUjGNB5w5kKtY5EPNEyMa2hO8SJRpdGWqJLUYo9/sgeNH/e1Jyz29
	 QpZRYv/5vYKNFJBXK79eKg2tsUOeCTa2ZuyZdecKlO5CmOOjn7lKW/JfMOxtT9AjnX
	 NbxoNxIKXeJS6TFDDSwnL+K8EImzrWqL1ov3xzkK5xVeee+s2rnbwz5L8DupHiX+XL
	 40m2KBZHSI4gg==
Message-ID: <sashiko-outbox-246228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 01/16] dt-bindings: display: bridge: Add
 starfive,jh7110-inno-hdmi-controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Wilczynski" <m.wilczynski@samsung.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-jh7110-clean-send-v9-1-6e546abf0ee8@samsung.com>
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
 <CGME20261202162812eucas1p26d4c8fad213d3701947e93bbf1632789@eucas1p2.samsung.com>
 <20261202-jh7110-clean-send-v9-1-6e546abf0ee8@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 16:34:34 +0000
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
- [Low] dt-bindings: display: bridge: interrupts listed before clocks in
  schema
--

commit b7f1f6731233256ed32c2274d6c6df764aeb2b97
Author: Michal Wilczynski <m.wilczynski@samsung.com>

dt-bindings: display: bridge: Add starfive,jh7110-inno-hdmi-controller

This commit adds the Device Tree binding schema for the StarFive JH7110
Innosilicon HDMI controller DRM bridge.

> diff --git a/Documentation/devicetree/bindings/display/bridge/starfive,jh=
7110-inno-hdmi-controller.yaml b/Documentation/devicetree/bindings/display/=
bridge/starfive,jh7110-inno-hdmi-controller.yaml
> new file mode 100644
> index 0000000000000..2e933aa4c183b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/bridge/starfive,jh7110-in=
no-hdmi-controller.yaml
> @@ -0,0 +1,120 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: starfive,jh7110-inno-hdmi-controller
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: The HDMI controller main clock
> +      - description: Audio master clock
> +      - description: Audio bit clock, from the I2S transmitter
> +      - description: The pixel clock, generated by the PHY
> +
> +  clock-names:
> +    items:
> +      - const: pclk
> +      - const: mclk
> +      - const: bclk
> +      - const: pixel

[ ... ]

> +required:
> +  - compatible
> +  - interrupts
> +  - clocks
> +  - clock-names
> +  - resets
> +  - phys
> +  - starfive,vout-syscon
> +  - ports

[Severity: Low]
In both properties and required, interrupts is listed before clocks and
clock-names (while the example node below lists clocks and clock-names
before interrupts).  Could interrupts be placed after clock-names to match
the canonical DT schema property ordering?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-jh7110-cle=
an-send-v9-0-6e546abf0ee8@samsung.com?part=3D1
