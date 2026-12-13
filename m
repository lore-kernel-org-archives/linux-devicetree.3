Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197963;
	b=JCFs6TljSLdEPrq/gBkLIsr/Kq4b8aBNu3pCZDo4WrP5z+c2LRjQVCSHSNvTfO2DXsm5
	 lWiAKp7nw/wGX+mtHzqVzVDzLEpau4gqSBvrSgYNkfSG/Bw31FMIhecQRjaCvc0Wz1aUl
	 GwQi/gpZrN3nUkzBcIbogbY4jyFeqvdhxBq7d/3tjc4m1FSDonZhiH+6XGo0/ou50MsEJ
	 Qo1JmVZOX7hRuhMt2cFsi67D2DwFRzgF5OdNj1UCCXurN5sTH6A4REgcumtEcmjrqTCdg
	 OSk0vjSVI0aIUrEZ4wA1AAYDoAS4jSnP7j1fRDN/1vugw3Nn6zygi8PCvglD46rR9SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197963;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tGF8PlaIhROXjHfat5kVZul5A8alMc3a1Vas/CCgiEs=;
	b=Yqj+mUK5bQ6VBT9bwRdxmM1SrLf2TmocqmEI0/rD1ciE9L7hQsEmnejhsIXsoGnMeeLp
	 RyFE9rfimLnhx6tsU6CCMFKsfMckjdYBIwICbn+Ud0cpREgEYF+WsGrOSfcY18hMooYzU
	 2ffhZbb7Ifzx2W/0iXliRQ3DUe/4tqFOvK9f9MZCeLfXl4JEL4v+IMimb7XUa3cx83Did
	 hcxxHqMqoP+iUZeqGpjxb8yUXk3qqXP7r33tYYct27JMaN+NSUJRGV+Xa88fabSZVdo0R
	 RoFqlrdaAkEoJ2Grw3uAFDMgjT1oQN/mTHs7m8zDuxKl+9dijOPFGp7AbaQ4Jtdd0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SinFsKb8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E9F606A31D
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SinFsKb8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68DF81F00936;
	Sun, 13 Dec 2026 21:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197963;
	bh=tGF8PlaIhROXjHfat5kVZul5A8alMc3a1Vas/CCgiEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SinFsKb8YAm7q9CQiufUTM+b4ZYGqP1rd75w3o4/LOPQzI5e00fwCPBX0JHOHHbzH
	 tq/kUyXSdvMTGZqlqsF8z/vaOLwomLGq5BqnN+AUV1nJ5ALBNF6aezhCZXwx8/gh9n
	 dzJgsKqG/iDfngmau8v45p4NBWRNaOy0/koUH+uNLjTOqEGfKk3R2nbYkz0VvszHSl
	 a20qLgROUDP7RwSCwn9gPK8KVlyQUQmEgYivXcQdO6NROazsSnBSAwIImyfCNgr5cU
	 Gqd0XW/fyCuXT+Eyu7ufj/GAMaO1sUIyN808glCSnQZdpbX0pmoiYP5u+ljjVGh7AB
	 5azgBKYWXlPXQ==
Message-ID: <sashiko-outbox-267302@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v4 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gleb Pesin" <dormancygrace@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-8-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
 <20261212-mt7620-dsa-rfc-draft-20261208-v4-8-a2e0513944e9@gmail.com>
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
Date: Sun, 13 Dec 2026 21:39:23 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Medium] net: dsa: mt7530: imply weakens mandatory tagger dependencies
  in Kconfig
- [Medium] net: dsa: mt7530: unconditional dsa_supports_eee() breaks EEE
  reporting
- [Medium] net: dsa: mt7530: mt7620_setup() omits LOCAL_EN in MT753X_AGC
- [Medium] net: dsa: mt7530: mt7620_phylink_mac_link_up() ignores pause
  settings
- [Medium] net: dsa: mt7530: bus->read_c45 set on C22-only MT7620 fails
  MDIO scan
- [Medium] net: dsa: mt7530: unbalanced devm resources in mt7620_setup()
  and mdio
- [Medium] net: dsa: mt7530: mt7988_shutdown() leaves MT7620 stats_work
  running
- [Medium] net: dsa: mt7530: mt7620_link_irq() triggers PHY work while
  PHY_HALTED
- [Medium] net: dsa: mt7530: unlocked ISR/IMR reads race in
  mt7620_link_irq()
- [Medium] net: dsa: mt7530: wasteful 50 Hz polling and reads in
  mt7620_mib_update()
- [Low] net: dsa: mt7530: MT7620 ethtool -S duplicates standard
  rtnl_link_stats64
