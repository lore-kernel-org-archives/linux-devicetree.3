Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809531;
	b=I86dlQi5Q2MLPNCeNIzD4IAwbcQnEkTng+NmVl4xBYOYt9ERGggsvNjFr6w/lqmArf/d
	 AG+f+2g3PpmHXYQAOybKyQFo26U1j2XybzqkbmYb4iN+JzzRyv/OTe3YqRkWdO2j2dwo2
	 P32og0R5GWUbQvLkQj4mGpI5vC9L6Cv9lCWdfP7lD2GOHhW804wzjTO3vJtR6m7UGNMwl
	 lpc4Xr714PkUZHW99S6Zb8hf/E0MppGxHMKOvD1sOlbOnLJuhfCMG08V7m2MVF0iLt7DU
	 jyxnU1b0bcSVjBcoAil7BzoWIxkh1Zn6z8TXQUjV7el735FkjR3Fmd95INXYSG6fUkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mmLxvnRTWB6Eues0Ohl4zOm7Asbt+Bnb8lQ01jw7v2M=;
	b=1Tj9t4IvMdEkTa1fucZGl3ZwEo2KvK8Ec1YY9e0dPv7wIYcwr8zXGW4ZlTl8IX0kWcgv
	 Au4Zw/usb+QrDf8wN2OXHqbxlrkv+qhOIKfYMu0ow5jCQRyQJbOQBZqKAiLilEKOd9t8r
	 /5WiyWj4kwbjCz7JZL64H4YjqoCOZ8/OJbBN4pb++rEtCDrB2ZrELuu2HStwqYlq/AoXd
	 o4fIl/45imtopqJQWF40CF0D0Sr1FDuibhv7i9XFF6Goa/rX9TQhpNoX1mW/+EPFvuX95
	 0V1o6KJlnedDUb6Z2P+VubH8gIYvY7P7TyrkyLECPKIoGWFxty5FUhcJ3By/OZARXEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M14aFP2K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B0E606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M14aFP2K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67781F000D9;
	Sun, 20 Dec 2026 23:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797809531;
	bh=mmLxvnRTWB6Eues0Ohl4zOm7Asbt+Bnb8lQ01jw7v2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M14aFP2KHP3midS7wl5qBiaUd0ian1Swh4QHXc7fbOgEYGHQw/4J+j02QL6Cw9G5V
	 Op4H2KeWXIGdijqhVVrpTYTapVHGykYfqQpTVMIWqGZPmW2OInQkr9TwrrPxqGscDF
	 LGmSCDx6fEftzlVu+dEPszY4MwmQAB3RSM9lqY06RW8sNcN/u5PPYetHKnMqspWlXQ
	 R1U4cyvIhAasbwOArdC8/aVFMseT1pWkVTOYBiIZnqg+/BpUp1UHsW/+dNLUhIubOl
	 gY789dVOd3M30WFbWyNJhe8Q9fw2pNp0LBj//2leR+vczyXkwqz8QajLqxcsewhBn6
	 L4vFHFfdzMV4A==
Message-ID: <sashiko-outbox-280719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] dt-bindings: i2c: add support for Realtek
 RTL9330 family
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonas Jelonek" <jonas@jonasjelonek.de>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261220232305.2548219-6-jonas@jonasjelonek.de>
References: <20261220232305.2548219-1-jonas@jonasjelonek.de>
 <20261220232305.2548219-6-jonas@jonasjelonek.de>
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
Date: Sun, 20 Dec 2026 23:32:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: i2c: rtl9330 example uses 2-space indent failing
  dt-check-style
--

commit 0fbbddbbacb7dea792802e5bf4da63a3238d9c60
Author: Jonas Jelonek <jonas@jonasjelonek.de>

dt-bindings: i2c: add support for Realtek RTL9330 family

This commit adds a devicetree binding schema for the Realtek RTL9330
family I2C controllers and registers it in MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.ya=
ml b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml
> new file mode 100644
> index 0000000000000..8a6b7e85f3254
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/i2c/realtek,rtl9330-i2c.yaml

[ ... ]

> +examples:
> +  - |
> +    /* This wrapper stands in for the switch-core syscon parent. */
> +    bus {
> +      #address-cells =3D <1>;
> +      #size-cells =3D <1>;
> +
> +      i2c@1004 {
> +        compatible =3D "realtek,rtl9335-i2c", "realtek,rtl9330-i2c";
> +        reg =3D <0x1004 0x4>,
> +              <0x1014 0x4>,
> +              <0x1024 0x4>,
> +              <0x1034 0x10>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;
> +        clock-frequency =3D <100000>;
> +
> +        temperature-sensor@48 {
> +          compatible =3D "national,lm75";
> +          reg =3D <0x48>;
> +        };
> +      };
> +    };

[Severity: Low]
Should the DTS example use 4-space indentation instead of 2 spaces?

Documentation/devicetree/bindings/submitting-patches.rst expects new
binding examples to pass scripts/dtc/dt-check-style in strict mode,
where check_indent_unit_strict() requires 4 spaces per indentation level
in YAML examples.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220232305.2548=
219-1-jonas@jonasjelonek.de?part=3D5
