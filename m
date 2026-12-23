Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042846;
	b=dETpZNrIIuaYA3nO9jN8Lz0Ws46U17p2PSMNSsrlkysUGIOyxl1I5HeI4RVSxSxQuxEk
	 TDcSsmDjt4KGKyhrXzOlgza9F0Qlt+QUN/17k60EkqR394adbCbiIXpa0ZQ4DtdGQkrcB
	 4iHVqmyl+rTf3Ne/h2jPib1qIM3kgZd2UoOHzMBU8cWjUIil7YU0XYV8m34jYdaReLlyV
	 QKPdyHwmG6bLfbDlz9wzRwCRJ/v1Whg+ZGjYJaQ1/1p8WrH9wJcX5kNEJP1ZqC1Z7EyeP
	 J3aT9c4u2IcldC72TtbHf++NTk7fKAEfGQWHTRb/zVUa+kZqGpY700HUUd2iT9tyBpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=h77X2U7m+f9LoY1N0XGnTEXOvNMpLxiJOoKykFHJAK4=;
	b=M5t3EbAC+aoDJuqjRulEoAvidEkvnZjFP0GCrD7A4W92TOcyYKRSs43GKOhn4LSxLioK
	 bn9PGygvt6rAAJWtDy1K3+8BDV5myjLQ5vDSywnIr2Q5ZjVq+lHRmMSOwAQ2Oc2wBBNMF
	 Eqp2SCHt6uLIUgX+M55AZGSnJdlpGWPrYoSQafA6776RPooTgOBH/7SjuPxJN5VC1qtEI
	 JpRdQC62aq06/tC/GIuZt1ZT1BqARsbz5T/UAxoCG2Ky9olASgomQDJ8edZdMaT5/Dlt9
	 dvM8puNy6FEbzFoxS4xzYsyy3Czcsuki24dGIQhDIr///dmGhetmOyCZ8dxAH7mDSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j74L30pj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B34B606A68D
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j74L30pj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D966E1F000DE;
	Wed, 23 Dec 2026 16:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042846;
	bh=h77X2U7m+f9LoY1N0XGnTEXOvNMpLxiJOoKykFHJAK4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j74L30pjOY+mbnp+6RxCfgFDEWB9yFf4L0D2IzHeOSSWRqsZjhlGCj8Ak2EHryH/g
	 VYyEJY6KDGtWncd4GhAQN50sTQrWS8UqkUU3coosTM0a9e7JQZlxz+r3JG/Q1lY3Xb
	 Ue5LzKj+i93hUlg51Wd335bAfDN6H+nNcSdMuAlT3L0ra1xtwvViJb8S+KNhkGOr0Q
	 0BlvB0V0tO6uukaxqPAdy+tQHUGuJ3UihAT50C13prWhZW2g4A3nyXqXdbXh43zq01
	 k+/Hv6O7L+Zw/eHX9+KsdZzH0tCSJFKQ1tX29+3j8DmzpZtJe0IiOrCRBqZArROfcs
	 hqjQDSRsgKLzQ==
Message-ID: <sashiko-outbox-286383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 14/15] net: pcs: airoha: add PCS driver for
 Airoha AN7581 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-14-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-14-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:45 +0000

Thank you for your contribution! Sashiko AI review found 24 potential
issues to consider:
- [High] net: pcs: airoha: missing 1000BASE-X setup in config and
  link_up
- [High] net: pcs: airoha: broken airoha,scu syscon lookup and SCU RMW
  race
- [High] net: pcs: airoha: unsynchronized shared PLLs and resets on
  dual-port PCIe PCS
- [High] net: pcs: airoha: airoha_pcs_inband_caps() ignores interface
  mode
- [Medium] net: pcs: airoha: airoha_pcs_config() never signals advert
  change
- [Medium] net: pcs: airoha: stale force and rate bits left across mode
  changes
- [Medium] net: pcs: airoha: 10gbaser get_state() rejects 1G and 100M
  modes
- [Medium] net: pcs: airoha: usxgmii get_state() ignores neg_mode and AN
  state
- [Medium] net: pcs: airoha: missing half-duplex SGMII setup in
  airoha_pcs_link_up()
- [Medium] net: pcs: airoha: stale port->interface skips bringup after
  pre_config reset
