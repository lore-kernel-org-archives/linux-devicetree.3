Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042841;
	b=yXNcbTi/HuEi7UJYIUJVaaAQ1dNcKFN74G2qZz/SwJfuSAoUZ8Le/mroi2ta1fQW3g3A
	 SJfk6VmmCpwYjbML7qCJbVoWlozQ5Gml2HDYNe7jTxE7NnNB4KqO4THz9q78DrQwbRcY5
	 foc1CDYjcC9pPI+PU12MYkHcyRMf75NkDJN+7VFBoHUISVRk/SMl8XmX0uwVQDHyBxZEA
	 n9XpcrpqQAPhyclTm/Vc3+lZCoA8G6eMlcc2NwLI1eqC/N6jhO/MkF97AQSXOFf0TSI5f
	 254N0fsGkuatdl1bxJPz6rEH/Zo2y9ObSfnQqtbGi4Rc8RnM4E4RJ3y+eXrGOFtB3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q3pNn3bTzJanTi8pLcZanAIqhf5GBgpcCsrNRmMRLA8=;
	b=ijJndaFCEYIeAiRHaaJ+zJxjzOJWmPBDKfHXIe+9DmRBWGwhrsdQxsGTyH8fjhlwndB1
	 v8noiEqRNeoHosnrJkCdZ5GSAtqMtQtXCuXkCuY8yXKEEtxAcz5x/jO/QuSRANKa1/SGx
	 w6AY2CNOkTxX25IYPQ4Zgpuq/QnsRbnzH/KGFHqLo7k5f9NaokzIh1Hfwx5atqxuB+wrA
	 7n+et/1mTacA9Qtwc8bZ7278+LQKjDzhagmbN/rbE/vTZ8p7DukPzspVx2oHTGP8tEHT+
	 8Oz6VH+YZoey2kXecvBG0FkK0f+zUzI1hdLa+m5IIdXSykyBMXc95Z4mHdiJwDQjqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai9duJTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA85C606A33E
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ai9duJTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 477451F000D9;
	Wed, 23 Dec 2026 16:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042841;
	bh=Q3pNn3bTzJanTi8pLcZanAIqhf5GBgpcCsrNRmMRLA8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ai9duJTPtrXfAh0SHU2LjlJWsLRVq2eaPrB6GR62OFOyvwjxWXbfmsw4Gx74EqR91
	 Bg4o7T6LEUHrdNZAy2xWymJjn1HSUienGfHT4Zb93ObV3no6NEnBsQVkX+hXj/55eZ
	 fig2GkYu3B4/yKB/O1OlLdQNEVgG2a7smrMCb9ZGnNmBi4QAyZsk/baRiGRQQW3ohW
	 LgT7pSO5hgKe8Qx/jRUCiYxOAfRCRjTr+NpbQFH02GI2cRy+mUS2/04mcTJuR4ABvm
	 gx84MdkzOFMO2obPGMTEylv9EGzKtQR9vBhrQCmIrFFoZezAW10KeZZEHQnATHhqXC
	 LU8ORj8y91ueA==
Message-ID: <sashiko-outbox-286378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 08/15] net: phylink: support PCS provider
 release
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-8-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-8-b8ad23a7bcc1@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] net: phylink: ksettings_set() skips major config during
  PHYLINK_DISABLE_LINK
- [High] net: phylink: phylink_del_pcs() omits RCU grace-period arming
  for rcu_wait()
- [High] net: phylink: phylink_detach_pcss() clears pl->pcs instead of
  list element pcs
- [High] net: phylink: phylink_resolve() busy-loops on missing-PCS
  in-band PHY interface
- [High] net: phylink: botched rebase removes git conflict markers from
  earlier patches
- [Medium] net: phylink: phylink_pcs_finish_init() skips PHY capability
  update
- [Medium] net: phylink: phylink_stop()/start() mutate pcs->phylink in
  internal PCS mode
- [Medium] net: phylink: phylink_bringup_phy() uses phy->supported for
  disabled advert
- [Medium] net: phylink: phylink_update_pcs() loses fill_available_pcs()
  preference order
- [Medium] net: phylink: phylink_pcs_rcu_wait() blocks under rtnl_lock()
  per port
