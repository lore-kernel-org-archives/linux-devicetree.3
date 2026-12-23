Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042842;
	b=ZS77Dadvo061rZAd1kJE6tDPwpl+QEtdwK8TH+/Yd2NNqrHG0YTQmDgAYMsrk96VlMBA
	 +ZgNp3hUB32AwI41yBFeh6PW7dZJKtWBMMzA5R5R6X/rq5Ppv0E1ygVSKfuB5XRJKnma0
	 NPVO6DAU+NR5i7G9M9MAguBWwOZAp2FxJWsumZ5axD+xEBilUGjU/5BDAi7HOehoOeOH/
	 INf365Vz/Uf7L63kJvb8DGvdj0d1cfFrcx1R8Djc+SfymPCuDLfI8XrHY85otCFAGh4wK
	 nZxbHKbAlrFVNB4DL31EAKfDpIgGVAzZIw4Dd6Ob8gLzwbS5R17795KQjry348Payhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gM4gIDulcFnuJWuelqwHplqOfjvsQexbxjuSFqtS0DE=;
	b=MLHO+ZDweT1AfPpYcUWXcCpwrb35V3KkxMoc3z8ZdzS/SClOFe+/w1ZdRqbKrOennOFd
	 oOFbIdVW5fc7PhN+xQWaNgnvejQ2CtNvoMeSdAYwIDbBCekehH63RW1BRvlRmA58ewoIF
	 WkijPmXThQUIepkjxxYtDGnGea2qzwN0AAzgQlQzPKcaeRE5858qx0wOn9mlZ59nr//47
	 +rE9eUAf/icWzIJGyiLyTkmRMyPPihITm6VU+l/hFIqIMMyPdi8Qn1V2vqRxHNm4MqqCP
	 lg28kaBfYdoUlXu3/sUPumSF3FKoE5VOxe6PIT4F1EdEwcgoMCnnwmvK5dgYBtPJT5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DKFTA/Ej";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B16606A687
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKFTA/Ej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F26781F000DB;
	Wed, 23 Dec 2026 16:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042842;
	bh=gM4gIDulcFnuJWuelqwHplqOfjvsQexbxjuSFqtS0DE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DKFTA/Ej/Q6f1muy3Lu0gHFoKhX/NSQJfkZ4I8/IN250cbbKwJwzjKb6e3LWFA2DB
	 DYjCheaQduO7uZG02A98FY8mIIG7U88bJTFtcT72HJZRBYzxGqAqZF6g2XtBPWg0L4
	 70y/QduhcvUresgc1OKJgP40OhVEt/3ZR3nov2wtnDpmMhO6DHa31icEk3TlTVkHxF
	 ePbryIa7Il1JuO/xpHb9Kc4zMuIRTRpenujZLHKTliVo3X9DoRDgfUk7XNTBQ54mR1
	 UyyMIFXZyQx1YWG1f9gqklEIKJlg+oWbzhVCFQvJjiu+7v/Ip9kDPoMLxu61bvZ1pK
	 6BoM0wogPG2kQ==
Message-ID: <sashiko-outbox-286379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 09/15] net: phylink: support late PCS
 provider attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-9-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-9-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:41 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: phylink: phylink_detach_pcss() clears pl->pcs instead of
  loop pcs
- [Medium] net: phylink: phylink_del_pcs() omits RCU poll arming for
  phylink_pcs_rcu_wait
- [Medium] net: phylink: phylink_stop() clears pcs->phylink while PCS
  stays on pcs_list
- [Medium] net: phylink: phylink_bringup_phy() poisons
  user_disabled_advertising
- [Medium] net: phylink: phylink_pcs_finish_init() skips PHY capability
  update
- [Medium] net: phylink: unfiltered PCS add notifier causes O(M*P)
  RTNL/PHY lock fan-out
--

commit 9b1c9bdfcdd027d817886e8ffcf389d9f4dedd58
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: support late PCS provider attach

