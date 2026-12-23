Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042843;
	b=afS20kprFfT4tutoYhz+Xrb7MFwP97KRzgu2c+dE1/AiIN/AX5d5ZSs9RGFNqWC869yR
	 hCSVHtUnlzfnOIe38EA6fZTM9M6Y4IVbfZ+pY1kjj7zqlUNNSzJ8MS/ICb42ckE9UwWO9
	 4PgCw7ZBtER6w1NSEvNKIJ8auSel0xSYg3BmS8aUdWP4naS7xmjGW+s9RpDMescHV/MUQ
	 ks3X1bLE73ceKRhGbbs0owV6176A56JvjLl7WRTqjGpa/N+ULxilryQuBQVYRMNM+Rx9Y
	 Vn4Z07yWfzVW2ZjimKD39UkJHrYmpbnIwcTb5FnK+AW9uApV2f8gfIqd8bv9QZUBmQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YLSCoi36+HSd7n9Woemyt9/YDlBTnI6u9XdQXlYj0AM=;
	b=dIVtKCFP8WH4Oim5WHSyaU/IdW2jIYfolRHWMEoUuuaqvWEEXFFQJzfrRInmr9lHmWF7
	 oqLIfbwVdL/2CxpuC2/b/czuyNxURyBe4k069kY3koLAhJBABmMZI3AgKzLnGIrpUbJIe
	 BDIQqScxvdILYCsVwHOHGPH80F90Gt+OodQtm3Nrh7w0+jfQ6WzgVOj/T4zIxCssXs6lh
	 xWctpbeaJMx+b7SDljSA24sHh+w9sjf5pyzWPhO8jtRAAF/F123EwLeqNFca5aPJpckki
	 GFuD+PO4fqSvuarX6JHaxCDAZSdZP5Upo0IltB3FMcAF15wJs9z0eexwzjNxaAqjBuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH9jA5W3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EE1606A692
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YH9jA5W3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97BB31F000D9;
	Wed, 23 Dec 2026 16:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042842;
	bh=YLSCoi36+HSd7n9Woemyt9/YDlBTnI6u9XdQXlYj0AM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YH9jA5W3AlUxoc1Gr6S/iPtpdiIWyRC7xrqTaCbpv1suKgUt99Ix1CNH7t0NC9XBW
	 t0EvkH5CJM1M3bv4ZKtVFxkl/sFe0YQpCVV9OUphLA1C4ySGofxlk91Wpoi5RKZhPm
	 0WuG8KxALw3sHu76BpSzx8mjlWXbZoLP6BL58iSVE+Qmd6lyeQMk2sNabwanL7V0gn
	 ds8fq7cuAZssCrCDC9JXhMpBETDGUyh1if7WoQKKyMgPEWcA2Nnmt5/H7WL53a80bf
	 1wSMNPY23ecP4s92NuPY+l5tK8mnT3h29GN4+cdSJYwCqjpjRXKnEDOdqZ4IeV9Mcb
	 BNLEhCYYl1I/Q==
Message-ID: <sashiko-outbox-286380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 10/15] net: Document PCS subsystem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-10-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-10-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:42 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: phylink: phylink_detach_pcss() clears pl->pcs instead of
  loop pcs
- [Medium] net: phylink: phylink_bringup_phy() marks late-PCS modes
  user-disabled
- [Medium] net: phylink: phylink_del_pcs() omits RCU grace-period arming
- [Medium] net: phylink: phylink_stop()/phylink_start() mutate
  pcs->phylink unlocked
- [Low] net: doc: pcs: wrong disabled count docs and missing error check
  in example
- [Low] net: doc: pcs: mismatched device fwnode in
  mac_fill_available_pcs() example
- [Low] net: doc: pcs: attached-PHY refresh docs contradict phylink
  implementation
--

commit 34bcf3b99ac72f73bf38ac598f563eea043f1c44
Author: Christian Marangi <ansuelsmth@gmail.com>

net: Document PCS subsystem

This commit adds documentation for the new PCS subsystem and its fwnode
producer/consumer API, and updates the sfp-phylink porting guide.

> diff --git a/Documentation/networking/pcs.rst b/Documentation/networking/=
pcs.rst
> new file mode 100644
> index 0000000000000..0bb769d55d328
> --- /dev/null
> +++ b/Documentation/networking/pcs.rst

[ ... ]

> +Starting with a zero-initialized configuration, the following example ad=
ds
> +USXGMII only when :c:func:`fwnode_phylink_pcs_count` finds a PCS referen=
ce.
> +The count is zero when ``pcs-handle`` is absent or ``CONFIG_FWNODE_PCS``=
 is
