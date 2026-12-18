Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583829;
	b=zUUUNHJBbNYJRMrCSOu3g+1f3zcAZDQVw8/j9qBh5vj6eWtm8D44G+AL+jR2rqnOUvDN
	 hERycCzFdOAWNP4OsX2FQQKqYtEFUbUWncMlHN4CyXnG24gKIueEpf94o3EWL12VwCZzo
	 BMOe5qipVrscXM+GbKb851lIM/uBKszirLaQMWRGAAI1Yp3hQpkd5RuWwssd866BwangH
	 8xWXB+3fSaYsGsUTV5I6xCOuA/K7YOqSoLNFg8IVidaEsq50apKBDseYFlxMOB+4Yvt54
	 h8oQQMa4NsGcldf+Gf8CKHFFZ702KW+oTsY6oe+cPZ+knJaXk3hbeptJotvGLG/sRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583829;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WbS31w3iylJEc5E0bKOb0zdxIecILXOLXpAlUj47ebI=;
	b=zkuR7n4/+dudlZyVLYUQcX+XbLbJS9DHKkc1r2uQr596++Iyo7+gIPDxFYnLyxf7OKKh
	 BTTKFEkGpvg3gDWoVbAkc4YpWlMwk7l2WGstZnUHyhbAN2xY4ih2p/gmqMpYcdacT2SlL
	 MhZ/jQjUc4V7CYsnZ0bx1p/rIWRrqW7v0imA6n1lM5q3909GLBYiGJ2otr56ZIeKaB+g0
	 /1RzMqXJXXFKjgAVMS1NEZU/Qn+BFOtaos+ep0csXVhwzZ8MK913+/aU47DcV9b31rBxX
	 VNFQDx+1XoGcgBOxZjWKXYEPmCsPKe4hJpbmmzIppHRPtqcIggrDaUq9HgjBOO4QKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlI98NHt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16B3606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlI98NHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094131F000D9;
	Fri, 18 Dec 2026 08:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583829;
	bh=WbS31w3iylJEc5E0bKOb0zdxIecILXOLXpAlUj47ebI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SlI98NHtK/EYjN3s7rNzR6v6bom0KTSWRQFD6HMBMfzp//UMRr5ojK6mMxf+aE2c/
	 9wE8E2JwqdYJasi9SFUlfqlHtLTt5WqxZHZpmibI6/gJqrT9lHOCezh1XcUuOQnfiT
	 u8IWOJhEdPhpOOvGQKk5r5hOtZmnALnIUC6f+vpyUAdsn40N1eIgV2rjh3+zq5pM6Q
	 /Npz73Ds7Cy7aC2KAuNBIz2UMRYMkhc09t1Ua7tyjkPSBTA7nINwhl2ne+VW1d//QI
	 W8dXXMDRJKPPl+rWwOJzXLVOChttMrkcj9PracBUtq152fSTL9MfKt50/LQNMjCPlO
	 uL3J0b4rHfomg==
Message-ID: <sashiko-outbox-277042@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v31 4/4] net: phy: Add driver for Motorcomm
 Quad 2.5GbE phy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217084954.2475807-5-kyle.switch@motor-comm.com>
References: <20261217084954.2475807-1-kyle.switch@motor-comm.com>
 <20261217084954.2475807-5-kyle.switch@motor-comm.com>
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
Date: Fri, 18 Dec 2026 08:50:28 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net: phy: motorcomm: broken unwind in
  yt8824_power_on()/yt8824_power_down()
- [Medium] net: phy: motorcomm: mdio_lock held across sleep polling in
  YT8824 reset
- [Medium] net: phy: motorcomm: missing WA in
  yt8824_config_utp_init_paged()
- [Low] net: phy: motorcomm: missing YT8824 base_addr validation and
  underflow
- [Low] net: phy: motorcomm: duplicated PMA/SerDes wrapper in YT8824
  reset/power paths
--

commit c40c083ab4ef2f41429aec4c10fc8fa0a6c58076
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: phy: Add driver for Motorcomm Quad 2.5GbE phy

This commit adds support for the Motorcomm YT8824 quad-port 2.5G PHY to
the motorcomm PHY driver, using phy_package helpers for its shared top
extended register space.

> diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
> index 958ea615678cd..96177645eeb3d 100644
> --- a/drivers/net/phy/motorcomm.c
> +++ b/drivers/net/phy/motorcomm.c

[ ... ]

> @@ -3659,126 +3998,1978 @@ static int yt8821_resume(struct phy_device *ph=
ydev)

[ ... ]

