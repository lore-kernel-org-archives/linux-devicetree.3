Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827086;
	b=MmpKxAKTWKF9lMAAxF2oLjrCKEgz0V5Dyl2kxPc1WDHh+phmXMLj1fMKjwoxVCq7uh1p
	 kXuDeu50hbpi/eKVivpx9WupWRdEJZQX+sn5Z+siftovlkZ+Oy6+g6iDY5r62J19ERYBX
	 aHVG5FR/aZQWHlv/zPF0CRdc7MwQjQjp9N6WPF31z8czwJwtXqNAgzgmZokSjRh2y3vbi
	 /p3zLYGCE/MpYlufh862leRfc2MyXXv4GspNU40rLB2WZoOgz4svKP55CkQkEBZ2JeTeS
	 5goe1vyiK3qfY8UMqDMXWfOkHe2OrXERbKQcZyIiIitW2xrQOrnf7+SjNonnZOGOtPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DbiS4UeoxpsynJQYGdtI16J07C9nGHWJyKnXDcO1EjM=;
	b=NT+YobBKUj+L+cJn1bIVscckOWl+NmQhXH4KwNGK9ttcXqB4Ql1yIFl24GaMA1RcxTqD
	 IjtxWLnVP14Yy1WaSkcCVprdy7/yC0eSoAXh4pjE5KYuIG5pZd3wVPykQGMM1hvn5jVAI
	 5WRnGMwl2mDhJib7HlZVkCcROl7KlDN4L1QHcyvr6bZvik9e6kcTdpfKd9xjenoRn5WW1
	 9aBoafLVG/TEVQRDw8fiFyqoT+VJgcS7RII9M9abrMa5BpDZduLUlM69dzeavFNd/QoXQ
	 mIA6fvJEomEIosg88AkS6SWluF3GDz0UxFpAKJgUevUmpMqEMDqOBBPQGdbpA0FYasQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOQxdiLn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A6D606A33F
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XOQxdiLn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3C21F00936;
	Wed,  9 Dec 2026 14:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827085;
	bh=DbiS4UeoxpsynJQYGdtI16J07C9nGHWJyKnXDcO1EjM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XOQxdiLnvR+Oivruoh9bsjSp0ih/2fYznSFoG1XV2UncL0bUHn3J7qZ96TdCCPRwU
	 A41q0IUHMpeHJdj2HXnHjDbIrwcN7nbLc4NsRsPxdEy2uDu7uYO7xUhWDDUJmRygRR
	 m5FQHlH6oUlEoZWV1UueXWAOtmBIG3Bej0k4EXReS34+Jq72wZ2bpt2W//w8pdtjQ+
	 itQXbvEoUDSqFJirMucnHRbtlfP4UXWAkYgcHFYgWW15d3nhE8YqrgN2T44WyzcbT6
	 8532CDOFz9olZvaj7Vdy/HOAQjtUDZSA8ovHxcgwMgm8nXNaqJ4TM/e1tY8q9Eblja
	 oyxev12ymQ/oQ==
Message-ID: <sashiko-outbox-258943@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 14/15] net: pcs: airoha: add PCS driver for
 Airoha AN7581 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-15-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-15-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:38:05 +0000

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] net: pcs: airoha: broken airoha,scu syscon lookup and SCU race
- [High] net: pcs: airoha: incomplete 1000BASE-X setup in config and
  link_up
- [High] net: pcs: airoha: unsynchronized shared PLLs and resets on
  dual-port PCIe PCS
- [High] net: pcs: airoha: wrong in-band caps in
  airoha_pcs_inband_caps()
- [Medium] net: pcs: airoha: missing HAS_IOMEM dependency in Kconfig
- [Medium] net: pcs: airoha: missing phy_init() and phy_power_on() for
  USB PCS
- [Medium] net: pcs: airoha: stale port->interface skips bringup on
  reconfig
- [Medium] net: pcs: airoha: stale override bits persist across mode
  switches