- [Medium] net: phylink: phylink_pcs_update_phy_capabilities() skips PHY
  config_init()
--

commit 10d0a183973cea2ea7f0f12c6436675d27df18e4
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: support PCS provider release

This commit adds a blocking notifier chain for fwnode PCS provider removal
and subscribes phylink instances using internal PCS handling so they detach
removed PCSs, recalculate capabilities, and trigger link reconfiguration.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 679f77ad73dc2..f98ef1e4e4b12 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -1676,13 +1741,8 @@ static void phylink_major_config(struct phylink *p=
l, bool restart,
>  	if (pcs_changed) {
>  		phylink_pcs_disable(pl->pcs);
> =20
> -<<<<<<< HEAD
> -		phylink_pcs_clear_phylink(pl, pl->pcs);
> -=3D=3D=3D=3D=3D=3D=3D
>  		if (pl->mac_ops->mac_select_pcs) {
> -			if (pl->pcs)
> -				phylink_pcs_clear_phylink(pl, pl->pcs);
> ->>>>>>> e07bb608bd4e (net: phylink: introduce internal phylink PCS handl=
ing)
> +			phylink_pcs_clear_phylink(pl, pl->pcs);
> =20
>  			if (pcs)
>  				rcu_assign_pointer(pcs->phylink, pl);

[Severity: High]
Should this conflict resolution be folded back into commit "net: phylink:
introduce internal phylink PCS handling"?  Those unresolved merge conflict
markers break compilation and git bisect across the preceding patches in the
series.

[ ... ]

> @@ -2112,8 +2178,12 @@ static void phylink_resolve(struct work_struct *w)
>  	if (pl->act_link_an_mode !=3D MLO_AN_FIXED)
>  		phylink_apply_manual_flow(pl, &link_state);
> =20
> -	if ((mac_config && link_state.interface !=3D pl->link_config.interface)=
 ||
> -	    (!disabled && pl->force_major_config)) {
> +	if (phy && test_bit(link_state.interface, pl->config->pcs_interfaces) &&
> +	    !test_bit(link_state.interface, pl->supported_interfaces)) {
> +		/* Wait for the PHY to switch away from the missing PCS. */
> +		link_state.link =3D false;
> +	} else if ((mac_config && link_state.interface !=3D pl->link_config.int=
erface) ||
> +		   (!disabled && pl->force_major_config)) {

[Severity: High]
Can this branch busy-loop pl->resolve on system_power_efficient_wq?

In MLO_AN_INBAND with a PHY link up, when pl->phy_state.interface differs
from pl->link_config.interface, phylink_resolve() sets retrigger =3D true
before reaching this check.  Because this branch skips updating
pl->link_config.interface and leaves retrigger set, the end of
phylink_resolve() immediately re-queues &pl->resolve on every pass.

With AUTONEG_DISABLE, phylink_pcs_update_phy_capabilities() never pushes the
PHY back to PHY_UP, so pl->phy_state.link stays true and the kworker spins
indefinitely.  Clearing retrigger =3D false in this branch avoids the loop.

[ ... ]

> @@ -2509,6 +2581,44 @@ void phylink_update_mac_pause_capabilities(struct =
phylink *pl, unsigned long mac
>  }
>  EXPORT_SYMBOL_GPL(phylink_update_mac_pause_capabilities);
> =20
> +static void phylink_del_pcs(struct phylink *pl, struct phylink_pcs *pcs)
> +{

[ ... ]

> +	mutex_lock(&phylink_pcs_ownership_mutex);
> +	rcu_assign_pointer(pcs->phylink, NULL);
> +	list_del(&pcs->list);
> +	mutex_unlock(&phylink_pcs_ownership_mutex);
> +}

[Severity: High]
Can clearing pcs->phylink directly instead of calling
phylink_pcs_clear_phylink() cause a use-after-free of pl in
phylink_pcs_change()?

phylink_pcs_rcu_wait() only waits if pl->pcs_rcu_state was armed via
start_poll_synchronize_rcu().  Without calling phylink_pcs_clear_phylink(),
pl->pcs_rcu_state stays completed, so the subsequent phylink_pcs_rcu_wait()
in phylink_update_pcs() and phylink_remove_provider_pcs() returns
immediately:

CPU0                              CPU1
phylink_pcs_change(pcs, up)
  rcu_read_lock()
  pl =3D rcu_dereference(pcs->phylink)
  READ_ONCE(pl->pcs) =3D=3D pcs
                                  fwnode_pcs_del_provider()
                                    ...
                                    phylink_del_pcs(pl, pcs)
                                      WRITE_ONCE(pl->pcs, NULL)
                                      rcu_assign_pointer(pcs->phylink, NULL)
                                    phylink_pcs_rcu_wait(pl)  /* no-op */
                                  phylink_destroy(pl)
                                    phylink_detach_pcss(pl)   /* no-op */
                                    kfree(pl)
  phylink_link_changed(pl, ...)   <-- use-after-free
  rcu_read_unlock()

Calling phylink_pcs_clear_phylink(pl, pcs) under phylink_pcs_ownership_mutex
arms pl->pcs_rcu_state so the RCU wait actually completes.

[ ... ]

> +static void phylink_pcs_update_phy_capabilities(struct phylink *pl,
> +						struct phy_device *phy)
> +{

[ ... ]

> +	if (phy_on_sfp(phy))
> +		phy_interface_and(phy->host_interfaces, phylink_sfp_interfaces,
> +				  pl->supported_interfaces);
> +
> +	phylink_update_capabilities(pl, &pl->link_config);

[ ... ]

> +	if (phy->autoneg =3D=3D AUTONEG_ENABLE && phy_is_started(phy) &&
> +	    phy->state !=3D PHY_CABLETEST &&
> +	    (changed || !test_bit(phy->interface, pl->supported_interfaces))) {
> +		phy->state =3D PHY_UP;
> +		if (!phy->suspended && !phy->irq_suspended)
> +			phy_trigger_machine(phy);
> +	}
> +}

[Severity: Medium]
Can SFP copper PHYs fail to switch to a remaining PCS because
phy->host_interfaces is updated without re-running config_init()?

Drivers that use phydev->host_interfaces (such as mv3310_config_init() in
drivers/net/phy/marvell10g.c and rtl822x_set_serdes_option_mode() in
drivers/net/phy/realtek/realtek_main.c) only read it during config_init() to
program host-side MACTYPE/SerDes registers and populate
phydev->possible_interfaces.  Setting phy->state =3D PHY_UP only runs
config_aneg(), so phy->possible_interfaces and the PHY SerDes mode remain
stale, causing phylink_update_capabilities() to find no common interfaces
and zero pl->supported and phy->advertising.

[ ... ]

> +	if (rescan) {
> +		rtnl_lock();
> +		mutex_lock(&pl->phydev_mutex);
> +		phydev =3D pl->phydev;
> +		if (phydev)
> +			mutex_lock(&phydev->lock);
> +	}
> +	mutex_lock(&pl->state_mutex);

[ ... ]

> +	/* Wait for readers that obtained phylink through a removed PCS */
> +	if (removed)
> +		phylink_pcs_rcu_wait(pl);

[Severity: Medium]
As reported by Jakub Kicinski on v22 [1], does calling
phylink_pcs_rcu_wait() here (and in phylink_remove_provider_pcs()) stall
global rtnl_lock() across one RCU grace period per port?

fwnode_pcs_del_provider() notifies every subscribed phylink instance
serially under fwnode_pcs_notify_list.rwsem, and each matching port holds
rtnl_lock() and its per-phylink locks across cond_synchronize_rcu().  On a
multi-port switch or NIC sharing a PCS provider, removing the provider
stalls control-plane operations across O(N) sequential grace periods.
Waiting outside rtnl_lock() or coalescing into a single synchronize_rcu() in
fwnode_pcs_del_provider() after blocking_notifier_call_chain() avoids the
per-port stall.

> +
> +	/* Attach the remaining PCS to this instance */
> +	for (i =3D 0; i < num_pcs; i++)
> +		if (phylink_add_pcs(pl, pcss[i]))
> +			added =3D true;

[Severity: Medium]
Does appending newly discovered PCS instances via phylink_add_pcs() violate
the preference-order contract of fill_available_pcs()?

phylink_select_pcs() returns the first matching entry in pl->pcs_list, while
phylink_update_pcs() leaves retained entries in place and appends new ones
at the tail via list_add_tail().  If a preferred PCS attaches after a
fallback PCS for the same interface, pl->pcs_list ends up ordered with the
fallback first and phylink_select_pcs() permanently selects it.

[ ... ]

> +static void phylink_pcs_finish_init(struct phylink *pl)
> +{

[ ... ]

> +	if (pl->pcs_state =3D=3D PCS_STATE_INIT_PENDING)
> +		phylink_update_capabilities(pl, &pl->link_config);
> +	pl->pcs_state =3D PCS_STATE_DOWN;

[Severity: Medium]
Should phylink_pcs_finish_init() call
phylink_pcs_update_phy_capabilities(pl, phy) when phy is non-NULL, mirroring
phylink_pcs_changed()?

phylink_register_sfp() can synchronously attach an already-present SFP PHY
via sfp_bus_add_upstream() -> phylink_sfp_connect_phy() before
phylink_pcs_finish_init() runs.  If a PCS notification arrives in between
and sets PCS_STATE_INIT_PENDING, calling only phylink_update_capabilities()
skips updating phy->host_interfaces, pl->user_disabled_advertising, and
phy->advertising, leaving the PHY advertising modes for a removed PCS.

[ ... ]

>  static void phylink_detach_pcss(struct phylink *pl)
>  {
>  	struct phylink_pcs *pcs, *tmp;
> =20
> +	mutex_lock(&pl->pcs_list_mutex);
>  	mutex_lock(&pl->state_mutex);
> =20
> +	pl->pcs_state =3D PCS_STATE_DETACHING;
> +
>  	mutex_lock(&phylink_pcs_ownership_mutex);
>  	/* Remove every PCS from phylink PCS list */
>  	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {

[Severity: High]
Can phylink_detach_pcss() leave dangling pcs->phylink pointers and cause a
use-after-free in phylink_pcs_change()?

drivers/net/phy/phylink.c:phylink_detach_pcss() {
    ...
	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
		phylink_pcs_clear_phylink(pl, pl->pcs);
		list_del(&pcs->list);
	}
    ...
}

The loop passes pl->pcs instead of pcs to phylink_pcs_clear_phylink().  On
any phylink_create() failure path (such as -EPROBE_DEFER from
phylink_register_sfp()), pl->pcs is NULL while pl->pcs_list is populated, so
no pcs->phylink pointer is cleared and phylink_pcs_rcu_wait(pl) returns
immediately before kfree(pl).  Any later phylink_pcs_change() dereferences
the freed pl, and a subsequent probe retry hits WARN(owner, ...) in
phylink_add_pcs() and fails to attach the PCS.

[ ... ]

> @@ -2819,6 +3230,8 @@ static int phylink_bringup_phy(struct phylink *pl, =
struct phy_device *phy,
> =20
>  	/* Restrict the initial PHY advertisement to the validated modes */
>  	linkmode_copy(phy->advertising, pl->link_config.advertising);
> +	linkmode_andnot(pl->user_disabled_advertising, phy->supported,
> +			phy->advertising);

[Severity: Medium]
Does computing pl->user_disabled_advertising from unvalidated phy->supported
falsely mark modes with a not-yet-available PCS as user-disabled?

phylink_phy_update_capabilities() restricts pl->link_config.advertising to
the currently available PCSs while leaving phy->supported unchanged.  Any
PHY mode temporarily excluded for a missing PCS gets recorded in
pl->user_disabled_advertising and is later stripped by
phylink_pcs_update_phy_capabilities() even after that PCS attaches.
Subtracting phy->advertising from pl->supported instead avoids this.

[ ... ]

> @@ -3129,7 +3543,9 @@ void phylink_start(struct phylink *pl)
>  	if (pl->netdev)
>  		netif_carrier_off(pl->netdev);
> =20
> +	mutex_lock(&pl->state_mutex);
>  	pl->pcs_state =3D PCS_STATE_STARTING;
> +	mutex_unlock(&pl->state_mutex);
> =20
>  	if (pl->pcs)
>  		rcu_assign_pointer(pl->pcs->phylink, pl);

[ ... ]

> @@ -3210,11 +3628,11 @@ void phylink_stop(struct phylink *pl)
>  	timer_delete_sync(&pl->link_poll);
>  	flush_work(&pl->resolve);
> =20
> +	mutex_lock(&pl->state_mutex);
>  	pl->pcs_state =3D PCS_STATE_DOWN;
> -
>  	phylink_pcs_disable(pl->pcs);
> -
>  	phylink_pcs_clear_phylink(pl, pl->pcs);
> +	mutex_unlock(&pl->state_mutex);
>  }

[Severity: Medium]
Can phylink_stop() and phylink_start() break pcs->phylink ownership tracking
in internal PCS mode?

Unlike phylink_major_config(), phylink_stop() clears pl->pcs->phylink to
NULL without checking pl->mac_ops->mac_select_pcs and without holding
phylink_pcs_ownership_mutex, while pl->pcs remains linked on pl->pcs_list.
If another phylink instance calls phylink_add_pcs() for the same PCS while
this instance is stopped, it sees owner =3D=3D NULL, bypasses the WARN(owne=
r,
...) guard, and corrupts both pcs_list lists with a double list_add_tail().
Gating the pcs->phylink updates in phylink_stop() and phylink_start() on
pl->mac_ops->mac_select_pcs matches phylink_major_config().

[ ... ]

> @@ -3851,19 +4261,20 @@ int phylink_ethtool_ksettings_set(struct phylink =
*pl,
>  	pl->link_config.speed =3D config.speed;
>  	pl->link_config.duplex =3D config.duplex;
> =20
> -	if (pl->link_config.interface !=3D config.interface) {
> -		/* The interface changed, e.g. 1000base-X <-> 2500base-X */
> -		/* We need to force the link down, then change the interface */
> +	if (interface_changed)
> +		pl->link_config.interface =3D config.interface;
> +
> +	if (interface_changed || pl->major_config_failed || pl->force_major_con=
fig) {
>  		if (pl->old_link_state) {
>  			phylink_link_down(pl);
>  			pl->old_link_state =3D false;
>  		}
> -		if (!test_bit(PHYLINK_DISABLE_STOPPED,
> -			      &pl->phylink_disable_state))
> -			phylink_major_config(pl, false, &config);
> -
> -		pl->link_config.interface =3D config.interface;
>  		linkmode_copy(pl->link_config.advertising, config.advertising);
> +		if (!test_bit(PHYLINK_DISABLE_STOPPED, &pl->phylink_disable_state)) {
> +			pl->force_major_config =3D true;
> +			pl->link_failed =3D true;
> +			resolve =3D true;
> +		}
>  	} else if (!linkmode_equal(pl->link_config.advertising,
>  				   config.advertising)) {
>  		linkmode_copy(pl->link_config.advertising, config.advertising);
> @@ -3871,6 +4282,9 @@ int phylink_ethtool_ksettings_set(struct phylink *p=
l,
>  	}
>  	mutex_unlock(&pl->state_mutex);
> =20
> +	if (resolve)
> +		phylink_resolve(&pl->resolve);
> +
>  	return 0;
>  }

[Severity: High]
Does deferring phylink_major_config() to phylink_resolve() regress ethtool
interface changes while PHYLINK_DISABLE_LINK is set?

Previously phylink_major_config() ran whenever PHYLINK_DISABLE_STOPPED was
clear, including when an optical SFP had loss of signal
(PHYLINK_DISABLE_LINK).  Now phylink_resolve() sees pl->phylink_disable_sta=
te
as non-zero, clears pl->link_failed, and skips phylink_major_config(), so
sfp_upstream_set_signal_rate() never updates the SFP rate-select pins to
switch rates on a dual-rate module.

Even if PHYLINK_DISABLE_LINK later clears via phylink_sfp_link_up(),
pl->link_failed stays false when pl->pcs is non-NULL, so phylink_resolve()
queries the old PCS with the new interface before reconfiguring and can call
phylink_link_up() with stale state.

[1] https://lore.kernel.org/r/20261121232649.1365412-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D8
