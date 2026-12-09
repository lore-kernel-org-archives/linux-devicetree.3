Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796775833;
	b=PPXLANJJp6knWdMcje14YbQasJ1U8rBZydUZwBLlaQ2Txxo6s7BVVLBMuOeWYq5Dca84
	 04rc+JSHJ8MzabjQlWkNiYE66GafZkDOCqpgazf2U8jrmHgosKPJtlZKQbExcNjsuMG2i
	 dIEHgAtN1g/rhCSCAzJvp0/w9uo2ptSNdd3YltLJV/klqCnj9emuWO2Xa0ScN2GwhOdW5
	 FUuhzI2a4Mk9FsNMg2k/rF9/VF2PhhmP4+uSWuiq7PaOpxw1tbi9HjYXA4xeYa6DVRxve
	 AE+8wXMLD/uu1bb1Pve6dqGlhbaPfeV7mkNskS1tytYUqdPAQUQ9ragHiFHCkv39kAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796775833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=74957FKArffAzzxtwUiT/gAlHPpZf+O/+Sg6jWOb/8g=;
	b=M8LAdXEj65PgFnN4N62HBQiBa7uhPrDjtb7xmCDRa65vwNzXg0dFDcP9Rijcc3X40NFP
	 ZST7SFBbmmCmjY2d0zSbgX49SvQUS7zLZZGu8EBWT/bd5ee8fGzRFvrAqzimsLjmVzhAD
	 VIRe9tHWEVl0y11z9PdTkHvuNhCciEB6Pl9WnJeJniszL60sTuPUxURkoQqW5adbgX1GE
	 JIHpxka5VxA32a0IX4uiVP4y9mY1oWCUVs9dI3mQ+r+pwCsGKpnIlb4mLYJZq6nqtdlB3
	 FhZWBIT06dUfXRcvDDSs9gATcz4o3X3nKQlLl2HY7KC/QW4LrQz5tmGTF0BMDHNzJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOIKOHQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8468606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 00:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UOIKOHQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7583B1F00936;
	Wed,  9 Dec 2026 00:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796775833;
	bh=74957FKArffAzzxtwUiT/gAlHPpZf+O/+Sg6jWOb/8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UOIKOHQqiuQsx2YYI5XETcnEmY/2gksX9TbQtAFKev7dn+FfaJVTTxpe2RnOaRmPG
	 g5m9oo9pyH+xHLvS3ZySw+vZhdlurGnMNDsvZpYAI5JGbD1TncLQYFsE2xZp0rP2TK
	 GHsQLHaqYCmXhQ72FYAfheM/IXTPf7YdHRHUrCFjDcsW3CMY12TmBSj5m39tcPszAF
	 nGDl6DZw1nSuMUnqRdoe3gN98Qpc8+NrIsAkL5juj5Jtgx+ZupvfB9oYv/6MSIzRXy
	 bH72dgZANsOr2VX7Hfl4JTaczOr5NH5G3jeO8IzH6zd4eLXxhBhI24EzPNhKe6owHU
	 FVNEEEjHf6v2g==
Message-ID: <sashiko-outbox-257710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v3 3/4] e1000: attach a CE4100 PHY through
 phylink
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
References: <20261207-e1000-phylink-v3-0-c9976c2047b7@telaak.dev>
 <20261207-e1000-phylink-v3-3-c9976c2047b7@telaak.dev>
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
Date: Wed, 09 Dec 2026 00:23:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] e1000: e1000_probe() leaves netdev->ethtool->wol_enabled
  uninitialized
- [Medium] e1000: e1000_mdio_register() rejects valid DT mdio nodes
  without phylink
- [Low] e1000: unchecked phy_init_hw() error return in e1000_resume()
--

commit 44a770d2e8430ebd8bc241d8f9cd2cb28c8c2792
Author: Joseph Telaak <joseph@telaak.dev>

e1000: attach a CE4100 PHY through phylink

This commit registers the CE4100 MDIO bus from an "mdio" device-tree child
node, connects device-tree PHYs through phylink when phy-handle is present,
and reinitializes the PHY hardware during resume.

> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/=
ethernet/intel/e1000/e1000_main.c
> index fed2c0738a934..7a23cc77e2302 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c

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
still reject an available mdio child node when neither phy-handle nor
fixed-link is present?

Commit "dt-bindings: net: add the Intel CE4100 GbE" allows an mdio child
without either property (for instance when the bus serves a switch or a
PHY connected to another MAC), yet returning -EINVAL here aborts
e1000_probe() for both the MDIO bus and the Ethernet controller.  Can
CE4100 MDIO accesses coordinate with e1000_phy_lock instead of tying bus
registration to phylink?

[ ... ]

> @@ -1352,6 +1428,10 @@ static int e1000_probe(struct pci_dev *pdev, const=
 struct pci_device_id *ent)
>  		err =3D e1000_phylink_init(adapter);
>  		if (err)
>  			goto err_phylink;
> +
> +		err =3D e1000_mdio_register(adapter);
> +		if (err)
> +			goto err_phylink;
>  	}

[Severity: Medium]
Does e1000_probe() need to initialize netdev->ethtool->wol_enabled from
adapter->wol?

Just above this block, e1000_probe() sets adapter->wol from EEPROM while
netdev->ethtool->wol_enabled stays false.  On suspend, __e1000_shutdown()
-> phylink_suspend() -> phy_suspend() checks wol_enabled to keep the PHY
up for MAC WoL, so it powers the PHY down and drops the link instead.

Because e1000_get_wol() already reports WAKE_MAGIC from adapter->wol,
running ethtool to enable WAKE_MAGIC hits the no-change early return
without setting wol_enabled.  Initializing netdev->ethtool->wol_enabled =3D
!!adapter->wol in e1000_probe() would keep phylib in sync.

[ ... ]

> @@ -5416,8 +5509,12 @@ static int e1000_resume(struct device *dev)
> =20
>  	if (netif_running(netdev)) {
>  		e1000_up(adapter);
> -		if (adapter->phylink)
> +		if (adapter->phylink) {
> +			/* phylib leaves the PHY's setup to us on resume */
> +			if (netdev->phydev)
> +				phy_init_hw(netdev->phydev);
>  			phylink_resume(adapter->phylink);
> +		}
>  	}
>  	rtnl_unlock();

[Severity: Low]
Should the return value of phy_init_hw() be checked here?

With mac_managed_pm set, phylib relies on e1000_resume() to reinitialize
the PHY, and neither phy_init_hw() nor the CE4100 MDIO ops log errors.
If an MDIO or config_init() failure leaves the PHY unconfigured (such as
missing RGMII delays), resume silently calls phylink_resume() and returns 0.

[1] https://lore.kernel.org/r/80f76cd1-5fac-4809-8ab9-c6ccbce647fd@bootlin.=
com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-e1000-phyl=
ink-v3-0-c9976c2047b7@telaak.dev?part=3D3
