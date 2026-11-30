Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796081158;
	b=pOw6Clm6hW9juGTTK6Cy5Ep9KE+gPwTJpww1Bm2wZda8fo2XbrnAtMUozig313VLb/nV
	 fXhcMKe12Fqj0pt15sb4TjnsQJr0H321WKLssKf+8F9dJWE1PvWYKn+kW3vcqR/RnUlHH
	 oh9TbPYy/cX02Lti/Q4fQ1l1pBKTEL0iLGiia4PrYnr+ayZ4wU6Yw/Lq0cCVgFgc0IPXu
	 7FWcqoUf/I3MtUDZyW/g1fl78X7FcvEyY1uhp8owBsSFNjqESB1OmctKYwfgjZA0OVoya
	 LO0pSAxTVjAa/3rC5sQP2rZF4JH3weOkqfwiJCj8E50Rp7JhW+Psd4CANGPepfbDiAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796081158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5BEWrzE62zMTazc2jZy5+eAjmOJSJQUThGW1PDIDAr8=;
	b=WYb0CV0blBsS/vMRx4aYdBgzC2crNv4DavyW7zpzjHbzI5Usz19hjXqhOBKH61RBEW3o
	 bmgGld9pxeHfdODxze20wcJY7D7oM2dgmPH0StnJU9gnqdwOZAYM48fXNxktXtdi8lT2Z
	 t2PwEk/xorVmq2nnwJvG3xr2EzzP4hEs5S2IDedKAwjtPpY6kwgr7bgyD8b/A4FhKdFpr
	 hZGfK+Yi5bx2IDqeaJZ7nAnX+QFjlBDtAfnP3wj4d1hK/qG5tlEYkaG/EBdR7s+6p0f6a
	 uyS6CyJ9KABsTAKV3WJiniGP1iFnw5AE99N8eQKYxWmiBM8lemBkGQtw1EAhCfx3hpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmOY3wZQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18546606A31A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmOY3wZQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6568F1F00A17;
	Mon, 30 Nov 2026 23:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796081157;
	bh=5BEWrzE62zMTazc2jZy5+eAjmOJSJQUThGW1PDIDAr8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YmOY3wZQh2QSO21yh+ewmjKUw1+ADQo9kHk/2fDpuLQnhv/B71rXpC1pmzFTIq0AN
	 OPbABEWRyYdZDYtQlmsHi0JUTFuNfkHAycSRhSfsC9MJKJUVHc/lUpWEUE1AHr6kW8
	 obRerrO0eXGzECtiy4boLRMvUVW5cl76Qt+cTNaXeqpJYzTVACHd1tiv8c4IE9byNK
	 jH4CIbkeEfTP88k4THQDKy5wUrbCeOokNIXyyhNDfXzcr64E9vRvILRL0MrqDJLJNu
	 9U/3gSIicHNP1SiLyMCzkYHoM9R2tgKT05Fpr7f5GPnKOH86uQANBIlw3/P0czSXg+
	 GQvH4tU01zYow==
Message-ID: <sashiko-outbox-242237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v23 14/15] net: pcs: airoha: add PCS driver for
 Airoha AN7581 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261129230558.612526-15-ansuelsmth@gmail.com>
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
 <20261129230558.612526-15-ansuelsmth@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 23:25:57 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] net: pcs: airoha: missing 1000BASE-X setup in
  airoha_pcs_config() and link_up()
- [High] net: pcs: airoha: invalid in-band capability in
  airoha_pcs_inband_caps()
- [High] net: pcs: airoha: broken airoha,scu syscon lookup in
  airoha_pcs_probe()
- [High] net: pcs: airoha: unsynchronized shared PLLs and resets on
  dual-port PCIe PCS
- [Medium] net: pcs: airoha: unconditional SERDES bringup in
  airoha_pcs_config()
- [Medium] net: pcs: airoha: link left up in
  airoha_pcs_get_state_10gbaser() default case
- [Medium] net: pcs: airoha: missing rxlock_workaround() in
  airoha_pcs_get_state_10gbaser()
- [Medium] net: pcs: airoha: stale forced register bits across interface
  mode changes
- [Low] net: pcs: airoha: swapped TXPLL_SSC_DELTA reg_fields and wrong
  2L LDO mask
- [Low] net: pcs: airoha: regmap_set_bits() on W1C regs skips write when
  pending
--

commit 4ef7ee0feda05b0b312a292264b150f57ac243c5
Author: Christian Marangi <ansuelsmth@gmail.com>

net: pcs: airoha: add PCS driver for Airoha AN7581 SoC

