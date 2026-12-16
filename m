Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403237;
	b=5ZAgGrNf5I2isqbuQhYOvezz0FtVdYGX+ZUBCZwS5H7UdEh9C9ayguhDQH7q8N2pDu4g
	 Bdzy5QFEJBb9eG/Xc1nCNUOnGcBJA+hufyQCvrPWvPS0tNJKDLmocKvmrYEeh4cxqoaiA
	 Zvc2h4hH2nSM2HD/vJc/PxdGMhLIVhTIfW6D0fDcqZZrGb1wpk3JHODyDZGoUe4NbRAKA
	 XzmqZ0pEdUAp0UMua0pK8kOfxzXK61Jf6XHrxFnoBE+XXot9ptkX8hiJITylvcB/Rc/FH
	 TuJgxG28CeGPX5SQp+XpzAilgcIZ80i4CL/ok7fn1nVG+YmVWvLAvC5mSLQY332otIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403237;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d92K1Hx/1lOoj4ZpGm7G/0RmWQJeikm5uwHou8t7s6A=;
	b=TZPJbWoOa3TSz2eiRpjIN19S523/edabCcAQ9zixC3piTas2NJtZSZKe01kBtFQyV1T5
	 jA3BKxXU60HveeRVLSt6kBCMiTJQO/7ndG2TyNOFB6raHSo1ebm7sWWQsymVsynGKwNFo
	 n9a8wwECyK0Q5pc6KnvGaoNss0NFwBCTeuvUQJl/uhQBCzw2+vG+XgwTV1hNLjJ+/8rou
	 f/mclnyWlh59e/njaTe2mE183WLXmnlTtoremCTl+pieP5DOpaFN4u/fqSVSyXC/G/fnB
	 cXZ7/B7H6I6DiFiC1Zy5FSUUaYB/nGcrEkVSxGwV8m2X1FHhZJ71JqrdSaUcB1FUtBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHdo7rK0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E04606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHdo7rK0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BDA1F01568;
	Wed, 16 Dec 2026 06:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797403237;
	bh=d92K1Hx/1lOoj4ZpGm7G/0RmWQJeikm5uwHou8t7s6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fHdo7rK0T/I39iJTVqSiHRmaGHMBBwZPKT4Tz1m3cP36Hhp7LnB25qpnJ1md2wdRz
	 HjivLvIm54xO7QvU7ZHG6ScOsMemdqqn9dCnubDZGSh+qolp2zM6gMtNTzpkHyq3PY
	 h/QttekAjKNw8VxorxGsiSe5NIuhQii8G+FXcS85UDNE8TzCIPEvnw2S+6YoSRNy6H
	 eut3+1FDaciXLBo3dKlj94AoZ7ts8KNMrmQMVI2iG5qNTEtAwwVJT0FwWWxXrKyHfz
	 e7srrmfqbiq/4mr6+E2jc46wAOTLWde0XHxdeJ0g6jMBwrb0+0OhAymj3KB/+3I3dZ
	 T9BWhKga8VB4Q==
Message-ID: <sashiko-outbox-272329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v19 6/6] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215064004.2133749-7-kyle.switch@motor-comm.com>
References: <20261215064004.2133749-1-kyle.switch@motor-comm.com>
 <20261215064004.2133749-7-kyle.switch@motor-comm.com>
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
Date: Wed, 16 Dec 2026 06:40:36 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] net: dsa: yt922x_dsa_port_change_mtu() rejects standard and
  raised MTUs
- [Medium] net: dsa: yt922x_dsa_port_change_mtu() clobbers global MTU
  registers
- [Medium] net: dsa: yt922x_port_up() unconditionally enables FC_AN and
  LINK_AN
- [Medium] net: dsa: yt922x_port_up()/down() trigger W1C FORCE_OP via
  RMW
- [Medium] net: dsa: motorcomm: yt922x_pcs_get_state() ignores USXGMII
  an_complete
- [Low] net: dsa: yt922x_dsa_teardown() unregisters unregistered devlink
  resources
- [Low] net: dsa: motorcomm: commit message contradicts diff ops and PCS
  modes
- [Low] net: dsa: motorcomm: missing reg_lock unlock on error in
  yt922x_pcs_config()
--

commit a0b8450e03332149e6d559f962528bc0670169ac
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: Add support for Motorcomm YT922x

This commit adds DSA switch and PCS support for the Motorcomm YT9224
switch to the motorcomm driver, along with shared speed and chip
detection updates.

> New functionality:
> - Add four dsa_switch_ops for the YT9224.
> - Implement a full phylink_mac_ops set (mac_config, mac_link_up,
>   mac_link_down, mac_select_pcs).
> - Add a new PCS driver in pcs-922x.c supporting SGMII, 1000BASE-X,
>   2500BASE-X and USXGMII.

