Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291912;
	b=dkcA70UFyxnBssVRkRu5jMW2mwuDE4tlfuFZTuh3DB5MmKjBr6Eqw/J+5Sv4h+n0ti7+
	 j1W7vDN2Vz0IFVwoMg00qGphH7gSj5XRbRYBy4LTKQu43AzRkof3yBFSCZkaoNDuhxkut
	 yT1JzBxrx8QsnH0yDuSGWfmSfbil65Jf7CgmoBVmFLxe//vSR2SXiMnqhcyuSay21vrgq
	 UQNDSXm6VUCSfaEWdUgFo9baF8REE7VTiFKBJb04ICipWWuq/77XjlgMz+rr1Jj2gLnix
	 SKFQRMaIReIax+2qksdYbi6o6QHBAfQDLyQZ/fWfT1cg0LSyMWzazIodRaejPidYKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HBUlTUwv42oOlOmUIvxp8QuSwfbmy/MeD9dy+Ouvr2w=;
	b=uNdS5RSyUMCtz6B3BY1267YAblXHt36TnuWHABa6WcPE9mb3HwzQCsbXxHrDoUdRuMj4
	 vXO+D+bnox5XyHnP5fk4GyolXxLa0PW3iAI1I18M3VrLHKnhn+ZiyTLKgICWY+WlyAiS0
	 GKgRlcjnr8Jz2qESbutNY2GUgbQiOu+SMk3D4u0liw6dO2Ht5QYC0mJQ8iqiUUbrw14jX
	 5ximjLf0Jz/Kfy07mdtD5GHb/qFvSwIuqLaYzjvo+ikVxT7WSJYA5xlcOdW0JMuUVe4NJ
	 UClyx2z2WJjLh9S5tL4KBKPch+Nnfe+233KV1I8J1toWKlTj2hkBdv3MB3Nvcnk3v+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AGU/vhBE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF0A606A337
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 23:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGU/vhBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF6531F01564;
	Mon, 14 Dec 2026 23:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291912;
	bh=HBUlTUwv42oOlOmUIvxp8QuSwfbmy/MeD9dy+Ouvr2w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AGU/vhBE0TKKizLHdeFhhLoJx77bhMC46TY00jS3eycOYcVSU5/kMW4FnP44a1ju1
	 70idM/AKeFUX5SyHsUG0j2jRK3paU3kYf0Dtb4qcmf0C+gP2Kvof5RZKQsejfKPlw6
	 QnXJ1Gg8bZfjvVTbp8uLDbZ0hgJtZqfgoPbwaGw/gjzKG7QLCRt+U8o93pLm5ACJmD
	 MhVz5T1k97owE2iGUki7z5q2w6gPwX36kHVS8Ru21cuqWfh2Tlyxd1yGEMZQXSpzPx
	 bti/qyGWHn8lbYHZcDyY/A0x4VRuYq7umQpzyuOao/NZDTz/xKNQStodkOs7PODJpc
	 Ne75cfTqvGF6Q==
Message-ID: <sashiko-outbox-269637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v5 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com>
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
Date: Mon, 14 Dec 2026 23:45:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] net: dsa: mt7530: mt7620_setup() leaves stale port isolated
  and pvid state
- [Medium] net: dsa: mt7530: mt7620_mib_update() contends on
  priv->reg_mutex at 50 Hz
- [Medium] net: dsa: mt7530: 50 Hz MIB polling runs while all user ports
  have link down
- [Medium] net: dsa: mt7530: uncleared MT7620_VTIM slots allow duplicate
  VID entries
- [Low] net: dsa: mt7530: NET_DSA_MT7530_MMIO omits imply MT7620_EPHY
--

commit ebe18946fa0cfb9a734c063af84967b8521a29bf
Author: Gleb Pesin <dormancygrace@gmail.com>

net: dsa: mt7530: add the MT7620 integrated switch

This commit adds DSA support for the memory-mapped integrated Ethernet swit=
ch
in the MediaTek MT7620 SoC to the mt7530 driver, including VID-mapped VLAN
entries, software-extended 16/32-bit MIB counter polling, and MT7620-specif=
ic
reset, MDIO, and MTU handling.

Link: https://github.com/openwrt/openwrt/pull/24493

> diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> index 5af8bc1a4dce3..969bfa6687c05 100644
> --- a/drivers/net/dsa/Kconfig
> +++ b/drivers/net/dsa/Kconfig

[ ... ]

> @@ -55,13 +55,12 @@ config NET_DSA_MT7530_MMIO
>  	tristate "MediaTek MT7530 MMIO interface driver"
>  	depends on NET_DSA_MT7530
>  	depends on HAS_IOMEM
> +	select NET_DSA_TAG_MTK_OOB
>  	imply MEDIATEK_GE_SOC_PHY

[Severity: Low]
Should NET_DSA_MT7530_MMIO also imply MT7620_EPHY alongside
MEDIATEK_GE_SOC_PHY?

Without it, kernels enabling NET_DSA_MT7530_MMIO on MT7620 fall back to the
generic PHY driver and miss the BGA/QFN analog tuning in mt7620-ephy.c.
Because MT7620_EPHY depends on SOC_MT7620 || COMPILE_TEST, implying it does
not pull it in on other platforms.

> diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> index 4fab10e89f0fc..fa465939bc7ae 100644
> --- a/drivers/net/dsa/mt7530.c
> +++ b/drivers/net/dsa/mt7530.c

[ ... ]