> +static int yt8824_sds_isolate_and_softreset_paged(struct phy_device *phy=
dev)
> +{
> +	int old_page =3D YT8824_RSSR_UTP_SPACE;
> +	int val =3D 0;
> +	int ret =3D -1;
> +
> +	old_page =3D phy_select_page(phydev, YT8824_RSSR_SERDES_SPACE);
> +	if (old_page < 0)
> +		goto err_restore_page;
> +
> +	/* sds softreset and disable isolate */
> +	ret =3D __phy_modify(phydev, MII_BMCR, BMCR_RESET | BMCR_ISOLATE,
> +			   BMCR_RESET & ~BMCR_ISOLATE);
> +	if (ret < 0)
> +		goto err_restore_page;
> +
> +	/* For operations on the SerDes address space, the lock must be held
> +	 * throughout the entire process to prevent other PHY operations from
> +	 * mistakenly switching the address space to UTP, since the four PHYs
> +	 * share the bit that switches the address space.
> +	 */
> +	ret =3D read_poll_timeout(__phy_read, val,
> +				(val < 0) || !(val & BMCR_RESET), 50000, 600000,
> +				true, phydev, MII_BMCR);
> +	if (val < 0)
> +		ret =3D val;
> +
> +err_restore_page:
> +	return phy_restore_page(phydev, old_page, ret);
> +}

[Severity: Medium]
Does this hold the bus-wide mdio_lock across sleeping polls?

phy_select_page() acquires phydev->mdio.bus->mdio_lock, and
read_poll_timeout() with sleep_before_read =3D true and sleep_us =3D 50000
unconditionally sleeps 12.5 ms to 50 ms (and up to 600 ms on timeout)
before phy_restore_page() drops the lock.  yt8824_extern_sds_softreset()
does the same.

On 10g-qxgmii ports, phy_attach_direct() and mdio_bus_phy_resume() hit
this four times per port via phy_init_hw() and phy_resume(), stalling all
other devices on the shared MDIO bus during every sleep.  Since
priv->shared_lock already serializes sibling YT8824 ports, writing
MII_BMCR with phy_modify_paged() and polling with phy_read_paged() would
release mdio_lock between sleeps.

[ ... ]