- [Low] net: dsa: mt7530: mt7620_setup() allows CPU or DSA roles on port
  5
--

commit 3b430240dad7de201a5aada97ac31f24b2157035
Author: Gleb Pesin <dormancygrace@gmail.com>

net: dsa: mt7530: add the MT7620 integrated switch

This commit adds support for the memory-mapped MT7620 integrated switch to
the mt7530 DSA driver, including its 16-entry VID-mapped VLAN table,
software-extended MIB counters, MAC-managed PHY link interrupt, and fixed
MAC configuration.

Link: https://github.com/openwrt/openwrt/pull/24493

> diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
> index 5af8bc1a4dce3..e21145b03da31 100644
> --- a/drivers/net/dsa/Kconfig
> +++ b/drivers/net/dsa/Kconfig
> @@ -30,8 +30,9 @@ source "drivers/net/dsa/lantiq/Kconfig"
> =20
>  config NET_DSA_MT7530
>  	tristate "MediaTek MT7530 and MT7531 Ethernet switch support"
> -	select NET_DSA_TAG_MTK
>  	select REGMAP_IRQ
> +	imply NET_DSA_TAG_MTK
> +	imply NET_DSA_TAG_MTK_OOB
>  	imply NET_DSA_MT7530_MDIO
>  	imply NET_DSA_MT7530_MMIO
>  	help

[Severity: Medium]
Should NET_DSA_TAG_MTK and NET_DSA_TAG_MTK_OOB stay selected rather than
implied?

Replacing select with imply allows configurations where NET_DSA_MT7530=3Dy
while the required tagger is disabled or built as a module, causing
dsa_register_switch() to fail at runtime.  net/dsa/Kconfig states that
drivers must select the appropriate tagging formats, and this dependency
relaxation is also not mentioned in the commit message.

> diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> index 4fab10e89f0fc..c0aa0aacdc824 100644
> --- a/drivers/net/dsa/mt7530.c
> +++ b/drivers/net/dsa/mt7530.c

[ ... ]

> @@ -52,6 +53,142 @@ static struct mt753x_pcs *pcs_to_mt753x_pcs(struct ph=
ylink_pcs *pcs)
>  	return container_of(pcs, struct mt753x_pcs, pcs);
>  }
> =20

[ ... ]

