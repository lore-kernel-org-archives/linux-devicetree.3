Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794680;
	b=DD7VJxvyDEisjr8RQIbyzTbVpwGzJ8QW87BFp7Dta5ZyyaGREaS4tvThaFWFdINGYpk5
	 ZB96xma6DJuiX824ePE3PH/q7eHdsE/X+G2gQ/i3estztVS0c8TeZkg9+IRbUUVT7VCrQ
	 KZLd+ixQJbZshMHSqeGHrab4wUiJoK0+odNz3MoZY94ng8QulalVYVXNpA7RTF9p1d9D5
	 dcHy07mShT1jACX4GBCMujlmoPKEHv4mitgKoD2BJ4idycD7NEAQNKhDUrfO92bIqlCpN
	 knAR0sSTlggitWFs+keBHfZg6/nxEjyfg5BUNK8monuxy69kuWbtVMi0WsrPW6pRL0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794680;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HSerFPi2CxLbEnOl4o7741bOi58DB4rfNqyT0QlIE3k=;
	b=CS/wsFuK0Ty3/RjI+zi631fetCgcitrJSTcRKrAfNk68wTcbjL3vSyvzuwv1Xw1Agx8t
	 GuAI6/UwKCoB2i1FSJcHjjLIrC1EdxsAwezf9vS4QfpjTmIrF0ec1sClwyZD9hqyEy4zX
	 BYrKaYHtVyjW/XTqp/xVITeIMP0pw1jcWeI13lovsDL4jKlp3uXNwBFoprtPx6rI4nn64
	 o/AJvwpfDSNIcqW0sV7SYum1ZjBtiV8DOOllc04nOU2X1UHZqWrcqK8jZkLzd30bN8AyM
	 zyZTo2DHjt/vov5zXcBcH482NislVVhQryhUbSwl9wm4M3/FNuRtZ9M1JQvM1toNzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuBlKqNU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5E4606A685
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 09:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuBlKqNU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3791F000CA;
	Fri,  1 Jan 2027 09:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798794680;
	bh=HSerFPi2CxLbEnOl4o7741bOi58DB4rfNqyT0QlIE3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XuBlKqNU2pQT5AZIGpvk6OS/MjnWuLatysUvivvau5ZCM1RoznxuRA5OT2BD41G9N
	 Dp3Et6Rt9NrMlriRkXVfeYdsnyLrB0gs5yvFWE7ynZCg+QvSojOYHcIFu29apCNtBO
	 q2d07ka4pPLtNmnpWGS695ueLYsiuHDEIxd/H5qd2sBl3Qhx2pIQ+bDjXSSbQApUPh
	 VOfpBrJ16R8SGhEXgbn1eoiIjS8OQ498ncAOPK2L0cXrvPiv3va15ziFMs3XdRoFQp
	 rveh+iKyF375OIXkDy+9sX6aIOozRVjuMy957U4th4CVioplXirRLHBKg0sTMkyh8F
	 KV9aBuKtHoxDQ==
Message-ID: <sashiko-outbox-294612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next  4/4] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231091050.539312-5-kyle.switch@motor-comm.com>
References: <20261231091050.539312-1-kyle.switch@motor-comm.com>
 <20261231091050.539312-5-kyle.switch@motor-comm.com>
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
Date: Fri, 01 Jan 2027 09:11:19 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: phy: motorcomm: YT8824 drops mdio_lock during package-wide
  SERDES paging
- [Medium] net: phy: motorcomm: early return skips power-on in
  yt8824_config_utp_init_paged()
- [Medium] net: phy: motorcomm: unused variable val in
  yt8824_config_utp_init_paged()
- [Low] net: phy: motorcomm: duplicated workaround and unguarded
  rollback in yt8824_soft_reset()
- [Low] net: phy: motorcomm: SerDes left isolated on partial
  yt8824_sds_isolate_paged() error
- [Low] net: phy: motorcomm: unused yt8824_read_page() and
  yt8824_write_page()
--

commit fd3fe66a12550057b96482e5d4b7f41659047f91
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: phy: Add driver for Motorcomm Quad 2.5GbE phy

This commit adds support for the Motorcomm YT8824 quad-port 2.5Gbps PHY
to the motorcomm driver, using the phy_package helpers to manage the
shared top extended register space.

> diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
> index 958ea615678cd..357504d0e2497 100644
> --- a/drivers/net/phy/motorcomm.c
> +++ b/drivers/net/phy/motorcomm.c

[ ... ]

> @@ -502,6 +777,88 @@ static int ytphy_read_ext_with_lock(struct phy_devic=
e *phydev, u16 regnum)

[ ... ]

