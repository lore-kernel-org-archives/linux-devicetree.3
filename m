Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331399;
	b=Y36qf7xYlVKJCWJRwtV8xvabMa4UP3BKynyN3+ckADzRun+316SImLtzuln3yXWuT0v2
	 U9jJFOrwYtbwWZxZtbRz4shjWt9dE8BsuhG7PRVdjZdKciV7C1BmsmcBkzLIa+pQqYulo
	 JBNFd0XrkzG0nY7I354LcBvLm8+y9jajtEjW0KwvLcNTuMCEaToWhLK3L3EXgFxIFp1TK
	 T5XbH+pY2zMxYc6QYK/Fr0zwQamDHUCFNpvBHs7qTIPYXvvmD57pY+KvwL3FXvr51VVAA
	 m0KqWFdLJIOX+PfA1qfIdrqTNhnNKZWc3bvDFO41rTMldSms7mNNXaoExIAE1m1PMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gnuMkyJTjA5HbQFSt+zB1LNuAZZ17zIr3CN5Cj3AAi8=;
	b=a+aV5gnCFNjXIEbWW8MUyqgaojUlcHAXM1dMbzdX1AnLHePawrtfve9qYwhMxfC3KfUU
	 Q6QowmXJAJqKQ0hAkfcMKqL+k8+g1v/8lQaqC1i6Yu67AVbGf6Zss/Dh+flL9yJKp+DV0
	 YaWubuQ0aJ80umleo+Zk4miuTTbAfQB/5lgh6as27utnRq5B4hgerXjjlNpJgNWNv+X6W
	 GMywgntpaAqEaQw1d1fJd6DZtpMyE7DOdcZUvYDgbshFPCQ9+bwZQnvEdOtb2kca+xMrt
	 vFkezNQdN2LQYjTDxnZlw2BtygZuFo0FNPaFnZeI1nSPaeUsCdsJ94hTWk8r/NV1FMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="im5/ucFP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0ED606A6AA
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im5/ucFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28E031F01564;
	Tue, 15 Dec 2026 10:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331399;
	bh=gnuMkyJTjA5HbQFSt+zB1LNuAZZ17zIr3CN5Cj3AAi8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=im5/ucFPV7Xby2Xs2WQtFk03WG/5IENTP0PABT+lkdQciXibejb5Yx3ZSdO0z5IpW
	 76k8Y0DUjfvhs/wtN81vZL1AeCB1r/ZejK8WBKe7CmgoN2oYt0iZHUkmmuBCoL6Bq4
	 w21B6SGGYOtm/rlbvZ8PsXcCZwBXsxOe8a8uFYP/ZZqE9PlnM9xksgKMPjG6buYUql
	 7iJxXg6J6AMJIUQl/5QnrTRP/KDBhaz1deUNY8O5RIkLFbWv27Xiy6i+BsdqKHHhaF
	 WfRsBLD1wXHnbYD4Ht6u5o5Uhb2CveLBr0sbaCNQPRWGfxXafgFep2QFZY7WT3DpwM
	 +E21CXM0ydn2Q==
Message-ID: <sashiko-outbox-270406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v30 3/3] net: phy: Add driver for Motorcomm
 Quad 2.5GbE phy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214104254.2019202-4-kyle.switch@motor-comm.com>
References: <20261214104254.2019202-1-kyle.switch@motor-comm.com>
 <20261214104254.2019202-4-kyle.switch@motor-comm.com>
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
Date: Tue, 15 Dec 2026 10:43:18 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] net: phy: motorcomm: yt8824_probe() returns 1 on sibling ports,
  failing probe
- [Medium] net: phy: motorcomm: yt8824_utp_shared_group() hardcodes
  10g-qxgmii base 0
- [Medium] net: phy: motorcomm: missing WA in
  yt8824_config_utp_init_paged()
- [Medium] net: phy: motorcomm: per-UTP register 0x3d0 skipped on second
  port of pair
- [Medium] net: phy: motorcomm: stale pause flags in
  yt8824_read_status_paged()
- [Medium] net: phy: motorcomm: bad unwind in
  yt8824_power_on()/yt8824_power_down()
- [Medium] net: phy: motorcomm: mdio_lock held across sleep polling in
  YT8824 reset
- [Low] net: phy: motorcomm: wrong kernel-doc name above
  yt8824_soft_reset()
- [Low] net: phy: motorcomm: duplicated PMA/SerDes wrapper in YT8824
  reset/power paths
--

commit 4126933a592f78c84b1404bc31e28877bd1c21ee
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: phy: Add driver for Motorcomm Quad 2.5GbE phy

This commit adds support for the Motorcomm YT8824 quad-port 2.5G PHY to the
motorcomm driver using the phy_package helpers for shared register spaces.

> diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
> index 958ea615678cd..10b289d299bd5 100644
> --- a/drivers/net/phy/motorcomm.c
> +++ b/drivers/net/phy/motorcomm.c

[ ... ]

> @@ -3659,126 +3998,1942 @@ static int yt8821_resume(struct phy_device *ph=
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

[Severity: Medium]
Does holding phydev->mdio.bus->mdio_lock across read_poll_timeout() stall
every unrelated device on the MDIO bus during SerDes soft reset?

Because sleep_before_read is true with a 50 ms interval and 600 ms timeout,
mdio_lock stays held for at least 12.5 ms on every reset (and up to 1.2 s if
a timeout triggers the retry path via yt8824_restore_working_status()).  The
same pattern is used in yt8824_extern_sds_softreset(), so each 10g-qxgmii
port holds mdio_lock across sleep polling three times during phy_init_hw().

Since priv->shared_lock already serializes sibling YT8824 ports, the SerDes
MII_BMCR write can use phy_modify_paged() and the reset poll can use
read_poll_timeout() with phy_read_paged() so mdio_lock is released between
sleeps.

[ ... ]

> +/**
> + * yt8521_write_page() - write reg page
> + * @phydev: a pointer to a &struct phy_device
> + *
> + * Returns: 0 or negative errno code
> + */
> +static int yt8824_soft_reset(struct phy_device *phydev)

[Severity: Low]
The kernel-doc comment above yt8824_soft_reset() names yt8521_write_page(),
which triggers a W=3D1 scripts/kernel-doc prototype mismatch warning.  The
kernel-doc headers for yt8824_utp_power_on() and yt8824_utp_power_down()
also use a colon instead of a hyphen before the short description.

[ ... ]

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
This isn't a bug, but yt8824_soft_reset(), yt8824_power_on(), and
yt8824_power_down() each duplicate the same internal/external PMA testmode
and SerDes isolation sequence, differing only in the UTP operation and
rollback.  Guarding only the two SerDes calls with package_mode !=3D
PHY_INTERFACE_MODE_INTERNAL in a single shared helper would remove over a
hundred lines of duplicated control flow.

[ ... ]

> +static int yt8824_utp_shared_group(struct yt8824_shared_priv *priv, int =
addr)
> +{
> +	int base;
> +
> +	if (priv->package_mode =3D=3D PHY_INTERFACE_MODE_INTERNAL)
> +		base =3D 4;
> +	else
> +		base =3D 0;
> +
> +	if (addr < base || addr >=3D base + YT8824_UTP_SHARED_GROUPS * 2)
> +		return -EINVAL;
> +
> +	return (addr - base) / 2;
> +}

[Severity: Medium]
Can yt8824_utp_shared_group() fail with -EINVAL for 10g-qxgmii packages
strapped to a non-zero base MDIO address?

Documentation/devicetree/bindings/net/motorcomm,yt8824.yaml allows package
reg values from 4 to 31 (base + 4) in 10g-qxgmii mode, which
of_phy_package_join() stores in phydev->shared->base_addr.  Hardcoding base
to 0 rejects any member PHY at MDIO address 4 or higher and breaks
yt8824_config_init() on all four ports; deriving base from
phydev->shared->base_addr - 4 would support non-zero strapping.

[ ... ]

> +	if (priv->utp_shared_initialized[grp])
> +		return 0;
> +
> +	ret =3D phy8824_page_write_with_lock(phydev, YT8824_RSSR_UTP_SPACE);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* idle err detect enable */
> +	ctrl =3D YT8824_IDLE_DETECT;
> +	mask =3D YT8824_IDLE_DETECT;
> +	ret =3D ytphy_modify_ext_with_lock(phydev,
> +					 YT8824_IDLE_CTRL_REG,
> +					 mask, ctrl);

[Severity: Medium]
Is YT8824_IDLE_CTRL_REG (0x3d0) skipped on the second port of every UTP
pair?

Register 0x3d0 is in the 0x0..0x9fff per-UTP private extended space rather
than the 0xa000+ pair-shared top extended space, so the early return on
priv->utp_shared_initialized[grp] leaves YT8824_IDLE_DETECT unconfigured on
half the ports.  It is also written after yt8824_config_utp_init_paged()
has cleared BMCR_PDOWN and reset the UTP; moving this write into
yt8824_config_utp_init_paged() avoids both issues.

[ ... ]

> +	/*
> +	 * No SerDes isolate workaround here: this runs only from
> +	 * yt8824_config_init(), before the shared lane is active, and
> +	 * yt8824_soft_reset() at the end of config_init applies the full
> +	 * isolate/softreset sequence. Do not call this outside the
> +	 * config_init path without adding the workaround.
> +	 */
> +	ret =3D phy_modify(phydev, MII_BMCR, BMCR_PDOWN, BMCR_PDOWN);

[Severity: Medium]
Can yt8824_config_utp_init_paged() toggle BMCR_PDOWN and BMCR_RESET while
sibling ports are already active on the shared 10g-qxgmii SerDes lane?

In phylib, phy_attach_direct() and phy_mii_ioctl() invoke phy_init_hw() ->
yt8824_config_init() independently per port, so port 0 can already be live
when port 1..3 initializes or resets.  Both the BMCR_PDOWN write here (which
also omits MDIO_PMA_10GBT_TESTMODE_1) and the BMCR_PDOWN clear and
BMCR_RESET at the end of yt8824_config_utp_init_paged() bypass the SerDes
isolation workaround enforced by yt8824_soft_reset(), yt8824_power_on(), and
yt8824_power_down().

[ ... ]

> +	if (phydev->autoneg =3D=3D AUTONEG_ENABLE && phydev->autoneg_complete) {
> +		ret =3D genphy_c45_read_lpa(phydev);
> +		if (ret < 0)
> +			return ret;
> +	}
> +
> +	if (!phydev->link) {
> +		if (phydev->autoneg =3D=3D AUTONEG_ENABLE) {
> +			phydev->speed =3D SPEED_UNKNOWN;
> +			phydev->duplex =3D DUPLEX_UNKNOWN;
> +			phy_resolve_aneg_pause(phydev);
> +		}
> +		return 0;
> +	}
> +
> +	ret =3D phy_read(phydev, YTPHY_SPECIFIC_STATUS_REG);
> +	if (ret < 0)
> +		return ret;
> +
> +	val =3D ret;
> +
> +	yt8821_adjust_status(phydev, val);
> +
> +	if (phydev->autoneg =3D=3D AUTONEG_ENABLE)
> +		phy_resolve_aneg_pause(phydev);

[Severity: Medium]
Can phydev->pause and phydev->asym_pause remain stale as true on half-duplex
or down links?

genphy_c45_read_lpa() unconditionally assigns phydev->pause and
phydev->asym_pause from MDIO_AN_LPA without checking link or duplex, and
phy_resolve_aneg_pause() only updates them when phydev->duplex =3D=3D
DUPLEX_FULL.  When a partner advertises pause on a 10/100M half-duplex link
(or when link drops with autoneg_complete set), phy_pause_str() and MAC
adjust_link callbacks see stale pause flags; clearing phydev->pause and
phydev->asym_pause to false before phy_resolve_aneg_pause() prevents this.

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
> +		ret =3D yt8824_utp_power_on(phydev);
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
> +	return 0;
> +
> +retry:
> +	/*
> +	 * If the PHY up operation succeeds but the subsequent operation
> +	 * fails, revert to the default state.
> +	 */
> +	r =3D yt8824_utp_power_down(phydev);
> +	if (ret >=3D 0 && r < 0)
> +		ret =3D r;
> +	ret =3D yt8824_restore_working_status(phydev, ret);
> +	return ret;
> +}

