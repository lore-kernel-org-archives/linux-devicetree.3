Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042846;
	b=AZ/UYvwcgvUalHahgY2pg2EjlV1TzLCTG8n0+0uirN1jv+MLQUx/FJcHKOQur1bEzTf8
	 MLxfEIWcKXWsEqtsM9qxtYi9eEzvkTgePhZ66bshownvF1EOWydMiJk3x+hY+hkvrpncw
	 AjBAfLkN35b0wnOzaKuOaA6OcaFRGT8T0bEM19Lhm4mv2K/3gyRGcIBRZvUrR3JEl+ieM
	 4Xqnn9byb+nAW2BiTG3Vvikvv6os6erZhb4ZdQr3S0i+Jt0e3A/YLPrDVgpSrO4rh12vX
	 yi+m4vleZ594pqU7ORl7Qe/XbomsXCDPjrly7I8iD74e4NUq3UM3Sddoz8ffufqRRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SXdxpelssGDEv4xn3arZiFCnP6teIJLDdCj6HqaWxkg=;
	b=ilwlUkUxcd2yN6KWZYWeZDd6WVkJuKxoA1M9kby9ZZuj4mch8sqG1PZFiyZ7I+5BHMvu
	 nSY5Vi09ruULu92TkPAb60PPg8VQoy+Tn76MqpnQOFi4aVlLkxFMkwB4cEVM9Ngwo3DNF
	 UP4bPmdG1jbG8Gagjyv7YXVipA+H1dtBxN5IPeS6dPOxqkMclGNM8s/4lmp+QzQfUg096
	 CTVSjP6jU8UrTp1edI7LWpjIpNy1BEXRhM0kMhXrMriVM1kQztXKQ9As6SPvRxkf3oWqe
	 2RSFlQ4pEZ3bnwtWzZ+wjTrILN+fjuWydo7P5I/i+blaP5zNz1WksRwy4K/IAkryU2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITmHoj0W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B03606A696
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 16:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITmHoj0W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3011F000D9;
	Wed, 23 Dec 2026 16:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042846;
	bh=SXdxpelssGDEv4xn3arZiFCnP6teIJLDdCj6HqaWxkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ITmHoj0WmMk/UeUnwieFvn+9KoIub88hshAu78eZcsPcKn/x5ds/Dt0OjoKbR4B5V
	 gUBh8IvxgKaBLiWhnO6nTkkRd3Rq4a8o0Vhr0Oh95gsEpfJWB4TORBZ4LE9KPLahuK
	 6mZ1rNZvE+U79ZvQ2TdJyTYnlk5dj+kpqTlhsrx54qGmJm/DwaQzoCIAMuGDo4NwSF
	 FgPJLOwDvN5bML3YkroV5Nvd/AxORIieywW6MQN3xpP9Yoc9HrhoLDEitMhc36dsns
	 2nnp5h9t7JCRwkq249pWHjdkiAYjlG07YwfwKeJpkmFZIBX1gD8qcEJyU0HvjBc5X3
	 yvh8PYjk9yeuQ==
Message-ID: <sashiko-outbox-286384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v27 15/15] net: airoha: add phylink support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-phylink-generic-pcs-v27-15-b8ad23a7bcc1@gmail.com>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-15-b8ad23a7bcc1@gmail.com>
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
Date: Wed, 23 Dec 2026 16:20:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] net: airoha: exclusive asserted xsi_rsts break GDM2/3/4 PCS
  operation
- [High] net: phylink: phylink_detach_pcss() leaves dangling
  pcs->phylink pointers
- [Medium] net: airoha: DT breakage and invalid PCS config in
  airoha_setup_phylink()
- [Medium] net: airoha: unsupported pause, HD, and 10M USXGMII caps in
  phylink setup
- [Medium] net: airoha: early phylink_start() before GDM setup in
  airoha_dev_open()
--

commit 7be67b1327257c2df322393477573d40c58d6287
Author: Christian Marangi <ansuelsmth@gmail.com>

net: airoha: add phylink support

This commit adds phylink support for Airoha GDM ports, using internal mode
for GDM1 and fwnode-based PCS handling for GDM2/3/4, and switches ethtool
link ksettings callbacks to phylink.

> diff --git a/drivers/net/ethernet/airoha/airoha_eth.c b/drivers/net/ether=
net/airoha/airoha_eth.c
> index 044ad0302ef35..9b57290bfb898 100644
> --- a/drivers/net/ethernet/airoha/airoha_eth.c
> +++ b/drivers/net/ethernet/airoha/airoha_eth.c

[ ... ]

