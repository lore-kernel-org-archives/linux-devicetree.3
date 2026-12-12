Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037689;
	b=EWlxwl+n8pF9L40zdLkXgRjkqZekYWnOL2MbB0BGx1m0uWazJQfjn4s+sGjLV5cF8v7W
	 CwY4pIifGlhzV1xu4eh47i19muHwMPcMy6iFt2FDkfd0J2DfXc+Lbz0vqLJjJv/SuMQBM
	 KhkENkqE6Qts+wlSKypTXB8jO9Slr61NUSzOAujQi+4HeHh2nl4erz8vnbmhj/G+iOCdv
	 AHaSMpaZfJZF+gQHJF1MjWpt//XsuRp6de7/jiMZmxzE+n5wzzVkUlLs49xUX8AKLIJCs
	 6AJJK9qsuLuyKBVqPMcz1SVc3Y/ISQkuP0BESj7TGM1mzGaZ6uPhXffHUnijDIorjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037689;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vUoZ+OQ++9S6gzn285iyZjlVlBsu0yqc/AkC+Zb4Mt4=;
	b=kuliPubaN2AdqrTs6GD9+d0BzWQilcDIBmLWHhtQuCsk4rvRZt6BFi+uM7x+wxE62lQ9
	 JTcIb/G2fnWMmGhLhTVIErmMHN3/H7AFHpu348Tu/ZQKcqTSisAToFclpfZdaF7CQ7b9O
	 dbx4Ed3BjB4fds53sNJwA/bX3ACMCJz6wooUJNS9etvShGphjkYKPfWegbvFPOrfKADve
	 /y/Bvj9iWcRg9EeJD0CTHEgXQ602een88nUPxDKJrjbly0uTxJforHXTAsNWn3L7JpmVg
	 PlhU8oxOXc6JsroaNYRP8fO2S8LR5GNdKqqPHJu0PRbDt8VQNYqiYQd+SqDmgkh6gGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy+kzVV+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEAA606A32E
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 01:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sy+kzVV+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F181F01562;
	Sat, 12 Dec 2026 01:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037689;
	bh=vUoZ+OQ++9S6gzn285iyZjlVlBsu0yqc/AkC+Zb4Mt4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sy+kzVV+QSQr6217wtwqClmAZVi0yM437EctM3t3czzxZdDKMCwXK5p/z77eYoLhV
	 fQM7f9F7XMBDJ0HdegGwWmTuPRFynmT27pd75ZgK1A1CbMRB4rFYfFyc7WkX/mH+Jf
	 ZdhyQkonNqp5Zp5NPfNgR1qFD+mk2vSjFqBZXHdUXBXlIfRXTydEKkvGQBzaA+ZTfA
	 Bbzj5tNDJVgs2y2Fe78s4kdm02Ze3aTOntwWbyZAwTEY0TPdQn7Ji2T5yeEDAbwS2N
	 Ou3E+HyCNRLqG8GnUr8Vr1/voZpPtYiPN+D1Q9bRTSGWgu+39bcTkV+Q/l5gX8osoq
	 shnQ6UehMr2Rg==
Message-ID: <sashiko-outbox-264853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v4 3/4] e1000: attach a CE4100 PHY through
 phylink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-e1000-phylink-v4-3-849aa0a0bf52@telaak.dev>
References: <20261210-e1000-phylink-v4-0-849aa0a0bf52@telaak.dev>
 <20261210-e1000-phylink-v4-3-849aa0a0bf52@telaak.dev>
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
Date: Sat, 12 Dec 2026 01:08:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] e1000: phy_init_hw() in e1000_resume() races with active
  phy_interrupt()
- [Medium] e1000: e1000_mdio_register() rejects valid DT mdio nodes
  without phylink
--

commit a73457965c6fd2fc805990d472be0ec00b4cbbbb
Author: Joseph Telaak <joseph@telaak.dev>

e1000: attach a CE4100 PHY through phylink

This commit adds phylink phy-handle support and MDIO bus registration for
CE4100 devices, and reinitializes the attached PHY on resume.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index 9151f60e9f8d7..3c4f6a097a1ac 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

[ ... ]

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
fail probe when an mdio child node is present without phy-handle or
fixed-link?

Documentation/devicetree/bindings/net/intel,ce4100-gbe.yaml permits an
mdio child node without either property (for example when the CE4100 MDIO
controller drives a switch or a PHY wired to another MAC).  Returning
-EINVAL here causes e1000_probe() to abort completely on such device
trees, leaving both the MDIO bus and the MAC unprobed.

Coordinating CE4100 MDIO accesses with the legacy e1000_phy_lock path
would let the driver register the MDIO bus whenever an mdio child node is
present, independent of phylink.

[ ... ]

> @@ -5420,8 +5516,12 @@ static int e1000_resume(struct device *dev)
> =20
>  	if (netif_running(netdev)) {
>  		e1000_up(adapter);
> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			/* phylib leaves the PHY's setup to us on resume */
> +			if (netdev->phydev && phy_init_hw(netdev->phydev))
> +				e_dev_warn("PHY setup failed on resume\n");
>  			phylink_resume(adapter->phylink);
> +		}
>  	}
>  	rtnl_unlock();

[Severity: Medium]
Can phy_init_hw(netdev->phydev) race with phy_interrupt() here?

Because e1000_phylink_init() sets config->mac_managed_pm =3D true,
mdio_bus_phy_suspend() returns early without setting phydev->irq_suspended
or calling synchronize_irq().  On suspend, phylink_suspend() -> phy_stop()
leaves phydev->irq unmasked (and with WoL enabled, phy_suspend() returns
-EBUSY, leaving the PHY powered and able to raise interrupts).  On resume,
resume_device_irqs() re-enables phydev->irq before e1000_resume() runs,
and phy_init_hw() runs without phydev->lock or IRQ quiescing:

CPU0 (e1000_resume)               CPU1 (phy_interrupt)
phy_init_hw(phydev)
  soft_reset(phydev)
    assert BMCR_RESET
    phy_poll_reset()
                                  /* irq_suspended =3D=3D 0 */
                                  mutex_lock(&phydev->lock)
                                  handle_interrupt(phydev)  <-- during reset
                                    phy_error()
  config_init() / config_intr()
phylink_resume() -> phy_start()   <-- fails on PHY_ERROR

A concurrent MDIO access during reset can fail and put the PHY into
PHY_ERROR, triggering WARN_ON in phy_error() and preventing
phylink_resume() -> phy_start() from bringing the link back up;
handle_interrupt() can also re-trigger phy_state_machine() to call
phy_suspend() concurrently with config_init() and config_intr().

Quiescing phydev->irq across suspend/resume or disabling it around
phy_init_hw() would serialize the reset and reconfiguration against
phy_interrupt().

[1] https://lore.kernel.org/r/80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-e1000-phyl=
ink-v4-0-849aa0a0bf52@telaak.dev?part=3D3
