Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270561;
	b=DVhWd9DCsKkCtOtIF/FW/bYH+8f+rshTxSZpT5l60BecrcFDhmlneJ3Sl7ZSIbXSf/K9
	 Vn5RJovCBUP79x9C3cYwgq2mL07OFLqYJVVjPYXQ0grD3hktQDuZjV9EisXNU8sTSExtn
	 6bSfdzYyn+VRPVofNz740Gzi3lvY3BKwrdyz5Up0CGK/BrmcGnkdQLlVjmj32tngqOd1H
	 OOXhrnbLUHKW5ljUomOvH+3usDUbJ2TeN7VV1F9ofyLoPrTwZxjAeYh0XMaXcR8V0YMtP
	 ojB3tKk5d9CfLh6KGRIKuNCHUBqQfQQF2ms6Dj9m0byQaTgsUQwpmiQk71vPMyl0DiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270561;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m1ajI8vKAokcBY4Ip4VwZvCtlVJP35F24AVp/MSo4aI=;
	b=yVNK9oyvrsIp7QJMjsnvNIagH33pcMGABvHHQj/csueHcfYkLm8sx/571GHQKyUCn6ip
	 rFe0jxOhonp873yznw3UuwF2QgTDmAgYsUtyO30cT4sVc/7fzPEtuDzGuxkeBUaXCgXc+
	 1u7p60uqDhDHTEKFLOb5KKjUlsm5HJfUdvKGBcsA4H9vcW6i//IzMBYwL4JT+gSMTNJvY
	 HIYne62ZjWccbJzr9jp4aGRPepydiuo/qLkgDyNvopwXTcyg4wlTaxa+3Rnthn7faZayE
	 L9EdIBgeV+/kcusjGLtyCQhJlk09vrHMN8JWeTryzCryUpeBZfieUHncDGt49h9s8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZaSaQLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B31F606A31F
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZaSaQLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BF1C1F01565;
	Mon, 14 Dec 2026 17:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270561;
	bh=m1ajI8vKAokcBY4Ip4VwZvCtlVJP35F24AVp/MSo4aI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZaSaQLmIOPZH7F8mf11ipOQWd5sVeMJKKb7fduRdE/58S3y4Wy/S6JURhMffkEoM
	 SOSUbwBGMg0nXEPC6SR7Pg5DRmLMiVNcbX/AFU3nt5HRWvFovwyD3XM6++sJR/RO/r
	 9RulMOGTbulJ5NYgWzH2vhuaYHhi/PfOB9BwuNWzE5BM7bIqy1F4wiyCA9XxVVPIxh
	 ccaZx10tA0d6cqTCA51bPWWOrIWwPaGQv53hKE77nQFL7Wn5y/JNcO1S5cd8k0REvv
	 7Zq5IJoXI51np6zdBer0EVa0rOS1BneoFg4A/sD04n8tDDcZ2Fa6w2h+jf7hQHS0+O
	 sIBdZaFCeedWw==
Message-ID: <sashiko-outbox-269199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 net-next 6/6] net: phy: realtek: add support for
 RTL9607C internal PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rustam Adilov" <adilov@disroot.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213174812.54542-7-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-7-adilov@disroot.org>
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
Date: Mon, 14 Dec 2026 17:49:20 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net: phy: realtek: syntax error and undeclared var in
  rtl8224_len_calculate()
- [High] net: phy: realtek: missing priv arg in
  rtl8224_cable_test_result_trans() call
- [High] net: phy: realtek: NULL phydev->priv deref on RTL9607C-VA cable
  test
- [Medium] net: phy: realtek: integer division truncates 100/78 in
  rtl8224_len_calculate()
- [Medium] net: phy: realtek: broken RTL8224 cable length read in
  rtl8224_pair_len_get()
- [Medium] net: phy: realtek: integer division bug in
  rtl8224_len_calculate()
- [Low] net: phy: realtek: unused variable ret in
  rtl8224_cable_test_result_trans()
- [Low] net: phy: realtek: heap-allocated const cable-test config in
  phydev->priv
--

commit 946a25a3e5be61222c615afa8f1d775f6a106b72
Author: Rustam Adilov <adilov@disroot.org>

net: phy: realtek: add support for RTL9607C internal PHYs

This patch adds driver entries for the RTL9607C-VA and RTL9607C-VB internal
PHYs and generalizes the RTL8224 cable test helpers using a new
rtl_cable_priv structure so both PHY families can share them.

> diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/rea=
ltek/realtek_main.c
> index 124da01b5ec7e..5ccba19e08afc 100644
> --- a/drivers/net/phy/realtek/realtek_main.c
> +++ b/drivers/net/phy/realtek/realtek_main.c

[ ... ]

> @@ -362,6 +366,13 @@ struct rtl8261x_priv {
>  	bool fw_loaded;
>  };
> =20
> +struct rtl_cable_priv {
> +	u16 rtct_fault_addr;
> +	u16 rtct_len_addr;
> +	int (*extra_result_trans)(u32 result);
> +	int (*len_calc)(int len);
> +};