> @@ -2194,10 +2195,18 @@ static int airoha_dev_open(struct net_device *net=
dev)
>  		return -EBUSY;
>  	}
> =20
> +	err =3D phylink_of_phy_connect(dev->phylink, netdev->dev.of_node, 0);
> +	if (err) {
> +		netdev_err(netdev, "could not attach PHY: %d\n", err);
> +		return err;
> +	}
> +
> +	phylink_start(dev->phylink);
> +
>  	netif_tx_start_all_queues(netdev);
>  	err =3D airoha_set_vip_for_gdm_port(dev, true);
>  	if (err)
> -		return err;
> +		goto err_phy_stop;

[Severity: Medium]
As reported by Lorenzo Bianconi on v10 [1], should phylink_start() and
netif_tx_start_all_queues() be called at the end of airoha_dev_open()
after the GDM port hardware is configured?

phylink_start() queues phylink_resolve(), which does not hold rtnl_lock().
On a fixed-link port such as GDM1 or an already-linked PHY, link-up can
race with the remaining setup:

CPU0                              kworker
airoha_dev_open()
  phylink_start()
    queue_work(pl->resolve)
  netif_tx_start_all_queues()
                                  phylink_resolve()
                                    phylink_pcs_link_up()
                                    airoha_mac_link_up()
                                    netif_carrier_on()  <-- port unconfigur=
ed
  airoha_set_gdm_port_fwd_cfg()

Traffic can then be dropped while REG_GDM_FWD_CFG is still
FE_PSE_PORT_DROP, or enter before DSA STAG, MTU, and LRO configuration
complete.  The err_phy_stop path also omits netif_tx_disable(); moving
both calls to the end of airoha_dev_open() avoids the race and matches
airoha_dev_stop().

[ ... ]

> @@ -3752,6 +3790,161 @@ bool airoha_is_valid_gdm_dev(struct airoha_eth *e=
th,
>  	return false;
>  }

[ ... ]

> +static int airoha_setup_phylink(struct net_device *netdev)
> +{
> +	struct airoha_gdm_dev *dev =3D netdev_priv(netdev);
> +	struct device_node *np =3D netdev->dev.of_node;
> +	struct airoha_gdm_port *port =3D dev->port;
> +	struct phylink_config *config;
> +	phy_interface_t phy_mode;
> +	struct phylink *phylink;
> +	int err;
> +
> +	err =3D of_get_phy_mode(np, &phy_mode);
> +	if (err) {
> +		dev_err(dev->eth->dev, "incorrect phy-mode\n");
> +		return err;
> +	}
> +
> +	config =3D &dev->phylink_config;
> +	config->dev =3D &netdev->dev;
> +	config->type =3D PHYLINK_NETDEV;
> +
> +	/*
> +	 * GDM1 only supports internal for Embedded Switch
> +	 * and doesn't require a PCS.
> +	 */
> +	if (port->id =3D=3D AIROHA_GDM1_IDX) {
> +		config->mac_capabilities =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +					   MAC_10000FD;
> +
> +		__set_bit(PHY_INTERFACE_MODE_INTERNAL,
> +			  config->supported_interfaces);
> +	} else {
> +		int num_possible_pcs;
> +
> +		config->mac_capabilities =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +					   MAC_10 | MAC_100 | MAC_1000 |
> +					   MAC_2500FD | MAC_5000FD | MAC_10000FD;

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], are half-duplex, 10M USXGMII,
and pause capabilities actually supported by the MAC and PCS?

MAC_10, MAC_100, and MAC_1000 include MAC_10HD, MAC_100HD, and MAC_1000HD,
but neither airoha_mac_link_up() nor airoha_pcs_link_up() handles the
duplex parameter, leaving the hardware in full duplex if half duplex is
negotiated.

Enabling PHY_INTERFACE_MODE_USXGMII alongside MAC_10 also allows an
out-of-band USXGMII PHY to link at SPEED_10, where airoha_pcs_link_up()
hits default: return before calling data->link_up() and clearing the
AIROHA_PCS_XFI_*_STOP bits, so phylink asserts carrier while the XFI
datapath stays stopped.

Finally, MAC_ASYM_PAUSE | MAC_SYM_PAUSE is advertised on all GDM ports
even though airoha_mac_link_up() ignores tx_pause and rx_pause,
airoha_ethtool_ops has no pauseparam callbacks, and airoha_pcs_config()
toggles both XFI TX and RX flow-control bits together based solely on
permit_pause_to_mac rather than the resolved pause state.

> +		num_possible_pcs =3D fwnode_phylink_pcs_count(dev_fwnode(config->dev));
> +		if (num_possible_pcs < 0)
> +			return num_possible_pcs;
> +
> +		config->num_possible_pcs =3D num_possible_pcs;
> +		config->fill_available_pcs =3D airoha_fill_available_pcs;
> +
> +		__set_bit(PHY_INTERFACE_MODE_SGMII,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_1000BASEX,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_10GBASER,
> +			  config->supported_interfaces);
> +		__set_bit(PHY_INTERFACE_MODE_USXGMII,
> +			  config->supported_interfaces);
> +
> +		phy_interface_copy(config->pcs_interfaces,
> +				   config->supported_interfaces);
> +	}

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], does this break existing DTBs
conforming to Documentation/devicetree/bindings/net/airoha,en7581-eth.yaml
and violate the phylink_create() PCS contract when pcs-handle is absent?

