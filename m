Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827081;
	b=HLuCcqx/aI26Juhf/RxoChNZs4ll58hzp/Q8KNzYXhNcYUl/uCJ278n0/7GdZIVNnDUM
	 IXFCgtfmE6qvDZreLPnqDFWXYIE9csRkm8Gpc2D2onCiIPlu10wK0h7xCB15kWZ2Dz1J9
	 lgfeiihBziJKOIReHAXjkY0TDDncTXJemTT6uWvo3rdEV8mEAN5G5PW4uqkr4aPPOijQi
	 SIanDa4jNIBzEp7C5KwDEKZfOl4xi1IDDtVrLSmUE3MWTEcgghOlT9RTn1bA0EJCzmOsK
	 6o1IS2M36TbPB38DNjjGTwCNNwwEuh+3lj/jAxHtLrP7kkNGN+raoG+6cus9nwM4Zvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ig4tvs/bVZadXvFQmQcDFRx1hJZ1Rw5E5pUSnVIp3EM=;
	b=psuqMJESWy17zRlmzYLesPSs5B4TpoSpTCYNcXJRBw6hTCXmRXJRCpicAk72K7CV3Lg+
	 oeec5asnsfUEiqTzD+GkxmnWGLxpud1/Hyt03a5vwFsOpc1L0I1l+ExPwNi9n+eFNjB0h
	 dTCInW2Hhaj9+l3/VDbuPuMpAGtgrW5vZ33Q7xX+mTTw4Iib+FwKEeZDOjsmJrX7qBaoG
	 AwscpNGn0sXpSCAMxYhlzOc3rejUF9v2ChdqpJDl0N2zpvbPecs9QM80B3GT6GCjm1x3U
	 4O1ca+B4AqmB4kmc5aknuads6Hih+MXPw6ib0Yx0TGQ9Kroi67ydc6Qgg/ySwCobCjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AIlyz8c/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69964606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIlyz8c/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36321F0092B;
	Wed,  9 Dec 2026 14:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827081;
	bh=ig4tvs/bVZadXvFQmQcDFRx1hJZ1Rw5E5pUSnVIp3EM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AIlyz8c/d4UOyJrOFzrpmMaVp1mojWt1KcBi0vjkXdGCK96AloJWniMfiBjAZjbPd
	 3lf509DJi2frbYIvGu4ipg4oMAs+iuatPWGGFGCdftz6ZfeRSeWMbb4NCEEa/n8QCS
	 BOAinZEOJdLWQhPlIEYutO0dY1JNsAhcnMcIiq2RiK0TQwYTMr5cx16u5S19x48Vor
	 EfjeHJlGoglSTJBBVAvRziXWW2hMOk31hSWNl488Xr8y039Dx+t9C1Ctqt2A7IbU3f
	 ptlOV6HEVg+kjvNOzNrkleUpEtdbVoMvqP5U2m93PbzW+p/3ZhnIm+AzAnw4xFa9FT
	 Z604Ymkcy1spg==
Message-ID: <sashiko-outbox-258938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 08/15] net: phylink: support PCS provider
 release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-9-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-9-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:38:00 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] net: phylink: stale PHY advertising and missing renegotiation
  on PCS removal
- [Medium] net: phylink: phylink_del_pcs() skips link down during MAC
  WoL suspend
- [Medium] net: phylink: stale Autoneg in pl->supported after optical
  SFP PCS removal
- [Medium] net: phylink: phylink_resolve() re-arms link_poll while
  stopped causing UAF
- [Medium] net: phylink: synchronize_rcu() under rtnl_lock() causes O(N)
  teardown stalls
- [Low] net: phylink: data race on pl->pcs_state in
  pcs_provider_notify()
- [Low] net: phylink: stale pl->mod_port->supported after optical SFP
  PCS removal
--

commit 3bea85943112eda83d34463fa5a3a98e45a3cdff
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: support PCS provider release

