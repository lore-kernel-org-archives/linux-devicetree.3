Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875791;
	b=OoddDfuxu/EHJqWPkbImRoVM/QUrm0UUFgadh0FZKulB+SBafb58gcN+46AnWUq/zWgA
	 ml2bqjel8UQrPevSAxmKZI9x43jMomspyDLI7Tp9kEta/pNvyWDf8gJgS8U0LW2KPx1YK
	 wFWdgCFHeHgm9dQcIivDG1Nh6ApCBGjL88stRoCx6ChC9K+fm2w5Aike5LS7o4vWAR+RA
	 tFwEELiF1Ypyw9DkEW5HbCALWYQQSW03DicFBeR3rqimPii4gKgIyseVu9GMU1jd2Puy5
	 1nkPjlv3BxHNFnNsoU48zD+zCP4BWr0sXCYyDsj2MXABRy/SWkr8XdJosIo0SdQjn2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875791;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z1Nt4qiTa7H4ONCw24+IMQDzROw6CrmEMOEClTHkGTg=;
	b=I/FLa602ibERiKqwwu6VeUwki8bCsZrmkJ0RsJ62m45EcFoLoV/gQa2tgbcwUtotzNLb
	 JAjEE/zwZ99rju8384dTvTci3eXFOULFtZUZKhHoIKNwmJibUxMZPJTXXimYOcPsFCNQ4
	 nUfNOAleAN/f4uu5nLdJY3fKBA/lfTrYlldZzvT01YcXG3g+3GuFmgHjYdUeMOe9mcCC2
	 EeYUMASQaayHNtJtArawNmBl+9PoXWDp6/ML2hQBrX6Jq9DiCRTN9RXuFpkqjlngyPMSr
	 NrlFkj+EbmDId2PfATzSkfSFhUUDwM9fgPU8se6l/lkkMKILAPbjPtVAQwklJkPuClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7v0TP9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0E1606A68E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7v0TP9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3BC1F00A10;
	Thu, 10 Dec 2026 04:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875790;
	bh=z1Nt4qiTa7H4ONCw24+IMQDzROw6CrmEMOEClTHkGTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D7v0TP9f1UFkkb7YN3KRNHz4Jr1Th+rXXdtkH/N6RUCQhvTltp1x89eW7cd7grHTO
	 GJZw033CCjDOj8DsGhzy0mSwWLt3zAKFFQRXzmcXwkkyQJcZtHZMXTxL0rcFq+wT6z
	 Z+RGjuxajqICFlwBOdf3bGE964uORrsrw1y0139BOso8H0vWxNLoVxj4bYX1ObqsqA
	 23QYMgsGVfZmkDWYgXyp6ARujkTdA15Ha4qULylORY6HPbFWM2nc/wSxHMAANFJClm
	 vWFuBZnjlGZiBiaSRl2iFWMGF8v8VasmUz8evw6C/3uYDJcSfWyw9r/XK1MuXfdnEa
	 UXpA+6I2xqaBw==
Message-ID: <sashiko-outbox-260146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 16/23] net: phy: as21xxx: Ignore unsupported
 speeds in LED patterns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-16-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-16-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phy: as21xxx: aeon_led_find_pattern() shadows FE/GE and
  NG blink events
--

commit b741ccb2292733ebcf1c199cabce93d70cd5d5b3
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: as21xxx: Ignore unsupported speeds in LED patterns

This commit filters out link speed rules for unsupported PHY speeds when
matching and reporting LED hardware control patterns, and drops the
now-redundant 100M/1G-only entries from aeon_led_supported_pattern[].

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 5994ae77d695a..ca91db4925cee 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> +static const struct aeon_led_pattern_info *
> +aeon_led_find_pattern(struct phy_device *phydev, unsigned long rules)
> +{
> +	unsigned long ignored =3D aeon_led_ignored_speeds(phydev);
> +	const struct aeon_led_pattern_info *info;
> +	unsigned long pattern_rules;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(aeon_led_supported_pattern); i++) {
> +		info =3D &aeon_led_supported_pattern[i];
> +
> +		pattern_rules =3D aeon_led_pattern_rules(info->pattern, ignored);
> +		if (pattern_rules && pattern_rules =3D=3D rules)
> +			return info;
> +	}
> +
> +	return NULL;
> +}

[Severity: Medium]
Can the six-speed VEND1_LED_REG_A_EVENT_ON_LINK_BLINK_ACT entry in
aeon_led_supported_pattern[] shadow VEND1_LED_REG_A_EVENT_ON_FE_GE_BLINK_ACT
and VEND1_LED_REG_A_EVENT_ON_NG_BLINK_ACT?

In aeon_led_supported_pattern[], the six-speed ON_LINK_BLINK_ACT entry
precedes ON_FE_GE_BLINK_ACT and ON_NG_BLINK_ACT.  When phydev->supported
only includes NG speeds (for example when a MAC removes 100M/1000M modes),
aeon_led_pattern_rules() masks it down to the same rules as ON_NG_BLINK_ACT.

aeon_led_hw_control_set() then programs ON_LINK_BLINK_ACT instead.  Since
the firmware still advertises slower copper speeds on the wire (as noted in
aeon_validate_aneg()), the LED lights on 100M/1000M links too, and
aeon_led_hw_control_get() reports TRIGGER_NETDEV_LINK with TX and RX.

The same shadowing hits ON_FE_GE_BLINK_ACT on a 1G-capped PHY.  Moving both
narrower entries before the six-speed ON_LINK_BLINK_ACT entry (matching
ON_FE_GE and ON_NG before ON_LINK) would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D16
