Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042841;
	b=xjNW2byWhIGHvASSNQGKo4ceIIjCQddMUB/UrGBT9c9/ZNgA4Lah9Th2s4vxwZhfJnmc
	 CPNVOStYCSyYorqr32KnOX4xKtl9Dk1+Js1XQTDFpSYrgZFIzSSCeS4m7UyqRzlZaz6dp
	 SjKVeJyhP2P/1UyREZRenHcV046vVA3h0PpWK3E2IPbKjc0PgjfamJCnX+9PC+xhr1o1E
	 TXjofkL3JTjEZTn98qHkbYPOSNJKSLhnd7NCxskvxlGdveeTdx2DmWz3AGr/uQT2j/BNp
	 u1SR/b0OFlECzW+7+BefAYbr63pDmcYshmTmB4bTLep/YfULrJIC3XzK5fBJFvkSh9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/vmT9cFaYw64swzp8ptAd9ZC/My8n3UAfYhJFX8rD8I=;
	b=oSoTn3WEjuXwxX/R3NhgR9FpMQLjuifwjKxiufP5Zeg3bacxFOZdKHelhfGXO997KooR
	 bg1YYeT3UlzpgP3DFJ0xKwiFSXElDQ/B0LRhj/CE0FV7IGl6SlrjSGi0+p2k876skQm7Y
	 i+UwCuoezie5pHQIaa7SnvFmDO9u+6Dnhpp9jETil6Bn12m0oHmTHkw0DUdMc6HfXKGq9
	 SQ249nCXRrzY1emIBSIEzwUnJoJSzXeE2JJ6cyywBJ1XvboNjxmWvIiBtuD4tgKJ6hSCO
	 UZ3Th3STBcPbD09P0KnrV/gpO19EePoR8MIGRW1f/qgAOOQKJMuYjySgFZw8+/VbD9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSHlZk7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAE3606A68E
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSHlZk7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 915A61F000DA;
	Wed, 23 Dec 2026 16:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042840;
	bh=/vmT9cFaYw64swzp8ptAd9ZC/My8n3UAfYhJFX8rD8I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aSHlZk7MxVeYuIQVOBB5DmIfvGxYTEh/ITPYoukoE0H7FYBN3nMwllTa0O6dpNWuj
	 lZw1L3201mIZZwZqqTZaoI4P6AIs2xNx5PW3FxP5oF8QPZIQ9wi5nDKpN5HTNnIfjS
	 oCXrec6fMES4Q+9Q41J0D6BTZghlv/0zhq80tx4J0KBKXh4j5tS8MZ2cJKl8uY0Fl6
	 73WtvZBrgUu1P28QTnV8QiCGevOddgvVQgoldglZWQ73S/VrPzz+R3+4OLMWRPcLeI
	 C9ZANBFAwFTrX/b1jtG5z4DirI/hNVLFombxxH3j+WdgYCWBctm2mXVweoiV+4DtZ6
	 c8oMQ3qqRkTxg==
Message-ID: <sashiko-outbox-286376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 06/15] net: phylink: add capabilities
 helpers and track modified advertising
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-6-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-6-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:40 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: phylink: unresolved merge conflict markers in
  phylink_major_config()
- [High] net: phylink: wrong PCS cleared in phylink_detach_pcss()
  causing UAF
- [Medium] net: phylink: phylink_ethtool_ksettings_get() reports stale
  MLO_AN_PHY config
- [Medium] net: phylink: phylink_ethtool_ksettings_set() clobbers
  advertising tracking
- [Low] net: phylink: stale lp_advertising mode bits in fixed-link
  capability update
- [Low] net: phylink: 100BASE-X SFP removal breaks
  phylink_update_capabilities()
- [Low] net: phylink: stale sfp_interfaces on phylink_add_sfp_mod_port()
  failure
--

commit fae6f36743842a1d69396abb74ba79de7d435fa5
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: add capabilities helpers and track modified advertising

This commit factors out fixed-link, in-band, PHY, and SFP capability
calculations into phylink_update_capabilities() and adds advertising and
user_disabled_advertising masks to struct phylink to preserve user
restrictions across PCS changes.  It also updates phy_set_asym_pause() to
take phydev->lock and keep pause settings in phydev->adv_old.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 7aa980a05b0a2..679f77ad73dc2 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -825,12 +828,310 @@ static void phylink_fill_fixedlink_supported(unsig=
ned long *supported)
>  	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT, supported);
>  }
> =20
> +static int phylink_parse_fixedlink_capabilities(struct phylink *pl,
> +						unsigned long *supported,
> +						struct phylink_link_state *config)
> +{

[ ... ]

> +	phylink_set(supported, MII);
> +	linkmode_or(supported, supported, match);
> +	linkmode_or(config->lp_advertising, config->lp_advertising, match);
> +	linkmode_and(config->advertising, config->advertising,
> +		     supported);
> +
> +	return 0;
> +}