> +static void mt7620_mib_update(struct mt7530_priv *priv)
> +{
> +	int port;
> +
> +	mutex_lock(&priv->reg_mutex);
> +	mt7620_mib_read_port(priv, 6);
> +	if (++priv->mib_port_intervals =3D=3D MT7620_MIB_PORT_INTERVALS) {
> +		for_each_set_bit(port, &priv->mib_ports, MT7530_NUM_PHYS)
> +			mt7620_mib_read_port(priv, port);
> +		priv->mib_port_intervals =3D 0;
> +	}
> +	mutex_unlock(&priv->reg_mutex);
> +}

[Severity: Medium]
Can taking priv->reg_mutex in mt7620_mib_update() at 50 Hz stall MIB reads
past the 44 ms CPU-port wraparound window?

mt7530_port_fdb_dump() holds priv->reg_mutex across up to 2048 FDB polls and
netlink callbacks, and mt7531_ind_c22_phy_read() holds it across sleeping
MDIO polls during 1 Hz phylib polling.  Stalling past 44 ms silently drops
65536-packet increments on the gigabit CPU port.

Because MMIO regmap reads are already serialized by regmap's spinlock and do
not touch indirect switch state machines, a dedicated mutex for MT7620 MIB
state would avoid contending with slow indirect-register operations.

[ ... ]

> @@ -1429,6 +1632,9 @@ mt7530_port_enable(struct dsa_switch *ds, int port,
> =20
>  	mutex_unlock(&priv->reg_mutex);
> =20
> +	if (priv->info->stats_ops->port_enable && dsa_port_is_user(dp))
> +		priv->info->stats_ops->port_enable(priv, port);
> +
>  	if (priv->id !=3D ID_MT7530 && priv->id !=3D ID_MT7621)
>  		return 0;

[Severity: Medium]
Does starting stats_work in mt7530_port_enable() keep 50 Hz MIB polling
running even when all user ports have link down?

dsa_port_enable_rt() calls port_enable() on admin-up before phylink detects
carrier, so idle routers with admin-up ports and no cables plugged in still
run non-deferrable 20 ms timer wakeups and uncached MMIO reads even though
mt753x_phylink_mac_link_down() has disabled MAC TX and RX.

Gating priv->mib_ports and stats_work on mac_link_up and mac_link_down would
avoid preventing tickless idle sleep when no link is up.

[ ... ]

> @@ -2135,10 +2424,18 @@ mt7530_port_vlan_del(struct dsa_switch *ds, int p=
ort,
>  				   G0_PORT_VID_MASK, G0_PORT_VID_DEF);
>  	}
> =20
> +	if (slot > 0 && slot < priv->info->num_vlan_entries) {
> +		u32 val;
> +
> +		regmap_read(priv->regmap, MT7530_VAWD1, &val);
> +		if (!(val & VLAN_VALID))
> +			priv->vlan_used &=3D ~BIT(slot);
> +	}
> =20
> +out:
>  	mutex_unlock(&priv->reg_mutex);
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
Can freeing a VLAN slot without clearing MT7620_VTIM(slot) leave duplicate
VID entries in hardware?

mt7530_port_vlan_del() clears priv->vlan_used without clearing
MT7620_VTIM(slot), mt7530_port_vlan_add() does the same on error rollback,
and mt7620_setup() only initializes slot 0, leaving slots 1..15 at reset
defaults.  Because mt7620_vlan_prepare() allocates the lowest free slot,
deleting and re-adding VLANs in a different order can place the same 12-bit
VID in both a valid lower slot and an unused higher slot, causing ambiguous
lookups that can drop frames.

Writing reserved VID 0xfff to MT7620_VTIM(slot) on setup, deletion, and
rollback would prevent stale duplicate VIDs.

[ ... ]

> +	for (port =3D 0; port < MT7530_NUM_PORTS; port++) {
> +		priv->ports[port].pm =3D port =3D=3D 6 ?
> +			PCR_MATRIX(dsa_user_ports(ds)) : 0;
> +		regmap_write(priv->regmap, MT753X_PMCR_P(port),
> +			     PMCR_IFG_XMIT(1) | PMCR_MAC_MODE |
> +			     MT7530_FORCE_MODE | PMCR_BACKOFF_EN |
> +			     PMCR_BACKPR_EN);
> +		regmap_update_bits(priv->regmap, MT7530_PCR_P(port),
> +				   PCR_MATRIX_MASK | PCR_PORT_VLAN_MASK,
> +				   port =3D=3D 6 ? PCR_MATRIX(dsa_user_ports(ds)) |
> +				   MT7530_PORT_FALLBACK_MODE : 0);
> +		regmap_set_bits(priv->regmap, MT7530_PSC_P(port), SA_DIS);
> +		regmap_write(priv->regmap, MT7530_PVC_P(port),
> +			     STAG_VPID(ETH_P_8021Q) |
> +			     VLAN_ATTR(MT7530_VLAN_TRANSPARENT) |
> +			     PVC_EG_TAG(MT7530_VLAN_EG_CONSISTENT));
> +		regmap_update_bits(priv->regmap, MT7530_PPBV1_P(port),
> +				   G0_PORT_VID_MASK, 0);
> +	}

[Severity: Medium]
Does mt7620_setup() leave priv->ports[port].isolated and
priv->ports[port].pvid stale across a DSA tree teardown and reprobe?

Neither mt7530_port_bridge_leave() nor DSA core's
dsa_port_clear_brport_flags() resets BR_ISOLATED.  After reprobe on the same
platform device, stale isolated=3Dtrue silently blocks L2 forwarding between
non-isolated bridge ports in mt7530_update_port_member(), and a stale pvid
causes mt7530_port_set_vlan_aware() to program an obsolete PVID and skip
tagged-only frame filtering even though mt7620_setup() reset
MT7530_PPBV1_P(port) to 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-mt7620-dsa=
-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com?part=3D8