> +disabled. A reference still counts when its provider has yet to probe::
> +
> +   static int mac_fill_available_pcs(struct phylink_config *config,
> +                                     struct phylink_pcs **available_pcs,
> +                                     unsigned int num_possible_pcs)
> +   {
> +        struct device *dev =3D config->dev;
> +
> +        return fwnode_phylink_pcs_parse(dev_fwnode(dev), available_pcs,
> +                                        num_possible_pcs);
> +   }
> +
> +   static int mac_setup_phylink(struct net_device *netdev)
> +   {
> +      struct phylink_config *config;
> +      int num_possible_pcs;
> +
> +      // ...
> +
> +      config->dev =3D &netdev->dev;
> +
> +      // ...
> +
> +      __set_bit(PHY_INTERFACE_MODE_INTERNAL, config->supported_interface=
s);
> +      __set_bit(PHY_INTERFACE_MODE_SGMII, config->supported_interfaces);
> +      __set_bit(PHY_INTERFACE_MODE_1000BASEX, config->supported_interfac=
es);
> +
> +      num_possible_pcs =3D fwnode_phylink_pcs_count(dev_fwnode(netdev->d=
ev.parent));
> +      if (num_possible_pcs) {
> +          config->num_possible_pcs =3D num_possible_pcs;
> +          config->fill_available_pcs =3D mac_fill_available_pcs;
> +          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->supported_interf=
aces);
> +          __set_bit(PHY_INTERFACE_MODE_USXGMII, config->pcs_interfaces);
> +      }
> +
> +      phylink =3D phylink_create(config, //...

[Severity: Low]
Does the !CONFIG_FWNODE_PCS stub of fwnode_phylink_pcs_count() actually
return 0?

In include/linux/pcs/pcs.h, the stub returns -ENOENT instead of 0, and the
non-stub implementation can also return negative error codes.  With
if (num_possible_pcs), a negative return is treated as true and wraps into
unsigned int config->num_possible_pcs, causing phylink_create() ->
phylink_update_pcs() -> kzalloc_objs() to fail with -ENOMEM.

Should the example check if (num_possible_pcs > 0) (or handle negative
errors) and the text match the stub behavior?

[Severity: Low]
As reported by Jakub Kicinski on v22 [1], does mac_fill_available_pcs()
read pcs-handle from the wrong device?

mac_setup_phylink() counts references on dev_fwnode(netdev->dev.parent),
while mac_fill_available_pcs() parses dev_fwnode(config->dev), which is
&netdev->dev.  A net_device's embedded struct device normally has no
firmware node attached, so fwnode_phylink_pcs_parse() returns -ENODEV and
aborts phylink_create().

mac_fill_available_pcs() should pass dev_fwnode(dev->parent) instead.

[ ... ]

> +Phylink manages PCS attachment, selection and detachment. Each PCS can
> +attach to only one phylink instance at a time. The MAC driver or PCS
> +provider owns the PCS and must keep it and the resources used by its
> +callbacks valid until teardown completes. For a PCS supplied directly by
> +the MAC driver, this means keeping it valid until :c:func:`phylink_destr=
oy`
> +returns. For a provider's PCS, keep it valid until
> +:c:func:`fwnode_pcs_del_provider` returns or managed provider removal
> +completes.

[Severity: High]
In earlier series commit "net: phylink: introduce internal phylink PCS
handling", does phylink_detach_pcss() leave dangling pcs->phylink pointers
on teardown?

drivers/net/phy/phylink.c:phylink_detach_pcss() {
	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
		phylink_pcs_clear_phylink(pl, pl->pcs);
		list_del(&pcs->list);
	}
}

Because the loop passes pl->pcs instead of pcs, every PCS on pl->pcs_list
other than pl->pcs (and all of them when pl->pcs is NULL, such as on
phylink_create() error unwind) retains a dangling pcs->phylink after
kfree(pl).  A later phylink_pcs_change() dereferences freed pl
(use-after-free), and a later phylink_add_pcs() hits WARN(owner, ...) and
refuses to attach the PCS.

[Severity: Medium]
In earlier series commits "net: phylink: make PCS phylink instance access
RCU protected", "net: phylink: introduce internal phylink PCS handling",
and "net: phylink: support PCS provider release", do phylink_stop() and
phylink_start() break the single-instance PCS attachment invariant?

