Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118096;
	b=gmKGgX1etphvgRntPabq9VGDUyR6lIEXLel99fciMPdmpM1V3j3mEw6uT6j2M1eNgzIx
	 9Yh4oaf8p0xbljymohySuV30aokcRv4YzWguV4DVPnp9MiA1saB9Z3Swx+cYU1w68zpEp
	 KIw898+cilB03nbZdvz4VNy1DFpvOKx9BbN7YJf1XUeW4zlCwqHHHxzbqtK4+oZeSZeu9
	 7PTN/g64kF+dYZg4dCAMc3vWw3D2I5wjtkuw4rTPXoTHAzL1vPj5ZZLL571wLCUA9GwFr
	 WM1WO+oIyksdK6aZIok9CP/6Hp5WU7WqyCJBCTn+WISY+Nsg2txx1XeaVW64vXbji7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rtUIOa/Zd1GOghORRtbH3TPkShQd98Hp1TFx3OmTam0=;
	b=xM21aMM2vHfuhFX19VrCf21FjacrLyxFGlt/G+TX0JgIhf5tcPGzqYZaarO056h4wT87
	 ffXOKdmpe26NsfqdVukfJX0ybgrdVmHLSEcv6LJNqIONWHitEmjsX4za5Ma3t/Phzg8kU
	 9+fMkayD8dXQM5NsBl6hHkN90x3DPzlVOCd5C+snIUMTxDTK3kb1PfgJ7gc4+skBonkaa
	 Tvs3iHzIbxu1D7eyIjEcS+mDUoh6D7kagsi6k+R5sb7ry8si0E5nl6TA0oSiLCZ4JNVcp
	 Bs1pkGCfv7yCsBfKrQGHEiTX/XQLZHQymusHUsLJe8DRT/3649/IJarFnAFYNzxNuEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7+jy5+x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE13606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:14:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7+jy5+x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F811F000D9;
	Thu, 24 Dec 2026 13:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118096;
	bh=rtUIOa/Zd1GOghORRtbH3TPkShQd98Hp1TFx3OmTam0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h7+jy5+xPIpFrPIw3DU7YuRBXaS0tqwKCI2WnYm4o3avP6VxwzZYY4EAa1GOOu6oq
	 BruM6LqID4vplv+FADOC/jE1F3iPGrYAut1wtq1PE8RsYroa4IwxB8NgppYHbw/Pad
	 t2YcOnH1Nbp7IAWvGzt5Ik2k1kmse4mMIKWl8nLEk3nBvAHkWmUl9Hxy4hUIbnAonw
	 aXk2JCbit5YqDZgRGXinwtDtsK0NugbXRub5yssH1P0xadWm+6FKbkMsBy2pGDcgIc
	 3GB3uhyl4mkgw9EiNaKq+BjuCXKsVTxDB3mZSHXdjFpWVPjlWUrENhGLq0CANl2m+Y
	 61JEycBIGfcjg==
Message-ID: <sashiko-outbox-287354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] riscv: dts: renesas: r9a07g043f01-smarc: Document
 CAN transceiver standby control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224130422.481754-7-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
 <20261224130422.481754-7-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 13:14:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dts: renesas: P2_2/P2_3 pin conflict in
  r9a07g043-smarc-pmod.dtso
- [Low] riscv: dts: renesas: SW7/SW8 switch type and position mismatch
--

commit 5748b07eacaae8111ec966679808d3aab238d2eb
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

riscv: dts: renesas: r9a07g043f01-smarc: Document CAN transceiver standby c=
ontrol

This commit adds GPIO8_CAN0_STB and GPIO9_CAN1_STB macro definitions with
comments documenting how to enable CAN transceiver standby state control on
the RZ/Five SMARC EVK.

> diff --git a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts b/arch/ri=
scv/boot/dts/renesas/r9a07g043f01-smarc.dts
> index 2aa8515451d3d..123f6e3fafadc 100644
> --- a/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
> +++ b/arch/riscv/boot/dts/renesas/r9a07g043f01-smarc.dts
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

[Severity: Low]
Are SW7 and SW8 really DIP switches configured via an OFF position on the
Carrier I board?

Before commit "arm64: dts: renesas: rz-smarc: Add CAN transceiver node",
rzg2l-smarc-pinfunction.dtsi and rzg2lc-smarc-pinfunction.dtsi documented
SW7 and SW8 as slide switches set to position 2->3 to activate
GPIO8_CAN0_STB and GPIO9_CAN1_STB, matching SW1-SW4 in rzg2l-smarc.dtsi.

Elsewhere in Renesas SMARC DTS files (rzg3s-smarc-switches.h), SW_OFF maps
to position 1-2 rather than 2-3.  Describing SW7 and SW8 as DIP switches
in the OFF position here and in the commit message could mislead users
into selecting the wrong position and disconnecting the standby GPIOs.

> +
>  #include "r9a07g043f.dtsi"
>  #include "rzfive-smarc-som.dtsi"
>  #include "rzfive-smarc.dtsi"

[Severity: Medium]
Does enabling standby-gpios on &can_transceiver with GPIO8_CAN0_STB and
GPIO9_CAN1_STB set to 0 conflict with the PMOD1 overlay on P2_2 and P2_3?

Commit "arm64: dts: renesas: rz-smarc: Add CAN transceiver node" replaced
can0-stb-hog and can1-stb-hog with standby-gpios on &can_transceiver in
rzg2ul-smarc.dtsi, but r9a07g043-smarc-pmod.dtso still disables those
deleted hog nodes instead of clearing standby-gpios.

Because rzg2l_pinctrl_pmxops sets .strict =3D true and rzg2l_gpio_request()
calls pinctrl_gpio_request(), pinmux strict checking rejects simultaneous
GPIO ownership by can_transceiver_phy_probe() and sci0_pins muxing on P2_2
and P2_3, causing whichever driver probes second to fail.

Updating r9a07g043-smarc-pmod.dtso to clear standby-gpios on
&can_transceiver (for example, standby-gpios =3D <0>, <0>;) would avoid the
conflict.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224130422.4817=
54-1-claudiu.beznea@kernel.org?part=3D6