[Severity: Medium]
Does the shared retry path in yt8824_power_on() violate the BMCR_PDOWN
workaround when an earlier or later step fails?

If setting MDIO_PMA_10GBT_TESTMODE_1 or yt8824_sds_isolate_paged() fails,
or if yt8824_sds_isolate_and_softreset_paged() fails after TESTMODE_NORMAL
has already been restored, jumping to retry calls yt8824_utp_power_down()
outside TESTMODE_1 or SerDes isolation and then issues a SerDes soft reset
even when the channel was never isolated.  yt8824_power_down() has the same
unwind problem in reverse.

[ ... ]

> +	phy_package_lock(phydev);
> +	if (phy_package_probe_once(phydev)) {
> +		/*
> +		 * First port to probe: run DT validation exactly once and
> +		 * record the outcome under the package lock, so siblings can
> +		 * observe it before the lock is dropped.
> +		 */
> +		ret =3D yt8824_phy_package_probe_once(phydev);
> +		shared_priv->package_validated =3D ret ? ret : 1;
> +	} else {
> +		/*
> +		 * Another port has already consumed the once bit and recorded
> +		 * its validation result under the package lock. Reuse it
> +		 * verbatim: a recorded failure is permanent until the whole
> +		 * shared package is torn down and re-allocated, so there is no
> +		 * per-port retry here.
> +		 */
> +		ret =3D shared_priv->package_validated;
> +	}
> +	phy_package_unlock(phydev);
> +
> +	return ret;
> +}

[Severity: High]
Does yt8824_probe() return 1 on sibling ports and fail their probe?

After the first port validates the DT and stores 1 in
shared_priv->package_validated, ports 1..3 take the else branch and return
1.  phy_probe() treats any non-zero return as an error, re-asserts reset,
and leaves ports 1..3 unbound; normalizing positive package_validated back
to 0 avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214104254.2019=
202-1-kyle.switch@motor-comm.com?part=3D3