This patch adds a blocking notifier chain for fwnode PCS provider
removal so phylink instances can synchronously detach departing PCS
instances, rebuild supported interfaces and capabilities, and trigger a
reconfiguration.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index f0e2fa454fa92..06a199b3d343d 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -1081,18 +1090,31 @@ static int phylink_update_capabilities(struct phy=
link *pl,
>  		linkmode_copy(state.advertising, pl->sfp_support);
>  		ret =3D __phylink_validate_mask(pl, NULL, supported, &state,
>  					      pl->sfp_interfaces);
> -		if (ret)
> +		if (ret) {
> +			/* No SFP modes remain usable with the current interfaces */
> +			phy_interface_zero(pl->sfp_interfaces);
>  			goto clear;
> -
> -		phylink_sfp_update_capabilities(pl->sfp_interfaces, supported,
> -						&state, state.interface);
> +		}
> =20
>  		/*
>  		 * Keep alternate modes available for interface selection, but
>  		 * only advertise modes that the current interface can use.
>  		 */
> -		linkmode_copy(active_supported, pl->sfp_support);
> -		ret =3D __phylink_validate(pl, active_supported, &state);
> +		if (test_bit(state.interface, pl->sfp_interfaces)) {
> +			linkmode_copy(active_supported, pl->sfp_support);
> +			ret =3D __phylink_validate(pl, active_supported, &state);
> +			if (ret)
> +				__clear_bit(state.interface, pl->sfp_interfaces);
> +		} else {
> +			ret =3D -ENODEV;
> +		}
> +		if (ret) {
> +			linkmode_copy(pl->supported, supported);
> +			goto clear_advertising;
> +		}
> +
> +		phylink_sfp_update_capabilities(pl->sfp_interfaces, supported,
> +						&state, state.interface);
>  		goto apply;
>  	}

[Severity: Medium]
Does jumping to clear_advertising here leave ETHTOOL_LINK_MODE_Autoneg_BIT
set in pl->supported when only an INBAND_NONE SFP interface remains?

For a dual-rate optical SFP supporting 1000BASE-X and 10GBASE-R, removing
the active 1000BASE-X PCS leaves pl->sfp_interfaces with only 10GBASE-R.
Because __phylink_validate_mask() sets Autoneg in supported and this path
skips phylink_sfp_update_capabilities(), Autoneg stays set in
pl->supported even after switching to 10GBASE-R via
phylink_ethtool_ksettings_set(), which only updates a local support copy
and pl->advertising.

[ ... ]

> @@ -2480,6 +2523,42 @@ void phylink_update_mac_pause_capabilities(struct =
phylink *pl, unsigned long mac
>  }
>  EXPORT_SYMBOL_GPL(phylink_update_mac_pause_capabilities);
> =20
> +static void phylink_del_pcs(struct phylink *pl, struct phylink_pcs *pcs)
> +{
> +	ASSERT_RTNL();
> +
> +	lockdep_assert_held(&pl->state_mutex);
> +
> +	/*
> +	 * Check if we are removing the PCS currently
> +	 * in use by this phylink instance. If this is the case,
> +	 * tear down the link, force phylink resolve to reconfigure the
> +	 * interface mode, disable the current PCS and set the
> +	 * phylink PCS to NULL.
> +	 */
> +	if (pl->pcs =3D=3D pcs) {
> +		if (pl->old_link_state) {
> +			phylink_link_down(pl);
> +			pl->old_link_state =3D false;
> +		}
> +		if (pl->cfg_link_an_mode =3D=3D MLO_AN_INBAND)
> +			timer_delete_sync(&pl->link_poll);
> +
> +		if (pl->pcs_state !=3D PCS_STATE_DOWN)
> +			phylink_pcs_disable(pl->pcs);
> +
> +		if (!pl->phylink_disable_state)
> +			pl->force_major_config =3D true;
> +
> +		WRITE_ONCE(pl->pcs, NULL);
> +	}

[Severity: Medium]
Can removing the active PCS during a MAC Wake-on-Lan suspend skip
phylink_link_down() and leave the MAC link and PCS EEE active?

When phylink_suspend() suspends with MAC WoL enabled and the link up, it
records pl->suspend_link_up =3D true and clears pl->old_link_state while
leaving the MAC link, LPI, and PCS running until resume.  If the active
PCS is removed while suspended, phylink_del_pcs() disables and clears
pl->pcs without calling phylink_link_down(), so phylink_pcs_disable_eee()
is never called on the departing PCS and phylink_resume() later calls
phylink_link_down() with pl->pcs already NULL.

[ ... ]

> @@ -2511,14 +2590,247 @@ static void phylink_parse_supported_interfaces(s=
truct phylink *pl)
>  				 pl->supported_interfaces,
>  				 pcs_interfaces);
>  	}
> +
> +	if (pl->sfp_cage_port)
> +		phylink_update_sfp_cage_port(pl, pl->sfp_cage_port);
> +}

