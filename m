Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798397229;
	b=LHBKGEfcjnn6ivzUduvVLrATjdzbOMXTaMM4CGHhN+fIqqjehQEvV3yGm3spkdJ6bo4p
	 k4J21D0tnnn2iHbTwqJyxG7uHYeK/juoWAqd1on0kQUrSrgA3GU62rbNmapxaXaWtewY7
	 csHbWOg5g288cbbG129aDmOvhvKV429ElSVxQj/+voJ7/jpLT4FZH6jwo3gnXd6VJBWX6
	 TOySb6Wc5n6PI67QofVej9ctLDEFxAPvtfmiLjcqK7ia4Sg3/i13SbxNPoAJUbWy5R9aT
	 UiPFnNZsPju1HrR2tYHII9INRoIXGq1s43whCTr3uTYpi/RCyAi6So6ir5aieytHx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798397229;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+GbPmUpzJwGM75R9U3/qwTV0u++FWVypM+4M+n+o2ZI=;
	b=vUcebpideliAvgcboCSWYK2tWYp8KoDM0KjeuEEaxKWNAcqCn9GiZ4WEiuDxye1sHdj7
	 n4SHSpXcmRDTJqJN57RmOl1fCWzNtEm9TKMCohCbUdiZ68CLPrIB9lkZPh74CvvlGMlcl
	 +kXqM7jlSOIp8xQIQW/wcEu8FpNkCd7x+oa0Jo0RmIRAl91flWsRPQLXgWNZAeFmFF5Xk
	 7iY/uNtQ587c6qASYwBfFclXH28DzBDnU82XqzOXG7FLNPMHlofZY7N9f+H1R+Af8npkx
	 rnE5wAQkuVJ/X3QHYjOnJoO1hha5EtVp+QMCG0GlM7ZtyIS+P80IkNitOcYVSZy3PSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnRj4W+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A20606A31A
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 18:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LnRj4W+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE281F000D9;
	Sun, 27 Dec 2026 18:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798397229;
	bh=+GbPmUpzJwGM75R9U3/qwTV0u++FWVypM+4M+n+o2ZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LnRj4W+9qf7w5VMJmEx7A2xLx/YMOxtYl7jOobrtDqoH7EgthcIEFxsbVhB5pyQhT
	 J48TIbAxdDrH64e9r2dmQm0pL0YNdvNfCoOeaW0+n0LO+IbWuCcG/eCbGlCARl8vn6
	 IFCTmOgudUZk10EhzftSAmzn+EpyZ9EzbHJU1GsNDZv2mF+7jo1nt9yygMnbpuj+gL
	 eX3cCRLCzhC/J1O5I6JmPbDF4CCIzJ4nsW+k+xALKs0ZI64YiHWkaDXZ8IsLA1Ednr
	 86OgHnLa34RSusIm2VegChL6VWC9Bp5/1gbcpAC+9BmGYSTISb8yt8Az3WnYNZ8uak
	 HCSEz/gYNw7Aw==
Message-ID: <sashiko-outbox-289753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 7/7] arm64: dts: renesas: rzt2h-n2h-evk: Enable
 Ethernet switch
Reply-To: sashiko-reviews@lists.linux.dev
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261227182644.3573308-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261227182644.3573308-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
Date: Sun, 27 Dec 2026 18:47:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: renesas: board switch_port3 phy-mode contradicts SoC
  DTSIs
--

commit 500bf1ed14ce0b002f3dd33f80cb5361a5734813
Author: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

arm64: dts: renesas: rzt2h-n2h-evk: Enable Ethernet switch

This commit adds a shared Ethernet switch DTSI for the RZ/T2H and RZ/N2H
EVKs, enables the switch and GMAC0 conduit in the default mode 6 DTS and
mode 0-5 overlays, and disables them in the LCDC overlays.

> diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi b/arch/=
arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi
> new file mode 100644
> index 0000000000000..371c71f02540c
> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethsw.dtsi

[ ... ]

> +&switch_port3 {
> +	phy-mode =3D "gmii";
> +	status =3D "okay";
> +};

[Severity: Low]
Should phy-mode on switch_port3 be set once in the SoC DTSIs rather than
overridden here?

Both r9a09g077.dtsi and r9a09g087.dtsi define switch_port3 with
phy-mode =3D "internal" for this fixed internal link to gmac0.  Overriding
it to "gmii" here leaves other boards inheriting "internal", which will
fail phylink validation if a5psw_phylink_get_caps() expects GMII.

If "gmii" is required for the CPU port, moving it into both SoC DTSIs
would avoid per-board overrides; otherwise this property can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227182644.3573=
308-1-prabhakar.mahadev-lad.rj@bp.renesas.com?part=3D7