> +static int phy8824_page_write_with_lock(struct phy_device *phydev, int p=
age)
> +{
> +	int ret;
> +
> +	phy_lock_mdio_bus(phydev);
> +	ret =3D ytphy_read_top_ext(phydev, YT8521_REG_SPACE_SELECT_REG);
> +	if (ret < 0)
> +		goto err;
> +	ret &=3D ~YT8824_RSSR_SPACE_MASK;
> +	ret |=3D (page & YT8824_RSSR_SPACE_MASK);
> +	ret =3D ytphy_write_top_ext(phydev, YT8521_REG_SPACE_SELECT_REG, ret);
> +
> +err:
> +	phy_unlock_mdio_bus(phydev);
> +	return ret;
> +}

[Severity: High]
Can releasing mdio_lock immediately after switching the package-wide
register space misdirect concurrent sibling-port accesses into
YT8824_RSSR_SERDES_SPACE?

YT8521_REG_SPACE_SELECT_REG lives in the package-wide common top extended
space, so switching it to YT8824_RSSR_SERDES_SPACE changes the active
register bank for all four ports.  In 10g-qxgmii mode,
yt8824_sds_isolate_and_softreset_paged() (and the other SERDES-space
helpers) holds only priv->shared_lock while keeping the package in
YT8824_RSSR_SERDES_SPACE across separate MDIO operations and 50ms-to-600ms
phy_read_poll_timeout() windows.

Core phylib paths on sibling ports do not take priv->shared_lock and
synchronize only on mdio_lock, such as phy_ethtool_nway_reset() or
phy_check_link_status() reading EEE state on link-up:

CPU0 (port 0)                     CPU1 (port 1)
yt8824_soft_reset()
  mutex_lock(&priv->shared_lock)
  yt8824_sds_isolate_and_softreset_paged()
    phy8824_page_write_with_lock(..., SERDES_SPACE)
      [drops mdio_lock]
    phy_read_poll_timeout(...)    phy_ethtool_nway_reset()
                                    phy_restart_aneg()
                                      genphy_restart_aneg()
                                        phy_modify(..., MII_BMCR,
                                                   BMCR_ISOLATE, ...)
                                        <-- modifies SERDES MII_BMCR

This can corrupt SERDES MII_BMCR (including clearing BMCR_ISOLATE
prematurely) or return bogus MMD/EEE state to sibling ports.  Holding
mdio_lock across the entire SERDES-space section via
phy_select_page()/phy_restore_page() with unlocked __phy_* and ytphy_*_ext
helpers (matching yt8521_modify_bmcr_paged()) would avoid exposing
YT8824_RSSR_SERDES_SPACE to other ports.

[ ... ]

> @@ -3659,126 +4016,1997 @@ static int yt8821_resume(struct phy_device *ph=
ydev)

[ ... ]

> +static int yt8824_read_page(struct phy_device *phydev)
> +{
> +	int old_page;
> +
> +	old_page =3D ytphy_read_top_ext(phydev, YT8521_REG_SPACE_SELECT_REG);
> +	if (old_page < 0)
> +		return old_page;
> +
> +	return old_page & YT8824_RSSR_SPACE_MASK;
> +}

[ ... ]

> +static int yt8824_write_page(struct phy_device *phydev, int page)
> +{
> +	int old_page;
> +	u16 data;
> +
> +	old_page =3D ytphy_read_top_ext(phydev, YT8521_REG_SPACE_SELECT_REG);
> +	if (old_page < 0)
> +		return old_page;
> +	data =3D old_page & (~YT8824_RSSR_SPACE_MASK);
> +	data |=3D page;
> +
> +	return ytphy_write_top_ext(phydev, YT8521_REG_SPACE_SELECT_REG, data);
> +}

[Severity: Low]
Are yt8824_read_page() and yt8824_write_page() unused dead code?  All
YT8824 paths switch pages with phy8824_page_write_with_lock(), and neither
phylib core nor the driver calls phy_select_page() or phy_*_paged() on
YT8824.

Also, yt8824_write_page() duplicates the read-modify-write in
phy8824_page_write_with_lock() without masking page with
YT8824_RSSR_SPACE_MASK.  If YT8824 moves to
phy_select_page()/phy_restore_page() for the locking issue above,
yt8824_write_page() should mask or validate page; otherwise these
callbacks can be dropped as PHY_ID_YT8531 does.

[ ... ]

> +static int yt8824_sds_isolate_paged(struct phy_device *phydev)
> +{
> +	int ret =3D 0;
> +	int r =3D 0;
> +
> +	ret =3D phy8824_page_write_with_lock(phydev, YT8824_RSSR_SERDES_SPACE);
> +	if (ret < 0)
> +		goto restore_page;
> +
> +	/* enable sds isolate */
> +	ret =3D phy_modify(phydev, MII_BMCR, BMCR_ISOLATE, BMCR_ISOLATE);
> +
> +restore_page:
> +	r =3D phy8824_page_write_with_lock(phydev, YT8824_RSSR_UTP_SPACE);
> +	if (ret >=3D 0 && r < 0) {
> +		phydev_err(phydev, "Restore to UTP space failure.\n");
> +		ret =3D r;
> +	}
> +	return ret;
> +}

