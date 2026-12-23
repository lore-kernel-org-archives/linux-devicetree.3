Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042839;
	b=DxlJ7yj+Rduf5df4NmcFmvSqkefFstaWTTgoEND/MSmxGecUz7/E8f78lJUySkBJkB1S
	 7dC93CyQVdoTdjnsOdWltve56XHXCJTut3gHuGpnpnZ/m952HwKChxv1A1yoMueVefRGE
	 dad9lw1vviPYCWwyW0UsI1UF9lypCt3qRt+QlJUnhPVNOdDWRA0FkZlngiptVOm0p2yeq
	 Mca2GGHHrM03Pe9tBC5teuUAmhbiFf6/s5wgsRdCKJ1pOE1urjVL6ozHfGeMUfvZ/E+xx
	 YjOkadwLmT/PDwjosSUBdB1j7G8BBjcoIwKRyRSp6yD0NnB7ZgQLBSh8kC4txwp+bbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042839;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ej7g8E43+dJd7FaxXM1rvJcSwubG8DQoX/Q4EgdknJI=;
	b=5VRfoB1vbfKFPfthTx/C1tq0eJQTF4FhbkVEh4ptV4GwuWH9bLZplejUqDkcZKQAwX8i
	 UqDvv2dNgcR4e66W+z/lFGhfbuvc0eZkl2/SIIqrfiDaAkZajfkOTgCN4rXMD3xUOBIqP
	 obxyWnr8M+uGxN9oAQ7vbtuoL8Ik39U98jr4w+fhuY/nXUkUzziBRoZD60os4uqQfIEJk
	 jr8SNbuFz1b3LNoeUkvI01MkTV62k3g98mgG5Jw+Vvgj73VjPeIEGlHW9u6rcis9GafbK
	 7kFG5fw9wqQ9c7TEmF5RLI86sMfZiH/9lY/Oh3NyZ52RvxhJ/FIIVWBnZ4FE9/DWJ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAJHoRlP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D1C606A68B
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAJHoRlP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4BFC1F000DB;
	Wed, 23 Dec 2026 16:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042838;
	bh=ej7g8E43+dJd7FaxXM1rvJcSwubG8DQoX/Q4EgdknJI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dAJHoRlP3ZVpPKZGV20I7UOu/2c3n6TpPL3ZIyKlROUTMMJ1/te2nOYcN6wvh4arC
	 RmyKFGA5V38IKG4509rQSdZ8/aL46/69r7gmDpTvKdwD1nLDg+EM+ytc6uie/ynO1z
	 wtUc2hQt0UiFDqkztoe4U9jhS6LCr1Y8KszRafR96xerRO3GY6fuQwIxIqHVmwedNW
	 j/mDtoHshDtiiLoY5nKgFfDoyiF3O1EQxcGitGErVpsX2ructcrARwfcXaNxnledoC
	 0Mla/ijZMbq1VTJrDq6W7O2GGDKmtYSpVPDsagOxSpJVI8aLYw9AbrOocKmU5GxlwP
	 +UFbLtt50j5CA==
Message-ID: <sashiko-outbox-286373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 03/15] net: phylink: introduce internal
 phylink PCS handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-3-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-3-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: phylink: unresolved git merge conflict markers in
  phylink_major_config()
- [High] net: phylink: UAF from clearing pl->pcs instead of pcs in
  phylink_detach_pcss()
- [High] net: phylink: phylink_stop()/start() clobber internal PCS
  ownership pointer
- [Medium] net: phylink: phylink_parse_supported_interfaces() leaks
  MAC-unsupported modes
- [Medium] net: phylink: O(N) synchronous RCU teardown stalls in
  phylink_detach_pcss()
--

commit 8a0766055bcbc2b75059350242221641609a82c7
Author: Christian Marangi <ansuelsmth@gmail.com>

net: phylink: introduce internal phylink PCS handling

This commit adds internal PCS list management to phylink as an alternative
to .mac_select_pcs, populating the list from phylink_config in
phylink_create() and selecting matching PCS instances via
pcs->supported_interfaces.

> diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
> index 1649b64910997..a2c0a1d177dc4 100644
> --- a/drivers/net/phy/phylink.c
> +++ b/drivers/net/phy/phylink.c

[ ... ]

