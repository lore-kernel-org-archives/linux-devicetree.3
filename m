Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797043712;
	b=l7PdGenKlFQ0Gx/neOPR3mTwI0HUyQz33T5Iv7VZRFAgoP8txsw6v8d5ytqAUjWl4CX/
	 lHsy1tIixZGVlDUMnFP73ATcGKgVdy4pidvi9R3FgiG+J6cfE/LkZ1DXdLBPVdQNu8owJ
	 aSB5glz6g79E2E3N4DbP3hSj5OrdcRAeOF484iSXqFG2C3COwmzsoiF0jqWopYn0E/u/u
	 Z9Ald1zmdkFzT/39xtbSbFJ99KglYhZZM6xzDwHvx8pxVXaIMAhTT2IbpBEFNYbtY8qQa
	 zixZdTY9Eeouwcv3Mp853yLpFwDdXfr0VKJTmWg8V70Wi/l4G7XDWazODmkMcNErtDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797043712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SY0GdAnNIC9oWCHHAIl00RG6RCVZYPajXI/Vx4iGPUY=;
	b=TLv+AJ1HXxNUZzoEVTr35osAxzegZmz4/Qw0k+KF8TczQgKlNwTQ5ejJCeMQ++yA8by0
	 gQE1mOm/pOaZVl9r/51kDalCu5HtM9fxrkabyfD7pRSD0ZBbN2q2+C2c4K4GYPaCaaUvS
	 cM1N4FT0Co2FRORpm1+NrHTdaL4qXQ7ZeYV9/kYy24o6bgCn5s+TD1sKf3YYP1rLpvc28
	 nqXH2lSsDHovDNMkvY4Lkt6cXTEIJzPmAHqF8IvH8A29EA72XLdFguIVKcwLGUnIdeYUs
	 ccoW/sE8xOcB4lDT5rYI1X1U2/xvf9zwlEz/vUbeSMasktwOPYrmcRZDaU5UjINP8Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJH9ejr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C38606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJH9ejr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C37771F01566;
	Sat, 12 Dec 2026 02:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797043712;
	bh=SY0GdAnNIC9oWCHHAIl00RG6RCVZYPajXI/Vx4iGPUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EJH9ejr8nPAxNqaxJ0rZhmLoqBTwUnKFNiyA/Tj5W2d+Gre5mPoSScJZgd1kR6/xK
	 1OPlaR4RnbVeNnxW2U/XUW5hsNS7rDaCzJstrCxTMmNp3FZTJmw+KiDJHcCJX3Clie
	 9XsWjfA7k0rkp+7GfIG4gEDG/L2YSGc2oD9kV6G10X0nm0rT/OOIAvyQtKhCLIOqK6
	 o77kp0u9RBjq7QdgnUvdEAmMYq36CQ7+NejJ6DJ1yIm14YVSO7SUc0cHzkQNrCAUFK
	 qXz6GBxV3+c23eHBNFAh5iot6so2SKzttudNDR1r5UTHNToR6ObbU4KihaPupDK4d7
	 /f2CY61uiz06w==
Message-ID: <sashiko-outbox-264903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 03/11] net: dsa: microchip: prepare common code
 to work with IBA transport
Reply-To: sashiko-reviews@lists.linux.dev
To: Tristram.Ha@microchip.com
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211024928.12686-4-Tristram.Ha@microchip.com>
References: <20261211024928.12686-1-Tristram.Ha@microchip.com>
 <20261211024928.12686-4-Tristram.Ha@microchip.com>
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
Date: Sat, 12 Dec 2026 02:48:31 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] net: dsa: microchip: ksz9477_port_teardown() leaks acl_priv
  when iba_off is set
- [Medium] net: dsa: microchip: stale p->stp_state on iba_off in
  ksz_port_stp_state_set()
- [Medium] net: dsa: microchip: dropped hardware updates on iba_off
  desync switch state
- [Medium] net: dsa: microchip: unsynchronized iba_off and synthetic 0
  PHY/PCS reads
- [Medium] net: dsa: microchip: unsynchronized suspending flag races
  with mib_read
- [Medium] net: dsa: microchip: iba_off guards drop state updates and
  return fake zeros
- [Medium] net: dsa: microchip: ksz9477_port_teardown() leaks acl_priv
  when iba_off set
