Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827081;
	b=UHHhprIKOCmGlZQoRLBTOI0zKMYEHTZkBbZmWRkHR3zOkaFMQVHmTPRDttZr/iGOtujz
	 No2AA1kJ4X5DLy+UQCMxT1AvqLye/HTZ8VQUF9t/3i/B90Nb+kNdHboOYGXmiy2548/wH
	 euptdnJ1WEUKe/hTB5wsm+W5zz991Q/2sVatQU+nWNfz2PRjhlZDDpfaKkejDbhPr3RJq
	 pAvEFu4KHg/Bo5EijZhrAapmzH/MDVOhBEWrT9Yf1QQoh3cVoHj3uq5n5CbMdqd8rXE81
	 s/YoW2k6GclcCyvqSxJcQ4cnTAzp5zMtaWQqvWr4t7gFmsUx181hSJfjSc/fEJketPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vVwgzhfhbALHDj0FY9Z+jXPifTznhXE9BgWfEA905GY=;
	b=0ilqnu6V3cAVkFA0Pswk0DBHUA4Sz3AAX/TjDw1JDY8AHn16DKeDAuDNdRv06zdRNAdv
	 N7IwA+xaNcq6TZLhuOJuFkdCkzJotWvA5Z8HneWJlf0jibk0wBe3lJvMM2K6e/TWgzKVk
	 2uDGgu8l8Y3HNSSoZ4V1qAYRsCSHqPl+dApf2PDTMN5j35LuAMvYdnAL4qRjVuBmePfDU
	 xInB+PzQ8vEB2Cf5TjUYOHOxsp8cR7WUPHMovyY6hW0c6P7kVzFM59rTo+2lb2DUntREn
	 nA1Ysov3O+XKh03gQa5+6hm5ORGWibgdPbSjRUdfAIONPzoQA8J8FKxFpBn2SFZPCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2or53EW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4A1606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2or53EW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708C51F00A12;
	Wed,  9 Dec 2026 14:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827081;
	bh=vVwgzhfhbALHDj0FY9Z+jXPifTznhXE9BgWfEA905GY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A2or53EWv4WBSn7SUjvNRY6hgN0R6sOAvxwV7EpP/pm3XHfGcfA7kefIydnVmqNKF
	 H3io2YcgGteep78vfrJabA0XGt3rhIorEg0rwM5QI9/DS4RMvrMj+xQrjdcfPK6JjS
	 P8sp1mW40jzAC2dmTzIYRMXS0QHFYgWI7zaiGNtF6TVXlSVdf0ojp9m3T5mPZ9FasP
	 5lt6LKODRl/JBCPdFtCvxvAHYDPkqoSCbl9xmoIz2Kaynnka7j5xSNMMznoG8+uU1H
	 A1CvRAXs6xHumgrYafrbNeKFYdbYCuVxXl0OJ702IjhxiLY4CnnKacjOESLiozF/4n
	 vdct7gHGh7okA==
Message-ID: <sashiko-outbox-258939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 09/15] net: phylink: support late PCS
 provider attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-10-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-10-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:38:01 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] net: phylink: phylink_resolve() runs major config while
  disabled causing UAF
- [Medium] net: phylink: may_have_phy SFP modules never defer for late
  PCS attachment
- [Medium] net: phylink: synchronize_rcu() called under rtnl_lock()
  during PCS updates
- [Low] net: phylink: unfiltered PCS add broadcast takes rtnl_lock() on
  no-op ports
- [Low] net: phylink: data race on pcs_state in pcs_provider_notify()
- [Low] net: phylink: mod_port supported modes stay stale after PCS
  updates
--

commit 6c5ac564e9f58ab21a791daa200926f423ef878a
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: support late PCS provider attach

This patch emits FWNODE_PCS_PROVIDER_ADD notifications when a PCS provider
registers so existing phylink instances can attach late PCS devices, defer
optical SFP insertion until a PCS arrives, and retry failed major
configurations once a PCS becomes available.