This commit adds a phylink PCS provider driver for the Airoha AN7581 SoC
Ethernet, PON, PCIe, and USB SERDES interfaces supporting USXGMII,
10GBASE-R, 2500BASE-X, 1000BASE-X, and SGMII.

> diff --git a/drivers/net/pcs/airoha/pcs-airoha-common.c b/drivers/net/pcs=
/airoha/pcs-airoha-common.c
> new file mode 100644
> index 0000000000000..54142e39122d2
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-airoha-common.c
> @@ -0,0 +1,1312 @@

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

[Severity: High]
On the dual-port PCIe PCS (airoha,an7581-pcs-pcie), can pre-configuring
or bringing up one port reset and disable the shared hardware while the
other port is active or calibrating?

The two ports are exposed as independent phylink_pcs instances with no
lock or active-port coordination in struct airoha_pcs_priv.
airoha_pcs_setup_scu() asserts the device-wide priv->rsts lines, and
an7581_pcs_jcpll_bringup() and an7581_pcs_txpll_bringup() both program
priv->pcs_pma[0] and priv->pcs_ana to force-disable and reconfigure the
shared JCPLL and TXPLL before sleeping in an7581_pcs_bringup():

CPU0 (port 0)                     CPU1 (port 1)
airoha_pcs_config()
  an7581_pcs_bringup()
    an7581_pcs_pll_bringup()
    msleep(100)
    an7581_pcs_phya_bringup()
      an7581_pcs_rx_prcal()
                                  airoha_pcs_pre_config()
                                    airoha_pcs_setup_scu()
                                      reset_control_bulk_assert()
                                  airoha_pcs_config()
                                    an7581_pcs_bringup()
                                      an7581_pcs_jcpll_bringup()
                                        /* disables shared JCPLL */
        an7581_pcs_apply_cdr_pr_idac()  <-- calibrates with PLL disabled

[ ... ]

> +static void airoha_pcs_interrupt_init_usxgmii(struct airoha_pcs_priv *pr=
iv,
> +					      int index)
> +{
> +	struct airoha_pcs_maps *maps =3D &priv->maps[index];

[ ... ]

> +	/* Clear any pending interrupt */
> +	regmap_set_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_INT_STA_2,
> +			AIROHA_PCS_USXGMII_RPCS_FSM_DEC_ERR_INT |
> +			AIROHA_PCS_USXGMII_R_TYPE_E_INT |
> +			AIROHA_PCS_USXGMII_R_TYPE_T_INT |
> +			AIROHA_PCS_USXGMII_R_TYPE_D_INT);
> +
> +	regmap_set_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_INT_STA_3,
> +			AIROHA_PCS_USXGMII_FAIL_SYNC_XOR_ST_INT |
> +			AIROHA_PCS_USXGMII_RX_BLOCK_LOCK_ST_INT |
> +			AIROHA_PCS_USXGMII_LINK_UP_ST_INT |
> +			AIROHA_PCS_USXGMII_HI_BER_ST_INT);
> +
> +	regmap_set_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_INT_STA_4,
> +			AIROHA_PCS_USXGMII_LINK_DOWN_ST_INT);

[Severity: Low]
Does regmap_set_bits() skip the register write when these write-1-to-clear
interrupt status bits are already set?

regmap_set_bits() calls regmap_update_bits_base() with force =3D false,
which suppresses the write when (orig | mask) =3D=3D orig.  For example,
AIROHA_PCS_USXGMII_PCS_INT_STA_4 only masks the single bit
AIROHA_PCS_USXGMII_LINK_DOWN_ST_INT, so when that interrupt is pending
(reads as 1), regmap_set_bits() is a no-op and never clears it.  Using
regmap_write_bits() or regmap_write() forces the write.

[ ... ]

> +static void airoha_pcs_get_state_10gbaser(struct airoha_pcs_priv *priv, =
int index,
> +					  struct phylink_link_state *state)
> +{
> +	struct airoha_pcs_maps *maps =3D &priv->maps[index];
> +	u32 status =3D 0, curr_mode =3D 0;
> +
> +	/* Toggle AN Status */
> +	regmap_set_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_CONTROL_6,
> +			AIROHA_PCS_USXGMII_TOG_PCS_AUTONEG_STS);

[Severity: Medium]
Should airoha_pcs_get_state_10gbaser() also run data->rxlock_workaround()
before reading link status, just like airoha_pcs_get_state_usxgmii()?