[ ... ]

> +		ret =3D yt8824_sds_isolate_paged(phydev);
> +		if (ret < 0)
> +			goto retry;
> +		sds_isolated =3D true;

[Severity: Low]
Can a partial failure in yt8824_sds_isolate_paged() leave BMCR_ISOLATE
latched on the SerDes channel?

If phy_modify() sets BMCR_ISOLATE successfully and the subsequent
restore_page write back to YT8824_RSSR_UTP_SPACE fails,
yt8824_sds_isolate_paged() returns a negative error.  Both
yt8824_power_on() and yt8824_power_down() then jump to retry before
setting sds_isolated =3D true, so their unwind paths skip
yt8824_sds_isolate_and_softreset_paged().

[ ... ]

> +static int yt8824_soft_reset(struct phy_device *phydev)
> +{

[ ... ]

> +	} else {
> +		ret =3D yt8824_utp_set_pma_test_mode(phydev,
> +						   MDIO_PMA_10GBT_TESTMODE_1);
> +		if (ret < 0)
> +			goto retry;
> +
> +		ret =3D yt8824_sds_isolate_paged(phydev);
> +		if (ret < 0)
> +			goto retry;
> +
> +		ret =3D yt8824_utp_softreset_paged(phydev);
> +		if (ret < 0)
> +			goto retry;
> +
> +		ret =3D yt8824_utp_set_pma_test_mode(phydev,
> +						   MDIO_PMA_10GBT_TESTMODE_NORMAL);
> +		if (ret < 0)
> +			goto retry;
> +
> +		ret =3D yt8824_sds_isolate_and_softreset_paged(phydev);
> +		if (ret < 0)
> +			goto retry;
> +	}
> +	mutex_unlock(&priv->shared_lock);
> +	return ret;
> +retry:
> +	ret =3D yt8824_restore_working_status(phydev, ret);
> +	mutex_unlock(&priv->shared_lock);
> +
> +	return ret;
> +}

[Severity: Low]
Unlike yt8824_power_on() and yt8824_power_down(), does yt8824_soft_reset()
call yt8824_restore_working_status() unconditionally on any error without
tracking which steps succeeded?

In 10g-qxgmii mode, if MDIO_PMA_10GBT_TESTMODE_1 or
yt8824_sds_isolate_paged() fails before SerDes isolation is entered,
yt8824_restore_working_status() still runs an unrequested SerDes softreset
(up to a 600ms poll); if yt8824_sds_isolate_and_softreset_paged() itself
times out, the retry path runs that 600ms poll a second time.

yt8824_power_on(), yt8824_power_down(), and yt8824_soft_reset() also
duplicate the same TESTMODE_1 and SerDes isolation wrapper and could share
a common helper.  yt8824_power_on() and yt8824_power_down() are also
missing lockdep_assert_held(&priv->shared_lock).  In addition, the comment
in yt8824_config_utp_init_paged() stating that no SerDes isolate
workaround is used contradicts the yt8824_power_down() call directly below
it, which runs the full workaround.

[ ... ]

> +static int yt8824_config_utp_init_paged(struct phy_device *phydev)
> +{
> +	int ctrl =3D 0;
> +	int mask =3D 0;
> +	int ret =3D 0;
> +	int val =3D 0;
> +	int r;

[Severity: Medium]
val is initialized here but never referenced in
yt8824_config_utp_init_paged(), which triggers -Wunused-variable and
breaks builds with CONFIG_WERROR=3Dy.

> +	ret =3D yt8824_power_down(phydev);
> +	if (ret < 0)
> +		goto err_restore;
> +
> +	ret =3D phy8824_page_write_with_lock(phydev, YT8824_RSSR_UTP_SPACE);
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Does this direct return leave the UTP port powered down (BMCR_PDOWN set)
when phy8824_page_write_with_lock() fails?

Every later error path in yt8824_config_utp_init_paged() jumps to
err_restore to call yt8824_power_on(), whereas returning directly skips it
while yt8824_config_init() aborts before yt8824_soft_reset(), leaving the
hardware state out of sync with phydev->suspended.  Also, at the end of
yt8824_config_utp_init_paged(), if the final yt8824_power_on() fails,
jumping to err_restore executes yt8824_power_on() a second time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231091050.5393=
12-1-kyle.switch@motor-comm.com?part=3D4
