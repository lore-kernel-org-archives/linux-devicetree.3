Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875793;
	b=Qm/yGgYX/uvztQ6N/zpgfjBGCg16NHPUYarB1PMBUyFDKHWAeoRkSFOac++pEdlQglHW
	 4m8JjEN0gbPeFN4b7lkuiOJhNJvtHz6UcieSFrlCRONp/NjHTZqbMQ7jcnpI6yFxBcmyk
	 kxd+KkxT4Ku8es7VkgbZddzrfOcAOh0d1Mz6dvNQOQke09+dy1uaz9hb9D1BQ5dQqvnhP
	 /pT6tby/fyklCzSNClPr4UEmv7Yw3uKtLnar6g51z2WepdysRlPqzb/CNpVR+MwRIg4bL
	 yIE2MKr8bCV4BYEzEzXw0K0nLELjc8+1UU9+9ThnyIGwBskMUXzXsf/CXgWF4q3kjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0INaEHB8z70Jl5UEq1ChEZf/Fpf7hzFjgLZKIS9srO8=;
	b=bExVYbVfllmBAWDNeesjwL9WdsKkPxgd05bB5Va55QiWOFWTQioBS5vg/FkVhGEMIKo8
	 v6tDPnxeGkkrT23KJe+hRS8YBkkmvyFaLfriU/UEHB6bDxzPy+KlWwNPXX40yLx2akHr8
	 nrM3ArebzGuKw+1KxO6ajImPIdMUAnnMDRdK04LWbs0Gok7VDDZ0LPZA7ubxG0Fp8bg7j
	 4oCqeKAQqZVuIn136TTUMMgVAwbz1KgUkZ3jEJM4tr0ZWSXMd/w4RSZEn6aHexV5Qyr3e
	 nVYmnmxCQuIbH+mLMfYYp3pMlogzOqQlVeJ94KE6fdsLQ8Y1viO2QTmg2KVF1FVWwBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hQYo/OIX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636C1606A334
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:09:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQYo/OIX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB9B1F00A1A;
	Thu, 10 Dec 2026 04:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875793;
	bh=0INaEHB8z70Jl5UEq1ChEZf/Fpf7hzFjgLZKIS9srO8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hQYo/OIXouLMJCeBnHMxW6F8jSW2KUOXoMymITMBcLDgcI5v/I+VoGfLfxuSCS+40
	 Cfv0Fzwa9VBPXM8BqvtdgSesE80x0x3W8HQhUtFOdGD35ho0qVJSGKNACqz9yqTwwy
	 B9ovH41jJaE6P8hiLQhZbjuZoPPLC5yfMcFQwRVZkkwDuRK4qEg5MRR1sRfK5AD21i
	 U4POMc8EuLDBigNsnv6sCXkMSWtHt2F4CdUlG9gXOqwiAIDvOzIyM8BRA5kQWuPpR8
	 BuDUtoUh8b/HDUhRjUqomvIEpPZPXomr95soKYyDEK6nnElAKQ3zgkpmF4pMKRjVMK
	 CuqA6QLYvZ+fQ==
Message-ID: <sashiko-outbox-260149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 19/23] net: phy: as21xxx: Drive AS22xxx LEDs
 via IPC SET_LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209-as21xxx-gen2-v1-19-f38c790f65bb@collabora.com>
References: <20261209-as21xxx-gen2-v1-0-f38c790f65bb@collabora.com>
 <20261209-as21xxx-gen2-v1-19-f38c790f65bb@collabora.com>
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
Date: Thu, 10 Dec 2026 04:09:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phy: as21xxx: as22xxx_post_fw_setup() clobbers LEDs when
  none registered
--

commit 8c0aa0e7112af01d5e0bae121c1fab9c0fb58ccd
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

net: phy: as21xxx: Drive AS22xxx LEDs via IPC SET_LED

This commit adds IPC-based LED operations for AS22xxx PHYs, keeping a
shadow copy of the configuration and pushing default LED settings after
firmware setup when a DT leds child node is present.

> diff --git a/drivers/net/phy/as21xxx.c b/drivers/net/phy/as21xxx.c
> index 35b9a39c236f1..7b098460c7ad6 100644
> --- a/drivers/net/phy/as21xxx.c
> +++ b/drivers/net/phy/as21xxx.c

[ ... ]

> @@ -1503,8 +1677,29 @@ static int as22xxx_dpc_fsm_start(struct phy_device=
 *phydev, bool enable)
> =20
>  static int as22xxx_post_fw_setup(struct phy_device *phydev)
>  {
> +	struct aeon_priv *priv =3D phydev->priv;
>  	int ret;
> =20
> +	/* The IPC gives no way to read the LED configuration back, so push a
> +	 * known one to make sure the shadow copy matches the hardware.
> +	 *
> +	 * Only do so when the device tree describes the LEDs. Without any
> +	 * registered LED none of the led_ops can be invoked and the shadow
> +	 * copy is never used, so the firmware default LED behavior can be
> +	 * left untouched.
> +	 */
> +	struct device_node *leds __free(device_node) =3D
> +		of_get_child_by_name(phydev->mdio.dev.of_node, "leds");
> +
> +	if (leds) {
> +		memcpy(priv->led_cfg, as22xxx_led_default_cfg,
> +		       sizeof(priv->led_cfg));
> +
> +		ret =3D as22xxx_led_push_cfg(phydev);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can this overwrite the firmware's LED defaults when phylib registers no LED=
s?

phy_probe() skips of_phy_leds() when CONFIG_PHYLIB_LEDS is disabled (for
example with CONFIG_OF=3Dy and CONFIG_LEDS_CLASS=3Dn).  of_phy_leds() also
requires CONFIG_OF_MDIO and at least one available child under the leds nod=
e.

In those cases, pushing as22xxx_led_default_cfg clobbers the firmware's LED
modes and forces active-high polarity, while led_polarity_set() is never
called and no LED devices exist in sysfs to fix it.

Gating this on IS_ENABLED(CONFIG_PHYLIB_LEDS), IS_ENABLED(CONFIG_OF_MDIO),
and of_get_available_child_count(leds) > 0 would match of_phy_leds() and
leave the firmware defaults untouched when no LEDs are registered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-as21xxx-ge=
n2-v1-0-f38c790f65bb@collabora.com?part=3D19