10GBASE-R and USXGMII share the same PMA, CDR, and usxgmii_pcs hardware
path, and an7581_pcs_rxlock_workaround() checks
AIROHA_PCS_USXGMII_PCS_STUS_1 against PMA RX SigDet to trigger a CDR
reset when the PCS fails to lock.  Without calling it here, a 10GBASE-R
link on airoha,an7581-pcs-eth that hits this condition will not recover.

> +	regmap_clear_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_CONTROL_=
6,
> +			  AIROHA_PCS_USXGMII_TOG_PCS_AUTONEG_STS);
> +
> +	regmap_read(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_BASE_R_10GB_T_PCS_STU=
S_1,
> +		    &status);
> +	regmap_read(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_STATS_0, &curr=
_mode);
> +
> +	state->link =3D !!(status & AIROHA_PCS_USXGMII_RX_LINK_STUS);
> +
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
> +		state->speed =3D SPEED_UNKNOWN;
> +		return;
> +	}

[Severity: Medium]
If curr_mode hits the default case while AIROHA_PCS_USXGMII_RX_LINK_STUS
is set, doesn't returning with state->link =3D true and state->speed =3D
SPEED_UNKNOWN leave the PCS datapath stopped when phylink brings the
link up?

When phylink_resolve() sees link_state.link =3D=3D true, phylink_link_up()
calls airoha_pcs_link_up() with speed =3D SPEED_UNKNOWN, which returns
early in its default case before clearing the AIROHA_PCS_XFI_*_STOP bits
in AIROHA_PCS_XFI_MAC_XFI_GIB_CFG, while phylink still enables the MAC
and carrier.  Should the default case set state->link =3D false like
phylink_decode_usxgmii_word() does?

[ ... ]

