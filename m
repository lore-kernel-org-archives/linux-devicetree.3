Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492170;
	b=HFjnc/sSbGtXQga0uzb1DHe5/OCqGo6B6Ieum4+IO1Q2sX061QqpqYl2Y5O8KOZaKCgV
	 QaP/pcuaKunLkWLCe7y2ibSETVnbrULhyeVbtsqfq4dlY8CPaBCXQRoReD+gU1WMwLcyT
	 fRx3lQjU6VZFq4xo2JFm7hR/vopyAEB6Xeko7ldN/VktxgGAMQOC63YLZznLXMljODl1X
	 jJB4HaGe2OSA8RJsXbeUHc0p/bNqihm/uy5MLu7b3UMCun2gI29XJzAzIxpK5UDPocdvX
	 2zG/E0zkQWItQ2DsZV/og2NpTpR9npW+I7JMSclBAQLeTIM36QMrvCLlwQHSI73BU+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RViyiG8LgEHhRrcSASESOKNZb54XmbrdqEeNT0UC2iA=;
	b=BY/XE1wwJACLD6+Ztzb/1QPfqKacg3CWS0kAvKV7JfKFvhP5wZy3SMkO8M42kFGrhR6r
	 LUndhWJB05vn8Ib/x+PIsiKvTQ/r4Cokmuu2IBzCIA/80JrgAT0oN1WBRZkD8Bx0WLFQh
	 BzrSIRt6Uq5zfHMwI6HB+y2Hb26fr+4IIRXKN4MLg0o5CPemZAEDGPU/e9+VtMCg7ArAJ
	 5n8Qhmm9i5bNh2xOHuIGJcEknIA3IeC22z1LuH3X39JfXOihRVlrGOpYV4e+4wpA8qwNx
	 yF5Ttq74kIQF1s7hMfZpK+pNHuKj2/4XcFPKMr7ZF1j1xFCyO9byTvfzhZGPabXi/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOWZmbmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82183606A33C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 07:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dOWZmbmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ACEB1F01564;
	Thu, 17 Dec 2026 07:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492170;
	bh=RViyiG8LgEHhRrcSASESOKNZb54XmbrdqEeNT0UC2iA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dOWZmbmAPrnFgb/laeWeU9Uo+iT9f6C25GMJL9KofdoOPpxzwmElM8jomO3BzQDUo
	 5EN7ZDDsGjl0xRDZjwraZ0in2Ad2OeF8eiuSf60obNKZ3HSoTc816hkI536YX9r8ak
	 6ItSUY1KjoYY3jm9Xo8m5WkWij+UeWHb40UqS2IrKpAB60mMiQtSIXpiok65jTr+bU
	 hgsr4Z/UOVuEpAEDS7WqDm8pLT5Lw6GMk3Zk1tyA2wUSy0sOA1B+Fk2A8NfB+WHXqX
	 +oadz/hD+Bu/J9C0bIjGyyUR8jCgJVDy1WQyVbTNetESt7JYhIdFev/KoR9U+4Uh5m
	 EPenZJAUDbrjg==
Message-ID: <sashiko-outbox-274677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v5 3/4] e1000: attach a CE4100 PHY through
 phylink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
References: <20261216-e1000-phylink-v5-0-61d881e9e2c7@telaak.dev>
 <20261216-e1000-phylink-v5-3-61d881e9e2c7@telaak.dev>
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
Date: Thu, 17 Dec 2026 07:22:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] e1000: self-deadlock holding phydev->lock around phy_init_hw()
  on resume
- [Medium] e1000: unquiesced PHY IRQ races with resume, shutdown, and
  PCI error recovery
- [Medium] e1000: e1000_mdio_register() rejects valid DT mdio nodes
  without phylink
--

commit 8db3d852cde31eb3663825c0c04efd31a1a301e5
Author: Joseph Telaak <joseph@telaak.dev>

e1000: attach a CE4100 PHY through phylink