> +static void mt7620_mib_update(struct mt7530_priv *priv)
> +{
> +	u32 raw[MT7530_NUM_PORTS][ARRAY_SIZE(mt7620_mib)];
> +	unsigned long ports =3D BIT(6);
> +	int port, i;
> +
> +	if (++priv->mib_port_intervals =3D=3D MT7620_MIB_PORT_INTERVALS) {
> +		ports =3D GENMASK(MT7530_NUM_PORTS - 1, 0);
> +		priv->mib_port_intervals =3D 0;
> +	}
> +
> +	for_each_set_bit(port, &ports, MT7530_NUM_PORTS) {
> +		for (i =3D 0; i < ARRAY_SIZE(mt7620_mib); i++) {
> +			const struct mt7620_mib_desc *m =3D &mt7620_mib[i];
> +			u32 val;
> +
> +			regmap_read(priv->regmap, 0x4000 + port * 0x100 +
> +				    m->offset, &val);
> +			raw[port][i] =3D (val >> m->shift) & m->mask;
> +		}
> +	}

[Severity: Medium]
Can mt7620_mib_update() avoid polling unsupported and disabled ports and
reading packed registers twice?

With always_poll set and poll_interval_ms at 20, this work item runs at
50 Hz from probe onward even when no user ports are enabled, preventing
idle sleep on the single-core MIPS SoC.  Every 10th tick it also polls
unsupported port 5 and any disabled ports.

In addition, mt7620_mib[] packs two 16-bit counters into each of offsets
0x10, 0x20, 0x2c, and 0x30, so iterating per entry issues 13 regmap_read()
calls per port (each taking an irqsave spinlock in regmap-mmio) instead of
9, adding 320 redundant locked MMIO reads per second.

[ ... ]

> +static irqreturn_t mt7620_link_irq(int irq, void *data)
> +{
> +	struct mt7530_priv *priv =3D data;
> +	struct phy_device *phydev;
> +	u32 status, mask;
> +	int port;
> +
> +	regmap_read(priv->regmap, MT7620_ISR, &status);
> +	regmap_read(priv->regmap, MT7620_IMR, &mask);
> +	status &=3D GENMASK(4, 0) & ~mask;
> +	if (!status)
> +		return IRQ_NONE;
> +	regmap_write(priv->regmap, MT7620_ISR, status);
> +
> +	for (port =3D 0; port < MT7530_NUM_PHYS; port++) {
> +		phydev =3D mdiobus_get_phy(priv->internal_mdio, port);
> +		if ((status & BIT(port)) && phydev)
> +			phy_mac_interrupt(phydev);
> +	}
> +
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can reading MT7620_ISR before MT7620_IMR without a lock shared with
mt7620_port_irq_enable() lose a fresh link interrupt?

If port p is closed with a stale bit set in MT7620_ISR while another port
triggers mt7620_link_irq():

CPU0 (mt7620_link_irq)            CPU1 (mt7620_port_irq_enable)
regmap_read(MT7620_ISR, &status)
  /* includes stale BIT(p) */
                                  regmap_write(MT7620_ISR, BIT(p))
                                  regmap_clear_bits(MT7620_IMR, BIT(p))
regmap_read(MT7620_IMR, &mask)
  /* BIT(p) is now unmasked */
regmap_write(MT7620_ISR, status)  <-- clears fresh event on port p
phy_mac_interrupt(phydev_p)       <-- spurious interrupt before start

Because MT7620_ISR is write-1-to-clear and the port uses PHY_MAC_INTERRUPT
without polling, clearing a newly latched event on port p can drop a link
transition.  Serializing MT7620_ISR and MT7620_IMR accesses under a shared
lock and reading MT7620_IMR first avoids pairing stale status with newly
unmasked bits.

[ ... ]

> @@ -688,6 +825,9 @@ mt753x_phy_read_c45(struct mii_bus *bus, int port, in=
t devad, int regnum)
>  {
>  	struct mt7530_priv *priv =3D bus->priv;
> =20
> +	if (!priv->info->phy_read_c45)
> +		return -EOPNOTSUPP;
> +
>  	return priv->info->phy_read_c45(priv, port, devad, regnum);
>  }
> =20
> @@ -705,9 +845,40 @@ mt753x_phy_write_c45(struct mii_bus *bus, int port, =
int devad, int regnum,
>  {
>  	struct mt7530_priv *priv =3D bus->priv;
> =20
> +	if (!priv->info->phy_write_c45)
> +		return -EOPNOTSUPP;
> +
>  	return priv->info->phy_write_c45(priv, port, devad, regnum, val);
>  }

[Severity: Medium]
Will returning -EOPNOTSUPP here abort MDIO bus registration if Clause 45
scanning runs on MT7620?

mt7530_register_mdio() unconditionally assigns bus->read_c45 and
bus->write_c45 even though mt753x_table[ID_MT7620] leaves phy_read_c45 and
phy_write_c45 NULL.  When __mdiobus_register() invokes
mdiobus_scan_bus_c45() (for example when no mdio DT child node is present
and an unmasked address does not answer C22), get_phy_c45_devs_in_pkg()
converts -EOPNOTSUPP to -EIO, causing mdiobus_scan_bus_c45() to abort
registration.  Only setting bus->read_c45 and bus->write_c45 when the
chip provides those callbacks prevents C45 scanning altogether.

> +static void mt7620_get_ethtool_stats(struct dsa_switch *ds, int port, u6=
4 *data)
> +{
> +	struct mt7530_priv *priv =3D ds->priv;
> +	int i;
> +
> +	spin_lock_bh(&priv->stats_lock);
> +	for (i =3D 0; i < priv->info->num_mib_counters; i++)
> +		data[i] =3D priv->ports[port].mib[i].value;
> +	spin_unlock_bh(&priv->stats_lock);
> +}

[Severity: Low]
Does exporting all 13 entries of mt7620_mib[] via ethtool -S duplicate
standard statistics already reported by mt7620_get_stats64()?

Counters such as tx_good_packets, tx_bad_packets, tx_bytes, tx_dropped,
rx_good_packets, rx_bad_packets, and rx_bytes are already exposed through
rtnl_link_stats64.  ethtool -S should only expose driver-private counters
that have no standard interface, as mt7530_mib[] does.

[ ... ]

> @@ -1405,6 +1586,22 @@ mt753x_cpu_port_enable(struct dsa_switch *ds, int =
port)
>  			   PCR_PORT_VLAN_MASK, MT7530_PORT_FALLBACK_MODE);
>  }
> =20
> +static void mt7620_port_irq_enable(struct mt7530_priv *priv, int port)
> +{
> +	/* The PHY has been attached before the user port is opened. */
> +	regmap_write(priv->regmap, MT7620_ISR, BIT(port));
> +	regmap_clear_bits(priv->regmap, MT7620_IMR, BIT(port));
> +}
> +
> +static void mt7620_port_irq_disable(struct mt7530_priv *priv, int port)
> +{
> +	if (port >=3D MT7530_NUM_PHYS)
> +		return;
> +
> +	regmap_set_bits(priv->regmap, MT7620_IMR, BIT(port));
> +	synchronize_irq(priv->irq);
> +}

[Severity: Medium]
Can mt7620_link_irq() re-queue phydev->state_queue while the PHY is
PHY_HALTED?

dsa_port_disable_rt() calls phylink_stop() before mt7530_port_disable(),
so MT7620_IMR stays unmasked while phy_stop() powers down the PHY (which
itself drops the link and asserts MT7620_ISR) and calls
phy_stop_machine().  synchronize_irq() waits for mt7620_link_irq(), not
for the phydev->state_queue work it just scheduled:

CPU0 (port close / unbind)        CPU1 (mt7620_link_irq / kworker)
dsa_port_disable_rt()
  phylink_stop() -> phy_stop()
    phydev->state =3D PHY_HALTED
    phy_suspend() /* drops link */
    phy_stop_machine()
                                  mt7620_link_irq()
                                    phy_mac_interrupt(phydev)
                                      mod_delayed_work(&state_queue, 0)
  mt7530_port_disable()
    mt7620_port_irq_disable()
      synchronize_irq(priv->irq)
dsa_user_destroy()
  phy_disconnect() /* PHY_HALTED: skips phy_stop() */
  free_netdev(user_dev)
                                  phy_state_machine()
                                    phy_suspend()  <-- use-after-free

Because MT7620 PHYs bind to the dedicated mt7620-ephy driver,
phy_detach_internal() neither unbinds the driver nor cancels
phydev->state_queue, allowing phy_state_machine() to outlive
free_netdev(user_dev) and mutex_destroy(&priv->reg_mutex).  On port
reopen, the same window (and unmasking IMR before phylink_start()) lets
phy_state_machine() run phy_suspend() outside phydev->lock after
phy_start() resumes the PHY, powering the link back down.

[ ... ]

> @@ -3075,6 +3393,44 @@ mt7531_mac_config(struct dsa_switch *ds, int port,=
 unsigned int mode,
>  	}
>  }
> =20
> +static void mt7620_phylink_mac_config(struct phylink_config *config,
> +				      unsigned int mode,
> +				      const struct phylink_link_state *state)
> +{
> +	/* Integrated PHY status is synchronized by the switch's PPSC. */
> +}
> +
> +static void mt7620_phylink_mac_link_down(struct phylink_config *config,
> +					 unsigned int mode,
> +					 phy_interface_t interface)
> +{
> +	struct dsa_port *dp =3D dsa_phylink_to_port(config);
> +	struct mt7530_priv *priv =3D dp->ds->priv;
> +
> +	if (dp->index =3D=3D 6)
> +		return;
> +	regmap_clear_bits(priv->regmap, MT753X_PMCR_P(dp->index),
> +			  PMCR_MAC_TX_EN | PMCR_MAC_RX_EN);
> +}
> +
> +static void mt7620_phylink_mac_link_up(struct phylink_config *config,
> +				       struct phy_device *phydev,
> +				       unsigned int mode,
> +				       phy_interface_t interface,
> +				       int speed, int duplex,
> +				       bool tx_pause, bool rx_pause)
> +{
> +	struct dsa_port *dp =3D dsa_phylink_to_port(config);
> +	struct mt7530_priv *priv =3D dp->ds->priv;
> +
> +	if (dp->index =3D=3D 6)
> +		return;
> +	regmap_write(priv->regmap, MT753X_PMCR_P(dp->index),
> +		     PMCR_IFG_XMIT(1) | PMCR_MAC_MODE |
> +		     PMCR_MAC_TX_EN | PMCR_MAC_RX_EN |
> +		     PMCR_BACKOFF_EN | PMCR_BACKPR_EN);
> +}

