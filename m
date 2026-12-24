Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117990;
	b=2UhO2cXVADVgrmt7NIpCX/mICSS3p68PcKAdcS1/jK98cbQ5T+54S5UqPLjeCs+nT6ZZ
	 R7t7AqYBJ6uWvwmaAmc1+L+HtXCgC/ZvQGA5YGkg5945Q9XrAhDydsN8FiL0jh0ijUBau
	 uXp/iEThmcdfk3ybDvH1aMCInWpwXJy8rFPot/NaxiL5Hyt5SUGZooom0qnIuMe27qB0d
	 /iRg6bvTfafW+2dKIPb1AHtkM7ym0YH+oft9IsmIHtZ2Tubwf4rU9I2k+URoT5MXYzxJc
	 u1a0V3sbPEpkxp9X/0xWIggZVnONaTEuyq5bGv95g2pqSBGi/J9IMN6ywiyBD5K/NdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tJ1SPeXNLKy1G41YQFmlu8kgAfS0/36pB9JZgqB/1G4=;
	b=1T/nFYxUb2IsEZ+IecTWrVNTQ3LKsZbTQnydqaE3QK8y6KF1RydvMCPGHuDPod93MoUf
	 5yySa5u0CjzVeMPyxcRcNFdtCVsy+sEDLLuNUKMF1p7+tfrNf8qxE3lg4DEWUWKZXWX4J
	 PvD5lXa8uvEfH/f9PN7MmjaXe7Xqh7a4zu1nh9ROokR0jVTaXQ6xhOuPDO7H3Z4okvZQ0
	 auz0gIVDAOH52yIuyWWEHsPz0c1UV1EIJxODkIaZ/UfusEzVnW+0g0ArJg3fBL73xVRS1
	 K2one4PnfobCSB1pVMV6faQPQK2Va9W781aXEBtQXq2CBG7+8p+NwRxoV8FXcJgftvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUmDN1qy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FAE606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 13:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUmDN1qy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01971F000DA;
	Thu, 24 Dec 2026 13:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117990;
	bh=tJ1SPeXNLKy1G41YQFmlu8kgAfS0/36pB9JZgqB/1G4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aUmDN1qyMF8tkXI2Qnp0bi4aEBp62vah4SJ9vP8sCryLWLXcANeSj8POjmNNbe3T0
	 su34WLJ17lyBIQVMYFWS+z89jvIJcNx8pyycjAgwkhPuublzrIA2jfFI6hvKomKEXW
	 v63+wi/tuFKELqQpwJ10qhlTfJGW2L7V7F4UZ64rWAfZ6M5/fiGhV7u3k8XTbqhmbV
	 J6j/hXD5NkvQNsblQt04s9QyMqZ/mP8PPupBv5BeazPnEVjz1isAmf+jo2Wpqs1mMS
	 tWgphE/RhtJhqpiKavyWjP3GDMKr0r7q3ILlhOw/YXI96wWJNMFCfGh+RlsymP/VV2
	 +Boi8vAWb32GA==
Message-ID: <sashiko-outbox-287350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] arm64: dts: renesas: r9a07g044l2-smarc: Document
 CAN transceiver standby control
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudiu Beznea" <claudiu.beznea@tuxon.dev>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <20261224130422.481754-5-claudiu.beznea@kernel.org>
References: <20261224130422.481754-1-claudiu.beznea@kernel.org>
 <20261224130422.481754-5-claudiu.beznea@kernel.org>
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
Date: Thu, 24 Dec 2026 13:13:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: renesas: SW7/SW8 OFF comment contradicts position
  2->3 docs
--

commit ae536df30c3fdd5d5d78c242dccafefb2f8298b4
Author: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

arm64: dts: renesas: r9a07g044l2-smarc: Document CAN transceiver standby co=
ntrol

This commit adds GPIO8_CAN0_STB and GPIO9_CAN1_STB defines with comments
documenting how to enable CAN transceiver standby state control on the
RZ/G2L SMARC EVK.

> diff --git a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts b/arch/arm=
64/boot/dts/renesas/r9a07g044l2-smarc.dts
> index b36749f94ccbd..2c9b10ad31b9d 100644
> --- a/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
> +++ b/arch/arm64/boot/dts/renesas/r9a07g044l2-smarc.dts
> @@ -34,6 +34,20 @@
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
> +
>  #include "r9a07g044l2.dtsi"
>  #include "rzg2l-smarc-som.dtsi"
>  #include "rzg2l-smarc-pinfunction.dtsi"

[Severity: Low]
Should SW7 and SW8 be documented as position 2->3 rather than DIP-Switch
OFF?

Before commit "arm64: dts: renesas: rz-smarc: Add CAN transceiver node"
removed the gpio-hog nodes in rzg2l-smarc-pinfunction.dtsi, SW7 and SW8
needed position 2->3 to activate GPIO8_CAN0_STB and GPIO9_CAN1_STB, and
sibling switches SW1-SW4 in rzg2l-smarc.dtsi still use that notation.

In rzg2l-smarc-som.dtsi and rzg3s-smarc-switches.h, OFF maps to position
1-2 (or 2) and ON maps to position 2-3 (or 3).  If OFF selects position
1-2 on this carrier board, following these comments and the commit
message will disconnect the standby GPIOs from the CAN transceivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224130422.4817=
54-1-claudiu.beznea@kernel.org?part=3D4
