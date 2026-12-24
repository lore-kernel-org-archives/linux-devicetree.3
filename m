Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117984;
	b=Mmu09ao37tRqb3YFEF9WGgMavsxkRhey6LNwLhF6FO9cbcWTjdWaYqLSXhZAVRztAT83
	 kW0hP6uPG9yw4OMFd6hLKH3KNO9h8dQeMQSWNmsViLf8XzSAlTa/ltlDfYFiGhcyPXV5C
	 4NgMBSblU9X5FMMoMaoFUeaRjuOnUSuyvGntnirVm3eJS65UgyRAL2ADVVifs6ByZXplA
	 YMg3KVyIrFeI6L49SBoJOcHnU1ZNykEffuG3CgAOklU6c1P6jkMYmhCd87OCL6S2mjvkl
	 CYW7VhNsMKOQxlEZKAFkI9uYeR5pfZr8NyUoFkhr8xyU2Lh4XyIjp8tofvTvRkJyr0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wf5dxwkHm6Ao02zkJEjccpbg9HVf1Vx9AlA2hh7upzQ=;
	b=Zf9EhbNQL+SpBlc6HU5OinhjocNrgLUgLtlR4hDUfEdn2uPzfVWsyr4XhBCezXdGfks/
	 0tKCK7nQNvhFjPdC0Fgb++TH5NLAPQXcjPrPSLYFYvdThwoEYm0guwg+MnsicSaOs2YEq
	 aMHKILViPKVAMs8w2X0qhs5qNbA8TfokJmeieiKiQ+964lfvh70kGk5DATbb8daA40OW7
	 C76P1Abs6CH69kgfMz/B0VWWqjWbsXIPCQRqF1NkouW2lZmJ7Ltk2QH4UjhlXu7Gq4u78
	 dpXPhz0hSfYfGJpv+TpbSQABnpDXiVIMDG5DSclIaxU6pN1THKWK/Xttjq/+9dqzSEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTDiIvpC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D027B606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:13:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTDiIvpC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 345091F000D9;
	Thu, 24 Dec 2026 13:13:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117984;
	bh=Wf5dxwkHm6Ao02zkJEjccpbg9HVf1Vx9AlA2hh7upzQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTDiIvpCd0k/Ay7EU5LU50BoBOXqMJiHgL2SFrmFHvac8wE0mdMhZvlRVBhfwJ9uJ
	 p1M/ttZPkOgpD5rhkz92/2vVeKvDrDwVdCxqOcWvHrrd2w643vt1VPSrIQdemefH2t
	 eBpz7VEpmVfZnsTx2uEo33d9OlasC9BEIuDFqUhE2wwLnke+FcDKcFZx3X8AxP/VqY
	 5LtLwKikBpFduptxtk4Nxo8Y7mghM2lL9FX9N8wYnaD6HK64Ao+xzOlNr9MA0aJjhO
	 H1ywMTDlcYmi/qUIgT+23kEUA2OZQEAyz+Ww14plPWMxOoN6yHiDwI+NQyBowElo16
	 wwAW7sQmBgs3Q==
Message-ID: <sashiko-outbox-287349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] arm64: dts: renesas: r9a07g044c2-smarc: Document
 CAN transceiver standby control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224130422.481754-4-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
 <20261224130422.481754-4-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 13:13:03 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: renesas: commit message claims GPIO8_CAN0_STB and
  SW7 added
- [Low] arm64: dts: renesas: CAN1 standby comment omits SW_RSPI_CAN
  prerequisite
--

commit 4b848d30905af21d498ac659c2e1f5d76a631856
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

arm64: dts: renesas: r9a07g044c2-smarc: Document CAN transceiver standby co=
ntrol

This commit adds the GPIO9_CAN1_STB macro and a comment in
r9a07g044c2-smarc.dts to document CAN channel 1 transceiver standby
control on the RZ/G2LC SMARC EVK.

> Add GPIO8_CAN0_STB and GPIO9_CAN1_STB defines to document how to enable
> standby state control of the CAN transceivers on the RZ/G2LC SMARC EVK. T=
he
> control is available only when the SW7 (CAN0) or SW8 (CAN1) DIP-switch is
> set to the OFF position, which routes the transceiver standby pin to the
> SoC GPIO.

[Severity: Low]
Should the commit message drop the references to GPIO8_CAN0_STB and
SW7 (CAN0)?  The patch only adds GPIO9_CAN1_STB for CAN channel 1 and
SW8, since rzg2lc-smarc.dtsi disables CAN channel 0 and hardcodes its
standby-gpios entry to <0>.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts b/arch/arm=
64/boot/dts/renesas/r9a07g044c2-smarc.dts
> index ee5bf2c580511..7fca19232308f 100644
> --- a/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
> +++ b/arch/arm64/boot/dts/renesas/r9a07g044c2-smarc.dts
> @@ -50,6 +50,13 @@
>  /* Please set SW_I2S0_I2S1. Default value is 0 */
>  #define SW_I2S0_I2S1   0
> =20
> +/*
> + * To enable CAN transceiver standby state control for CAN channel 1:
> + *  - Set DIP-Switch SW8 to OFF position
> + *  - Set GPIO9_CAN1_STB to 0
> + */
> +#define GPIO9_CAN1_STB	0

[Severity: Low]
Should this comment also state that SW_RSPI_CAN must be set to 1
(DIP-Switch SW1-4 High and SW_SCIF_CAN set to 0)?

In rzg2lc-smarc.dtsi, can_transceiver gates RZG2L_GPIO(44, 3) on
SW_RSPI_CAN && GPIO9_CAN1_STB =3D=3D 0.  When SW_SCIF_CAN is 1 (forcing
SW_RSPI_CAN to 0), standby-gpios stays <0> while setting SW8 to OFF
routes the standby pin to P44_3, which is shared with spi1_pins (SSL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224130422.4817=
54-1-claudiu.beznea@kernel.org?part=3D3
