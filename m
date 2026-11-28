Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903703;
	b=OZQ0qkAsMkR5TUnZZ88dRwXBBoD924OyaH6N+rjzNRLPQwPQD4LJ10qPUzG2alBSsnKo
	 znsZqrfgqU4I24j4f7qRo3s21nbnIKkEWkGTJA9avAFfndf4yPvgjqxOVmsMgAL0n/9bm
	 BhRQRH8EJHhtdxgnBg7JxFO9rjA8hwDYNJD8vd/aeRlUmsBRjnz9sPi6jjVPVcIpzx3YR
	 HMfXVAIHydtdVYEoo38smY0o9tDbsL03XWK43FKfElhIqDT4nYF9a5d0nCbmVPUdS1RmR
	 TRjMRsi5henP9sZown4UAbk/Ini8VWwooWzYQ1OTNyxsV6lOcmMfsEu6Sn9M6nWMT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903703;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fjnT7ZNnOPEBuXEDSOg/26qB5CuvGbjeap4+uHIqAHw=;
	b=FWSjDUyGraS3x+Qpx28R15xFGWYHzjoK7vs4vt0G0+laz28RCUnTGtyWR7v/QVZW5euQ
	 TpTjuXBKikyUo4ZkHajbuqxvV0QVy9Wmq+qxl81mE62XQHVPkgqKoLXNa6KpKjtRytKny
	 4ooQBHvBvnDSDK73mjbxlY6fAv/z3CtxHkCWXiOjukfs+EIT08+OJOWzITLT7CBfd5HTn
	 0bT/y/xz+D0J8qIfn6lD/G3esOi0CV96IKF1P5b0v6eukqLGpSQhs4f/T+7pTw5wP3JRA
	 ExFd4tnjX8FW0kXaC9IqXL/DOfKGGDskutH0PBxOySS4cdrra0FL+MUS7PCDGXq7m+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeC+4wV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B97606A31C
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 22:08:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YeC+4wV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A90491F000C1;
	Sat, 28 Nov 2026 22:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903702;
	bh=fjnT7ZNnOPEBuXEDSOg/26qB5CuvGbjeap4+uHIqAHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YeC+4wV3wTuayPm8HrxWU4z+xQrCaw4mg9Fjrs5m+jwfGVDBlW+Y7UejUg2h8ndHY
	 A+G8LiplRiFBWTpPE8CXOt2puUtnWaY1JZ/lKs/dD/TQpi6zDQdroSTX79NqL9ujBE
	 gXMLegXLU6yRqDET8tTiLEAykcfCO+RtGyebI3BieWCABXit+8/k72F//t2Eg0i9FM
	 SofGUPblv6jE6l7UPeIPjDJGugNLrPv4eefzVb/wacmA691ALr04AZl1dVKB+FFyIq
	 onrYBfpP/tQ0tGpgqGgs5wTGECEItlNzweHxl/wnEuevt8U67/BxPQgLA++YP617BM
	 u249xEw2lNDYA==
Message-ID: <sashiko-outbox-239073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/17] dt-bindings: media: add apple,avd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofus Forstreuter" <sofus.c@icloud.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261128-avd-v4-1-35ad7d52c842@icloud.com>
References: <20261128-avd-v4-0-35ad7d52c842@icloud.com>
 <20261128-avd-v4-1-35ad7d52c842@icloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:08:22 +0000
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
- [Low] dt-bindings: media: apple,avd: non-canonical property ordering
  in schema
--

commit 6dddf7b0709b29099ef5104fe7e80f1684f9e301
Author: Sofus Forstreuter <sofus.c@icloud.com>

dt-bindings: media: add apple,avd

This commit adds the Device Tree binding schema for the Apple Video Decoder
(AVD) IP block and updates MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/media/apple,avd.yaml b/Doc=
umentation/devicetree/bindings/media/apple,avd.yaml
> new file mode 100644
> index 0000000000000..108b4971914ad
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/apple,avd.yaml

[ ... ]

> +  reg-names:
> +    items:
> +      - const: piodma
> +      - const: code
> +      - const: sram
> +      - const: mbox
> +      - const: ctrl
> +
> +  iommus:
> +    items:
> +      - description: Decode related
> +      - description: DMA controller
> +
> +  power-domains:
> +    maxItems: 1
> +
> +  resets:
> +    maxItems: 1
> +
> +  interrupts:
> +    items:
> +      - description: mailbox 0
> +      - description: mailbox 1
> +      - description: mailbox 2
> +      - description: mailbox 3
> +      - description: flag 0
> +      - description: flag 1
> +      - description: DMA status
> +    description: |
> +      Notably there are no decode related interrupts. All decode related
> +      interrupts are sent to the CM3.
> +
> +  interrupt-names:
> +    items:
> +      - const: mbox0
> +      - const: mbox1
> +      - const: mbox2
> +      - const: mbox3
> +      - const: flag0
> +      - const: flag1
> +      - const: piodma
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - reg-names
> +  - iommus
> +  - power-domains
> +  - resets

[Severity: Low]
Could the properties and required lists use the canonical DT property
ordering (compatible, reg, reg-names, interrupts, interrupt-names,
power-domains, resets, iommus), matching the example node?  Here
properties places iommus, power-domains and resets before interrupts and
interrupt-names, while required places interrupts between reg and
reg-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-avd-v4-0-3=
5ad7d52c842@icloud.com?part=3D1