This commit adds FWNODE_PCS_PROVIDER_ADD notifications so phylink
instances refresh their available PCS list and capabilities when a PCS
provider registers late.  It also defers optical SFP module insertion
with -EAGAIN when a required PCS is not yet available, retrying once a
PCS is added.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index f98ef1e4e4b12..2e6a43e279a2d 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -2752,7 +2768,9 @@ static int phylink_update_pcs(struct phylink *pl, b=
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
Does phylink_update_pcs() actually wait for an RCU grace period when
phylink_del_pcs() removes a PCS?

In commit "net: phylink: support PCS provider release", phylink_del_pcs()
clears pcs->phylink directly instead of calling
phylink_pcs_clear_phylink(pl, pcs):

drivers/net/phy/phylink.c:phylink_del_pcs() {
	...
	mutex_lock(&phylink_pcs_ownership_mutex);
	rcu_assign_pointer(pcs->phylink, NULL);
	list_del(&pcs->list);
	mutex_unlock(&phylink_pcs_ownership_mutex);
}

Because pl->pcs_rcu_state is never armed with start_poll_synchronize_rcu(),
phylink_pcs_rcu_wait(pl) in phylink_update_pcs() and
phylink_remove_provider_pcs() returns immediately as a no-op:

CPU0                                CPU1
phylink_pcs_change(pcs, up)
  rcu_read_lock()
  pl =3D rcu_dereference(pcs->phylink)
                                    fwnode_pcs_del_provider()
                                      ...
                                        phylink_del_pcs(pl, pcs)
                                          rcu_assign_pointer(..., NULL)
                                        phylink_pcs_rcu_wait(pl)
                                          /* returns immediately */
                                    phylink_destroy(pl)
                                      phylink_detach_pcss(pl)
                                      kfree(pl)
  READ_ONCE(pl->pcs)  <-- use-after-free
  rcu_read_unlock()

Calling phylink_pcs_clear_phylink(pl, pcs) in phylink_del_pcs() arms
pl->pcs_rcu_state so phylink_pcs_rcu_wait() waits for concurrent readers.

[ ... ]

> @@ -2796,10 +2814,12 @@ static int phylink_update_pcs(struct phylink *pl,=
 bool rescan)
>  	}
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

[Severity: Medium]
Can phylink_stop() break pcs->phylink list ownership and corrupt
pl->pcs_list when another phylink instance attaches the same PCS?

For MACs without mac_select_pcs, phylink_add_pcs() relies on pcs->phylink
staying non-NULL under phylink_pcs_ownership_mutex for as long as pcs is
on pl->pcs_list.  However, phylink_stop() unconditionally calls
phylink_pcs_clear_phylink(pl, pl->pcs) without checking
pl->mac_ops->mac_select_pcs or holding phylink_pcs_ownership_mutex (and
phylink_start() similarly assigns pl->pcs->phylink unconditionally).

While pl is stopped, pcs remains linked on pl->pcs_list with
pcs->phylink =3D=3D NULL.  If another phylink instance referencing the same
PCS runs phylink_add_pcs() during probe or a late FWNODE_PCS_PROVIDER_ADD
rescan, it sees a NULL owner, bypasses the duplicate-owner warning, and
calls list_add_tail() on the already-linked pcs->list, corrupting both
lists.

Guarding the pcs->phylink updates in phylink_stop() and phylink_start()
with pl->mac_ops->mac_select_pcs, as phylink_major_config() does, keeps
ownership consistent.

[Severity: Medium]
Will link modes enabled by a late-attaching PCS remain blocked on an
already-attached multi-speed PHY?