- [Medium] net: pcs: airoha: mac/phy reset ownership conflict with eth
  and DT
- [Medium] net: pcs: airoha: missing locking across concurrent phylink
  PCS callbacks
- [Medium] net: pcs: airoha: sleeping CDR reset inside
  airoha_pcs_get_state_usxgmii()
- [Medium] net: pcs: airoha: out-of-bounds hsgmii_an access at offset
  0x60
- [Medium] net: pcs: airoha: stale forced register bits across mode
  transitions
- [Medium] net: pcs: airoha: airoha_pcs_config() leaves USXGMII_MODE
  stale for 10GBASE-R
- [Medium] net: pcs: airoha: missing NULL check on
  of_device_get_match_data()
- [Medium] net: pcs: airoha_pcs_get_state_usxgmii() decodes LPA when
  link is down
- [Medium] net: pcs: airoha: omit rxlock_workaround() in
  airoha_pcs_get_state_10gbaser()
- [Low] net: pcs: airoha: exact match corrupted in
  an7581_pcs_rx_prcal_idac_minor()
- [Low] net: pcs: airoha: off-by-one retry limit in
  an7581_pcs_phya_bringup()
- [Low] net: pcs: airoha: open-coded regmap_field bulk alloc in
  pcs-an7581
--

commit a44dc31197fc21ccbac1ad7483e233d1f8fc1e4b
Author: Christian Marangi <ansuelsmth@gmail.com>

net: pcs: airoha: add PCS driver for Airoha AN7581 SoC

This commit adds the Airoha AN7581 PCS driver supporting USXGMII,
10GBASE-R, 2500BASE-X, 1000BASE-X, and SGMII across Ethernet, PON, PCIe,
and USB SerDes ports, registering as an fwnode PCS provider.

> diff --git a/drivers/net/pcs/airoha/Kconfig b/drivers/net/pcs/airoha/Kcon=
fig
> new file mode 100644
> index 0000000000000..cfadf06827f04
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/Kconfig
> @@ -0,0 +1,17 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config PCS_AIROHA
> +	tristate
> +	select PHYLINK
> +	select FWNODE_PCS
> +	select MFD_SYSCON
> +	select REGMAP_MMIO
> +	select GENERIC_PHY
> +
> +config PCS_AIROHA_AN7581
> +	tristate "Airoha AN7581 PCS driver"
> +	depends on ARCH_AIROHA || COMPILE_TEST
> +	select PCS_AIROHA

[Severity: Medium]
Does PCS_AIROHA_AN7581 need a dependency on HAS_IOMEM?

PCS_AIROHA unconditionally selects MFD_SYSCON (which depends on HAS_IOMEM)
and REGMAP_MMIO (which uses MMIO accessors such as writel()).  When
COMPILE_TEST=3Dy on an architecture without HAS_IOMEM (such as ARCH=3Dum),
this triggers an unmet direct dependency warning for MFD_SYSCON and breaks
the build.

> diff --git a/drivers/net/pcs/airoha/pcs-airoha-common.c b/drivers/net/pcs=
/airoha/pcs-airoha-common.c
> new file mode 100644
> index 0000000000000..14a66d5773236
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-airoha-common.c

[ ... ]