[Severity: Low]
Does the commit message match the diff here?  yt922x_dsa_switch_ops
populates seven callbacks rather than four (also adding .port_max_mtu,
.port_change_mtu, and .teardown), and both pcs-922x.c and chip.c also
implement PHY_INTERFACE_MODE_100BASEX.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm=
/chip.c
> index 5a811b53ad0a1..c4f928748cda1 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -2692,6 +2711,539 @@ static const struct dsa_switch_ops yt921x_dsa_swi=
tch_ops =3D {
>  	.setup			=3D yt921x_dsa_setup,
>  };
> =20
> +static int yt922x_port_down(struct yt921x_priv *priv, int port)
> +{
> +	u32 mask;
> +	int res;
> +
> +	/* mac force down */
> +	mask =3D YT922X_PORT_LINK | YT922X_PORT_RX_MAC_EN |
> +	YT922X_PORT_TX_MAC_EN | YT922X_PORT_LINK_AN;
> +	res =3D yt921x_reg_clear_bits(priv, YT922X_PORTn_CTRL(port), mask);
> +	if (res)
> +		return res;
> +	/*
> +	 * Need force op to make soft configuration effective
> +	 * FORCE_OP is write-1-to-clear (W1C)
> +	 */
> +	mask =3D YT922X_PORT_FORCE_OP;
> +	res =3D yt921x_reg_set_bits(priv, YT922X_PORTn_CTRL(port), mask);
> +	if (res)
> +		return res;
> +
> +	return 0;
> +}

[Severity: Medium]
Can yt921x_reg_set_bits() skip the write to YT922X_PORT_FORCE_OP here and
in yt922x_port_up()?

yt921x_reg_set_bits() calls yt921x_reg_update_bits(), which reads the
register and skips yt921x_reg_write() when the value is unchanged.  If
this W1C bit reads back as 1, the strobe write is elided and the port
configuration will not take effect; the preceding RMW also omits
YT922X_PORT_FORCE_OP from its mask, so a read-back 1 would be written
back prematurely during the config update.  Issuing an explicit
yt921x_reg_write() avoids RMW write elision.

[ ... ]

> +	/*
> +	 * Self-negotiation: the LINK/AN bits in ctrl are set based to inband.
> +	 * Forced mode: set LINK, keep the AN bit at 0 and clear it via the mask
> +	 */
> +	if (pp->serdes && pp->inband) {
> +		ctrl |=3D YT922X_PORT_FC_AN | YT922X_PORT_LINK_AN;
> +	} else {
> +		ctrl |=3D YT922X_PORT_LINK;
> +		mask |=3D YT922X_PORT_FC_AN | YT922X_PORT_LINK_AN;
> +	}

[Severity: Medium]
As reported by Jakub Kicinski on v17 [1], should YT922X_PORT_FC_AN and
YT922X_PORT_LINK_AN depend on more than pp->inband?

yt922x_pcs_config() sets pp->inband from neg_mode &
PHYLINK_PCS_NEG_INBAND, which is true for both
PHYLINK_PCS_NEG_INBAND_ENABLED and PHYLINK_PCS_NEG_INBAND_DISABLED, and
ignores permit_pause_to_mac.  Enabling FC_AN unconditionally overrides
manual pause settings (ethtool -A) and breaks SGMII/USXGMII pause
resolution; for PHYLINK_PCS_NEG_INBAND_DISABLED, BMCR_ANENABLE is cleared
while FC_AN and LINK_AN are still enabled and YT922X_PORT_LINK is
omitted.  In pcs-921x.c, yt921x_serdes_config() gates pause
autonegotiation on neg_mode =3D=3D PHYLINK_PCS_NEG_INBAND_ENABLED,
permit_pause_to_mac, and interface !=3D PHY_INTERFACE_MODE_SGMII.

[ ... ]