[Severity: Medium]
Why does mt7620_phylink_mac_link_up() ignore tx_pause and rx_pause when
mt753x_phylink_get_caps() advertises MAC_ASYM_PAUSE and MAC_SYM_PAUSE?

When userspace configures manual flow control via ethtool -A, phylink
accepts the settings and reports them as active in ethtool -a, but
leaving PMCR out of force mode lets PPSC auto-polling keep overriding MAC
flow control.

[ ... ]

> @@ -3296,6 +3652,122 @@ static const struct phylink_pcs_ops mt7530_pcs_op=
s =3D {
>  	.pcs_an_restart =3D mt7530_pcs_an_restart,
>  };
> =20
> +static int mt7620_setup(struct dsa_switch *ds)
> +{
> +	struct mt7530_priv *priv =3D ds->priv;
> +	struct reset_control *rst_ephy;
> +	int ret, port;
> +
> +	if (!dsa_is_cpu_port(ds, 6) || dsa_is_user_port(ds, 5))
> +		return -EINVAL;

[Severity: Low]
Should this check !dsa_is_unused_port(ds, 5) instead of
dsa_is_user_port(ds, 5)?

A device tree describing port 5 as a CPU or DSA port bypasses this check
even though MT7620 does not support port 5 and mt7620_mac_port_get_caps()
leaves it with no supported interfaces or capabilities.

[ ... ]

> +		regmap_update_bits(priv->regmap, MT7530_PPBV1_P(port),
> +				   G0_PORT_VID_MASK, 0);
> +	}
> +
> +	regmap_update_bits(priv->regmap, MT7620_GMACCR,
> +			   MAX_RX_JUMBO_MASK | MAX_RX_PKT_LEN_MASK,
> +			   MAX_RX_JUMBO(2) | MAX_RX_PKT_LEN_JUMBO);