> +static void airoha_pcs_get_state_usxgmii(struct airoha_pcs_priv *priv, i=
nt index,
> +					 struct phylink_link_state *state)
> +{
> +	const struct airoha_pcs_match_data *data =3D priv->data;
> +	struct airoha_pcs_maps *maps =3D &priv->maps[index];
> +	u32 an_done =3D 0, lpa =3D 0;
> +
> +	/*
> +	 * Trigger HW workaround if needed. If an error is reported,
> +	 * consider link down and test again later.
> +	 */
> +	if (data->rxlock_workaround && data->rxlock_workaround(priv, index)) {
> +		state->link =3D false;
> +		return;
> +	}

[Severity: Medium]
Is pcs_get_state() a safe place to perform a sleeping CDR reset?

an7581_pcs_rxlock_workaround() unconditionally calls
an7581_pcs_cdr_reset(), which sleeps 800-1200 us and resets the CDR
without rate-limiting.  When USXGMII link is down with RX signal present,
phylink_resolve() calls phylink_mac_pcs_get_state() twice back-to-back,
immediately interrupting the first CDR reset with a second one.  Read-only
ethtool queries (phylink_ethtool_ksettings_get()) also invoke
pcs_get_state() under rtnl_lock(), resetting the CDR and sleeping ~1 ms
while holding the global lock.

> +
> +	/* Toggle AN Status */
> +	regmap_set_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_CONTROL_6,
> +			AIROHA_PCS_USXGMII_TOG_PCS_AUTONEG_STS);
> +	regmap_clear_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_CONTROL_=
6,
> +			  AIROHA_PCS_USXGMII_TOG_PCS_AUTONEG_STS);

[Severity: Medium]
Does this driver need locking to serialize concurrent phylink PCS
callbacks on the same port?

phylink_resolve() holds pl->state_mutex without rtnl_lock(), while
phylink_ethtool_ksettings_get(), phylink_mii_ioctl(), and
phylink_ethtool_nway_reset() hold rtnl_lock() without pl->state_mutex.
With no lock in struct airoha_pcs_priv or struct airoha_pcs_port,
multi-register sequences across sleeps can interleave:

CPU0 (phylink_resolve)            CPU1 (ethtool ksettings_get)
airoha_pcs_config()
  an7581_pcs_bringup()
    an7581_pcs_cdr_reset()
      force LPF_LCK2DATA off
      usleep_range(...)
                                  airoha_pcs_get_state_usxgmii()
                                    an7581_pcs_rxlock_workaround()
                                      an7581_pcs_cdr_reset()
                                        clear FORCE_SEL_*  <-- corrupts CDR

The same concurrency also lets concurrent
AIROHA_PCS_USXGMII_TOG_PCS_AUTONEG_STS set/clear strobes in
airoha_pcs_get_state_usxgmii() and airoha_pcs_get_state_10gbaser() drop
toggle edges, and creates a data race on port->interface between
airoha_pcs_config() and airoha_pcs_an_restart().

> +
> +	regmap_read(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_STATS_0, &lpa);
> +	regmap_read(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_STATS_2, &an_d=
one);
> +
> +	state->link =3D !!(lpa & MDIO_USXGMII_LINK);
> +	state->an_complete =3D !!(an_done & AIROHA_PCS_USXGMII_PCS_AN_COMPLETE);
> +
> +	phylink_decode_usxgmii_word(state, lpa);
> +}

[Severity: Medium]
Should airoha_pcs_get_state_usxgmii() return early when !state->link?

Unlike phylink_mii_c22_pcs_decode_state(), phylink_decode_usxgmii_word()
does not check state->link and decodes lpa =3D=3D 0 (MDIO_USXGMII_10) as
SPEED_10 and DUPLEX_HALF.  When an in-band USXGMII link without an
attached PHY is down, phylink_ethtool_ksettings_get() copies those values
directly, reporting bogus speed and duplex instead of SPEED_UNKNOWN and
DUPLEX_UNKNOWN.

