Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118168;
	b=PxDuRC5ib5MqEMgcroFmyQOzafB8VwvGwFG9xaML8rJ7J/JaQK0YPTu9fNxMWcJux10W
	 rFpXZ3QFZwSdL9uFJC9DQULidJrqhuVagiHUw5lPYsX+s5bSVMATw1EH3zrmh6MRtz1pp
	 y8WzAsxOCV6lDAWRgfD/vvj1ncUQuGDJVmfmhNMj7D8ifOSBgRRO5283CFZBOFwOCSamm
	 xaO536zsxADMhjgowGCy4E52/w4Aml1/GaOevNzKrcQwzi5M640V7wXgenj216MkSXfnx
	 zgY+fXsop4diFLSgurNBhRBIk5y/5ILkFUcG/GXR62hM1XUbz8MZaWxw0VvbRU7ds+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wAJe8PkaXvpP6Txy0Nwk43/wEiHSGPaqIF/pxcapEoo=;
	b=HYq1u19q8nmeNdgFEo4+6bt110/SHFISYzts846VIPwgQ3e/w09LoK0mXpcG2YTk2bHo
	 UMQObVTTTr/AY2qhowW36XQChsS5pXFOj3oyfCg9hIRflT3jaMxKNxYL0fHNqbcG5a9/3
	 OjyBEyJJNvO5pxp8SsPadGk0R6Bu9EiSXjhSfdIWaSblhrvINVEWl0+1AESeapsvZk2qL
	 vPshFS6SMpaTJsgMknrA8x6DZSkL/2sd4kV2LNoMzx5z/Z69yxlIxqHf50mTMgtVmrewC
	 V+Izm4nFqE+O5DZhmct0yxuIWSv7nlD1WR9MguL4ModoRm5MD1ymEzhK6reluNOZ2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNdgAt88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB7DE606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNdgAt88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A771F000DE;
	Thu, 24 Dec 2026 13:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118167;
	bh=wAJe8PkaXvpP6Txy0Nwk43/wEiHSGPaqIF/pxcapEoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iNdgAt88FDp0e3hPjP1KJcmKqv7m4ASPhDNqeDePifOxR2nTiscLKZEYwelm7cv+W
	 htYwJ6C+U4kJvkyNaBGlO23G0NdZxZeVwZFtaw5L09AnJ4FOuFpnTl7ohYVRw+zoH4
	 wBNgMNN2BABP9EyTLN0znk6X05tSsm7PnqE7Fm74EkArOSGaNEYuqf89ejuBchUO90
	 xCXnO127KEzB73isXs0eb0U7aMUT3tN+jCwR0dVowfuZ/AdrOLw81/MmiKFJP9m3p4
	 CuKn7cKYz7RmGfWEPifMn1HcC/+ijyAnwe/e8mYQs8thyLp6K8uxqmeL6qMh0gfKCd
	 CdmRgyunK6VDg==
Message-ID: <sashiko-outbox-287357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] arm64: dts: renesas: r9a07g043u11-smarc: Document
 CAN transceiver standby control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224130422.481754-3-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
 <20261224130422.481754-3-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 13:16:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: renesas: P2_2/P2_3 pin conflict in
  r9a07g043-smarc-pmod.dtso
- [Low] arm64: dts: renesas: SW7/SW8 DIP-switch OFF comments contradict
  carrier docs
--

commit 910a56d08598f57bb95fcd53ebae8e7edacca7d7
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

arm64: dts: renesas: r9a07g043u11-smarc: Document CAN transceiver standby c=
ontrol

This commit adds GPIO8_CAN0_STB and GPIO9_CAN1_STB defines with comments in
r9a07g043u11-smarc.dts to document how to enable CAN transceiver standby
state control on the RZ/G2UL SMARC EVK.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts b/arch/ar=
m64/boot/dts/renesas/r9a07g043u11-smarc.dts
> index 8e0107df2d461..8213c05176d9f 100644
> --- a/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
> +++ b/arch/arm64/boot/dts/renesas/r9a07g043u11-smarc.dts
> @@ -17,6 +17,20 @@
>  #define SW_SW0_DEV_SEL	1
>  #define SW_ET0_EN_N	1
> =20
> +/*
> + * To enable CAN transceiver standby state control for CAN channel 0:
> + *  - Set DIP-Switch SW7 to OFF position
> + *  - Set GPIO8_CAN0_STB to 0
> + */
> +#define GPIO8_CAN0_STB	0
> +
> +/*
> + * To enable CAN transceiver standby state control for CAN channel 1:
> + *  - Set DIP-Switch SW8 to OFF position
> + *  - Set GPIO9_CAN1_STB to 0
> + */
> +#define GPIO9_CAN1_STB	0

[Severity: Medium]
Does this leave a P2_2/P2_3 pin conflict in r9a07g043-smarc-pmod.dtso?

Commit "arm64: dts: renesas: rz-smarc: Add CAN transceiver node" replaced
can0-stb-hog and can1-stb-hog with &can_transceiver standby-gpios on P2_2
and P2_3.  The PMOD overlay still disables the removed hog nodes while
claiming P2_2 and P2_3 for &sci0, leaving two empty disabled nodes.

Because rzg2l_pinctrl_pmxops sets .strict =3D true, booting
r9a07g043u11-smarc-pmod.dtb fails can_transceiver_phy_probe() with -EINVAL
when sci0 probes first, leaving rcar_canfd without its PHY.  Should the
overlay override &can_transceiver standby-gpios (e.g. to <0>, <0>) instead?

[Severity: Low]
Is "DIP-Switch SW7/SW8 to OFF position" accurate for the RZ SMARC Carrier
Board?

In-tree documentation for this carrier board (sibling switches SW1-SW4 in
rzg2l-smarc.dtsi, and the removed SW7/SW8 hog comments in
rzg2l-smarc-pinfunction.dtsi) describes these as 3-pin switches set to
position 2->3 to activate GPIO8_CAN0_STB and GPIO9_CAN1_STB.

The SW_OFF notation comes from the Carrier-II board in rzg3s-smarc-switches=
.h,
where OFF corresponds to pins 1-2/4-5 rather than 2->3, so this wording and
the matching commit message risk directing users to the wrong position.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224130422.4817=
54-1-claudiu.beznea@kernel.org?part=3D2