- [Medium] net: pcs: airoha: SPEED_10 early return halts XFI MAC on
  out-of-band USXGMII
- [Medium] net: pcs: airoha: missing phy_init() and phy_power_on() for
  USB PCS PHY
- [Medium] net: pcs: airoha: race between phylink_resolve() and RTNL
  ethtool/MII paths
- [Medium] net: pcs: airoha: unthrottled sleeping CDR reset in
  pcs_get_state()
- [Medium] net: pcs: airoha: out-of-bounds MMIO access at offset 0x60 on
  hsgmii_an
- [Medium] net: pcs: airoha: broken mac/phy reset handling in
  airoha_pcs_setup_scu()
- [Medium] net: pcs: airoha: an7581_pcs_rx_prcal_idac_minor() corrupts
  exact matches
- [Medium] net: pcs: airoha: manual RX calibration can stall rtnl_lock()
  up to 31s
- [Medium] net: pcs: airoha: an7581_pcs_rx_prcal() leaves LPF_R_EN force
  bit set
- [Medium] net: pcs: airoha: airoha_pcs_get_state_10gbaser() omits
  rxlock_workaround()
- [Low] net: pcs: airoha: missing HAS_IOMEM and OF Kconfig dependencies
- [Low] net: pcs: airoha: unsynchronized shared priv->rsts in setup_scu
- [Low] net: pcs: airoha: unchecked NULL match data in
  airoha_pcs_probe()
- [Low] net: pcs: airoha: missing include guard and duplicate macros in
  pcs-airoha.h
--

commit 25eb06dc0da46988f90fbc42cd097cebfe0b4433
Author: Christian Marangi <ansuelsmth@gmail.com>

net: pcs: airoha: add PCS driver for Airoha AN7581 SoC

This commit adds a phylink PCS driver for the Airoha AN7581 SoC covering
the Ethernet, PON, PCIe, and USB SERDES blocks with support for USXGMII,
10GBASE-R, 2500BASE-X, 1000BASE-X, and SGMII.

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

[Severity: Low]
Does PCS_AIROHA_AN7581 need to depend on HAS_IOMEM and OF?

PCS_AIROHA unconditionally selects MFD_SYSCON and REGMAP_MMIO, while
MFD_SYSCON is guarded by HAS_IOMEM in drivers/mfd/Kconfig.  Enabling
COMPILE_TEST on architectures without HAS_IOMEM (such as UML) therefore
triggers Kconfig unmet direct dependency warnings and fails to build the
MMIO regmap code.

The driver also relies exclusively on DeviceTree (of_match_table,
of_device_get_match_data(), and syscon_regmap_lookup_by_phandle()), so
building without CONFIG_OF compiles a driver whose match data lookup
always returns NULL.

> diff --git a/drivers/net/pcs/airoha/pcs-airoha-common.c b/drivers/net/pcs=
/airoha/pcs-airoha-common.c
> new file mode 100644
> index 0000000000000..7200730ad0e28
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-airoha-common.c

[ ... ]

> +static int airoha_pcs_setup_scu(struct airoha_pcs_priv *priv,
> +				int index, phy_interface_t interface)
> +{
> +	const struct airoha_pcs_match_data *data =3D priv->data;
> +	int ret;
> +
> +	switch (data->port_type) {
> +	case AIROHA_PCS_ETH:
> +		airoha_pcs_setup_scu_eth(priv, interface);
> +		break;
> +	case AIROHA_PCS_PON:
> +		airoha_pcs_setup_scu_pon(priv, interface);
> +		break;
> +	case AIROHA_PCS_PCIE:
> +		airoha_pcs_setup_scu_pcie(priv, index, interface);
> +		break;
> +	case AIROHA_PCS_USB:
> +		break;
> +	}
> +
> +	ret =3D reset_control_bulk_assert(ARRAY_SIZE(priv->rsts),
> +					priv->rsts);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D reset_control_bulk_deassert(ARRAY_SIZE(priv->rsts),
> +					  priv->rsts);
> +	if (ret)
> +		return ret;
> +
> +	return 0;
> +}

[Severity: Low]
Can concurrent pre_config calls on the two PCIe PCS ports race on
priv->rsts?