> +
> +static void airoha_pcs_get_state_10gbaser(struct airoha_pcs_priv *priv, =
int index,
> +					  struct phylink_link_state *state)
> +{
> +	struct airoha_pcs_maps *maps =3D &priv->maps[index];
> +	u32 status =3D 0, curr_mode =3D 0;
> +
> +	/* Toggle AN Status */

[Severity: Medium]
Should airoha_pcs_get_state_10gbaser() also invoke
data->rxlock_workaround()?

10GBASE-R and USXGMII share the same 10.3125G PMA, CDR, RX SigDet, and
usxgmii_pcs blocks, and an7581_pcs_rxlock_workaround() checks
AIROHA_PCS_USXGMII_PCS_STUS_1 RX link status against PMA RX SigDet below
USXGMII AN.  Without calling it here, a 10GBASE-R link on
airoha,an7581-pcs-eth that fails to lock CDR after initial bringup has no
runtime CDR reset path and can stay stuck down.

[ ... ]

> +	/* Apply Analog and Digital configuration for PCS */
> +	if (data->bringup && port->interface !=3D interface) {
> +		ret =3D data->bringup(priv, index, interface);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	port->interface =3D interface;

[Severity: Medium]
Can a stale port->interface cause data->bringup() to be skipped when the
hardware actually needs re-initialization?

If switching from interface A to B reprograms the PLLs and PMA in
an7581_pcs_bringup() and then fails (for example with -EIO on FBCK lock
timeout), port->interface stays A, so reverting to A skips data->bringup()
while the hardware remains programmed for B.  Likewise,
airoha_pcs_pre_config() pulses priv->rsts without invalidating
port->interface (and airoha_pcs_ops has no .pcs_disable to reset it to
PHY_INTERFACE_MODE_NA), so a same-interface reconfiguration after reset
skips bringup.

In addition, airoha_pcs_setup_scu() asserts and immediately deasserts
priv->rsts back-to-back with no reset hold delay between bare MMIO writes.

[ ... ]

> +		} else {
> +			regmap_clear_bits(maps->usxgmii_pcs,
> +					  AIROHA_PCS_USXGMII_PCS_AN_CONTROL_0,
> +					  AIROHA_PCS_USXGMII_AN_ENABLE);
> +
> +			regmap_set_bits(maps->usxgmii_pcs,
> +					AIROHA_PCS_USXGMII_PCS_AN_CONTROL_7,
> +					AIROHA_PCS_USXGMII_RATE_UPDATE_MODE);
> +		}

[Severity: Medium]
Does 10GBASE-R configuration leave AIROHA_PCS_USXGMII_MODE stale in
AIROHA_PCS_USXGMII_PCS_AN_CONTROL_7?

Setting AIROHA_PCS_USXGMII_RATE_UPDATE_MODE selects manual speed from
AIROHA_PCS_USXGMII_MODE, but only airoha_pcs_link_up() ever writes that
field.  After switching from an out-of-band USXGMII link at 1G or 100M (or
dirty bootloader state), airoha_pcs_get_state_10gbaser() reads the stale
CUR_USXGMII_MODE, hits its default branch, and forces state->link =3D false,
so airoha_pcs_link_up() is never called and link-up deadlocks; a stale 5G
or 2.5G mode reports and latches the wrong speed.

[ ... ]

> +	/* Setup SGMII AN and advertisement in DEV_ABILITY */
> +	if (interface =3D=3D PHY_INTERFACE_MODE_SGMII) {
> +		if (neg_mode =3D=3D PHYLINK_PCS_NEG_INBAND_ENABLED) {
> +			int advertise =3D phylink_mii_c22_pcs_encode_advertisement(interface,
> +										 advertising);
> +			if (advertise < 0)
> +				return advertise;
> +
> +			regmap_update_bits(maps->hsgmii_an, AIROHA_PCS_HSGMII_AN_SGMII_REG_AN=
_4,
> +					   AIROHA_PCS_HSGMII_AN_SGMII_DEV_ABILITY,
> +					   FIELD_PREP(AIROHA_PCS_HSGMII_AN_SGMII_DEV_ABILITY,
> +						      advertise));
> +
> +			regmap_set_bits(maps->hsgmii_an, AIROHA_PCS_HSGMII_AN_SGMII_REG_AN_0,
> +					AIROHA_PCS_HSGMII_AN_SGMII_RA_ENABLE);
> +		} else {
> +			regmap_clear_bits(maps->hsgmii_an, AIROHA_PCS_HSGMII_AN_SGMII_REG_AN_=
0,
> +					  AIROHA_PCS_HSGMII_AN_SGMII_RA_ENABLE);
> +		}
> +	}

[Severity: High]
Why is PHY_INTERFACE_MODE_1000BASEX excluded from this block?

phylink_mii_c22_pcs_encode_advertisement() encodes the advertising bitmap
(including pause bits) for 1000BASE-X, whereas for SGMII it only returns
0x0001.  Excluding 1000BASE-X leaves DEV_ABILITY unprogrammed and
RA_ENABLE untouched across mode transitions (for example, switching from
2500BASE-X leaves AN disabled).

Two related 1000BASE-X issues: airoha_pcs_config() unconditionally returns
0 instead of > 0 when advertisement changes, so
phylink_change_inband_advert() never triggers pcs_an_restart(); and in
non-inband mode, airoha_pcs_link_up() omits PHY_INTERFACE_MODE_1000BASEX
when restoring AIROHA_PCS_LINK_MODE_P0 and AIROHA_PCS_FORCE_SPD_MODE_P0 in
AIROHA_PCS_MULTI_SGMII_SGMII_STS_CTRL_0 after airoha_pcs_config() cleared
them.

[ ... ]

> +	if (interface =3D=3D PHY_INTERFACE_MODE_1000BASEX) {
> +		regmap_update_bits(maps->hsgmii_pcs, AIROHA_PCS_HSGMII_PCS_CTROL_1,
> +				   AIROHA_PCS_SGMII_SEND_AN_ERR_EN,
> +				   neg_mode !=3D PHYLINK_PCS_NEG_INBAND_ENABLED ?
> +				   AIROHA_PCS_SGMII_SEND_AN_ERR_EN : 0);
> +
> +		regmap_update_bits(maps->hsgmii_an, AIROHA_PCS_HSGMII_AN_SGMII_REG_AN_=
FORCE_CL37,
> +				   AIROHA_PCS_HSGMII_AN_FORCE_AN_DONE,
> +				   neg_mode !=3D PHYLINK_PCS_NEG_INBAND_ENABLED ?
> +				   AIROHA_PCS_HSGMII_AN_FORCE_AN_DONE : 0);
> +	}

[Severity: Medium]
Do AIROHA_PCS_SGMII_SEND_AN_ERR_EN and AIROHA_PCS_HSGMII_AN_FORCE_AN_DONE
stay latched when switching away from non-inband 1000BASE-X to SGMII or
2500BASE-X?

Neither bit is cleared outside this branch, so stale override bits persist
across interface mode changes (for example on SFP hot-swap).  Likewise,
AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE_EN set in
airoha_pcs_link_up() for 10GBASE-R is never cleared when switching to
other modes.

[ ... ]

> +static unsigned int airoha_pcs_inband_caps(struct phylink_pcs *pcs,
> +					   phy_interface_t interface)
> +{
> +	return LINK_INBAND_ENABLE | LINK_INBAND_DISABLE;
> +}

[Severity: High]
Should airoha_pcs_inband_caps() check interface instead of unconditionally
advertising LINK_INBAND_ENABLE | LINK_INBAND_DISABLE?

For PHY_INTERFACE_MODE_2500BASEX in MLO_AN_INBAND mode (such as any
2500BASE-X SFP module), advertising LINK_INBAND_ENABLE causes phylink to
select PHYLINK_PCS_NEG_INBAND_ENABLED.  airoha_pcs_config() then disables
hardware autonegotiation, clears AIROHA_PCS_HSGMII_P0_DIS_MII_MODE, and
clears the multi_sgmii speed/force bits, after which airoha_pcs_link_up()
takes the in-band branch (which only handles SGMII) and skips forcing
AIROHA_PCS_LINK_MODE_P0_2_5G, breaking 2500BASE-X links.

Advertising LINK_INBAND_ENABLE for PHY_INTERFACE_MODE_10GBASER also
prevents phylink_validate_pcs_inband_autoneg() from rejecting autoneg-on
ethtool requests.

[ ... ]

> +	data =3D of_device_get_match_data(dev);
> +
> +	priv =3D devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
> +	if (!priv)
> +		return -ENOMEM;
> +
> +	priv->ports =3D devm_kcalloc(dev, data->num_port,
> +				   sizeof(*priv->ports), GFP_KERNEL);

[Severity: Medium]
Can of_device_get_match_data() return NULL here and cause a NULL pointer
dereference at data->num_port?

airoha_pcs_driver does not set suppress_bind_attrs, so binding a platform
device via sysfs driver_override (or building with CONFIG_OF=3Dn under
COMPILE_TEST, since PCS_AIROHA_AN7581 does not depend on OF) yields a NULL
data pointer.  Checking if (!data) return -EINVAL; avoids the oops.

> +	if (data->port_type =3D=3D AIROHA_PCS_USB) {
> +		struct phy *phy;
> +
> +		phy =3D devm_phy_get(dev, NULL);
> +		if (IS_ERR(phy))
> +			return dev_err_probe(dev, PTR_ERR(phy), "failed to get phy\n");
> +
> +		priv->phy =3D phy;
> +	}

[Severity: Medium]
Should the driver call phy_init() and phy_power_on() (and phy_power_off()
/ phy_exit() on disable or remove) for priv->phy?

an7581_pcs_usb_bringup() only calls phy_set_mode_ext(), which does not
initialize or power on the PHY, violating the generic PHY API contract.
With the usb0_phy USB3 T-PHY documented in
Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml,
mtk_phy_set_mode() ignores PHY_TYPE_USB3 while clocks and hardware
initialization only run in mtk_phy_init(), leaving the PHY uninitialized
and powered off.

[ ... ]

> +	/* SCU is used to toggle XFI or HSGMII in global SoC registers */
> +	if (!priv->phy) {
> +		priv->scu =3D syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,sc=
u");
> +		if (IS_ERR(priv->scu))
> +			return PTR_ERR(priv->scu);
> +	}

[Severity: High]
Won't syscon_regmap_lookup_by_phandle() permanently return -EPROBE_DEFER
on AN7581?

In arch/arm64/boot/dts/airoha/en7581.dtsi, scuclk has
compatible =3D "airoha,en7581-scu" without "syscon", and
drivers/clk/clk-en7523.c never calls of_syscon_register_regmap().  As a
result, Ethernet, PON, and PCIe PCS devices can never finish probing.

Even if scuclk were registered as a syscon, airoha_pcs_setup_scu_eth(),
airoha_pcs_setup_scu_pon(), and airoha_pcs_setup_scu_pcie() update
AIROHA_SCU_SSR3 (0x94) and AIROHA_SCU_SSTR (0x9c) via the regmap lock
without sharing en_clk_priv::lock used by en7581_serdes_phy_set_mode() in
drivers/clk/clk-en7523.c for raw readl()/writel() RMW on the same
registers, risking silent corruption of shared SerDes mux bits.

> +
> +	priv->rsts[0].id =3D "mac";
> +	priv->rsts[1].id =3D "phy";
> +	ret =3D devm_reset_control_bulk_get_optional_exclusive(dev, ARRAY_SIZE(=
priv->rsts),
> +							     priv->rsts);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to get bulk reset lines\n");

[Severity: Medium]
How can these exclusive "mac" and "phy" resets be supplied without
conflicting with the DT binding and airoha_eth?

Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml defines no
resets property and sets additionalProperties: false, leaving priv->rsts
as NULL no-ops on conforming DTs.  Meanwhile,
arch/arm64/boot/dts/airoha/en7581.dtsi assigns the XSI/HSI/XFP MAC resets
to the Ethernet MAC node, and drivers/net/ethernet/airoha/airoha_eth.c
claims them exclusively and asserts them in airoha_hw_init() without
deasserting them, so passing them to a PCS node as well would fail probe
with -EBUSY.

> diff --git a/drivers/net/pcs/airoha/pcs-airoha.h b/drivers/net/pcs/airoha=
/pcs-airoha.h
> new file mode 100644
> index 0000000000000..c2248df8efccf
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-airoha.h

[ ... ]

> +#define AIROHA_PCS_HSGMII_AN_SGMII_REG_AN_FORCE_CL37 0x60
> +#define   AIROHA_PCS_HSGMII_AN_FORCE_AN_DONE	BIT(0)

[Severity: Medium]
Is offset 0x60 out of bounds for the hsgmii_an MMIO window?

Every example in Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml
declares the hsgmii_an region size as 0x60 (valid offsets 0x00..0x5f), so
the 32-bit regmap_update_bits() in airoha_pcs_config() for 1000BASE-X
accesses bytes 0x60..0x63 past the declared resource.  Populating
config.max_register from the resource size in
airoha_pcs_init_named_regmap() would also catch out-of-bounds accesses.

> diff --git a/drivers/net/pcs/airoha/pcs-an7581.c b/drivers/net/pcs/airoha=
/pcs-an7581.c
> new file mode 100644
> index 0000000000000..ee74a299beb38
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-an7581.c

[ ... ]

> +	pcs_pma =3D priv->pcs_pma[0];
> +
> +	/* Setup LDO */
> +	usleep_range(200, 300);
> +
> +	regmap_field_set_bits(pcs_ana_fields[AN7581_PCS_JCPLL_SPARE_L],
> +			      AIROHA_PCS_ANA_JCPLL_SPARE_L_LDO);
> +
> +	/* Setup RSTB */
> +	regmap_field_write(pcs_ana_fields[AN7581_PCS_JCPLL_RST_DLY],
> +			   AIROHA_PCS_ANA_JCPLL_RST_DLY_150_200);
> +	regmap_field_write(pcs_ana_fields[AN7581_PCS_JCPLL_PLL_RSTB], 0x1);
> +
> +	/* Enable PLL force selection and Force Disable */
> +	regmap_update_bits(pcs_pma, AIROHA_PCS_PMA_PXP_JCPLL_CKOUT_EN,
> +			   AIROHA_PCS_PMA_FORCE_SEL_DA_JCPLL_EN |
> +			   AIROHA_PCS_PMA_FORCE_DA_JCPLL_EN,
> +			   AIROHA_PCS_PMA_FORCE_SEL_DA_JCPLL_EN);

[Severity: High]
Can configuring one port of the dual-port PCIe PCS clobber the sibling
port's shared PLLs and resets?

an7581_pcs_pcie exposes two independent phylink_pcs instances whose
phylink_resolve() workers can run concurrently without rtnl_lock().  Both
an7581_pcs_jcpll_bringup() and an7581_pcs_txpll_bringup() unconditionally
force-disable and reprogram the shared JCPLL and TXPLL through
priv->pcs_pma[0] and shared priv->pcs_ana registers without locking or
checking the sibling port's mode:

CPU0 (PCIe port 0 resolve)        CPU1 (PCIe port 1 resolve)
airoha_pcs_config()
  an7581_pcs_bringup()
    an7581_pcs_jcpll_bringup()
      force-disable JCPLL
      program JCPLL regs
      enable JCPLL
    msleep(100)
                                  airoha_pcs_config()
                                    an7581_pcs_bringup()
                                      an7581_pcs_jcpll_bringup()
                                        force-disable JCPLL  <-- clobbers p=
ort 0

Even sequential bringup of port 1 drops port 0's active link and breaks it
if the two lanes use different rate classes (such as 10GBASE-R vs
2500BASE-X vs SGMII).  In addition, airoha_pcs_setup_scu() asserts and
deasserts the single shared priv->rsts array when either port runs
pcs_pre_config().

[ ... ]

> +	/* Set RX rate ctrl */
> +	if (interface =3D=3D PHY_INTERFACE_MODE_2500BASEX)
> +		regmap_update_bits(pcs_pma, AIROHA_PCS_PMA_RX_FLL_2,
> +				   AIROHA_PCS_PMA_CK_RATE,
> +				   AIROHA_PCS_PMA_CK_RATE_10);

[ ... ]

> +	/* Setup FE VOS */
> +	if (interface !=3D PHY_INTERFACE_MODE_USXGMII &&
> +	    interface !=3D PHY_INTERFACE_MODE_10GBASER)
> +		regmap_update_bits(pcs_pma, AIROHA_PCS_PMA_PXP_RX_FE_VOS,
> +				   AIROHA_PCS_PMA_FORCE_SEL_DA_FE_VOS |
> +				   AIROHA_PCS_PMA_FORCE_DA_FE_VOS,
> +				   AIROHA_PCS_PMA_FORCE_SEL_DA_FE_VOS |
> +				   FIELD_PREP(AIROHA_PCS_PMA_FORCE_DA_FE_VOS, 0x0));

[Severity: Medium]
Do these mode-specific PMA overrides leak across dynamic interface
transitions?

AIROHA_PCS_PMA_CK_RATE is set to AIROHA_PCS_PMA_CK_RATE_10 only for
2500BASE-X and never restored for other modes, and
AIROHA_PCS_PMA_FORCE_SEL_DA_FE_VOS is never cleared when switching to
USXGMII or 10GBASE-R.  In pcs-airoha-common.c, airoha_pcs_config()
similarly leaves SGMII/1000BASE-X force and mode bits in
AIROHA_PCS_HSGMII_PCS_CTROL_6 set when switching to 2500BASE-X, and
airoha_pcs_link_up() never clears
AIROHA_PCS_HSGMII_PCS_FORCE_CUR_SGMII_MODE_SEL when switching back to
in-band SGMII or other modes.

[ ... ]

> +	if (best_prcal_search_bit >=3D 0) {
> +		cdr_pr_idac |=3D BIT(best_prcal_search_bit);
> +		remaining_prcal_search_bits =3D best_prcal_search_bit;
> +		prcal_search_bit =3D 0;
> +	}

[ ... ]

> +		if (fl_out_diff && fl_out_diff_new > fl_out_diff &&
> +		    (abs_diff(fl_out_diff_new, fl_out_diff) * 100) / fl_out_diff > 10)=
 {

[Severity: Low]
Can the fine-tune loop corrupt an exact match found by the initial search?

If the first loop finds fl_out_diff =3D=3D 0 at best_prcal_search_bit > 0,
execution enters the while (remaining_prcal_search_bits) loop with
fl_out_diff =3D=3D 0.  The deadline check then evaluates to false because of
fl_out_diff, so the else branch overwrites fl_out_diff with a worse
non-zero error and ORs a lower bit into cdr_pr_idac.  Returning early when
!fl_out_diff preserves the exact match.

[ ... ]

> +		if (calibration_try > AIROHA_PCS_MAX_CALIBRATION_TRY) {
> +			dev_err(priv->dev, "No FBCK Lock from FreqDet module after %d calibra=
tion try. PCS won't work.\n",
> +				AIROHA_PCS_MAX_CALIBRATION_TRY);
> +			return -EIO;
> +		}
> +
> +		calibration_try++;

[Severity: Low]
Is this retry limit off by one?

Because calibration_try starts at 0 and is checked with > before
incrementing, this performs 52 total attempts (51 retries) before failing
and logging AIROHA_PCS_MAX_CALIBRATION_TRY (50) tries.

[ ... ]

> +	for (i =3D 0; i < AN7581_PCS_FIELDS_MAX; i++) {
> +		struct regmap_field *field;
> +
> +		field =3D devm_regmap_field_alloc(dev, priv->pcs_ana,
> +						fields[i]);
> +		if (IS_ERR(field))
> +			return PTR_ERR(field);
> +
> +		priv->pcs_ana_fields[index][i] =3D field;
> +	}

[Severity: Low]
Could this use devm_regmap_field_bulk_alloc() instead of open-coding the
loop?

Calling devm_regmap_field_alloc() in a loop creates ~140 separate slab
allocations and devres nodes per port (~280 on the dual-port PCIe PCS),
whereas devm_regmap_field_bulk_alloc() allocates all fields in one
contiguous allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D14