phylink_stop() unconditionally calls phylink_pcs_clear_phylink(pl, pl->pcs)
without checking pl->mac_ops->mac_select_pcs or holding
phylink_pcs_ownership_mutex, setting pcs->phylink to NULL while the PCS
remains linked on pl->pcs_list.  While pl is stopped, another phylink
instance calling phylink_add_pcs() sees pcs->phylink =3D=3D NULL, bypasses
WARN(owner, ...), and calls list_add_tail() on an already-linked list_head,
corrupting both pcs_list lists.

Symmetrically, phylink_start() unconditionally writes
rcu_assign_pointer(pl->pcs->phylink, pl) without checking
pl->mac_ops->mac_select_pcs or holding phylink_pcs_ownership_mutex or
pl->state_mutex.  Guarding both updates with if (pl->mac_ops->mac_select_pc=
s),
as phylink_major_config() does, would preserve pcs->phylink ownership.

[ ... ]

> +Each phylink instance with a non-empty ``pcs_interfaces`` bitmap registe=
rs
> +for PCS provider notifications. When processing a provider addition or
> +removal, the ``pcs_provider_notify()`` callback reparses the available P=
CS
> +through ``fill_available_pcs`` and refreshes the instance's PCS list.

[Severity: Medium]
In earlier series commit "net: phylink: support PCS provider release", does
phylink_del_pcs() skip the RCU grace-period wait on PCS removal?

phylink_del_pcs() clears pcs->phylink directly with
rcu_assign_pointer(pcs->phylink, NULL) instead of calling
phylink_pcs_clear_phylink(pl, pcs), so pl->pcs_rcu_state is never armed
with start_poll_synchronize_rcu().  phylink_pcs_rcu_wait() in
phylink_update_pcs() and phylink_remove_provider_pcs() then returns
immediately:

CPU0                              CPU1
                                  phylink_pcs_change(pcs, up)
                                    rcu_read_lock()
                                    pl =3D rcu_dereference(pcs->phylink)
                                    READ_ONCE(pl->pcs) =3D=3D pcs
phylink_del_pcs(pl, pcs)
  rcu_assign_pointer(pcs->phylink, NULL)
  list_del(&pcs->list)
phylink_pcs_rcu_wait(pl)
  cond_synchronize_rcu(...) /* no-op */
phylink_destroy(pl)
  kfree(pl)
                                    phylink_link_changed(pl, ...)
                                      <-- use-after-free

Calling phylink_pcs_clear_phylink(pl, pcs) from phylink_del_pcs() would arm
pl->pcs_rcu_state so phylink_pcs_rcu_wait() waits for in-flight readers.

[ ... ]

> +With an attached PHY, phylib owns the active advertisement. Phylink limi=
ts
> +the initial PHY advertisement to the validated link modes. A PCS provider
> +refresh subsequently revalidates phylib's current advertisement for
> +phylink's own state. The ethtool settings path filters the request again=
st
> +the currently supported modes before passing it to phylib. Modes filtered
> +out of a request while the PCS is unavailable must be requested again on=
ce
> +those modes are available.

[Severity: Low]
Does this description of a PCS provider refresh match
phylink_pcs_update_phy_capabilities()?

Rather than only revalidating phylib's current advertisement for phylink's
own state, phylink_pcs_update_phy_capabilities() overwrites
phy->advertising (and phy->adv_old and phy->host_interfaces for SFP PHYs)
and sets phy->state =3D PHY_UP with phy_trigger_machine(phy) to renegotiate
the PHY when the advertisement changes or phy->interface is no longer
supported.

[Severity: Medium]
In earlier series commit "net: phylink: support PCS provider release", does
phylink_bringup_phy() mark modes awaiting a late-probing PCS as
user-disabled?

drivers/net/phy/phylink.c:phylink_bringup_phy() {
	/* Restrict the initial PHY advertisement to the validated modes */
	linkmode_copy(phy->advertising, pl->link_config.advertising);
	linkmode_andnot(pl->user_disabled_advertising, phy->supported,
			phy->advertising);
}

Before a late PCS provider registers, phylink_phy_update_capabilities()
strips PCS-dependent modes (such as 2.5G/5G/10G over USXGMII) from
pl->link_config.advertising while leaving them in phy->supported.
Computing pl->user_disabled_advertising from phy->supported minus the
already-narrowed phy->advertising records those modes as user-disabled, so
phylink_pcs_update_phy_capabilities() masks them back out of
phy->advertising once the PCS provider registers.

Computing pl->user_disabled_advertising against pl->supported (or before
narrowing phy->advertising) would avoid suppressing late-PCS modes.

[1] https://lore.kernel.org/r/20261121232652.1365578-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D10