For airoha,an7581-pcs-pcie (num_port =3D 2), both ports share the single
exclusive bulk reset array priv->rsts, and phylink_resolve() runs under
each port's own state_mutex without rtnl_lock().  When optional mac/phy
resets are provided in DT, concurrent airoha_pcs_pre_config() calls can
interleave reset_control_bulk_assert() and reset_control_bulk_deassert()
on the shared exclusive resets, holding the block in reset while the
sibling port configures registers.

[Severity: Medium]
Does the mac/phy reset handling in airoha_pcs_setup_scu() work with the
AN7581 DT binding and reset controller?

First, Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml sets
additionalProperties: false without declaring resets or reset-names, so
schema-valid DTs cannot supply these resets and priv->rsts is a no-op.
Second, airoha_eth already claims the AN7581 XSI/HSI/XFP MAC reset lines
exclusively via devm_reset_control_bulk_get_exclusive(), so wiring any of
them to a PCS node causes probe to fail with -EBUSY.

Third, en7523_reset_update() in drivers/clk/clk-en7523.c toggles raw MMIO
bits with no internal hold delay, so back-to-back assert and deassert
without a delay risks an insufficient reset pulse width.  Finally,
airoha_pcs_pre_config() discards the error return from
airoha_pcs_setup_scu() and continues accessing XFI MAC registers even if
deassert fails.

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
Can concurrent phylink_resolve() and RTNL ethtool queries race on the
same PCS port?

phylink_resolve() holds pl->state_mutex without rtnl_lock(), whereas
phylink_ethtool_ksettings_get() (in MLO_AN_INBAND without a PHY) and
phylink_ethtool_nway_reset() hold rtnl_lock() without pl->state_mutex.
With no per-port lock in the PCS driver, an ethtool query on
airoha,an7581-pcs-eth in USXGMII mode can run an7581_pcs_cdr_reset()
concurrently with an ongoing calibration or reset:

CPU0 (phylink_resolve)            CPU1 (ethtool)
airoha_pcs_config()
  an7581_pcs_phya_bringup()
    an7581_pcs_cdr_reset(..., true)
      set FORCE_SEL LCK2DATA
      an7581_pcs_rx_prcal()
                                  airoha_pcs_get_state_usxgmii()
                                    an7581_pcs_rxlock_workaround()
                                      an7581_pcs_cdr_reset(..., false)
                                        toggle LPF_RSTB
                                        clear FORCE_SEL LCK2DATA <-- race

The same missing serialization also lets concurrent readers interleave the
TOG_PCS_AUTONEG_STS toggle-and-read sequence in USXGMII and 10GBASE-R, and
lets airoha_pcs_an_restart() read port->interface and pulse AN_RESTART
concurrently with airoha_pcs_config().

[Severity: Medium]
Can an7581_pcs_rxlock_workaround() repeatedly reset the CDR and sleep
under rtnl_lock()?

an7581_pcs_rxlock_workaround() runs unthrottled inside pcs_get_state(),
sleeps 0.8-1.2 ms in an7581_pcs_cdr_reset(), and returns -EINVAL so
state->link stays false.  When link is down, phylink_resolve() calls
pcs_get_state() twice back-to-back to clear latching link-down bits,
triggering two immediate CDR resets on every poll without giving the CDR
time to lock.  Read-only ethtool link queries also call pcs_get_state()
synchronously under rtnl_lock(), sleeping ~1 ms under RTNL while
continuously resetting the CDR.

> +
> +	/* Toggle AN Status */
> +	regmap_set_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_CONTROL_6,
> +			AIROHA_PCS_USXGMII_TOG_PCS_AUTONEG_STS);
> +	regmap_clear_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_CONTROL_=
6,
> +			  AIROHA_PCS_USXGMII_TOG_PCS_AUTONEG_STS);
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
Should airoha_pcs_get_state_usxgmii() respect neg_mode and check link and
AN completion before decoding lpa?

airoha_pcs_config() clears AIROHA_PCS_USXGMII_AN_ENABLE when neg_mode !=3D
PHYLINK_PCS_NEG_INBAND_ENABLED, yet airoha_pcs_get_state_usxgmii() ignores
neg_mode and unconditionally overwrites state->link, speed, and duplex
from AN_STATS_0.  Even with in-band AN enabled, calling
phylink_decode_usxgmii_word() without returning early when !state->link ||
!state->an_complete decodes undefined LPA bits while link is down or AN is
incomplete.