[Severity: Medium]
Does mt7620_setup() also need to set LOCAL_EN in MT753X_AGC after
resetting the switch?

Both mt7530_setup() and mt7531_setup_common() set LOCAL_EN in MT753X_AGC;
without it, local-port mirroring (mirroring traffic received on the
monitor port back out the same port) silently drops frames even though
mt753x_port_mirror_add() succeeds.

[ ... ]

> @@ -3324,7 +3796,7 @@ mt753x_setup(struct dsa_switch *ds)
>  	if (ret && priv->irq_domain)
>  		mt7530_free_mdio_irq(priv);
> =20
> -	if (!ret && priv->bus) {
> +	if (!ret && (priv->bus || ops->always_poll)) {
>  		ops->update(priv);
>  		schedule_delayed_work(&priv->stats_work,
>  				      msecs_to_jiffies(ops->poll_interval_ms));

[Severity: Medium]
Will priv->stats_work keep running after mt7988_shutdown() on MT7620?

mt7988_shutdown() only calls dsa_switch_shutdown(), which does not invoke
ds->ops->teardown(), and device_shutdown() does not run devres cleanup.
During reboot, poweroff, or kexec, the 20 ms stats_work will continue
issuing MMIO reads after shutdown completes.

> @@ -3338,13 +3810,20 @@ mt753x_teardown(struct dsa_switch *ds)
>  {
>  	struct mt7530_priv *priv =3D ds->priv;
> =20
> -	if (priv->bus)
> +	if (priv->info->irq_teardown)
> +		priv->info->irq_teardown(priv);
> +	if (priv->bus || priv->info->stats_ops->always_poll)
>  		cancel_delayed_work_sync(&priv->stats_work);
>  }

[Severity: Medium]
Should the devm resources acquired in mt7620_setup() and
mt7620_setup_mdio() be released symmetrically in mt753x_teardown() or
moved to probe?

mt7620_setup() acquires an exclusive ephy reset control into a local
variable via devm_reset_control_get_exclusive(), and mt7620_setup_mdio()
registers the internal MDIO bus, a non-shared IRQ, and a devm action.  If
ds->ops->setup() is called again after ds->ops->teardown() without device
unbind (for instance in a multi-switch DSA tree),
__reset_control_get_internal() hits WARN_ON(!rstc->shared || !shared) and
returns -EBUSY, and the IRQ/MDIO registrations leak or fail with -EBUSY.

>  static int mt753x_set_mac_eee(struct dsa_switch *ds, int port,
>  			      struct ethtool_keee *e)
>  {
> +	struct mt7530_priv *priv =3D ds->priv;
> +
> +	if (!priv->info->phylink_mac_ops->mac_enable_tx_lpi)
> +		return -EOPNOTSUPP;
> +
>  	if (e->tx_lpi_timer > 0xFFF)
>  		return -EINVAL;

[Severity: Medium]
Does guarding only mt753x_set_mac_eee() leave ethtool --show-eee
succeeding on MT7620?

mt7530_switch_ops still sets .support_eee =3D dsa_supports_eee
unconditionally.  Because mt7620_phylink_mac_ops omits mac_enable_tx_lpi,
phylink sets mac_supports_eee_ops to false, so phylink_ethtool_get_eee()
skips its MAC EEE guard and calls phy_ethtool_get_eee(), returning 0
instead of -EOPNOTSUPP; ethtool --set-eee also returns -ENODEV before
reaching mt753x_set_mac_eee() if no PHY is attached.  A .support_eee
callback returning !!priv->info->phylink_mac_ops->mac_enable_tx_lpi
handles both paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-mt7620-dsa=
-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com?part=3D8