- [Medium] net: dsa: microchip: skipping SW_RESET leaves stale
  VLAN/ALU/mirror state
- [Medium] dsa: ksz: missing iba_off check in
  ksz_phylink_mac_link_down() and MIB work
- [Medium] net: dsa: microchip: ksz_resume() ignores conduit timeout and
  overloads state
- [Low] net: dsa: microchip: dev->no_reset silently skips CPU-port
  phylink config
- [Low] net: dsa: microchip: omit iba_off check in
  ksz_ptp_irq_bus_sync_unlock()
--

commit 623748a7cad357b01b63c92bcfb0a77cdce47b1e
Author: Tristram Ha <tristram.ha@microchip.com>

net: dsa: microchip: prepare common code to work with IBA transport

This commit adds iba_off, no_reset, and suspending flags to struct
ksz_device to skip switch reset, bypass register accesses when in-band
access (IBA) is unavailable, and wait for the conduit on resume.

> diff --git a/drivers/net/dsa/microchip/ksz9477.c b/drivers/net/dsa/microc=
hip/ksz9477.c
> index 43f86b134c486..aa36c0edf13cd 100644
> --- a/drivers/net/dsa/microchip/ksz9477.c
> +++ b/drivers/net/dsa/microchip/ksz9477.c
> @@ -200,6 +200,10 @@ static int ksz9477_pcs_read(struct mii_bus *bus, int=
 phy, int mmd, int reg)
>  	int port =3D ksz_get_sgmii_port(dev);
>  	u16 val;
> =20
> +	/* If IBA is used and is off then access cannot be done. */
> +	if (dev->iba_off)
> +		return 0;
> +
>  	port_sgmii_r(dev, port, mmd, reg, &val);

[Severity: Medium]
Should the dev->iba_off guards return an error instead of silently succeedi=
ng
or fabricating zero-valued reads?

Returning 0 from ksz9477_pcs_read(), ksz9477_pcs_write(), ksz9477_r_phy(),
and ksz9477_w_phy() misleads XPCS and phylib callers into treating 0x0000 as
a valid register value and dropped writes as successful; for example,
phy_suspend() marks phydev->suspended true even though BMCR_PDOWN was never
written, and ksz9477_resume() in micrel.c skips genphy_resume() when
MII_BMCR reads as 0.

Across the other guarded paths (STP state, IRQ masks, FDB/MDB deletion, and
dynamic MAC flushes), updates are silently dropped while dev->iba_off is tr=
ue
with no resynchronization when IBA recovers, leaving hardware permanently o=
ut
of sync with kernel state.  In addition, during the recovery window in comm=
it
"net: dsa: microchip: update IBA driver to handle turning off conduit" where
iba->stopping is cleared before dev->iba_off, unguarded sibling callbacks
still transmit onto an unready conduit while these guarded paths drop
updates, and plain bool dev->iba_off is accessed concurrently without locki=
ng
or READ_ONCE()/WRITE_ONCE().

[ ... ]

> @@ -357,11 +365,14 @@ static int ksz9477_reset_switch(struct ksz_device *=
dev)
>  	u32 data32;
> =20
>  	/* reset switch */
> -	ksz_cfg(dev, REG_SW_OPERATION, SW_RESET, true);
> +	if (!dev->no_reset) {
> +		ksz_cfg(dev, REG_SW_OPERATION, SW_RESET, true);
> =20
> -	/* turn off SPI DO Edge select */
> -	regmap_update_bits(ksz_regmap_8(dev), REG_SW_GLOBAL_SERIAL_CTRL_0,
> -			   SPI_AUTO_EDGE_DETECTION, 0);
> +		/* turn off SPI DO Edge select */
> +		regmap_update_bits(ksz_regmap_8(dev),
> +				   REG_SW_GLOBAL_SERIAL_CTRL_0,
> +				   SPI_AUTO_EDGE_DETECTION, 0);
> +	}

[Severity: Medium]
Does skipping SW_RESET leave stale VLAN, ALU, and mirroring state active
across a warm reboot, kexec, or driver rebind?

Nothing in ksz9477_reset_switch() or ksz9477_setup() invokes
dev->prepare_setup or clears the hardware tables that SW_RESET normally
wipes.  As a result, previously enabled VLAN filtering can strand standalone
ports, ksz9477_port_vlan_add() and ksz9477_fdb_add() read-modify-write stale
port masks into newly added entries, and uncleared PORT_MIRROR_SNIFFER bits
in P_MIRROR_CTRL keep mirroring active while making ksz9477_port_mirror_add=
()
fail with -EBUSY for any other sniffer port.