> +
> +static void airoha_pcs_get_state_10gbaser(struct airoha_pcs_priv *priv, =
int index,
> +					  struct phylink_link_state *state)
> +{
> +	struct airoha_pcs_maps *maps =3D &priv->maps[index];
> +	u32 status =3D 0, curr_mode =3D 0;

[Severity: Medium]
Should airoha_pcs_get_state_10gbaser() also invoke
data->rxlock_workaround()?

PHY_INTERFACE_MODE_10GBASER and PHY_INTERFACE_MODE_USXGMII configure the
same 10.3125G SCU, PMA, PHYA, CDR, SigDet, and usxgmii_pcs blocks, and
an7581_pcs_rxlock_workaround() only checks Clause 45 PCS Status 1
(AIROHA_PCS_USXGMII_PCS_STUS_1) against PMA RX SigDet without depending on
USXGMII AN.  Omitting the workaround here could leave a 10GBASE-R link
stuck down if the PMA CDR fails to lock while RX signal is present.

[ ... ]

> +	switch (curr_mode & AIROHA_PCS_USXGMII_CUR_USXGMII_MODE) {
> +	case AIROHA_PCS_USXGMII_CUR_USXGMII_MODE_10G:
> +		state->speed =3D SPEED_10000;
> +		break;
> +	case AIROHA_PCS_USXGMII_CUR_USXGMII_MODE_5G:
> +		state->speed =3D SPEED_5000;
> +		break;
> +	case AIROHA_PCS_USXGMII_CUR_USXGMII_MODE_2_5G:
> +		state->speed =3D SPEED_2500;
> +		break;
> +	default:
> +		state->link =3D false;
> +		state->speed =3D SPEED_UNKNOWN;
> +		return;
> +	}

[Severity: Medium]
Should airoha_pcs_get_state_10gbaser() handle
AIROHA_PCS_USXGMII_CUR_USXGMII_MODE_1G and
AIROHA_PCS_USXGMII_CUR_USXGMII_MODE_100M?

airoha_pcs_link_up() explicitly configures SPEED_1000 and SPEED_100 for
10GBASE-R, and pcs-airoha.h defines both mode constants, but this switch
rejects them and forces state->link =3D false.  Because airoha_pcs_config()
never resets AIROHA_PCS_USXGMII_MODE when switching to 10GBASE-R, moving
from a 1G or 100M USXGMII link to 10GBASE-R in MLO_AN_INBAND mode leaves
get_state reporting link down so link_up() is never invoked.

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
Can caching port->interface skip data->bringup() after a reset or disable?

phylink_major_config() calls airoha_pcs_pre_config() (which asserts and
deasserts priv->rsts) and then airoha_pcs_config() with the same interface
on phylink_stop()/phylink_start() and suspend/resume.  Because neither
airoha_pcs_pre_config() nor a .pcs_disable callback resets port->interface
to PHY_INTERFACE_MODE_NA, airoha_pcs_config() sees port->interface =3D=3D
interface and skips data->bringup(), leaving the SERDES/PMA uninitialized.

Storing port->interface here also leaves it updated if
phylink_mii_c22_pcs_encode_advertisement() returns an error later in the
function.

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
Should this Clause 37 advertisement and RA_ENABLE setup also handle
PHY_INTERFACE_MODE_1000BASEX?

phylink_mii_c22_pcs_encode_advertisement() encodes the 1000BASE-X
advertising and pause bits specifically for PHY_INTERFACE_MODE_1000BASEX
while returning constant 0x0001 for SGMII.  Restricting this block to
PHY_INTERFACE_MODE_SGMII leaves DEV_ABILITY unprogrammed and RA_ENABLE
stuck in whatever state the previous mode left it, breaking 1000BASE-X
negotiation.

In addition, airoha_pcs_link_up() omits PHY_INTERFACE_MODE_1000BASEX when
programming AIROHA_PCS_LINK_MODE_P0 and AIROHA_PCS_FORCE_SPD_MODE_P0 in
AIROHA_PCS_MULTI_SGMII_SGMII_STS_CTRL_0 in non-inband mode after
airoha_pcs_config() cleared them.

[Severity: Medium]
Should airoha_pcs_config() return a positive value when the programmed
advertisement changes?

phylink_change_inband_advert() only invokes phylink_pcs_an_restart() when
pcs_config() returns > 0.  Because this uses plain regmap_update_bits()
and airoha_pcs_config() always returns 0, updating in-band advertising or
pause settings via ethtool will never restart autonegotiation.  Using
regmap_update_bits_check() and returning whether the advertisement changed
would satisfy the phylink contract.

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
Are mode-specific force and clock-rate bits left stale when switching
interface or negotiation modes at runtime?

Because airoha,pcs.yaml declares no reset lines and
phylink_change_inband_advert() calls pcs_config() directly without
pcs_pre_config(), registers retain settings from the prior mode:
- AIROHA_PCS_SGMII_SEND_AN_ERR_EN and AIROHA_PCS_HSGMII_AN_FORCE_AN_DONE
  are never cleared when leaving 1000BASE-X.
- 2500BASE-X does not clear MAC_MODE, FORCE_RATEADAPT, MODE2_EN, or
  SPD_FORCE_* in HSGMII_PCS_CTROL_6 left by SGMII or 1000BASE-X.
- airoha_pcs_link_up() sets
  AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE_EN (10GBASE-R) and
  AIROHA_PCS_HSGMII_PCS_FORCE_CUR_SGMII_MODE_SEL (non-inband SGMII) with
  no clearing path anywhere in the driver.
- an7581_pcs_rx_bringup() sets AIROHA_PCS_PMA_CK_RATE_10 only for
  2500BASE-X and AIROHA_PCS_PMA_FORCE_SEL_DA_FE_VOS only for non-10G modes
  without restoring or clearing them when switching to other modes.

[Severity: Medium]
Does writing AIROHA_PCS_HSGMII_AN_SGMII_REG_AN_FORCE_CL37 (offset 0x60)
perform an out-of-bounds MMIO access?

Every hsgmii_an resource in
Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml has a size of
0x60 bytes (offsets 0x00..0x5f), so a 32-bit RMW at 0x60..0x63 accesses 4
bytes past the end of the claimed resource.  Because
airoha_pcs_init_named_regmap() leaves regmap_config.max_register unset,
regmap_mmio does not catch the out-of-bounds offset.

[ ... ]

> +			case SPEED_100:
> +				rate_adapt =3D AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE_100;
> +				mode =3D AIROHA_PCS_USXGMII_MODE_100;
> +				break;
> +			default:
> +				/* Not supported */
> +				return;
> +			}