> +static int airoha_pcs_config(struct phylink_pcs *pcs, unsigned int neg_m=
ode,
> +			     phy_interface_t interface,
> +			     const unsigned long *advertising,
> +			     bool permit_pause_to_mac)
> +{
> +	struct airoha_pcs_port *port =3D to_airoha_pcs_port(pcs);
> +	struct airoha_pcs_priv *priv =3D port->priv;
> +	const struct airoha_pcs_match_data *data;
> +	struct airoha_pcs_maps *maps;
> +	int index =3D port->index;
> +	u32 rate_adapt;
> +	int ret;
> +
> +	maps =3D &priv->maps[port->index];
> +	port->interface =3D interface;
> +	data =3D priv->data;
> +
> +	/* Apply Analog and Digital configuration for PCS */
> +	if (data->bringup) {
> +		ret =3D data->bringup(priv, index, interface);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does calling data->bringup() unconditionally in airoha_pcs_config() tear
down an active link when phylink updates in-band advertisements?

phylink_change_inband_advert() calls pcs_config() when ethtool
advertisement or pause settings change without changing the interface
mode.  Running an7581_pcs_bringup() on every pcs_config() call
force-disables the PLLs, sleeps for 100 ms, and asserts a global PMA/PCS
reset in AIROHA_PCS_PMA_SW_RST_SET.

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
Doesn't this check also need to include PHY_INTERFACE_MODE_1000BASEX so
Clause 37 autonegotiation and advertisement are configured for
1000BASE-X?

phylink_mii_c22_pcs_encode_advertisement() returns a constant 0x0001 for
SGMII and only encodes the advertising mask (full duplex and pause bits)
for 1000BASE-X and 2500BASE-X.  Guarding this block with only
PHY_INTERFACE_MODE_SGMII leaves AIROHA_PCS_HSGMII_AN_SGMII_REG_AN_4
unprogrammed and never sets or clears AIROHA_PCS_HSGMII_AN_SGMII_RA_ENABLE
for 1000BASE-X.

Also, in airoha_pcs_link_up(), when neg_mode !=3D
PHYLINK_PCS_NEG_INBAND_ENABLED, the block that programs
AIROHA_PCS_LINK_MODE_P0 and AIROHA_PCS_FORCE_SPD_MODE_P0 in
AIROHA_PCS_MULTI_SGMII_SGMII_STS_CTRL_0 only checks for
PHY_INTERFACE_MODE_SGMII and PHY_INTERFACE_MODE_2500BASEX, leaving those
bits cleared for forced 1000BASE-X after airoha_pcs_config() cleared them.

[ ... ]

> +static void airoha_pcs_link_up(struct phylink_pcs *pcs, unsigned int neg=
_mode,
> +			       phy_interface_t interface, int speed, int duplex)
> +{

[ ... ]

> +			/* Force USXGMII to selected speed */
> +			regmap_update_bits(maps->usxgmii_pcs, AIROHA_PCS_USXGMII_PCS_AN_CONTR=
OL_7,
> +					   AIROHA_PCS_USXGMII_MODE, mode);
> +
> +			if (interface =3D=3D PHY_INTERFACE_MODE_10GBASER)
> +				regmap_update_bits(maps->hsgmii_rate_adp, AIROHA_PCS_HSGMII_RATE_ADA=
PT_CTRL_11,
> +						   AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE_EN |
> +						   AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE,
> +						   AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE_EN |
> +						   rate_adapt);
> +		}

[ ... ]

> +			if (interface =3D=3D PHY_INTERFACE_MODE_SGMII) {
> +				regmap_update_bits(maps->hsgmii_an, AIROHA_PCS_HSGMII_AN_SGMII_REG_A=
N_13,
> +						   AIROHA_PCS_HSGMII_AN_SPEED_FORCE_MODE,
> +						   if_mode);
> +
> +				regmap_update_bits(maps->hsgmii_pcs, AIROHA_PCS_HSGMII_PCS_AN_SGMII_=
MODE_FORCE,
> +						   AIROHA_PCS_HSGMII_PCS_FORCE_CUR_SGMII_MODE |
> +						   AIROHA_PCS_HSGMII_PCS_FORCE_CUR_SGMII_MODE_SEL,
> +						   ck_gen_mode |
> +						   AIROHA_PCS_HSGMII_PCS_FORCE_CUR_SGMII_MODE_SEL);
> +			}

[Severity: Medium]
When a port switches interface modes at runtime, can forced register bits
from the previous mode remain set?

AIROHA_PCS_HSGMII_RATE_ADPT_FORCE_RATE_ADAPT_MODE_EN in
AIROHA_PCS_HSGMII_RATE_ADAPT_CTRL_11 is set here for 10GBASE-R but never
cleared when switching to USXGMII or SGMII/BASE-X modes, and
AIROHA_PCS_HSGMII_PCS_FORCE_CUR_SGMII_MODE_SEL in
AIROHA_PCS_HSGMII_PCS_AN_SGMII_MODE_FORCE is set for forced SGMII but
never cleared when switching to in-band SGMII or 1000BASE-X/2500BASE-X.
Similarly, in airoha_pcs_config(), AIROHA_PCS_HSGMII_PCS_MODE2_EN,
AIROHA_PCS_HSGMII_PCS_MAC_MODE, and AIROHA_PCS_HSGMII_PCS_FORCE_RATEADAPT
in AIROHA_PCS_HSGMII_PCS_CTROL_6, AIROHA_PCS_SGMII_SEND_AN_ERR_EN in
AIROHA_PCS_HSGMII_PCS_CTROL_1, and AIROHA_PCS_HSGMII_AN_FORCE_AN_DONE in
AIROHA_PCS_HSGMII_AN_SGMII_REG_AN_FORCE_CL37 are not cleared when
switching to 2500BASE-X.  In an7581_pcs_rx_bringup(),
AIROHA_PCS_PMA_CK_RATE in AIROHA_PCS_PMA_RX_FLL_2 is only updated for
2500BASE-X, and AIROHA_PCS_PMA_FORCE_SEL_DA_FE_VOS in
AIROHA_PCS_PMA_PXP_RX_FE_VOS is set for non-10G modes but not cleared
for USXGMII or 10GBASE-R.

[ ... ]

> +static unsigned int airoha_pcs_inband_caps(struct phylink_pcs *pcs,
> +					   phy_interface_t interface)
> +{
> +	return LINK_INBAND_ENABLE | LINK_INBAND_DISABLE;
> +}

[Severity: High]
Does returning LINK_INBAND_ENABLE for PHY_INTERFACE_MODE_2500BASEX and
PHY_INTERFACE_MODE_10GBASER break 2500BASE-X link setup when phylink
selects in-band mode?

For 2500BASE-X, phylink_pcs_neg_mode() sees LINK_INBAND_ENABLE and can
select neg_mode =3D PHYLINK_PCS_NEG_INBAND_ENABLED.  However,
airoha_pcs_config() unconditionally clears
AIROHA_PCS_HSGMII_AN_SGMII_RA_ENABLE for 2500BASE-X (and
AIROHA_PCS_USXGMII_AN_ENABLE for 10GBASE-R), and airoha_pcs_link_up()
then takes the neg_mode =3D=3D PHYLINK_PCS_NEG_INBAND_ENABLED branch, which
skips programming AIROHA_PCS_LINK_MODE_P0_2_5G |
AIROHA_PCS_FORCE_SPD_MODE_P0 in AIROHA_PCS_MULTI_SGMII_SGMII_STS_CTRL_0.
Should airoha_pcs_inband_caps() return LINK_INBAND_DISABLE for
2500BASE-X and 10GBASE-R?

[ ... ]

> +static int airoha_pcs_probe(struct platform_device *pdev)
> +{

[ ... ]

> +	/* SCU is used to toggle XFI or HSGMII in global SoC registers */
> +	if (!priv->phy) {
> +		priv->scu =3D syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,sc=
u");
> +		if (IS_ERR(priv->scu))
> +			return PTR_ERR(priv->scu);
> +	}

[Severity: High]
Will syscon_regmap_lookup_by_phandle(dev->of_node, "airoha,scu")
permanently fail with -EPROBE_DEFER on AN7581?

In arch/arm64/boot/dts/airoha/en7581.dtsi and
Documentation/devicetree/bindings/net/pcs/airoha,pcs.yaml, "airoha,scu"
points to the clock controller node (compatible =3D "airoha,en7581-scu"),
which is not compatible with "syscon", and en7581_clk_hw_init() in
drivers/clk/clk-en7523.c maps it with devm_platform_ioremap_resource()
without registering a syscon regmap.  syscon_node_to_regmap() therefore
always returns ERR_PTR(-EPROBE_DEFER), preventing the Ethernet, PON, and
PCIe PCS instances from probing.

Even if a separate regmap were created, airoha_pcs_setup_scu_eth(),
airoha_pcs_setup_scu_pon(), and airoha_pcs_setup_scu_pcie() update
AIROHA_SCU_SSR3 (0x94) and AIROHA_SCU_SSTR (0x9c) via regmap_update_bits()
without holding en_clk_priv::lock, racing with raw readl()/writel()
updates to the same registers in en7581_serdes_phy_set_mode() in
drivers/clk/clk-en7523.c.

> diff --git a/drivers/net/pcs/airoha/pcs-airoha.h b/drivers/net/pcs/airoha=
/pcs-airoha.h
> new file mode 100644
> index 0000000000000..8a76d51b5d2c8
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-airoha.h
> @@ -0,0 +1,1311 @@

[ ... ]

> +#define AIROHA_PCS_ANA_PXP_2L_JCPLL_TCL_VTP_EN	0x4c
> +#define   AIROHA_PCS_ANA_2L_JCPLL_SPARE_L	GENMASK(31, 24)
> +#define     AIROHA_PCS_ANA_2L_JCPLL_SPARE_L_LDO	FIELD_PREP_CONST(AIROHA_=
PCS_ANA_JCPLL_SPARE_L, BIT(5))

[Severity: Low]
Should AIROHA_PCS_ANA_2L_JCPLL_SPARE_L_LDO use
AIROHA_PCS_ANA_2L_JCPLL_SPARE_L (bits 31:24) instead of the 1-lane
AIROHA_PCS_ANA_JCPLL_SPARE_L (bits 15:8)?

> diff --git a/drivers/net/pcs/airoha/pcs-an7581.c b/drivers/net/pcs/airoha=
/pcs-an7581.c
> new file mode 100644
> index 0000000000000..a18f395640a13
> --- /dev/null
> +++ b/drivers/net/pcs/airoha/pcs-an7581.c
> @@ -0,0 +1,2115 @@

[ ... ]

> +	[AN7581_PCS_TXPLL_SSC_DELTA1] =3D REG_FIELD(AIROHA_PCS_ANA_PXP_TXPLL_SS=
C_DELTA1, 16, 31),
> +	[AN7581_PCS_TXPLL_SSC_DELTA] =3D REG_FIELD(AIROHA_PCS_ANA_PXP_TXPLL_SSC=
_DELTA1, 0, 15),

[Severity: Low]
Are the bit ranges for AN7581_PCS_TXPLL_SSC_DELTA1 and
AN7581_PCS_TXPLL_SSC_DELTA swapped here (and in an7581_pcs_pcie0_fields
and an7581_pcs_pcie1_fields)?

In pcs-airoha.h, AIROHA_PCS_ANA_TXPLL_SSC_DELTA is GENMASK(31, 16) and
AIROHA_PCS_ANA_TXPLL_SSC_DELTA1 is GENMASK(15, 0) (matching
AN7581_PCS_JCPLL_SSC_DELTA and AN7581_PCS_JCPLL_SSC_DELTA1 in the 2-lane
tables).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129230558.6125=
26-1-ansuelsmth@gmail.com?part=3D14
