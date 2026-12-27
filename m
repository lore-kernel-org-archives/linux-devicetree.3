Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397096;
	b=2fjpRQllVIFq6ugc5ZREhgol+cTH5f9YAEPKLd1fnGA26tnh+l5t94/g0/GuCA8H/9ne
	 GKDU7F8wYnLJdm457Ue7mt25PBvE5b0q9Sw/6HNhqzS3HYaqAevzTnzU8DHf1ojWEApT7
	 sNIfkkRp73oFj45ys75EN7UfzoKnLKKxz/bQa/LE7RRh6iyeXxkA836ODdl0BXwhwcQn5
	 7qVEbtJGvy3w5ix4NZG7KtnMGdEjD+tjv937SorzIUsP8KrPzXQjeYdvF4u9Z2M5fRZoo
	 TsOW1IXXqCFgdVCPKWb4HbV4ngowo+m0pkOBR+IJZkfedfrGGlRQ4LsBCwwc966SUMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ok8wnNVukq5VN7X+Y89EsvP4W43Zu6qupeXNqQQ0aRQ=;
	b=5XpDYaFiKy7k+I57tx3Ubq/GebxXtsCb+2z2j2IgDJKqdNb2MNZuuMA79mww92nCTu/B
	 gQ0OdH0FRu9r1InVLOQiECQUa9GrrowKbQ78ofWEfq1GKKwr/YfTJ3c2bOqe6FMZ+1xGT
	 0tzU6H3px+tiB9UfY+1DUOqVwVTZoen1HDKHUQOGS+6BksST5CQyVvTAi7wczG5S/GS71
	 OH96IT1ktn6rX0Fr5VYYBVt1l6jYwvop9tg2HVRqyIh3AS1Eysu88KUV/K9z3ZdNj0kFS
	 M8OAO7W6VePkUnsta5sspgpbHgt/9/SA/b9A8YK4SdNB0yMZ+WDx8dWkMevo8OuHQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0LwkCbQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435DF606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0LwkCbQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F10C1F000D9;
	Sun, 27 Dec 2026 18:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397095;
	bh=Ok8wnNVukq5VN7X+Y89EsvP4W43Zu6qupeXNqQQ0aRQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V0LwkCbQuAjkdtR8OiJdyJTnzNjKThd9ghHR5pX9/p+11zgpmCK3o6gzAKRTzfd4A
	 7/qRBlko/Nels6bGyTi/EAhFDtVnEYzec+SoMU/hZ7mc9dZHSLDCrY9dY14hWnngAK
	 9cwu9AUe5bvV48ER69yAqotmJHfAQsGE882Hr3GdnUABCh5E3nw4u77DngapYBtyXu
	 3SZ3nWdFNuVm3z2uy8Ew7sfjf37xeiWHZB6HCKh3R1UyctHtN5sUf0Z42jGHotSmJP
	 mKit8ghr9Km1VzHpWqdCzqChLigSmUzrWdgRd0WifOL/hEMS7/vIdLTD3mGVYboZbc
	 FRfXlYWiPGicA==
Message-ID: <sashiko-outbox-289751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/7] arm64: dts: renesas: r9a09g077: Add ETHSW node
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261227182644.3573308-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227182644.3573308-6-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Sun, 27 Dec 2026 18:44:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: renesas: undocumented renesas,r9a09g077-ethsw
  compatible
--

commit 576a5a94cc62de2024d72fad3223c3dbfacee43a
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: r9a09g077: Add ETHSW node

This commit adds the ETHSW Ethernet switch node (switch@80120000), including
its interrupts, clocks, reset, power domain, and four port subnodes, to the
RZ/T2H (R9A09G077) SoC dtsi.

> diff --git a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi b/arch/arm64/boot=
/dts/renesas/r9a09g077.dtsi
> index 1be6a7ff08aa8..58d87634309a1 100644
> --- a/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g077.dtsi
> @@ -1027,6 +1027,84 @@ mii_conv3: mii-conv@3 {
>  			};
>  		};
> =20
> +		ethsw: switch@80120000 {
> +			compatible =3D "renesas,r9a09g077-ethsw";

[Severity: Medium]
Is the compatible string "renesas,r9a09g077-ethsw" documented in a Devicetr=
ee
binding?

It does not appear anywhere under Documentation/devicetree/bindings/.  The
only existing Renesas switch binding (renesas,rzn1-a5psw.yaml) does not cov=
er
this compatible or its 24 interrupts, ts clock, and resets property.

Without a binding schema in place first, make dtbs_check fails validation on
switch@80120000 and this adds an unreviewed Devicetree ABI to the SoC dtsi,
contrary to Documentation/devicetree/bindings/submitting-patches.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227182644.3573=
308-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D5