> +static int yt8824_soft_reset(struct phy_device *phydev)
> +{
> +	struct yt8824_shared_priv *priv =3D phy_package_get_priv(phydev);
> +	int ret;
> +
> +	if (!priv)
> +		return -ENODEV;
> +
> +	mutex_lock(&priv->shared_lock);
> +	if (priv->package_mode =3D=3D PHY_INTERFACE_MODE_INTERNAL) {
> +		ret =3D yt8824_utp_set_pma_test_mode(phydev,
> +						   MDIO_PMA_10GBT_TESTMODE_1);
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

[Severity: Low]
Could the PMA testmode and SerDes isolation wrapper here, in
yt8824_power_on(), and in yt8824_power_down() be factored into a single
helper?  Each function repeats the same TESTMODE_1 / UTP operation /
TESTMODE_NORMAL sequence across both branches of the package_mode check,
differing only in the UTP operation and rollback.

[ ... ]

> +static int yt8824_utp_shared_group(struct phy_device *phydev, int addr)
> +{
> +	struct yt8824_shared_priv *priv =3D phy_package_get_priv(phydev);
> +	int base_addr;
> +
> +	base_addr =3D phy_package_get_base_addr(phydev);
> +	if (priv->package_mode =3D=3D PHY_INTERFACE_MODE_INTERNAL)
> +		base_addr =3D 4;
> +	else
> +		base_addr =3D base_addr - 4;
> +
> +	if (addr < base_addr || addr >=3D base_addr + YT8824_UTP_SHARED_GROUPS =
* 2)
> +		return -EINVAL;
> +
> +	return (addr - base_addr) / 2;
> +}

[Severity: Low]
Can base_addr - 4 underflow here in 10g-qxgmii mode if the DT package reg
is less than 4?

With package reg =3D 2, base_addr becomes -2, so the range check accepts
member PHY addr =3D 0 (returning group 1 instead of -EINVAL) while
ytphy_read_top_ext() and ytphy_write_top_ext() target MDIO address 2.

In internal mode, base_addr is also overwritten with 4 without checking
that the package reg is 9 as required by the binding.  Validating
base_addr in yt8824_phy_package_probe_once() and phydev->mdio.addr in
yt8824_probe() would catch both cases before yt8824_config_init() mutates
hardware registers and sets priv->sds_initialized.

[ ... ]

> +	/*
> +	 * No SerDes isolate workaround here: this runs only from
> +	 * yt8824_config_init(), before the shared lane is active, and
> +	 * yt8824_soft_reset() at the end of config_init applies the full
> +	 * isolate/softreset sequence. Do not call this outside the
> +	 * config_init path without adding the workaround.
> +	 */
> +	ret =3D phy_modify(phydev, MII_BMCR, BMCR_PDOWN, BMCR_PDOWN);

[ ... ]

> +	/* reset */
> +	ret =3D genphy_c45_pma_test_mode(phydev, MDIO_PMA_10GBT_TESTMODE_1);
> +	if (ret < 0)
> +		goto err_restore_normal;
> +
> +	ret =3D phy_modify(phydev, MII_BMCR, BMCR_PDOWN, 0);
> +	if (ret < 0)
> +		goto err_restore_normal;
> +	ret =3D phy_modify(phydev, MII_BMCR, BMCR_RESET | BMCR_ANENABLE,
> +			 BMCR_RESET | BMCR_ANENABLE);
> +	if (ret < 0)
> +		goto err_restore_normal;
> +	ret =3D phy_read_poll_timeout(phydev, MII_BMCR, val, !(val & BMCR_RESET=
),
> +				    50000, 600000, true);
> +	if (ret < 0)
> +		goto err_restore_normal;
> +
> +	ret =3D genphy_c45_pma_test_mode(phydev,
> +				       MDIO_PMA_10GBT_TESTMODE_NORMAL);
> +	if (ret < 0)
> +		goto err_restore_normal;
> +	return 0;
> +
> +err_restore:
> +	r =3D phy_modify(phydev, MII_BMCR, BMCR_PDOWN, 0);
> +	if (ret >=3D 0 && r < 0)
> +		ret =3D r;
> +	return ret;
> +
> +err_restore_normal:
> +	r =3D genphy_c45_pma_test_mode(phydev,
> +				     MDIO_PMA_10GBT_TESTMODE_NORMAL);
> +	if (ret >=3D 0 && r < 0)
> +		ret =3D r;
> +	r =3D phy_modify(phydev, MII_BMCR, BMCR_PDOWN, 0);
> +	if (ret >=3D 0 && r < 0)
> +		ret =3D r;
> +	return ret;
> +}

[Severity: Medium]
Does yt8824_config_utp_init_paged() toggle BMCR_PDOWN and BMCR_RESET
without the SerDes isolation workaround while sibling ports may already be
active?

phy_init_hw() invokes config_init() independently per port from
phy_attach_direct(), mdio_bus_phy_resume(), and phy_mii_ioctl() on a
BMCR_RESET write, so port 0 can already be active on the shared 10G-QXGMII
lane when another port runs yt8824_config_utp_init_paged().

The initial BMCR_PDOWN write also omits MDIO_PMA_10GBT_TESTMODE_1 in both
package modes, and both error paths clear BMCR_PDOWN outside the
TESTMODE_1 window (err_restore_normal exits to TESTMODE_NORMAL before
clearing BMCR_PDOWN).

[ ... ]

> +static int yt8824_power_on(struct phy_device *phydev)
> +{
> +	struct yt8824_shared_priv *priv =3D phy_package_get_priv(phydev);
> +	bool in_testmode1 =3D false;
> +	bool sds_isolated =3D false;
> +	int ret;
> +	int r;
> +
> +	if (!priv)
> +		return -ENODEV;
> +
> +	if (priv->package_mode =3D=3D PHY_INTERFACE_MODE_INTERNAL) {
> +		ret =3D yt8824_utp_set_pma_test_mode(phydev,
> +						   MDIO_PMA_10GBT_TESTMODE_1);
> +		if (ret < 0)
> +			goto retry;
> +		in_testmode1 =3D true;
> +
> +		ret =3D yt8824_utp_power_on(phydev);
> +		if (ret < 0)
> +			goto retry;
> +
> +		ret =3D yt8824_utp_set_pma_test_mode(phydev,
> +						   MDIO_PMA_10GBT_TESTMODE_NORMAL);
> +		if (ret < 0)
> +			goto retry;
> +		in_testmode1 =3D false;
> +	} else {
> +		ret =3D yt8824_utp_set_pma_test_mode(phydev,
> +						   MDIO_PMA_10GBT_TESTMODE_1);
> +		if (ret < 0)
> +			goto retry;
> +		in_testmode1 =3D true;
> +
> +		ret =3D yt8824_sds_isolate_paged(phydev);
> +		if (ret < 0)
> +			goto retry;
> +		sds_isolated =3D true;

[ ... ]

> +retry:
> +	/* Only undo BMCR_PDOWN while still inside the TESTMODE_1 window. */
> +	if (in_testmode1) {
> +		r =3D yt8824_utp_power_down(phydev);
> +		if (ret >=3D 0 && r < 0)
> +			ret =3D r;
> +	}
> +
> +	/* Only release isolation if it was actually established. */
> +	if (sds_isolated)
> +		ret =3D yt8824_restore_working_status(phydev, ret);
> +
> +	return ret;
> +}

[Severity: Medium]
Does the retry path in yt8824_power_on() leave the PHY stuck in
MDIO_PMA_10GBT_TESTMODE_1 whenever sds_isolated is false?

In PHY_INTERFACE_MODE_INTERNAL mode, sds_isolated is always false, so an
MDIO failure in yt8824_utp_power_on() or when switching back to
MDIO_PMA_10GBT_TESTMODE_NORMAL skips yt8824_restore_working_status() and
never exits TESTMODE_1.

In 10g-qxgmii mode, if yt8824_sds_isolate_paged() fails right after
entering TESTMODE_1, retry: calls yt8824_utp_power_down() without SerDes
isolation even though the forward power change never ran, and again skips
restoring TESTMODE_NORMAL.  yt8824_power_down() has the same unwind bug,
leaving the PHY powered on in TESTMODE_1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217084954.2475=
807-1-kyle.switch@motor-comm.com?part=3D4
