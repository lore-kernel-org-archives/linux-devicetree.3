Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270742;
	b=DHl6uNdanfMHy/cv2CzHz1m9tCnjXeNYTk2SSefpVpD9v73C0vjomYhTicIcrenxMpJn
	 f8iZdCE0tG8ENuqljGhM0mgU3MuelZs+i6e4HJh6cdwsEl4WDedWmkXnT7J3BUQa06+YD
	 4teoijLS0SQOlaQDoaxk3Smnk7/olG09/RfzHw9/eUIRgyXiFx52GKmYoklwuvU49kroK
	 lyeQn2YS8MYf6sNUbJhKBzPn0DcOd+bPilzTrwezId2TsEmntOLdlLTrn4lh7hwiZyGvt
	 A7QsHi1D7cco1g+6j3QqzOVkDK7btr/Ssjllc60EsA3XQtLJWau+HgVvADNlWx+kC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3KAvrdnmACjp9Cgrec0y9aS1r/cwozng3Z1BAZRld/g=;
	b=reFiUn1RV7wdiTAoJ+BMJLc0qn0CnErK1gFNhKJ4iKe+LzC9Oxy/kWNoHOrwaiMxTeYU
	 yKqrgaYKighplDUDjGbEdyLvZfg8Xx7YLcqBlCxwiYMDA576tqkgv01A3zJcSAa3E7G1N
	 WTuael78rDI4dN4XFshr4y20/BGzRMNGGlsOPbXpPNiJWDvzJBp1GdotZw0ZmmYIxayti
	 PYeptWTm+YmoPCLuX8a6nusAFPweqTxOtTT69zKwhVGBhjDrKfqNyprIef/JlX23FZYZ9
	 bXTO8IppKc2E4OYbCTEnJYNxdmNwVlSTFd8FyDuICw6cW31P1PqKNGKT7S41cW1HReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqmCMefa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE3A606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqmCMefa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EEB11F0156A;
	Mon, 14 Dec 2026 17:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270741;
	bh=3KAvrdnmACjp9Cgrec0y9aS1r/cwozng3Z1BAZRld/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BqmCMefaUMzln+oQLJKwPDsSi8RE+Fa5al0OfpA5z2QAtDXDNyBVFT/za9sOvDirb
	 yjonDDap6aVF4CqJN7dayYjSXucL1n4ITVq9UHEoMP7bzRoLRgjYH0cyTHaskpQTmp
	 ZyL/ZZLLrw6MPReFnRarh+fZSyy9NLvXf6Kzrjf1Vbtggv7YbRKcjhh674Z9iI2CnS
	 zw3RYzgbE9PX6m7sH9BGEMiZWXWvUfrY1M69AInWfs85uMsQZR7tv7XIBspBe/6Ukz
	 6JZIv5vN5RBoY6svzWHINR9sYcmzPhrWkZJ021hYiTDSLKcb2VK4F2QksYj8PalrIt
	 inZmRknR3wu1A==
Message-ID: <sashiko-outbox-269206@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v16 1/3] dt-bindings: net: Add Cortina CS7542
 network engine
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261213-b4-cs7542-ethernet-v16-1-0cf059deb94b@gmail.com>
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
Date: Mon, 14 Dec 2026 17:52:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: unnecessary 3-interrupt fallback in new CS7542
  binding
--

commit ad9b79b406a666fa0af183e0ad185a804bbcdd43
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: net: Add Cortina CS7542 network engine

This commit adds the Device Tree binding schema for the Cortina Systems
CS7542 network engine, describing its register windows, interrupts, resets,
reserved queue-manager memory, syscon reference, and GMAC port subnodes.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-etherne=
t.yaml b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml
> new file mode 100644
> index 0000000000000..d7f78cfeb84cd
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-ethernet.yaml

[ ... ]

> +  interrupts:
> +    minItems: 3
> +    items:
> +      - description: GMAC0 CPU receive queue interrupt

[ ... ]

> +  interrupt-names:
> +    minItems: 3
> +    items:
> +      - const: eth0

[ ... ]

> +# Earlier descriptions list only the three GMAC receive interrupts.
> +oneOf:
> +  - properties:
> +      interrupts:
> +        maxItems: 3
> +      interrupt-names:
> +        maxItems: 3
> +  - properties:
> +      interrupts:
> +        minItems: 14
> +      interrupt-names:
> +        minItems: 14

[Severity: Low]
Does this brand-new binding need the 3-interrupt fallback?

There are no existing in-tree DTS files for CS7542 or Almond+, and this
binding already requires cortina,global-syscon and reset specifiers from the
newly added CS7542 global-controls bindings.  Any Almond+ DTS targeting
mainline must already be updated to match these bindings.

All 14 interrupts are fixed SoC-internal GIC SPI lines on CS7542.  Accepting
a 3-interrupt layout permanently commits the upstream DT ABI to an incomple=
te
description and adds schema and driver complexity.  Requiring all 14
interrupts directly avoids locking this fallback into the ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-b4-cs7542-=
ethernet-v16-0-0cf059deb94b@gmail.com?part=3D1