[Severity: Low]
Should phylink_update_sfp_cage_port() also refresh pl->mod_port->supported
when an optical SFP module is active?

phylink_add_sfp_mod_port() derives pl->mod_port->supported from
pl->sfp_cage_port->interfaces when the module starts, so removing a PCS
leaves ETHTOOL_MSG_PORT_GET reporting stale link modes for the module
port.

> +static bool phylink_pcs_changed(struct phylink *pl)
> +{
> +	lockdep_assert_held(&pl->state_mutex);
> +
> +	phylink_parse_supported_interfaces(pl);
> +
> +	/* Defer link mode updates until creation finishes */
> +	if (pl->pcs_state =3D=3D PCS_STATE_INITIALIZING ||
> +	    pl->pcs_state =3D=3D PCS_STATE_INIT_PENDING) {
> +		pl->pcs_state =3D PCS_STATE_INIT_PENDING;
> +		return false;
> +	}
> +
> +	/* Skip forcing a major config if we are disabled */
> +	if (!test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state) &&
> +	    (pl->force_major_config || pl->major_config_failed)) {
> +		pl->force_major_config =3D true;
> +		pl->link_failed =3D true;
> +	}
> +
> +	return true;
> +}

[Severity: Medium]
Can setting pl->force_major_config asynchronously before queuing
pl->resolve cause phylink_resolve() to re-arm pl->link_poll after
phylink_stop() has deleted it, leading to a use-after-free in
phylink_fixed_poll()?

phylink_del_pcs(), phylink_pcs_changed(), and phylink_sfp_link_up() set
pl->force_major_config, release rtnl_lock(), and queue pl->resolve
without flushing.  In phylink_resolve(), the pl->phylink_disable_state
branch does not clear pl->force_major_config, so phylink_major_config()
still runs while PHYLINK_DISABLE_STOPPED is set:

CPU0                              CPU1
pcs_provider_notify()
  phylink_update_pcs()
    pl->force_major_config =3D true
    rtnl_unlock()
                                  phylink_stop()
                                    timer_delete_sync(&pl->link_poll)
                                    phylink_run_resolve_and_disable(...)
                                      phylink_resolve()
                                        phylink_major_config()
                                          phylink_pcs_poll_start()
                                            mod_timer(&pl->link_poll, ...)
                                  phylink_destroy()
                                    kfree(pl)
<softirq>
  phylink_fixed_poll()            <-- use-after-free

For an MLO_AN_INBAND link with a polling replacement PCS,
phylink_major_config() re-arms pl->link_poll after phylink_stop() already
called timer_delete_sync(&pl->link_poll), and phylink_destroy() frees pl
without deleting the timer again.  Skipping phylink_major_config() when
pl->phylink_disable_state is non-zero (and clearing pl->force_major_config
on stop) would prevent this.

[ ... ]