> +static int yt922x_dsa_port_change_mtu(struct dsa_switch *ds, int port,
> +				      int new_mtu)
> +{
> +	struct yt921x_priv *priv =3D dsa_to_yt921x_priv(ds);
> +	struct dsa_port *dp =3D dsa_to_port(ds, port);
> +	int frame_size;
> +	int index =3D 0;
> +	int data =3D 0;
> +	int res;
> +
> +	frame_size =3D new_mtu + ETH_HLEN + ETH_FCS_LEN;
> +	if (dsa_port_is_cpu(dp))
> +		frame_size +=3D YT921X_TAG_LEN;
> +
> +	/*
> +	 * The final frame_size only supports multiples of 1024,
> +	 * and larger than 2048.
> +	 */
> +	if ((frame_size % 1024) !=3D 0 || frame_size < 2048)
> +		return -EINVAL;

[Severity: High]
Does this alignment check break default 1500-byte MTU setup and prevent
every MTU increase from succeeding?

During probe, dsa_user_create() calls dsa_user_change_mtu() with
ETH_DATA_LEN (1500), which passes frame_size 1526 on the CPU port and
fails with -EINVAL; DSA then rolls the conduit MTU back to 1500, dropping
full-size tagged frames.  At runtime, dsa_user_change_mtu() calls
port_change_mtu() with the same new_mtu on both the CPU port
(new_mtu + 26) and the user port (new_mtu + 18), which differ by 8 and
can never both be multiples of 1024, so no MTU increase (including
port_max_mtu =3D 9190) can succeed.  Rounding frame_size up to at least
2048 and to a 1024-byte multiple for the XGMAC watchdog register would
allow valid MTUs to work.

> +	mutex_lock(&priv->reg_lock);
> +	res =3D yt921x_reg_update_bits(priv,
> +				     YT922X_JUMBO_CTRL_REG,
> +				     YT922X_JUMBO_SIZE_M,
> +				     YT922X_JUMBO_SIZE(frame_size));
> +	if (res)
> +		goto out;
> +
> +	if (port =3D=3D YT922X_SDS0 || port =3D=3D YT922X_SDS1) {
> +		if (port =3D=3D YT922X_SDS1)
> +			index =3D 1;
> +
> +		/* bit4: means the configuration has taken effect */
> +		data =3D ((frame_size / 1024) - 2) | (1 << 4);
> +		res =3D yt921x_reg_update_bits(priv,
> +					     YT922X_XGMAC_WATCHDOG_REG(index),
> +					     YT922X_XGMAC_WDOG_M,
> +					     YT922X_XGMAC_WDOG(data));
> +	} else {
> +		res =3D yt921x_reg_update_bits(priv,
> +					     YT922X_GAC_GLOBAL_REG,
> +					     YT922X_GMAC_GLOBAL_M,
> +					     YT922X_GMAC_GLOBAL(frame_size));
> +	}

[Severity: Medium]
Can a per-port MTU change clobber the global frame-size registers for
other ports?

dsa_user_change_mtu() calls port_change_mtu() for the CPU port first
(including the 8-byte tag) and then for the user port (without the tag),
so the user-port call immediately overwrites YT922X_JUMBO_CTRL_REG (and
YT922X_GAC_GLOBAL_REG if the CPU port is a GMAC port) with a smaller
frame_size, and lowering any port's MTU shrinks the limit for higher-MTU
ports.  Tracking per-port frame sizes and programming the global
registers with the maximum across ports would avoid silent packet drops.

[ ... ]

> +static void yt922x_dsa_teardown(struct dsa_switch *ds)
> +{
> +	struct yt921x_priv *priv =3D dsa_to_yt921x_priv(ds);
> +
> +	dsa_devlink_resources_unregister(ds);
> +
> +	if (priv->mbus_int)
> +		yt921x_mbus_int_cleanup(priv);
> +}

[Severity: Low]
Is dsa_devlink_resources_unregister() needed here?  yt922x_dsa_setup()
never registers any devlink resources, so this teardown call is unpaired.

> diff --git a/drivers/net/dsa/motorcomm/pcs-922x.c b/drivers/net/dsa/motor=
comm/pcs-922x.c
> new file mode 100644
> index 0000000000000..74994fd02ec70
> --- /dev/null
> +++ b/drivers/net/dsa/motorcomm/pcs-922x.c
> @@ -0,0 +1,304 @@

[ ... ]

> +	case PHY_INTERFACE_MODE_USXGMII:
> +		res =3D yt921x_intif_read(priv, addr, YT922X_PCS_LINK_CTRL,
> +					&link_ctrl);
> +		if (res)
> +			goto err;
> +		state->link =3D FIELD_GET(YT922X_PCS_LINK_STATUS, link_ctrl);
> +		state->an_complete =3D FIELD_GET(YT922X_PCS_AN_COMPLETE,
> +					       link_ctrl);
> +		res =3D yt921x_intif_read(priv, addr, MII_LPA, &lp);
> +		if (res)
> +			goto err;
> +		if (state->link)
> +			phylink_decode_usxgmii_word(state, lp);
> +		break;

[Severity: Medium]
Can yt922x_pcs_get_state() report a USXGMII link up at 10 Mbps
half-duplex before in-band autonegotiation finishes?

phylink_decode_usxgmii_word() does not check MDIO_USXGMII_LINK and
decodes a zero MII_LPA word as SPEED_10 and DUPLEX_HALF while leaving
state->link set.  If YT922X_PCS_LINK_STATUS is polled high while
YT922X_PCS_AN_COMPLETE is still 0, phylink_resolve() brings the link up
immediately and will not re-invoke phylink_link_up() once state->link
stays true, leaving the MAC stuck at 10 Mbps half-duplex.

[ ... ]

> +	mutex_lock(&priv->reg_lock);

[ ... ]

> +	addr =3D yt922x_sds_phyaddr_get
> +		(priv, port, YT922X_PHY_REG_TYPE_MII);
> +	if (addr < 0)
> +		return addr;

[Severity: Low]
Does this error return leave priv->reg_lock held?

Although currently unreachable because the earlier
yt922x_sds_phyaddr_get() checks the same serdes_mask before locking,
returning directly here bypasses mutex_unlock(&priv->reg_lock) and
creates a latent deadlock if yt922x_sds_phyaddr_get() later validates
reg_type.  Setting res =3D addr and jumping to err (or resolving the MII
address before locking) keeps the lock balanced.

[1] https://lore.kernel.org/r/20261110232653.2437215-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215064004.2133=
749-1-kyle.switch@motor-comm.com?part=3D6