[Severity: Low]
Does phylink_parse_fixedlink_capabilities() retain stale link-mode bits in
config->lp_advertising across revalidations?

Because match is ORed into config->lp_advertising without first masking it
down to Pause and Asym_Pause, a later revalidation with a PCS that matches a
different mode for the same speed and duplex (for example 1000baseX_Full
instead of 1000baseT_Full) accumulates both modes.  If fixed-link
revalidation fails and jumps to clear: in phylink_update_capabilities(),
pl->supported, pl->advertising, and config->advertising are zeroed while
stale mode bits remain in config->lp_advertising for phylink_get_fixed_stat=
e()
to report.

> +
> +static int phylink_parse_inband_capabilities(struct phylink *pl,
> +					     unsigned long *supported,
> +					     struct phylink_link_state *config)
> +{

[ ... ]

> +	switch (config->interface) {
> +	case PHY_INTERFACE_MODE_SGMII:

[ ... ]

> +	default:
> +		phylink_err(pl,
> +			    "incorrect link mode %s for in-band status\n",
> +			    phy_modes(config->interface));
> +		return -EINVAL;
> +	}

[Severity: Low]
Can removing a 100BASE-X optical SFP from an MLO_AN_INBAND port cause a
subsequent phylink_update_capabilities() call to fail with -EINVAL?

Inserting a 100BASE-FX/LX module sets pl->link_config.interface to
PHY_INTERFACE_MODE_100BASEX, and phylink_sfp_module_remove() clears
pl->sfp_module_interfaces while leaving pl->link_config.interface set to
PHY_INTERFACE_MODE_100BASEX.  A later phylink_update_capabilities() call
(for example from phylink_update_mac_pause_capabilities()) then skips the S=
FP
branch and calls phylink_parse_inband_capabilities(), which does not handle
PHY_INTERFACE_MODE_100BASEX, logs an error, and zeroes pl->supported,
pl->advertising, and config->advertising.

[ ... ]

[Severity: High]
Are unresolved merge conflict markers still present in phylink_major_config=
()
at this commit?

drivers/net/phy/phylink.c:phylink_major_config() {
	...
	if (pcs_changed) {
		phylink_pcs_disable(pl->pcs);

<<<<<<< HEAD
		phylink_pcs_clear_phylink(pl, pl->pcs);
=3D=3D=3D=3D=3D=3D=3D
		if (pl->mac_ops->mac_select_pcs) {
			if (pl->pcs)
				phylink_pcs_clear_phylink(pl, pl->pcs);
>>>>>>> e07bb608bd4e (net: phylink: introduce internal phylink PCS handling)

			if (pcs)
				rcu_assign_pointer(pcs->phylink, pl);
		}
	...
}

These markers were introduced by commit "net: phylink: introduce internal
phylink PCS handling" and are removed later in the series by commit "net:
phylink: support PCS provider release", which breaks compilation and git
bisect across the intermediate patches.

[ ... ]

[Severity: High]
Does phylink_detach_pcss() pass pl->pcs instead of the loop iterator pcs to
phylink_pcs_clear_phylink()?

drivers/net/phy/phylink.c:phylink_detach_pcss() {
	...
	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
		phylink_pcs_clear_phylink(pl, pl->pcs);
		list_del(&pcs->list);
	}
	...
}

This bug was introduced earlier in the series by commit "net: phylink:
introduce internal phylink PCS handling".  On phylink_destroy() or a
phylink_create() error unwind, every non-active PCS in pl->pcs_list is
unlinked without clearing pcs->phylink before kfree(pl), causing a
use-after-free if phylink_pcs_change() later dereferences pcs->phylink and
preventing the PCS from being re-attached in phylink_add_pcs().

[ ... ]

> @@ -3427,6 +3624,17 @@ int phylink_ethtool_ksettings_get(struct phylink *=
pl,
>  	linkmode_copy(kset->link_modes.supported, pl->supported);
> =20
>  	switch (pl->act_link_an_mode) {
> +	case MLO_AN_PHY:
> +		if (!pl->phydev) {
> +			/* Use the saved configuration before the MAC/PCS has
> +			 * been configured.
> +			 */
> +			mutex_lock(&pl->state_mutex);
> +			phylink_get_ksettings(&pl->link_config, kset);
> +			mutex_unlock(&pl->state_mutex);
> +		}
> +		break;
> +
>  	case MLO_AN_FIXED:

[Severity: Medium]
Does this new MLO_AN_PHY fallback cause phylink_ethtool_ksettings_get() to
report bogus or stale settings when no PHY is attached?

Because MLO_AN_PHY is zero, pl->act_link_an_mode starts in this state until
phylink_start() runs, and remains there for PHY-mode links.  Before a PHY
attaches (or on an empty SFP cage), this now reports all generic MAC/PCS
modes and AUTONEG_ENABLE populated by phylink_create(), and after
phylink_disconnect_phy() clears pl->phydev without clearing
pl->link_config.advertising, it reports the disconnected PHY's stale
advertisement.

On an unstarted MLO_AN_FIXED link, this branch also reports static
pl->link_config directly instead of calling phylink_get_fixed_state().  This
UAPI behavior change is not mentioned in the commit message.

[ ... ]

> @@ -3621,6 +3829,25 @@ int phylink_ethtool_ksettings_set(struct phylink *=
pl,
>  		return -EINVAL;
> =20
>  	mutex_lock(&pl->state_mutex);
> +	if (pl->sfp_bus && pl->link_config.interface !=3D config.interface) {
> +		struct phylink_link_state state =3D config;
> +
> +		/* Cache the full advertisement of the new interface. */
> +		linkmode_copy(state.advertising, support);
> +		phylink_sfp_update_capabilities(pl->sfp_interfaces, support,
> +						&state, config.interface);
> +		linkmode_copy(pl->advertising, state.advertising);
> +	}
> +
> +	/* An unchanged mask can be inherited from the old interface. */
> +	if (!linkmode_equal(advertising, pl->link_config.advertising))
> +		phylink_update_user_disabled_advertising(pl, advertising);

[Severity: Medium]
Does overwriting pl->advertising before calling
phylink_update_user_disabled_advertising() break tracking of user-disabled
modes?

phylink_update_user_disabled_advertising() only adds bits that are set in
pl->advertising and absent from advertising.  When switching a multi-rate
optical SFP from a preferred interface (such as 2500BASE-X) to 1000BASE-X,
pl->advertising already holds only the 1000BASE-X modes when the helper run=
s,
so 2500baseX_Full is never recorded in pl->user_disabled_advertising and a
subsequent phylink_choose_sfp_interface() reverts back to 2500BASE-X.

When kset->base.autoneg =3D=3D AUTONEG_DISABLE and advertising is empty or
differs from pl->link_config.advertising, calling
phylink_update_user_disabled_advertising() also marks active or newly
selected modes in pl->advertising as disabled, causing later
phylink_update_capabilities() calls to strip them and
phylink_choose_sfp_interface() to skip the interface.

[ ... ]

> @@ -4393,21 +4665,20 @@ static int phylink_sfp_module_start(void *upstrea=
m)
>  	if (ret)
>  		return ret;
> =20
> -	/* If the module may have a PHY but we didn't detect one we
> -	 * need to configure the MAC here.
> -	 */
> +	/* Configure the MAC for optical mode when PHY probing finds no PHY. */
>  	if (!pl->sfp_may_have_phy)
>  		return 0;
> =20
>  	ret =3D phylink_sfp_config_optical(pl);
> -	if (ret)
> -		goto del_mod_port;
> -
> -	return 0;
> +	if (!ret)
> +		return 0;
> =20
> -del_mod_port:
>  	phylink_del_sfp_mod_port(pl);
> =20
> +	mutex_lock(&pl->state_mutex);
> +	phylink_sfp_clear_capabilities(pl);
> +	mutex_unlock(&pl->state_mutex);
> +
>  	return ret;

[Severity: Low]
Does the early return on phylink_add_sfp_mod_port() failure leave unfiltered
caps->interfaces in pl->sfp_interfaces?

For a module with caps->may_have_phy set and no detected PHY,
phylink_sfp_module_insert() copies the raw caps->interfaces into
pl->sfp_interfaces.  If phylink_add_sfp_mod_port() fails,
phylink_sfp_clear_capabilities() is skipped, leaving those unvalidated
interfaces visible to later phylink_ethtool_ksettings_set() calls while the
SFP state machine sits in SFP_S_FAIL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D6