When dev->no_reset is set, the switch should explicitly clear the VLAN tabl=
e,
ALU dynamic and static tables, and per-port mirroring and VLAN filtering
registers (or invoke dev->prepare_setup).

[ ... ]

> @@ -588,6 +599,11 @@ static int ksz9477_r_phy(struct ksz_device *dev, u16=
 addr, u16 reg, u16 *data)
>  			break;
>  		}
>  	} else {
> +		/* If IBA is used and is off then access cannot be done. */
> +		if (dev->iba_off) {
> +			*data =3D 0;
> +			return 0;
> +		}
>  		ret =3D ksz_pread16(dev, addr, 0x100 + (reg << 1), &val);
>  		if (ret)
>  			return ret;

[Severity: Medium]
Can the unsynchronized dev->iba_off check combined with returning 0 corrupt
PHY and PCS registers during a read-modify-write?

dev->iba_off is a plain bool written asynchronously in check_queue_work()
without holding user_mii_bus->mdio_lock or the PCS mdio_lock.  A concurrent
phy_modify() or XPCS modify can observe synthetic 0 on the read and then
write the masked result to hardware once dev->iba_off clears:

CPU0                                CPU1
__mdiobus_modify_changed()
  ksz9477_r_phy()
    if (dev->iba_off) -> 0
                                    check_queue_work()
                                      dev->iba_off =3D false
  new =3D (0 & ~mask) | set
  ksz9477_w_phy(..., new)           <-- zeroes unmasked PHY bits

This clears unrelated bits such as BMCR_ANENABLE, speed, duplex, or
interrupt masks.  Returning a negative errno (such as -ENETDOWN) when IBA is
unavailable and synchronizing dev->iba_off transitions avoids both the RMW
clobbering and the data races across MDIO, ALU, and IRQ contexts.

[ ... ]

> @@ -860,6 +884,10 @@ int ksz9477_fdb_del(struct dsa_switch *ds, int port,
>  	if (ksz9477_link_local_is_trapped(dev, addr))
>  		return 0;
> =20
> +	/* If IBA is used and is off then access cannot be done. */
> +	if (dev->iba_off)
> +		return 0;
> +
>  	mutex_lock(&dev->alu_mutex);

[Severity: Medium]
Will returning 0 here leave stale static FDB entries in hardware once IBA
recovers?

When the conduit is down and dev->iba_off is true, ksz9477_fdb_del() and
ksz9477_mdb_del() report success to DSA/switchdev without removing the entry
from the ALU tables, while ksz9477_flush_dyn_mac_table(),
ksz_irq_bus_sync_unlock(), and ksz9477_phylink_mac_link_up() (for non-CPU
xMII ports) silently drop their hardware writes.  Because check_queue_work()
clears dev->iba_off without replaying these updates, switch hardware remains
out of sync with kernel state after the conduit comes back up.

[ ... ]

> @@ -2214,6 +2246,10 @@ static void ksz9477_port_teardown(struct dsa_switc=
h *ds, int port)
>  {
>  	struct ksz_device *dev =3D ds->priv;
> =20
> +	/* If IBA is used and is off then access cannot be done. */
> +	if (dev->iba_off)
> +		return;
> +
>  	if (dsa_is_user_port(ds, port))
>  		ksz9477_port_acl_free(dev, port);
>  }

[Severity: Medium]
Does this early return leak dev->ports[port].acl_priv for every user port?

ksz9477_port_acl_init() allocates acl_priv with unmanaged kzalloc_obj(), and
ksz9477_port_acl_free() is the only place that calls kfree() on it.  Only
ksz9477_acl_port_disable() touches switch registers, so the dev->iba_off
guard should skip the hardware disable step rather than bypassing the
kfree().

[Severity: Medium]
Can unbinding or hot-unplugging the conduit trigger this acl_priv leak
deterministically?

In ksz_iba_remove(), ksz_iba_stop_transfers() sets dev->iba_off =3D true be=
fore
ksz_switch_remove() runs dsa_unregister_switch() -> ksz9477_port_teardown(),
so every teardown triggered by conduit supplier unbind or removal while the
conduit is down skips ksz9477_port_acl_free() and permanently leaks the
per-port struct ksz9477_acl_priv allocations.

> @@ -2238,6 +2274,10 @@ void ksz9477_phylink_mac_link_up(struct phylink_co=
nfig *config,
> =20
>  	p->speed =3D speed;
> =20
> +	/* No need to change for IBA. */
> +	if ((dev->no_reset && port =3D=3D dev->cpu_port) || dev->iba_off)
> +		return;
> +
>  	ksz9477_port_set_xmii_speed(dev, port, speed);

[Severity: Low]
Why is dev->no_reset used to skip CPU-port phylink configuration here and in
ksz_phylink_need_config()?

This silently ignores Device Tree CPU-port XMII and fixed-link pause
settings (leaving P_XMII_CTRL_0/P_XMII_CTRL_1 at boot values even though
ksz9477_port_setup() still sets the force flow-control bits), and the commit
message only mentions skipping the switch software reset for dev->no_reset.

> diff --git a/drivers/net/dsa/microchip/ksz_common.c b/drivers/net/dsa/mic=
rochip/ksz_common.c
> index 86959d5ac16eb..67697922f8dc4 100644
> --- a/drivers/net/dsa/microchip/ksz_common.c
> +++ b/drivers/net/dsa/microchip/ksz_common.c

[ ... ]

> @@ -2518,10 +2518,15 @@ void ksz_irq_bus_sync_unlock(struct irq_data *d)
>  	struct ksz_device *dev =3D kirq->dev;
>  	int ret;
> =20
> +	/* If IBA is used and is off then access cannot be done. */
> +	if (dev->iba_off)
> +		goto done;
> +
>  	ret =3D ksz_write8(dev, kirq->reg_mask, kirq->masked);
>  	if (ret)
>  		dev_err(dev->dev, "failed to change IRQ mask\n");
> =20
> +done:
>  	mutex_unlock(&dev->lock_irq);
>  }

[Severity: Low]
Does ksz_ptp_irq_bus_sync_unlock() in drivers/net/dsa/microchip/ksz_ptp.c
need the same dev->iba_off guard?

On PTP-capable KSZ9477-family switches with an IRQ line, ksz_teardown() fre=
es
per-port PTP message IRQs via ksz_ptp_irq_free() -> free_irq(), which calls
ksz_ptp_irq_bus_sync_unlock() and unconditionally issues ksz_write16().  Du=
ring
the window after NETDEV_UP where iba->stopping is false while dev->iba_off =
is
still true, teardown will emit failing IBA register writes and up to 800 ms
timeouts per IRQ.

> @@ -2758,6 +2763,13 @@ void ksz_phylink_mac_link_down(struct phylink_conf=
ig *config,
>  	struct dsa_port *dp =3D dsa_phylink_to_port(config);
>  	struct ksz_device *dev =3D dp->ds->priv;
> =20
> +	/* This is called during system suspend where mib_read_interval is not
> +	 * empty.  Even though the subsequent call will cancel the task, it is
> +	 * better not to start it here.
> +	 */
> +	if (dev->suspending)
> +		return;
> +
>  	/* Read all MIB counters when the link is going down. */

[Severity: Medium]
Should ksz_phylink_mac_link_down() and ksz_mib_read_work() also check
dev->iba_off?

If the system suspends and resumes while the conduit stays down,
ksz_switch_resume() clears dev->suspending while dev->iba_off remains true.
A subsequent link-down event then schedules dev->mib_read, and
ksz_mib_read_work() polls MIB registers across all ports without checking
dev->iba_off and unconditionally reschedules itself every mib_read_interval,
causing repeated IBA errors or spurious half-duplex errata warnings on
zeroed reads.

> @@ -2829,6 +2841,10 @@ void ksz_port_stp_state_set(struct dsa_switch *ds,=
 int port, u8 state)
>  	const u16 *regs;
>  	u8 data;
> =20
> +	/* If IBA is used and is off then access cannot be done. */
> +	if (dev->iba_off)
> +		return;
> +
>  	regs =3D dev->info->regs;

[Severity: Medium]
Does returning early here leave dev->ports[port].stp_state stale compared to
DSA's dp->stp_state?

dsa_port_set_state() updates dp->stp_state unconditionally after calling
port_stp_state_set(), so if a port transitions to BR_STATE_DISABLED or
BR_STATE_BLOCKING while dev->iba_off is true, p->stp_state stays at
BR_STATE_FORWARDING.  Once IBA recovers, ksz_update_port_member() reads
stale other_p->stp_state and adds the disabled port to hardware forwarding
masks, and ksz_port_bridge_flags() replays the stale forwarding state back
into P_STP_CTRL.

[ ... ]

> @@ -3759,7 +3779,24 @@ int ksz_resume(struct dsa_switch *ds)
>  {
>  	struct ksz_device *dev =3D ds->priv;
> =20
> -	if (dev->mib_read_interval)
> +	/* IBA needs to wait for link up and tx queue ready to be able to
> +	 * send.  Note the suspending indication is false in normal suspend
> +	 * but is true when called by IBA driver as waiting is already done to
> +	 * get the variable iba_off to turn off.
> +	 */
> +	if (dev->management_rcv && !dev->iba_off && !dev->suspending) {
> +		struct dsa_port *dp =3D dsa_to_port(ds, dev->cpu_port);
> +		int timeout =3D 200;
> +
> +		/* For USB MAC driver like LAN78XX using old PHY model there
> +		 * is no wait to get transmit queue ready, but for new driver
> +		 * using phylink model the wait can be up to 200 ms.
> +		 */
> +		while ((!netif_carrier_ok(dp->conduit) ||
> +			qdisc_tx_is_noop(dp->conduit)) && timeout--)
> +			usleep_range(1000, 1100);
> +	}
> +	if (dev->mib_read_interval && !dev->iba_off)
>  		schedule_delayed_work(&dev->mib_read, dev->mib_read_interval);
>  	return 0;
>  }

[Severity: Medium]
What happens if the conduit is still not ready after the 200 ms poll loop
expires?

ksz_resume() ignores the timeout and returns 0, even though
check_queue_work() in ksz_iba.c itself allows 400 ms for phylink conduit
MACs.  dsa_switch_resume() then runs dsa_user_resume() under rtnl_lock(),
which issues IBA register transfers over noop_qdisc; noop_enqueue() returns
NET_XMIT_CN (mapped to 0 by net_xmit_eval()), so each attempt stalls for the
full 800 ms IBA timeout while holding rtnl_lock() and starving
linkwatch_event() from activating the conduit qdisc.

In addition, overloading dev->suspending as a "skip wait" flag for
check_queue_work() lets an unsynchronized workqueue call clobber
dev->suspending during a concurrent PM suspend.

> @@ -4186,6 +4223,7 @@ int ksz_switch_suspend(struct device *dev)
>  {
>  	struct ksz_device *priv =3D dev_get_drvdata(dev);
> =20
> +	priv->suspending =3D true;
>  	return dsa_switch_suspend(priv->ds);
>  }
>  EXPORT_SYMBOL(ksz_switch_suspend);
> @@ -4194,6 +4232,7 @@ int ksz_switch_resume(struct device *dev)
>  {
>  	struct ksz_device *priv =3D dev_get_drvdata(dev);
> =20
> +	priv->suspending =3D false;
>  	return dsa_switch_resume(priv->ds);
>  }

[Severity: Medium]
Can an unsynchronized write to priv->suspending race with
ksz_phylink_mac_link_down() and re-arm dev->mib_read after ksz_suspend()
cancels it?

dsa_switch_suspend() only suspends user ports (dsa_port_is_initialized()), =
so
phylink_resolve() on CPU or DSA ports can still run concurrently on
system_power_efficient_wq:

CPU0                                CPU1
                                    phylink_resolve() [CPU/DSA port]
                                      ksz_phylink_mac_link_down()
                                        if (dev->suspending) -> false
ksz_switch_suspend()
  priv->suspending =3D true
  dsa_switch_suspend()
    ksz_suspend()
      cancel_delayed_work_sync(...)
                                        schedule_delayed_work(
                                          &dev->mib_read, 0)
                                          <-- re-armed after cancel

This leaves background MIB register reads executing while the switch or its
transport is suspended.  Using disable_delayed_work_sync() on suspend and
enable_delayed_work() on resume (or serializing the state check and
scheduling with a lock) would close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211024928.1268=
6-1-Tristram.Ha@microchip.com?part=3D3
