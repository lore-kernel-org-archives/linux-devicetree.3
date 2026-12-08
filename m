Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740101;
	b=GdsMdaexMRkN2CMndvt1mSNZCyoxR1yOzArvH/2w16TGK+mPur3rWIfpGM17k4Z3tKxh
	 XhcZveZeL3mFKKgcJu5WQN20vEwlJ4XT31B913wfjq2BxAJM7lRYtNmlJo5jfy0uCPM4C
	 1uweLbQ5d/cgy2rs0j4D549Qm+LuEcjEIhozGP+rKFLiZhsmR1x9T246ugcKZnT1T+wb4
	 LWhfh5TyXEsCRFLC+jI/ULTx24sONe6MOczQ+J1eseT91EztUZLif/VNEx2+PMdNiLUgz
	 QUG/qvyPexZyDGpgQoB4+GfmUWSo4yBtv9akm7UXxNPDiWSRgQW88g4SQA7HTQBEXiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=whDOsH2V1XYJ0L0tlNCU5vLf/JfFyYFJGtWsreWRIhs=;
	b=vppk6IPig40+3qlE1uxWY0Rr3xRWYGN4J2s++6SpA2Ol++HO9p650RPbv1KLX907X0PL
	 4dXijrQ8hme66o7FLUvUaGIFbGufZaoy6U+O5NUUn3IjLGKW8YUs8g/QT2E70LSMOnWk0
	 GF+ZcU6b62D7aficeagET2J+KdLOxn0qNZeTjU6UuX7zcc4agZpXmGX2kXTnamZ1366iA
	 KCFuMX7gtzlgD359P49QVn6s7Dju51WGiYxgfjFZBgEXH+jrJo9v+MahAs2SLmVB4q9JZ
	 CM2DTtvqJy8RwA/sSrVQdYJYGjwOm2oWra1QsduKEIyQHfcGMC0sGX7AHicAPSX+m1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqJcZCAm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7595A606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqJcZCAm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB421F00936;
	Tue,  8 Dec 2026 14:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740101;
	bh=whDOsH2V1XYJ0L0tlNCU5vLf/JfFyYFJGtWsreWRIhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RqJcZCAmhI9lwCnRE2ZsFBZHxiaeyBJPuyszLL5WEHIFjHUMfKrGhAUyBhsR73RH3
	 Qd2tGHd8K9vHFYrqOvoytNWhI/TE//XlyweDxqfgZVvS5qrgD0ng4O5hcmTJcn6WG5
	 l4KFF0W5bbg7XwjAYz2tRfaqBgCDLgDNG5gvanFGhFJsnU9j4tdFIBWk10e8ibIMcn
	 3T9iVWF/SVNLXdcpWVQqvFAwakfSy78Vr7qnKhTBDVf4hcHLIL1tQSDl69EkGR83f2
	 F3xHgAnFoeypqgpGo0Km+iLAjoG2icc5UgXL6kbtLcBB8CZlcMLTOBp4BKJt8SQLa1
	 WZ7uQ2+npQtbQ==
Message-ID: <sashiko-outbox-256750@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 02/10] dt-bindings: arm: stm32: allow TAMP nvram
 child node for syscon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-2-d525bdd0b66b@foss.st.com>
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
Date: Tue, 08 Dec 2026 14:28:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: arm: stm32: TAMP nvram child allowed without
  simple-mfd
--

commit 94037da8280a19473f44bd5dc4d035f59f16f5d0
Author: Patrice Chotard <patrice.chotard@foss.st.com>

dt-bindings: arm: stm32: allow TAMP nvram child node for syscon

This commit updates st,stm32-syscon.yaml to allow #address-cells,
#size-cells, ranges, and an nvram child node on STM32 TAMP syscon nodes
while keeping them disallowed on other syscon variants.

> diff --git a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.=
yaml b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> index a559f8b03b842..b1fed82540f8c 100644
> --- a/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml
> +++ b/Documentation/devicetree/bindings/arm/stm32/st,stm32-syscon.yaml

[ ... ]

> @@ -84,11 +93,33 @@ allOf:
>          - phy@2800
>      else:
>        properties:
> -        '#address-cells': false
>          '#clock-cells': false
> -        '#size-cells': false
>          phy@2400: false
>          phy@2800: false
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              const: st,stm32-tamp
> +    then:
> +      properties:
> +        ranges: false
> +      patternProperties:
> +        "^nvram@[0-9a-f]+$": false
> +  - if:
> +      properties:
> +        compatible:
> +          not:
> +            contains:
> +              enum:
> +                - st,stm32-tamp
> +                - st,stm32mp23-syscfg
> +                - st,stm32mp25-syscfg
> +    then:
> +      properties:
> +        "#address-cells": false
> +        "#size-cells": false

[Severity: Low]
Should these conditionals match simple-mfd instead of st,stm32-tamp?

The compatible schema accepts both ["st,stm32-tamp", "syscon"] and
["st,stm32-tamp", "syscon", "simple-mfd"].  Matching st,stm32-tamp lets a
node omit simple-mfd while still declaring ranges, addressing properties, a=
nd
an nvram child.

Without simple-mfd, of_platform_default_populate() will not populate the
nvram child platform device, so dtbs_check would accept a broken node.
Since simple-mfd only pairs with st,stm32-tamp in this schema, checking for
simple-mfd in both rules would reject those properties when it is absent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_n=
vram_reworked-v7-0-d525bdd0b66b@foss.st.com?part=3D2