The existing binding does not require phy-mode, pcs-handle, or
phy-handle/fixed-link and omits them in its examples.  Failing
airoha_setup_phylink() when of_get_phy_mode() returns an error tears down
the entire Ethernet controller in airoha_probe(), losing all ports
including GDM1.

On GDM2/3/4 without pcs-handle, fwnode_phylink_pcs_count() returns 0, yet
config->fill_available_pcs and config->pcs_interfaces are still populated
with config->num_possible_pcs =3D=3D 0; phylink_create() rejects that
combination with -EINVAL unless those three fields are guarded by
if (num_possible_pcs).  Even if probe succeeds, phylink_of_phy_connect()
in airoha_dev_open() will fail with -ENODEV on existing DT nodes that lack
phy-handle, fixed-link, SFP, or in-band managed mode.

> +	phylink =3D phylink_create(config, of_fwnode_handle(np),
> +				 phy_mode, &airoha_phylink_ops);
> +	if (IS_ERR(phylink))
> +		return PTR_ERR(phylink);

[Severity: High]
Can GDM2/3/4 external PCS ports actually operate while airoha_eth holds
eth->xsi_rsts exclusively and asserted?

airoha_probe() acquires the external XSI/HSI/XFP MAC resets via
devm_reset_control_bulk_get_exclusive(), and airoha_hw_init() asserts them
with reset_control_bulk_assert() while only deasserting eth->rsts (fe,
pdma, qdma).  In drivers/clk/clk-en7523.c, those REG_RST_CTRL2 reset bits
stay latched until explicitly deasserted.

If PCS DT nodes omit resets (as required by airoha,pcs.yaml), the external
PCS MAC blocks remain permanently held in reset after airoha_eth probes.
If PCS DT nodes provide the mac reset so airoha_pcs_probe() from commit
"net: pcs: airoha: add PCS driver for Airoha AN7581 SoC" can manage it,
devm_reset_control_bulk_get_optional_exclusive() fails probe with -EBUSY.

[ ... ]

> @@ -4046,6 +4240,8 @@ static int airoha_probe(struct platform_device *pde=
v)
>  			netdev =3D netdev_from_priv(dev);
>  			if (netdev->reg_state =3D=3D NETREG_REGISTERED)
>  				unregister_netdev(netdev);
> +			if (dev->phylink)
> +				phylink_destroy(dev->phylink);
>  			of_node_put(netdev->dev.of_node);

[Severity: High]
Does phylink_destroy() leave dangling pcs->phylink pointers when tearing
down a port configured with fill_available_pcs?

In commit "net: phylink: introduce internal phylink PCS handling",
phylink_detach_pcss() passes pl->pcs instead of the loop cursor pcs:

drivers/net/phy/phylink.c:phylink_detach_pcss() {
    ...
	list_for_each_entry_safe(pcs, tmp, &pl->pcs_list, list) {
		phylink_pcs_clear_phylink(pl, pl->pcs);
		list_del(&pcs->list);
	}
    ...
}

Because phylink_add_pcs() sets pcs->phylink during phylink_create() while
pl->pcs is still NULL, pcs->phylink is never cleared before kfree(pl) on
airoha_remove() or an airoha_probe() unwind (such as after -EPROBE_DEFER).
On a later reprobe or rebind, phylink_add_pcs() hits WARN(owner, ...) and
refuses to attach the PCS, and any PCS driver calling phylink_pcs_change()
will dereference the freed pl (use-after-free).

[1] https://lore.kernel.org/r/ams72wEsCiACYh-k@lore-desk
[2] https://lore.kernel.org/r/20261121232656.1365664-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phylink-ge=
neric-pcs-v27-0-b8ad23a7bcc1@gmail.com?part=3D15
