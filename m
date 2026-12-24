Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117958;
	b=pc1ruB8iQhJad+P7sdvivFO6YugxbFgXSqoZmZMnTAmVRbrEybWiHC1Ku9ehFKnEg9o5
	 fyoFr/1YNt3gT245GQ3+l8UxCcmyX6KUHS/CZp1qBsDmivvgHTLWCPvNjRva5Wr1/G3mi
	 eUjHivpJoCLiJIaD+B6JMilHh2jGou1xY/ptgmwsLGAT8HuiAtkKY1okAsIIfajVmR+4M
	 BCB4Iiq+gEUU4PxaDby6Z35J15Pj8BDlidQQHd595BlwH+eGGVnmnRNdoqolArbrxtyyw
	 0aIAf/dGqjTDnXkCt8FtNTcvkhkAXDsfZ9Oum0X0yCKK2FBcEIsvPMLKwCMVKZMb3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117958;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vjblzQ2vgHFkkVwG3pa6r7wTGMAjhmhxr7W+ifvcfc4=;
	b=pYTlvoXG023t+U++DXahCewRRtBb9PZy5Cill1hnw2pjzth6JjYeP97ev7GZoJCp8aAR
	 Dl0cvnY+8PB+cxXF4mtPVEohFpMgkJo8IGw2GQUBOvqTUUWlYEJnmxPVBKFOi//oftcpW
	 +Tuo/2SaYPHZMP2NSwBWFHSdyQB/6XmKavsFek4oRCLdIGhPN2V05zudPYWtu/chiV9wH
	 a0Fn6AHBfz7Hi6Z0aA0Xs9rMGPNEgkvc/oPea2/pqTCpHcB3ayBB+34CYGOLNRPXSmTto
	 qoZqp2SfXs/fhqqWN/xuxULzzMKIbMxTh/MYbPmPrQQ+FZp9yHf66R8osdaeWybi08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEKqx1lW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB45606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oEKqx1lW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D511F000D9;
	Thu, 24 Dec 2026 13:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117957;
	bh=vjblzQ2vgHFkkVwG3pa6r7wTGMAjhmhxr7W+ifvcfc4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oEKqx1lWViFpnyEjTbQcAnWg+3vRuvw9Cu0McQwuF7Qrr4AXE1EqbrU2Hbk0NcRbZ
	 czf3miXv+QE7G5mRiM09JrAv/YckmHRQC3rH2myfEIRLjr+TNIjgXHtiFyjxsv62RQ
	 TWMd3imeRqd1gB/tvrHfZ2S4VBDqN5l9oMcIpPH1Kn2wcsGmrFMchgV4wuFnuAOHBt
	 nSusyhwKE2u3OsEXrty597FvqdKVptSEMlVEMEr3/iYOTbyBwvEr81vxcq4Jo0i87h
	 Or0RoHiVzTdMjRc0ko4K2T2SA1f2ENmdiFh1xOSB5Rl9AqDIY0+frrgBbQhS20Va6o
	 gYHJYTKnPDLZw==
Message-ID: <sashiko-outbox-287348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] arm64: dts: renesas: r9a07g054l2-smarc: Document
 CAN transceiver standby control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224130422.481754-6-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
 <20261224130422.481754-6-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 13:12:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: renesas: SW7/SW8 OFF switch docs conflict with
  Carrier-I 2->3
--

commit ea9692fb619f2d86ff2fd3187257de5f06da96fc
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

arm64: dts: renesas: r9a07g054l2-smarc: Document CAN transceiver standby co=
ntrol

This commit adds GPIO8_CAN0_STB and GPIO9_CAN1_STB defines and comments to
r9a07g054l2-smarc.dts to document how to enable CAN transceiver standby
control on the RZ/V2L SMARC EVK.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts b/arch/arm=
64/boot/dts/renesas/r9a07g054l2-smarc.dts
> index 43c456ffa63cf..cfeedb42abdef 100644
> --- a/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
> +++ b/arch/arm64/boot/dts/renesas/r9a07g054l2-smarc.dts
> @@ -33,6 +33,20 @@
>   */
>  #define PMOD0_GPT	0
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
Should these comments (and the commit message) specify position 2->3 for
SW7 and SW8 instead of "DIP-Switch ... OFF position"?

Before commit "arm64: dts: renesas: rz-smarc: Add CAN transceiver node",
rzg2l-smarc-pinfunction.dtsi documented both SW7 and SW8 on Carrier-I as
needing position 2->3 to activate GPIO8_CAN0_STB and GPIO9_CAN1_STB,
matching the position 2->3 notation used for SW1-SW4 in rzg2l-smarc.dtsi.

In other Renesas SMARC files (rzg2l-smarc-som.dtsi and Carrier-II's
rzg3s-smarc-switches.h), OFF maps to position 1-2 rather than 2-3, so
telling users to set SW7 and SW8 to OFF can lead them to put the switches
in position 1-2 and disconnect the CAN standby pins from the SoC GPIOs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224130422.4817=
54-1-claudiu.beznea@kernel.org?part=3D5