> diff --git a/drivers/net/pcs/pcs.c b/drivers/net/pcs/pcs.c
> index f04888432a428..6e7df0c792d01 100644
> --- a/drivers/net/pcs/pcs.c
> +++ b/drivers/net/pcs/pcs.c
> @@ -71,6 +71,10 @@ fwnode_pcs_add_provider(struct fwnode_handle *fwnode,
> =20
>  	mutex_unlock(&fwnode_pcs_mutex);
> =20
> +	blocking_notifier_call_chain(&fwnode_pcs_notify_list,
> +				     FWNODE_PCS_PROVIDER_ADD,
> +				     pp);
> +
>  	pr_debug("Added pcs provider from %pfwf\n", fwnode);
> =20
>  	return pp;

[Severity: Low]
Can this broadcast cause unrelated phylink ports to take rtnl_lock() and
phydev->lock on every PCS provider registration?

pcs_provider_notify() does not filter FWNODE_PCS_PROVIDER_ADD beyond
PCS_STATE_DETACHING, so every registered phylink instance enters
phylink_update_pcs(), re-parses its fwnode PCS handles under fwnode_pcs_mut=
ex,
and acquires rtnl_lock(), phydev->lock, and state_mutex before checking
whether pl->pcs_list actually changed.  Skipping instances that already have
num_possible_pcs attached, or comparing the filled array against pl->pcs_li=
st
under pcs_list_mutex before taking rtnl_lock(), would avoid stalling unrela=
ted
running ports.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 06a199b3d343d..f64788d189ce0 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -2642,7 +2658,9 @@ static int phylink_update_pcs(struct phylink *pl, b=
ool rescan)
>  		return ret;
>  	}
> =20
> -	if (rescan) {
> +	/* An add notification can fill the PCS list before the initial update =
*/
> +	resolve =3D rescan || !list_empty(&pl->pcs_list);
> +	if (resolve) {
>  		rtnl_lock();
>  		mutex_lock(&pl->phydev_mutex);
>  		phydev =3D pl->phydev;

[Severity: Medium]
Does phylink_update_pcs() need to hold rtnl_lock() across synchronize_rcu()?

Acquiring rtnl_lock(), phydev->lock, and state_mutex here (now also on the
initial !rescan path when pl->pcs_list is non-empty, as well as in
phylink_remove_provider_pcs()) keeps global rtnl_lock() held across
synchronize_rcu() whenever a PCS is removed.  When a multi-port PCS provider
is removed, this runs one RCU grace period per port under rtnl_lock(),
stalling system-wide networking control-plane operations.

The RCU reader phylink_pcs_change() only dereferences pcs->phylink and queu=
es
resolve work without acquiring rtnl_lock() or state_mutex, so
synchronize_rcu() can be moved outside those locks.

[ ... ]

> @@ -2687,10 +2705,12 @@ static int phylink_update_pcs(struct phylink *pl,=
 bool rescan)
>  		phylink_update_capabilities(pl, &pl->link_config);
> =20
>  	mutex_unlock(&pl->state_mutex);
> -	if (rescan) {
> +	if (resolve) {
>  		if (phydev)
>  			mutex_unlock(&phydev->lock);
>  		mutex_unlock(&pl->phydev_mutex);
> +		if (rescan && added && ret > 0)
> +			phylink_sfp_retry_module(pl);
>  		rtnl_unlock();
>  	}

[Severity: Low]
Should PCS attach and detach also refresh pl->mod_port->supported?

When an optical SFP module starts, phylink_add_sfp_mod_port() derives
pl->mod_port->supported from pl->sfp_cage_port->interfaces.  If a PCS later
attaches or detaches while a dual-mode optical module is already active,
phylink_parse_supported_interfaces() updates pl->sfp_cage_port via
phylink_update_sfp_cage_port() without updating pl->mod_port->supported, so
ethtool port netlink queries (ETHTOOL_A_PORT_SUPPORTED_MODES) continue to
report stale supported modes.

[ ... ]

> @@ -2763,13 +2783,15 @@ static int pcs_provider_notify(struct notifier_bl=
ock *self,
>  	bool skip;
>  	int ret;
> =20
> -	if (val !=3D FWNODE_PCS_PROVIDER_DEL)
> +	if (val !=3D FWNODE_PCS_PROVIDER_ADD &&
> +	    val !=3D FWNODE_PCS_PROVIDER_DEL)
>  		return NOTIFY_DONE;

[Severity: Medium]
Can FWNODE_PCS_PROVIDER_ADD cause phylink_resolve() to run
phylink_major_config() on a stopped instance and leave pl->link_poll armed
after phylink_destroy()?

CPU0 (notify / kworker)           CPU1 (phylink_stop / phylink_destroy)
phylink_update_pcs(pl, true)
  phylink_pcs_changed()
    pl->force_major_config =3D true
  rtnl_unlock()
phylink_run_resolve(pl)
                                  phylink_stop(pl)
                                    timer_delete_sync(&pl->link_poll)
                                    phylink_run_resolve_and_disable(pl,
                                      PHYLINK_DISABLE_STOPPED)
                                      flush_work(&pl->resolve)
phylink_resolve()
  if (pl->phylink_disable_state)
    /* force_major_config stays true */
  if (... || pl->force_major_config)
    phylink_major_config(...)
      phylink_pcs_poll_start(pl)
        mod_timer(&pl->link_poll, ...)
                                  phylink_destroy(pl)
                                    kfree(pl)
phylink_fixed_poll()
  ... dereferences pl             <-- use-after-free

When pl->major_config_failed is set on a running MLO_AN_INBAND instance wit=
h a
polling PCS, phylink_pcs_changed() sets pl->force_major_config before
releasing rtnl_lock().  In phylink_resolve(), the pl->phylink_disable_state
branch clears pl->link_failed but leaves pl->force_major_config set, and the
subsequent check runs phylink_major_config() without testing
!pl->phylink_disable_state, re-arming pl->link_poll after phylink_stop()
deleted it.  Because phylink_destroy() frees pl without deleting
pl->link_poll, the next phylink_fixed_poll() callback triggers a
use-after-free.

Clearing pl->force_major_config in the pl->phylink_disable_state branch (or
gating the phylink_major_config() check on !pl->phylink_disable_state) would
prevent this.

>  	mutex_lock(&pl->pcs_list_mutex);
>  	mutex_lock(&pl->state_mutex);
>  	skip =3D pl->pcs_state =3D=3D PCS_STATE_DETACHING ||
> -		 !phylink_has_provider_pcs(pl, provider);
> +	       (val =3D=3D FWNODE_PCS_PROVIDER_DEL &&
> +		!phylink_has_provider_pcs(pl, provider));
>  	mutex_unlock(&pl->state_mutex);

[Severity: Low]
Is there a data race on pl->pcs_state between pcs_provider_notify() and
phylink_start() / phylink_stop()?

pcs_provider_notify() reads pl->pcs_state under pcs_list_mutex and
state_mutex without holding rtnl_lock(), whereas phylink_start() and
phylink_stop() write pl->pcs_state under rtnl_lock() without holding
state_mutex or pcs_list_mutex.  Neither side uses READ_ONCE()/WRITE_ONCE(),
so concurrent provider registration or removal with interface up/down cause=
s a
data race.  Updating pl->pcs_state under state_mutex in phylink_start() and
phylink_stop() would close it.

[ ... ]

> @@ -4846,11 +4875,27 @@ static int phylink_sfp_module_insert(void *upstre=
am,
> =20
>  	mutex_lock(&pl->state_mutex);
>  	phylink_sfp_clear_capabilities(pl);
> -	/* Keep interface selection available while waiting for PHY probing. */
> -	if (caps->may_have_phy)
> +	if (caps->may_have_phy) {
> +		/* Keep the module interfaces available for PHY probing. */
>  		phy_interface_copy(pl->sfp_interfaces, caps->interfaces);
> +	} else if (!bitmap_intersects(caps->interfaces,
> +				      pl->supported_interfaces,
> +				      PHY_INTERFACE_MODE_MAX)) {
> +		bool needs_pcs;
> +
> +		needs_pcs =3D bitmap_intersects(caps->interfaces,
> +					      pl->config->pcs_interfaces,
> +					      PHY_INTERFACE_MODE_MAX);
> +		/* A late PCS may provide the module's only usable interface. */
> +		if (needs_pcs)
> +			defer =3D list_count_nodes(&pl->pcs_list) <
> +				pl->config->num_possible_pcs;
> +	}
>  	mutex_unlock(&pl->state_mutex);
> =20
> +	if (defer)
> +		return -EAGAIN;
> +

[Severity: Medium]
Should caps->may_have_phy modules also defer with -EAGAIN when no supported
SFP interface is available yet and a late PCS is still pending?

Skipping deferral for caps->may_have_phy lets sfp_sm_module() advance
sfp->sm_mod_state to SFP_MOD_PRESENT before the late PCS attaches.  If the
netdev comes up while pl->supported_interfaces has no SFP-compatible
interfaces, both phylink_sfp_connect_phy() and the optical fallback fail and
move sm_state into SFP_S_FAIL; once the PCS provider later registers,
sfp_retry_module() ignores the retry because sm_mod_state is no longer
SFP_MOD_WAITDEV, leaving copper and PHY-bearing SFP modules permanently stu=
ck
in SFP_S_FAIL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D9