In phylink_bringup_phy() (from commit "net: phylink: add capabilities
helpers and track modified advertising"), pl->user_disabled_advertising is
computed against the full phy->supported mask after phy->advertising has
been narrowed to currently available PCS interfaces:

drivers/net/phy/phylink.c:phylink_bringup_phy() {
	...
	linkmode_copy(phy->advertising, pl->link_config.advertising);
	linkmode_andnot(pl->user_disabled_advertising, phy->supported,
			phy->advertising);
}

If a multi-speed PHY attaches before a secondary PCS provider registers
(for example 2500BASE-X while only SGMII is available), those missing PCS
modes are recorded in pl->user_disabled_advertising.  When the late PCS
attaches and phylink_pcs_update_phy_capabilities() masks pl->supported
with pl->user_disabled_advertising, the newly available modes are stripped
right back out until manually re-enabled via ethtool.

Computing the initial pl->user_disabled_advertising against pl->supported
(or before overwriting phy->advertising) avoids marking missing-PCS modes
as user-disabled.

[ ... ]

> @@ -2869,13 +2889,15 @@ static int pcs_provider_notify(struct notifier_bl=
ock *self,
>  	bool skip;
>  	int ret;
> =20
> -	if (val !=3D FWNODE_PCS_PROVIDER_DEL)
> +	if (val !=3D FWNODE_PCS_PROVIDER_ADD &&
> +	    val !=3D FWNODE_PCS_PROVIDER_DEL)
>  		return NOTIFY_DONE;
> =20
>  	mutex_lock(&pl->pcs_list_mutex);
>  	mutex_lock(&pl->state_mutex);
>  	skip =3D pl->pcs_state =3D=3D PCS_STATE_DETACHING ||
> -		 !phylink_has_provider_pcs(pl, provider);
> +	       (val =3D=3D FWNODE_PCS_PROVIDER_DEL &&
> +		!phylink_has_provider_pcs(pl, provider));
>  	mutex_unlock(&pl->state_mutex);

[Severity: Medium]
Should pcs_provider_notify() skip FWNODE_PCS_PROVIDER_ADD when a phylink
instance already has all possible PCS attached, or check for list changes
before taking RTNL?

Every fwnode_pcs_add_provider() call broadcasts FWNODE_PCS_PROVIDER_ADD
under fwnode_pcs_notify_list.rwsem, and pcs_provider_notify() runs
phylink_update_pcs(pl, true) on every non-detaching phylink instance.
phylink_update_pcs() then re-parses all num_possible_pcs handles (scanning
fwnode_pcs_providers under fwnode_pcs_mutex) and unconditionally takes
global rtnl_lock() and per-port phydev->lock before checking whether
pcss[] actually changes pl->pcs_list.

On multi-port systems with M phylink instances and P PCS providers, this
causes O(M * P) global RTNL cycles and stalls behind unrelated ports'
sleeping phydev->lock during MDIO transactions.  Skipping add events when
list_count_nodes(&pl->pcs_list) >=3D pl->config->num_possible_pcs and
checking for list changes before acquiring rtnl_lock() and phydev->lock
would avoid the fan-out.

[ ... ]

> @@ -2916,7 +2940,8 @@ static void phylink_pcs_finish_init(struct phylink =
*pl)
>  		mutex_lock(&phy->lock);
>  	mutex_lock(&pl->state_mutex);
> =20
> -	if (pl->pcs_state =3D=3D PCS_STATE_INIT_PENDING)
> +	pending =3D pl->pcs_state =3D=3D PCS_STATE_INIT_PENDING;
> +	if (pending)
>  		phylink_update_capabilities(pl, &pl->link_config);
>  	pl->pcs_state =3D PCS_STATE_DOWN;

[Severity: Medium]
Does phylink_pcs_finish_init() leave phy->host_interfaces and
phy->advertising out of sync when phy is non-NULL?

During phylink_create(), phylink_register_sfp() runs before
phylink_pcs_finish_init() and can synchronously connect an already-probed
SFP module PHY via sfp_register_bus(), publishing pl->phydev.  If a PCS
provider add or remove notification arrives in that window,
phylink_pcs_changed() sets PCS_STATE_INIT_PENDING and defers the update.

When phylink_pcs_finish_init() runs, it locks phy->lock but calls
phylink_update_capabilities() unconditionally instead of
phylink_pcs_update_phy_capabilities(pl, phy) when phy is non-NULL, leaving
phy->host_interfaces and phy->advertising stale without invoking
phy_trigger_machine().

[Severity: High]
In phylink_detach_pcss() right below phylink_pcs_finish_init(), does
passing pl->pcs instead of the loop iterator pcs leave dangling
pcs->phylink pointers?

drivers/net/phy/phylink.c:phylink_detach_pcss() {
	...
	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
		phylink_pcs_clear_phylink(pl, pl->pcs);
		list_del(&pcs->list);
	}
}

For every PCS on pl->pcs_list other than the active pl->pcs (and for all
entries when pl->pcs is NULL, such as on a phylink_create() error unwind),
pcs->phylink is never cleared and pl->pcs_rcu_state is never armed before
kfree(pl).  A later phylink_pcs_change(pcs, up) then dereferences the
freed struct phylink at READ_ONCE(pl->pcs), causing a use-after-free, and
subsequent phylink_add_pcs() calls on a new instance hit the stale owner
pointer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D9