> +	if (rescan) {
> +		rtnl_lock();
> +		mutex_lock(&pl->phydev_mutex);
> +		phydev =3D pl->phydev;
> +		if (phydev)
> +			mutex_lock(&phydev->lock);
> +	}
> +	mutex_lock(&pl->state_mutex);
> +
> +	/* Detach unavailable PCS and clear retained PCS from the array */
> +	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
> +		bool keep =3D false;
> +
> +		for (i =3D 0; i < num_pcs; i++) {
> +			if (pcss[i] !=3D pcs)
> +				continue;
> +
> +			pcss[i] =3D NULL;
> +			keep =3D true;
> +		}
> +		if (keep)
> +			continue;
> +
> +		phylink_del_pcs(pl, pcs);
> +		removed =3D true;
> +	}
> +
> +	/* Wait for readers that obtained phylink through a removed PCS */
> +	if (removed)
> +		synchronize_rcu();

[Severity: Medium]
As reported by Jakub Kicinski on v22 [1], does synchronize_rcu() need to
run while holding rtnl_lock() in phylink_update_pcs() and
phylink_remove_provider_pcs()?

fwnode_pcs_del_provider() invokes pcs_provider_notify() serially for every
subscribed phylink instance under fwnode_pcs_notify_list.rwsem, so a
shared PCS provider serving N ports stalls unrelated RTNL operations
system-wide for N full RCU grace periods and blocks concurrent
phylink_create() and phylink_destroy().  Because phylink_pcs_change() is
the only RCU reader of pcs->phylink and neither pl nor pcs is freed inside
the rtnl_lock() section, synchronize_rcu() can run after releasing
rtnl_lock() or once in fwnode_pcs_del_provider() after the notifier chain
returns.

> +	/* Attach the remaining PCS to this instance */
> +	for (i =3D 0; i < num_pcs; i++)
> +		if (phylink_add_pcs(pl, pcss[i]))
> +			added =3D true;
> +
> +	if (rescan)
> +		ret =3D (added || removed) && phylink_pcs_changed(pl);
> +	else
> +		phylink_parse_supported_interfaces(pl);
> +
> +	if (!rescan || ret)
> +		phylink_update_capabilities(pl, &pl->link_config);

[Severity: Medium]
When a PCS is removed while a PHY is attached, does
phylink_update_capabilities() in phylink_update_pcs() and
phylink_remove_provider_pcs() leave phydev->advertising and
phydev->host_interfaces stale without renegotiating the PHY?

phylink_phy_update_capabilities() updates only pl->supported,
pl->link_config.advertising, and pl->advertising.  If a high-speed PCS
(such as 10GBASE-R or 2500BASE-X) is removed on a multi-rate PHY while
SGMII remains available, the PHY keeps advertising and staying linked on
the removed interface mode, so phylink_resolve() fails
phylink_major_config() with -ENODEV instead of renegotiating to the
remaining interface.  phylink_ethtool_ksettings_get() also ends up
reporting phydev->advertising modes that are no longer in pl->supported.

[ ... ]

> +static int pcs_provider_notify(struct notifier_block *self,
> +			       unsigned long val, void *data)
> +{
> +	struct phylink *pl =3D container_of(self, struct phylink, fwnode_pcs_nb=
);
> +	struct fwnode_pcs_provider *provider =3D data;
> +	bool resolve;
> +	bool skip;
> +	int ret;
> +
> +	if (val !=3D FWNODE_PCS_PROVIDER_DEL)
> +		return NOTIFY_DONE;
> +
> +	mutex_lock(&pl->pcs_list_mutex);
> +	mutex_lock(&pl->state_mutex);
> +	skip =3D pl->pcs_state =3D=3D PCS_STATE_DETACHING ||
> +		 !phylink_has_provider_pcs(pl, provider);
> +	mutex_unlock(&pl->state_mutex);

[Severity: Low]
Is this read of pl->pcs_state a data race with phylink_start() and
phylink_stop()?

pcs_provider_notify() reads pl->pcs_state under pl->pcs_list_mutex and
pl->state_mutex without rtnl_lock(), while phylink_start() and
phylink_stop() write pl->pcs_state under rtnl_lock() alone without holding
either mutex, which will trigger KCSAN when provider removal runs
concurrently with ndo_open() or ndo_stop().

[1] https://lore.kernel.org/r/20261121232649.1365412-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D8
