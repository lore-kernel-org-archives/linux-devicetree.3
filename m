Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086132;
	b=FiQoPD9/8FjQ5yNT/FgrUTgDRfl8WHvBwQxKNWxohMnDM29SkSOaMhfdXmBmTTLgvPmn
	 FwJqhni9MFrMrl7gW61Ovek0Lm5NDfbIgCZ0u4l9mKWxDAzftp9Hq+wzhiJr4ON5gdDaG
	 em/57TNDvutCXZ1TywODbo5Z9DOsrjta2By6Ca9v7sdfuZrWIrum6v/omNA9duYS5W+9H
	 KeFtqYr1peJ/CMMTNBRqa18o5E0GWjBnuwQzbTEQ8FaeOtLRaUDYQsaukSe0nuUK3ubsd
	 rVyJC7mfCIu+HPwcFytRV+PrDo6TqMRf2Qjt4sxqXPq+2dekcaJ50CjH2B7dJqHVx7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IHEZEcIyLso5AcR/60E8rn4kE1tCSxYOS/HLlJtsSSM=;
	b=m8m6682jXn1n+9hQKVDXWRoVygF8i5laHDCT41V+0J2G8ocVapMOABiU+vYvKzCEat3k
	 3xbvoprSZuyxl4MOyud9Wg//fS2TH/tKXlMKDtq8uQBaxX2Eqk66t8xRLffMAhV3tWWBA
	 etJj2pRvmO2/Y+GkpNI/OfuoflTx3AB2eD9K5R2Z+VZTy9lgt/CXjQGekRdi5f8iVrCeL
	 0c0pUM7tmPoTcFvRF/NOczAlyA4zOr9jeRj43DrCYa7e316GBhLc458RhX2obmLVIrhfC
	 Z1Bia8HAN2jrjwrmONN0ACYRqfShFeDM1+3CLCzZArFmadqvHX9VpCvnXy6yDFvS7Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPXWjNvb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB60606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 14:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPXWjNvb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FD641F00936;
	Sat, 12 Dec 2026 14:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086131;
	bh=IHEZEcIyLso5AcR/60E8rn4kE1tCSxYOS/HLlJtsSSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gPXWjNvbhECgfqDN1WGyEU5VvOKw3/ceCacvglKzdbz4iDil5DdTg/XSnDhUjdfXq
	 zfGyf7eqXuLClOI5U4cZlLSEAcNHPGkuWG82yT2ScYr6SXrlCCgMaj4SEPsaqv2EhZ
	 /KeKm2h2fYxbdJnylNaewDmmxpiSfa9snxYpx6gyzxTPgbx3wzwbc2AFiF/FbZzZtO
	 oEI9vSGaKBefK1mLxtU0gTpDVFFS7ULJe8hnnNSTsdW373W1eGgin300qm7xpjIom5
	 LYNzm89xLamClHcWsFeARn6JlzO4r7COuio71coSPmTRFr5MEPZDTQQ8EH7nP3E2qK
	 gS7WfGjr2F1jQ==
Message-ID: <sashiko-outbox-265657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v9 1/3] dt-bindings: net: Add Cortina CS7542
 MDIO controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-cs7542-mdio-v9-1-a51569316896@gmail.com>
References: <20261211-b4-cs7542-mdio-v9-0-a51569316896@gmail.com>
 <20261211-b4-cs7542-mdio-v9-1-a51569316896@gmail.com>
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
Date: Sat, 12 Dec 2026 14:35:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: net: missing minimum: 1 constraint for
  clock-frequency
--

commit 9d9716f49e7721be3fd56762b63e94509e5d2e32
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: net: Add Cortina CS7542 MDIO controller

This commit adds the devicetree binding schema for the Cortina Systems
CS7542 Clause 22 MDIO controller, describing its APB input clock and
optional clock-frequency property.

Link: https://lore.kernel.org/all/96af4cef-4028-4681-b7d1-f7874af9c272@lunn=
.ch/

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.ya=
ml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> new file mode 100644
> index 0000000000000..bdf8941702563
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml

[ ... ]

> +  clock-frequency:
> +    description:
> +      Desired nonzero MDIO bus clock frequency in Hz. The lowest achieva=
ble
> +      frequency depends on the APB clock and the 16-bit MDC divider. If
> +      omitted, a nonzero divider configured by firmware is retained. If =
the
> +      divider is zero, the default is the fastest rate at or below 2.5 M=
Hz.

[Severity: Low]
Should clock-frequency specify "minimum: 1"?  The description requires a
nonzero frequency, but neither this schema nor mdio.yaml constrains the
lower bound, so a devicetree with clock-frequency =3D <0> will pass
dtbs_check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-cs7542-=
mdio-v9-0-a51569316896@gmail.com?part=3D1