[Severity: Low]
Could this use static const descriptors stored in phy_driver.driver_data
instead of dynamically allocating struct rtl_cable_priv into phydev->priv in
rtl8224_probe() and rtl9607c_probe()?  Every field here is a compile-time
constant per PHY model, so driver_data avoids per-PHY heap allocations and
removes the need for rtl9607c_probe().

[ ... ]

> @@ -2580,35 +2591,20 @@ static int rtl8224_sram_read(struct phy_device *p=
hydev, u32 reg)
> =20
>  static int rtl8224_pair_len_get(struct phy_device *phydev, u32 pair)
>  {
> -	int cable_len;
> -	u32 reg_len;
> +	struct rtl_cable_priv *priv =3D phydev->priv;
>  	int ret;
> -	u32 cm;
> -
> -	reg_len =3D RTL8224_SRAM_RTCT_LEN(pair);
> -
> -	ret =3D rtl8224_sram_read(phydev, reg_len);
> -	if (ret < 0)
> -		return ret;
> -
> -	cable_len =3D ret & 0xff00;
> =20
> -	ret =3D rtl8224_sram_read(phydev, reg_len + 1);
> +	ret =3D rtl8224_sram_read(phydev, priv->rtct_len_addr + pair * 4);
>  	if (ret < 0)
>  		return ret;
> =20
> -	cable_len |=3D (ret & 0xff00) >> 8;
> -
> -	cable_len -=3D 620;
> -	cable_len =3D max(cable_len, 0);
> -
> -	cm =3D cable_len * 100 / 78;
> -
> -	return cm;
> +	return priv->len_calc(ret);
>  }

[Severity: Medium]
Does this regress cable fault length reporting on RTL8224?  RTL8224 splits
the 16-bit length across the upper bytes (0xff00) of two consecutive SRAM
registers (reg_len and reg_len + 1).  Reading only a single unmasked SRAM
register drops the low byte and leaves unrelated low bits in place, so the
per-PHY callback needs to handle the SRAM read as well.

> =20
> -static int rtl8224_cable_test_result_trans(u32 result)
> +static int rtl8224_cable_test_result_trans(struct rtl_cable_priv *priv, =
u32 result)

[Severity: High]
Was the caller in rtl8224_cable_test_report_pair() missed when adding the
priv parameter?  It still calls rtl8224_cable_test_result_trans(ret) with
one argument, which fails to compile.

>  {
> +	int ret;

[Severity: Low]
Is ret unused here?  Leaving it in triggers a -Wunused-variable warning and
breaks builds with CONFIG_WERROR.

[ ... ]

> @@ -2815,12 +2810,41 @@ static int rtl8224_config_init(struct phy_device =
*phydev)
>  	return rtl8224_mdi_config_polarity(phydev, port_offset);
>  }
> =20
> +static int rtl8224_len_calculate(int len);
> +{
> +	len -=3D 620;
> +	len =3D max(cable_len, 0);

[Severity: High]
Should the stray semicolon after rtl8224_len_calculate(int len) be removed,
and should cable_len be len?  Both break compilation of realtek_main.c.

> +
> +	len *=3D 100 / 78;

[Severity: Medium]
Does integer division turn 100 / 78 into 1 before multiplying len?  Because
compound assignment evaluates the right-hand side first, this becomes
len *=3D 1 instead of len =3D len * 100 / 78, under-reporting RTL8224 fault
distances by about 22 percent.

[ ... ]

> @@ -3548,6 +3603,33 @@ static struct phy_driver realtek_drvs[] =3D {
>  		.soft_reset		=3D genphy_c45_pma_soft_reset,
>  		.suspend		=3D genphy_c45_pma_suspend,
>  		.resume			=3D genphy_c45_pma_resume,
> +	}, {
> +		PHY_ID_MATCH_EXACT(0x001ccac0),
> +		.name		=3D "RTL9607C-VA Gigabit Ethernet",
> +		.flags =3D PHY_POLL_CABLE_TEST,
> +		/* Interrupt handling analogous to RTL8366RB */
> +		.config_intr	=3D genphy_no_config_intr,
> +		.handle_interrupt =3D genphy_handle_interrupt_no_ack,
> +		.suspend	=3D genphy_suspend,
> +		.resume		=3D genphy_resume,
> +		.read_mmd	=3D rtlgen_read_mmd,
> +		.write_mmd	=3D rtlgen_write_mmd,
> +		.cable_test_start =3D rtl8224_cable_test_start,
> +		.cable_test_get_status =3D rtl8224_cable_test_get_status,

[Severity: High]
Can running a cable test on RTL9607C-VA cause a NULL pointer dereference?
Unlike RTL9607C-VB below, this entry omits .probe =3D rtl9607c_probe, leavi=
ng
phydev->priv NULL when rtl8224_cable_test_get_status() ->
rtl8224_cable_test_report_pair() dereferences priv->rtct_fault_addr.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213174812.5454=
2-1-adilov@disroot.org?part=3D6