[Severity: Medium]
Can this early return on SPEED_10 leave the XFI MAC halted on an
out-of-band USXGMII link?

phy_caps_from_interface() allows 10M modes on PHY_INTERFACE_MODE_USXGMII
and airoha_pcs_ops does not implement .pcs_validate to mask them out.  If
an out-of-band PHY negotiates 10 Mbps over USXGMII, returning early here
skips data->link_up() and clearing the XFI MAC TX/RX MPI/MBI stop bits,
leaving carrier up with no traffic passing.

[ ... ]

> +			if (interface =3D=3D PHY_INTERFACE_MODE_SGMII) {
> +				regmap_update_bits(maps->hsgmii_an, AIROHA_PCS_HSGMII_AN_SGMII_REG_A=
N_13,
> +						   AIROHA_PCS_HSGMII_AN_SPEED_FORCE_MODE,
> +						   if_mode);

[Severity: Medium]
Should airoha_pcs_link_up() also program
AIROHA_PCS_HSGMII_AN_DUPLEX_FORCE_MODE for half-duplex SGMII?

pcs-airoha.h defines AIROHA_PCS_HSGMII_AN_DUPLEX_FORCE_MODE in REG_AN_13,
which airoha_pcs_config() clears, and airoha_pcs_link_up() ignores the
duplex parameter completely.  Non-inband half-duplex SGMII links are
therefore always programmed as full duplex on the PCS, causing duplex
mismatch.

[ ... ]

> +static unsigned int airoha_pcs_inband_caps(struct phylink_pcs *pcs,
> +					   phy_interface_t interface)
> +{
> +	return LINK_INBAND_ENABLE | LINK_INBAND_DISABLE;
> +}

[Severity: High]
Should airoha_pcs_inband_caps() switch on interface instead of advertising
LINK_INBAND_ENABLE for every mode?

Returning LINK_INBAND_ENABLE | LINK_INBAND_DISABLE for
PHY_INTERFACE_MODE_2500BASEX causes phylink_pcs_neg_mode() to select
PHYLINK_PCS_NEG_INBAND_ENABLED for 2500BASE-X SFP modules and in-band
PHYs.  In that mode, airoha_pcs_config() clears LINK_MODE_P0,
FORCE_SPD_MODE_P0, and RA_ENABLE, and airoha_pcs_link_up() takes the
in-band branch and skips forcing 2.5G speed, breaking 2500BASE-X links.

For PHY_INTERFACE_MODE_10GBASER, it also causes
phylink_ethtool_ksettings_set() to accept AUTONEG_ENABLE even though
10GBASE-R unconditionally disables AN in hardware.

[ ... ]

> +static int airoha_pcs_probe(struct platform_device *pdev)
> +{
> +	const struct airoha_pcs_match_data *data;
> +	struct fwnode_pcs_provider *pcs_provider;
> +	struct device *dev =3D &pdev->dev;
> +	struct airoha_pcs_priv *priv;
> +	int index, ret;
> +
> +	data =3D of_device_get_match_data(dev);
> +
> +	priv =3D devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
> +	if (!priv)
> +		return -ENOMEM;
> +
> +	priv->ports =3D devm_kcalloc(dev, data->num_port,
> +				   sizeof(*priv->ports), GFP_KERNEL);

[Severity: Low]
Can data->num_port trigger a NULL pointer dereference if
of_device_get_match_data() returns NULL?

platform_match() allows binding via driver_override or fallback driver
name without an OF node, and without CONFIG_OF under COMPILE_TEST
of_device_get_match_data() stubs to NULL.  Checking if (!data) before
dereferencing it avoids an oops.

[ ... ]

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
Should the USB PCS path call phy_init() and phy_power_on() (with balanced
teardown) before phy_set_mode_ext()?

an7581_pcs_usb_bringup() calls phy_set_mode_ext(priv->phy,
PHY_MODE_ETHERNET, interface) directly, which only invokes
phy->ops->set_mode() without enabling runtime PM, regulators, or calling
phy->ops->init()/power_on().  For the documented USB3 T-PHY
(drivers/phy/mediatek/phy-mtk-tphy.c), clocks and hardware initialization
happen in mtk_phy_init(), so skipping phy_init()/phy_power_on() leaves the
PHY uninitialized and unclocked.

[ ... ]

> +	/* SCU is used to toggle XFI or HSGMII in global SoC registers */
> +	if (!priv->phy) {
> +		priv->scu =3D syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,sc=
u");
> +		if (IS_ERR(priv->scu))
> +			return PTR_ERR(priv->scu);
> +	}

[Severity: High]
Does syscon_regmap_lookup_by_phandle() on airoha,scu permanently fail with
-EPROBE_DEFER on AN7581?

In arch/arm64/boot/dts/airoha/en7581.dtsi, scuclk only has compatible =3D
"airoha,en7581-scu" (not "syscon"), and drivers/clk/clk-en7523.c never
calls of_syscon_register_regmap().  syscon_node_to_regmap() therefore
always returns -EPROBE_DEFER, preventing Ethernet, PON, and PCIe PCS
instances from probing.

Even if "syscon" were added, regmap_update_bits() on AIROHA_SCU_SSR3 and
AIROHA_SCU_SSTR in airoha_pcs_setup_scu_{eth,pon,pcie}() would race
unsynchronized with raw readl()/writel() RMWs under en_clk_priv::lock in
en7581_serdes_phy_set_mode() (drivers/clk/clk-en7523.c).

> diff --git a/drivers/net/pcs/airoha/pcs-airoha.h b/drivers/net/pcs/airoha=
/pcs-airoha.h
> new file mode 100644
> index 0000000000000..c2248df8efccf
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-airoha.h
> @@ -0,0 +1,1311 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (c) 2024 AIROHA Inc
> + * Author: Christian Marangi <ansuelsmth@gmail.com>
> + */
> +
> +#include <linux/bitfield.h>

[Severity: Low]
pcs-airoha.h has no include guard, so including it twice fails to compile
due to its enum, struct, and static inline definitions.  It also has a few
macro defects: AIROHA_PCS_ANA_2L_JCPLL_TCL_LPF_BW is defined twice, the
RX1 PHY_CK_SEL constants under AIROHA_PCS_ANA_PXP_2L_RX1_BUSBIT_SEL
copy-paste the RX0 macro names, and AIROHA_PCS_ANA_2L_JCPLL_SPARE_L_LDO is
pre-shifted with FIELD_PREP_CONST() instead of unshifted BIT(5), which is
incompatible with regmap_field_set_bits().

> diff --git a/drivers/net/pcs/airoha/pcs-an7581.c b/drivers/net/pcs/airoha=
/pcs-an7581.c
> new file mode 100644
> index 0000000000000..bee9721aad2b2
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-an7581.c

[ ... ]

> +	if (best_prcal_search_bit >=3D 0) {
> +		cdr_pr_idac |=3D BIT(best_prcal_search_bit);
> +		remaining_prcal_search_bits =3D best_prcal_search_bit;
> +		prcal_search_bit =3D 0;
> +	}
> +
> +	/*
> +	 * Fine tune part.
> +	 * Test remaining bits to find an even closer signal level to target
> +	 * by increasing the signal.
> +	 */
> +	while (remaining_prcal_search_bits) {
> +		unsigned int fl_out_diff_new;
> +		u32 cdr_pr_idac_tmp;
> +
> +		cdr_pr_idac_tmp =3D cdr_pr_idac | BIT(prcal_search_bit);
> +		fl_out =3D an7581_pcs_apply_cdr_pr_idac(priv, index, cdr_pr_idac_tmp);
> +
> +		/* Use absolute values to find the closest one to target */
> +		fl_out_diff_new =3D abs_diff(fl_out, target_fl_out);

[ ... ]

> +		/* Exact match, set the bit and exit */
> +		if (!fl_out_diff_new) {
> +			cdr_pr_idac |=3D BIT(prcal_search_bit);
> +			break;
> +		}
> +
> +		if (fl_out_diff && fl_out_diff_new > fl_out_diff &&
> +		    (abs_diff(fl_out_diff_new, fl_out_diff) * 100) / fl_out_diff > 10)=
 {
> +			/* Exit early if we are already at the deadline */
> +			if (prcal_search_bit =3D=3D 0)
> +				break;
> +
> +			/*
> +			 * We found the deadline, set the value to the previous
> +			 * bit, and reset the loop to fine tune with the
> +			 * remaining values.
> +			 */
> +			cdr_pr_idac |=3D BIT(prcal_search_bit - 1);
> +			remaining_prcal_search_bits =3D prcal_search_bit - 1;
> +			prcal_search_bit =3D 0;
> +		} else {
> +			/* Update the signal level diff and try the next bit */
> +			fl_out_diff =3D fl_out_diff_new;
> +
> +			/*
> +			 * If we didn't found the deadline, set the last bit
> +			 * and reset the loop to fine tune with the remaining
> +			 * values.
> +			 */
> +			if (prcal_search_bit =3D=3D remaining_prcal_search_bits - 1) {
> +				cdr_pr_idac |=3D BIT(prcal_search_bit);
> +				remaining_prcal_search_bits =3D prcal_search_bit;
> +				prcal_search_bit =3D 0;
> +			} else {
> +				prcal_search_bit++;
> +			}
> +		}
> +	}

[Severity: Medium]
Can this fine-tune loop corrupt an exact calibration match or commit worse
IDAC bits?

If the initial search finds an exact match (fl_out_diff =3D=3D 0) at bit >=
=3D 1,
the function still enters the while loop.  Probing bit 0 then perturbs the
match (fl_out_diff_new > 0), and the fl_out_diff !=3D 0 guard sends
execution into the else branch, overwriting fl_out_diff and
unconditionally ORing an unwanted lower bit into cdr_pr_idac.

Even when fl_out_diff > 0 on entry, any probe that worsens the error by
10% or less also takes the else branch, overwrites fl_out_diff with the
worse value, and gets committed.

[ ... ]

> +	/* Disable force of LPF C previously enabled */
> +	regmap_clear_bits(pcs_pma, AIROHA_PCS_PMA_PXP_CDR_PR_LPF_C_EN,
> +			  AIROHA_PCS_PMA_FORCE_SEL_DA_CDR_PR_LPF_C_EN);

[Severity: Medium]
Should an7581_pcs_rx_prcal() also clear
AIROHA_PCS_PMA_FORCE_SEL_DA_CDR_PR_LPF_R_EN here?

Earlier in an7581_pcs_rx_prcal(), the driver enables force-selection for
both LPF_R_EN and LPF_C_EN in AIROHA_PCS_PMA_PXP_CDR_PR_LPF_C_EN, but only
clears FORCE_SEL_DA_CDR_PR_LPF_C_EN on exit.  Leaving
FORCE_SEL_DA_CDR_PR_LPF_R_EN set keeps the CDR PR LPF resistor override
forced on instead of returning to hardware auto-mode (unlike
drivers/phy/phy-airoha-pcie.c, which clears both bits on the same
register).

[ ... ]

> +	regmap_read(pcs_pma, AIROHA_PCS_PMA_RX_FREQDET, &val);
> +	if (!(val & AIROHA_PCS_PMA_FBCK_LOCK)) {
> +		if (calibration_try > AIROHA_PCS_MAX_CALIBRATION_TRY) {
> +			dev_err(priv->dev, "No FBCK Lock from FreqDet module after %d calibra=
tion try. PCS won't work.\n",
> +				AIROHA_PCS_MAX_CALIBRATION_TRY);
> +			return -EIO;
> +		}
> +
> +		calibration_try++;
> +
> +		dev_dbg(priv->dev, "No FBCK Lock from FreqDet module, retry calibratio=
n.\n");
> +		goto retry_calibration;
> +	}

[Severity: Medium]
Can this retry loop stall rtnl_lock() for up to 31 seconds when FreqDet
fails to lock?

phylink_start(), phylink_resume(), and phylink_ethtool_ksettings_set()
invoke airoha_pcs_config() -> an7581_pcs_bringup() synchronously under
rtnl_lock().  On pre-E2 AN7581 Ethernet PCS, calibration_try >
AIROHA_PCS_MAX_CALIBRATION_TRY (50) runs up to 52 attempts (also
off-by-one relative to the error log), and each attempt calls
an7581_pcs_apply_cdr_pr_idac() (sleeping 5-7 ms) 18 to 84 times due to the
quadratic fine-tune loop, totaling ~5 to 31 seconds of synchronous sleeps
under rtnl_lock().

Because port->interface is not updated on error, subsequent
reconfigurations repeat the full stall.

[ ... ]

> +int an7581_pcs_bringup(struct airoha_pcs_priv *priv, int index,
> +		       phy_interface_t interface)
> +{
> +	struct regmap_field **pcs_ana_fields =3D priv->pcs_ana_fields[index];
> +
> +	/* Enable Analog Common Lane */
> +	regmap_field_write(pcs_ana_fields[AN7581_PCS_CMN_EN], 0x1);
> +
> +	/* Setup PLL */
> +	an7581_pcs_pll_bringup(priv, index, interface);
> +
> +	msleep(100);
> +
> +	/* Setup PHYA */
> +	return an7581_pcs_phya_bringup(priv, index, interface);
> +}

[Severity: High]
Can bringing up one port on the dual-port PCIe PCS disrupt or permanently
break the sibling port?

For airoha,an7581-pcs-pcie (num_port =3D 2), both ports map
AN7581_PCS_CMN_EN, JCPLL, and TXPLL to the same shared registers in
priv->pcs_ana and force pcs_pma =3D priv->pcs_pma[0] in
an7581_pcs_jcpll_bringup() and an7581_pcs_txpll_bringup().  Because the
two ports belong to independent phylink instances with disjoint
state_mutex locks and priv has no mutex, concurrent bringups interleave
writes and force-disable the shared PLLs mid-bringup:

CPU0 (port 0)                     CPU1 (port 1)
an7581_pcs_bringup(priv, 0, ...)
  an7581_pcs_pll_bringup()
  msleep(100)
                                  an7581_pcs_bringup(priv, 1, ...)
                                    an7581_pcs_jcpll_bringup()
                                      force-disable JCPLL <-- breaks port 0
                                    an7581_pcs_txpll_bringup()
                                      reprogram TXPLL
  an7581_pcs_phya_bringup()

Even sequentially, bringing up or reconfiguring one port asserts the
shared priv->rsts and reprograms the single shared JCPLL and TXPLL to its
own interface speed, dropping an active sibling port and breaking it
permanently when the two ports use different SerDes rates (such as
10GBASE-R on port 0 and SGMII or 2500BASE-X on port 1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D14