> @@ -1318,12 +1356,19 @@ static void phylink_major_config(struct phylink *=
pl, bool restart,
>  	if (pcs_changed) {
>  		phylink_pcs_disable(pl->pcs);
> =20
> +<<<<<<< HEAD
>  		phylink_pcs_clear_phylink(pl, pl->pcs);
> +=3D=3D=3D=3D=3D=3D=3D
> +		if (pl->mac_ops->mac_select_pcs) {
> +			if (pl->pcs)
> +				phylink_pcs_clear_phylink(pl, pl->pcs);
> +>>>>>>> e07bb608bd4e (net: phylink: introduce internal phylink PCS handl=
ing)
> +
> +			if (pcs)
> +				rcu_assign_pointer(pcs->phylink, pl);
> +		}
> =20
> -		if (pcs)
> -			rcu_assign_pointer(pcs->phylink, pl);
> -
> -		pl->pcs =3D pcs;
> +		WRITE_ONCE(pl->pcs, pcs);
>  	}

[Severity: High]
Are these unresolved git merge conflict markers left in by mistake?  They
break compilation of drivers/net/phy/phylink.c for any build with
CONFIG_PHYLINK enabled and break git bisect until commit "net: phylink:
support PCS provider release" later in the series resolves them.

[ ... ]

> @@ -1940,6 +1985,58 @@ int phylink_set_fixed_link(struct phylink *pl,
>  }
>  EXPORT_SYMBOL_GPL(phylink_set_fixed_link);
> =20
> +static bool phylink_add_pcs(struct phylink *pl, struct phylink_pcs *pcs)
> +{
> +	struct phylink *owner;
> +	bool added =3D false;
> +
> +	if (!pcs)
> +		return false;
> +
> +	mutex_lock(&phylink_pcs_ownership_mutex);
> +	owner =3D rcu_access_pointer(pcs->phylink);
> +	if (owner =3D=3D pl)
> +		goto out;
> +
> +	if (WARN(owner, "%s: PCS already attached to a phylink instance\n",
> +		 __func__))
> +		goto out;
> +
> +	list_add_tail(&pcs->list, &pl->pcs_list);
> +	rcu_assign_pointer(pcs->phylink, pl);
> +	added =3D true;
> +
> +out:
> +	mutex_unlock(&phylink_pcs_ownership_mutex);
> +	return added;
> +}

[Severity: High]
Can phylink_stop() and phylink_start() break the pcs->phylink ownership
guard used here?

With internal PCS handling, pcs->phylink is the only check keeping a PCS
from being linked onto two phylink instances' pcs_list at once, and
fill_available_pcs() is documented as not requiring RTNL.  However,
phylink_stop() still unconditionally clears pl->pcs->phylink without
checking pl->mac_ops->mac_select_pcs or holding
phylink_pcs_ownership_mutex, and phylink_start() unconditionally overwrites
it:

drivers/net/phy/phylink.c:phylink_stop() {
	...
	phylink_pcs_disable(pl->pcs);

	phylink_pcs_clear_phylink(pl, pl->pcs);
}

drivers/net/phy/phylink.c:phylink_start() {
	...
	if (pl->pcs)
		rcu_assign_pointer(pl->pcs->phylink, pl);
}

Once phylink_stop() clears pcs->phylink while pcs->list is still linked on
pl->pcs_list, another phylink_create() -> phylink_add_pcs() on the same PCS
sees owner =3D=3D NULL and links pcs->list into a second pcs_list, corrupti=
ng
both lists.  Both phylink_stop() and phylink_start() should guard their
pcs->phylink updates with pl->mac_ops->mac_select_pcs, matching
phylink_major_config().

[ ... ]

> @@ -2060,6 +2157,64 @@ void phylink_update_mac_pause_capabilities(struct =
phylink *pl, unsigned long mac
>  }
>  EXPORT_SYMBOL_GPL(phylink_update_mac_pause_capabilities);
> =20
> +static void phylink_parse_supported_interfaces(struct phylink *pl)
> +{
> +	struct phylink_pcs *pcs;
> +
> +	/*
> +	 * A mode supported by the MAC may still require a PCS. Start with
> +	 * the modes that can operate without a dedicated PCS.
> +	 */
> +	bitmap_andnot(pl->supported_interfaces, pl->config->supported_interface=
s,
> +		      pl->config->pcs_interfaces, PHY_INTERFACE_MODE_MAX);
> +
> +	/*
> +	 * Only add PCS-supported modes that phylink will select a PCS for.
> +	 * Otherwise, phylink may accept a PCS-only mode and configure it witho=
ut
> +	 * a PCS.
> +	 */
> +	list_for_each_entry(pcs, &pl->pcs_list, list) {
> +		DECLARE_PHY_INTERFACE_MASK(pcs_interfaces);
> +
> +		phy_interface_copy(pcs_interfaces, pl->config->pcs_interfaces);
> +
> +		if (!phy_interface_empty(pcs->supported_interfaces))
> +			phy_interface_and(pcs_interfaces, pcs_interfaces,
> +					  pcs->supported_interfaces);
> +
> +		phy_interface_or(pl->supported_interfaces,
> +				 pl->supported_interfaces,
> +				 pcs_interfaces);
> +	}
> +}

[Severity: Medium]
As reported by Maxime Chevallier on v7 [1], can this re-introduce interface
modes that the MAC omitted from config->supported_interfaces?

phylink_parse_supported_interfaces() copies pl->config->pcs_interfaces
directly without masking against pl->config->supported_interfaces, and
phylink_create() does not enforce that pcs_interfaces is a subset of
supported_interfaces.  If a MAC driver sets pcs_interfaces to all modes
requiring a PCS on that MAC family while restricting supported_interfaces
per port or SoC variant, attaching a PCS leaks MAC-unsupported modes into
pl->supported_interfaces.  Intersecting pcs_interfaces with
pl->config->supported_interfaces via phy_interface_and() would prevent
this.

> +
> +static void phylink_detach_pcss(struct phylink *pl)
> +{
> +	struct phylink_pcs *pcs, *tmp;
> +
> +	mutex_lock(&pl->state_mutex);
> +
> +	mutex_lock(&phylink_pcs_ownership_mutex);
> +	/* Remove every PCS from phylink PCS list */
> +	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
> +		phylink_pcs_clear_phylink(pl, pl->pcs);
> +		list_del(&pcs->list);
> +	}

[Severity: High]
Should this pass pcs instead of pl->pcs to phylink_pcs_clear_phylink()?

On any phylink_create() error path after phylink_fill_available_pcs() (such
as -EPROBE_DEFER from phylink_register_sfp()), pl->pcs is NULL, so none of
the PCS entries on pl->pcs_list have pcs->phylink cleared and no RCU grace
period is started before kfree(pl).  The same happens in phylink_destroy()
for any inactive PCS on pl->pcs_list.  A later phylink_pcs_change(pcs, up)
then dereferences the freed struct phylink (use-after-free), and a retry of
phylink_create() -> phylink_add_pcs() either warns and rejects the PCS or
silently skips list_add_tail() if the slab address is reused.

> +
> +	phylink_pcs_clear_phylink(pl, pl->pcs);
> +	WRITE_ONCE(pl->pcs, NULL);
> +
> +	mutex_unlock(&phylink_pcs_ownership_mutex);
> +
> +	/*
> +	 * Wait for readers that may have obtained this phylink through
> +	 * a PCS while phylink_major_config() was clearing the association.
> +	 */
> +	phylink_pcs_rcu_wait(pl);
> +
> +	mutex_unlock(&pl->state_mutex);
> +}

[Severity: Medium]
Will calling phylink_pcs_clear_phylink() and phylink_pcs_rcu_wait() back to
back here introduce an O(N) synchronous RCU stall during multi-port
teardown?

Because phylink_add_pcs() sets pcs->phylink for every PCS at creation time
and keeps it set until phylink_detach_pcss(), clearing pcs->phylink (which
calls start_poll_synchronize_rcu()) immediately before
cond_synchronize_rcu() guarantees a full synchronous RCU grace-period wait
on every phylink_destroy() and phylink_create() error unwind once the loop
above clears pcs.  On multi-port switch drivers that call phylink_destroy()
sequentially per port (such as sparx5_destroy_netdevs() or DSA's
dsa_user_destroy()), this defeats the polled-RCU teardown optimization from
commit "net: phylink: make PCS phylink instance access RCU protected".
Decoupling PCS list ownership from pcs->phylink or freeing struct phylink
via kfree_rcu() would avoid blocking per port.

[1] https://lore.kernel.org/r/3bbacda3-4225-4536-a4b4-3aa31a47a3aa@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D3