This commit connects a CE4100 PHY through phylink when the device tree
node has a phy-handle, registers the CE4100 MDIO bus when an mdio child
node is present, and re-initializes the PHY on resume.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index 7519e56362023..e593a3a7ff7f7 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -943,6 +943,80 @@ static int e1000_init_hw_struct(struct e1000_adapter=
 *adapter,

[ ... ]

> +static int e1000_mdio_register(struct e1000_adapter *adapter)
> +{
> +	struct device *dev =3D &adapter->pdev->dev;
> +	struct device_node *np;
> +	struct mii_bus *bus;
> +	int err;
> +
> +	np =3D of_get_available_child_by_name(dev->of_node, "mdio");
> +	if (!np)
> +		return 0;
> +
> +	/* Without phylink, e1000's own PHY code would drive the bus too */
> +	if (!adapter->phylink) {
> +		e_dev_err("an mdio node needs a phy-handle or a fixed-link\n");
> +		err =3D -EINVAL;
> +		goto out;
> +	}

[Severity: Medium]
As reported by Maxime Chevallier on v1 [1], should e1000_mdio_register()
reject an available mdio child node when neither phy-handle nor
fixed-link is present?

Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml allows an
mdio child node without either property (for instance, when the CE4100
MDIO controller serves a switch or a PHY connected to another MAC, or
when the MAC uses legacy RMII handling).  Returning -EINVAL here aborts
e1000_probe(), leaving both the MDIO bus and the Ethernet controller
unprobed.

[ ... ]

> @@ -5420,8 +5516,20 @@ static int e1000_resume(struct device *dev)
> =20
>  	if (netif_running(netdev)) {
>  		e1000_up(adapter);
> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			struct phy_device *phydev =3D netdev->phydev;
> +
> +			/* phylib leaves the PHY's setup to us on resume; the
> +			 * lock keeps its IRQ handler and state machine out
> +			 */
> +			if (phydev) {
> +				mutex_lock(&phydev->lock);
> +				if (phy_init_hw(phydev))
> +					e_dev_warn("PHY setup failed on resume\n");
> +				mutex_unlock(&phydev->lock);
> +			}

[Severity: High]
Can holding phydev->lock around phy_init_hw() self-deadlock on resume?

phy_init_hw() calls phydev->drv->config_init(), which is expected to run
without phydev->lock held.  RGMII PHY drivers such as Microsemi VSC85xx
acquire phydev->lock inside config_init():

  e1000_resume()
    rtnl_lock()
    mutex_lock(&phydev->lock)
    phy_init_hw()
      vsc85xx_config_init()
        vsc85xx_mac_if_set()
          mutex_lock(&phydev->lock)  <-- self-deadlock

Since e1000_resume() holds rtnl_lock(), this hangs system resume and
wedges RTNL across the networking stack.

>  			phylink_resume(adapter->phylink);
> +		}
>  	}
>  	rtnl_unlock();

[Severity: Medium]
Can an unquiesced PHY interrupt race with e1000_resume() and power down
the PHY after the interface resumes?

Because e1000_phylink_init() sets config->mac_managed_pm =3D true,
mdio_bus_phy_suspend() returns early without setting
phydev->irq_suspended or calling synchronize_irq(phydev->irq).
__e1000_shutdown() calls phylink_suspend() -> phy_stop(), which sets
PHY_HALTED but leaves phydev->irq enabled.  On resume,
resume_device_irqs() runs before e1000_resume():

CPU0 (resume)                     CPU1 (PHY IRQ / kworker)
dpm_resume_noirq()
  resume_device_irqs()
                                  phy_interrupt()
                                    handle_interrupt()
                                      phy_trigger_machine()
                                  phy_state_machine()
                                    mutex_lock(&phydev->lock)
                                    _phy_state_machine() /* PHY_HALTED */
                                    mutex_unlock(&phydev->lock)
e1000_resume()
  phy_init_hw()
    soft_reset() /* suspended=3D0 */
  phylink_resume()
    phy_start() /* state=3DPHY_UP */
                                    _phy_state_machine_post_work()
                                      phy_suspend()  <-- powers down PHY

Because _phy_state_machine_post_work() calls phy_suspend() after
releasing phydev->lock, it can set BMCR_PDOWN after the PHY is brought
back up, breaking link recovery.

For the same reason, an unquiesced PHY or shared interrupt can invoke
e1000_mdio_read() or e1000_mdio_write() against BAR 1 MDIO registers
while the PCI device is in PCI_D3hot during e1000_shutdown() or
undergoing PCI error recovery after e1000_io_error_detected().

[1] https://lore.kernel.org/r/80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-e1000-phyl=
ink-v5-0-61d881e9e2c7@telaak.dev?part=3D3
