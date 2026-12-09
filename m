Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827086;
	b=HmFE+hQhdQ382vuo7jq25a0ozCVaiBAW49R2jqIeiffa3chQUHvRru/DXB6VwFhFks0X
	 qDDMS6VQX+9UxAy8/MKHLC0v6nBuS0m15Fo/XNBrY4bMr8RQwukv++7Dgwj2ePoupHAI+
	 gMjrY0iMJa6cotKLGL7ewzPuMWimKHUsM2oE9G/721ReqP8/rcNT29/rqCJA0HNMSYOuq
	 TF2+JPDeW7UEVD+hL04RPZzR/jSpW1VrxU5LxeXPA9dQWFpUOQR3CJxwa9hk7/UmWpSXg
	 5TgcW16HGUOYA+xmpqTZEPsDyg0FlT3gHA4mxgDQrRdoQRlMbh86AQdJQm+qZeh+qnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GZO1oseLG4kuv+cLUIqjK/ujWQAehAvzAW4sd3+gEfI=;
	b=tjEpcb1BRun263eTu8zTgWWhXYlaGLIpMRUI12iomapdvpGznS5MihLVKZi0KZe3fheI
	 t2EuUFaMHXaUr2xPC7ScfEwEDQhrNs+odwexy3Ho5YoK+KCePTsUCQGYP+xmz30Cxw96R
	 6lDfXnJENuSmgo4fpUzxK5/QbRRr27h9mnvujKD3yfzmCDtXVSAMvoMF6I7tns5wEtZef
	 nI/lKAS7WCn+l3G7pUEIdVti9SBBPvbzM43tksqsQcFZJ8nXjgkpiGVuphf2N9+mui+Td
	 0X4BgmVymMIs6wBov0bRFohGkkoXNtDP0uzlwymsxW+7hdgW0Bio1PJRUc2d48lHc0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NBoX/Lpv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7F1606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBoX/Lpv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE471F0092B;
	Wed,  9 Dec 2026 14:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827086;
	bh=GZO1oseLG4kuv+cLUIqjK/ujWQAehAvzAW4sd3+gEfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBoX/LpvpBSbbeXDe6rpywa+eL46MiiPw8KuUgQ1aAaAsCWpK8Bdg8LIDD66PMUZI
	 XW+P72YPJZdNuYcMXlDbFrqA5Zjir+1YG3h7F0b4W5rvdnwwnsoKpYtR4NtVHFayKT
	 PkK2NLLR5khbR4lFbQpbsLSB2k3mH3VFQvnrMJSuaJ2/5XA4OuU+eMwjEUWvTDD/yJ
	 3+sXUKiZ1Bw6/xrbhiiYl4dk44eN33oG9oNgSzOL3tWqwEpmEL6M4g4jggwT904nvo
	 GMw2tgJBaYjtJQY16hY0vm0clBlBztkjONK0MR4LGZaXOF+dFktPT2zD/ePCJouVTO
	 J1oJ7OXvAbS/g==
Message-ID: <sashiko-outbox-258944@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 15/15] net: airoha: add phylink support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Marangi" <ansuelsmth@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208134922.236684-16-ansuelsmth@gmail.com>
References: <20261208134922.236684-1-ansuelsmth@gmail.com>
 <20261208134922.236684-16-ansuelsmth@gmail.com>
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
Date: Wed, 09 Dec 2026 14:38:05 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: airoha: unconditional PCS setup in airoha_setup_phylink()
  fails probe
- [Medium] net: airoha: unsupported HD and 10M USXGMII caps in
  airoha_setup_phylink()
- [Medium] net: airoha: advertised pause caps ignored in
  airoha_mac_link_up()
- [Medium] net: airoha: mandatory phy-mode, PCS, and link DT properties
  break old DTBs
- [Medium] net: airoha: phylink_start() runs before GDM setup in
  airoha_dev_open()
- [Low] net: airoha: log via unregistered netdev->dev in
  airoha_setup_phylink()
--

commit 0e82059f661a21e33c8d6b08e6e6ef7a5445779c
Author: Christian Marangi <ansuelsmth@gmail.com>

net: airoha: add phylink support

Add phylink support for the Airoha GDM ports, using internal mode for
GDM1 and PCS-backed interfaces for GDM2/3/4, and wire ethtool link
ksettings callbacks to phylink.

> diff --git a/drivers/net/ethernet/airoha/airoha_eth.c b/drivers/net/ether=
net/airoha/airoha_eth.c
> index 044ad0302ef35..e41dfad58b258 100644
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
> =20
>  	if (netdev_uses_dsa(netdev))
>  		airoha_fe_set(qdma->eth, REG_GDM_INGRESS_CFG(port->id),
> @@ -2219,6 +2228,12 @@ static int airoha_dev_open(struct net_device *netd=
ev)
>  		airoha_dev_lro_enable(dev);
> =20
>  	return 0;
> +
> +err_phy_stop:
> +	phylink_stop(dev->phylink);
> +	phylink_disconnect_phy(dev->phylink);
> +
> +	return err;
>  }

[Severity: Medium]
As reported by Lorenzo Bianconi on v10 [1], should phylink_start() be called
at the end of airoha_dev_open() after the GDM port is configured?

phylink_start() queues phylink_resolve() on a workqueue without holding
rtnl_lock(), so on a fixed-link or already-linked PCS port it can bring the
link up concurrently with the rest of airoha_dev_open():

CPU0 (airoha_dev_open)            kworker (phylink_resolve)
phylink_start()
  queue_work(&pl->resolve)
                                  phylink_link_up()
                                    airoha_pcs_link_up()
                                      clear XFI_*_STOP  <-- traffic starts
airoha_set_vip_for_gdm_port()
airoha_fe_set(GDM_STAG_EN_MASK)
airoha_set_gdm_port_fwd_cfg()

Since QDMA RX DMA and NAPI are already running from probe, incoming frames
can be dropped in FE or delivered before VIP, STAG, MTU, forwarding, and LRO
are configured.  Moving phylink_start() and netif_tx_start_all_queues() to
the end of airoha_dev_open() mirrors airoha_dev_stop() and removes the
err_phy_stop path that currently omits netif_tx_disable().

[ ... ]

> @@ -3752,6 +3790,155 @@ bool airoha_is_valid_gdm_dev(struct airoha_eth *e=
th,
>  	return false;
>  }
> =20
> +/* Nothing to do in MAC, everything is handled in PCS */
> +static void airoha_mac_config(struct phylink_config *config, unsigned in=
t mode,
> +			      const struct phylink_link_state *state)
> +{
> +}
> +
> +static void airoha_mac_link_up(struct phylink_config *config, struct phy=
_device *phy,
> +			       unsigned int mode, phy_interface_t interface,
> +			       int speed, int duplex, bool tx_pause, bool rx_pause)
> +{
> +	struct airoha_gdm_dev *dev =3D container_of(config, struct airoha_gdm_d=
ev,
> +						  phylink_config);
> +	struct airoha_gdm_port *port =3D dev->port;
> +	struct airoha_eth *eth =3D dev->eth;
> +	u32 frag_size_tx, frag_size_rx;
> +
> +	/* TX/RX frag is configured only for GDM4 */
> +	if (port->id !=3D AIROHA_GDM4_IDX)
> +		return;

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], should tx_pause and rx_pause be
applied in airoha_mac_link_up()?

airoha_setup_phylink() advertises MAC_ASYM_PAUSE | MAC_SYM_PAUSE on every
GDM port, yet airoha_mac_link_up() ignores both pause flags and
airoha_pcs_config() toggles AIROHA_PCS_XFI_TX_FC_EN and
AIROHA_PCS_XFI_RX_FC_EN together based only on permit_pause_to_mac.  When
asymmetric pause or no pause is negotiated, the hardware flow-control state
diverges from what phylink negotiated.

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
> +		dev_err(&netdev->dev, "incorrect phy-mode\n");
> +		return err;
> +	}

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], does requiring phy-mode,
pcs-handle, and link properties break existing DTBs that follow
Documentation/devicetree/bindings/net/airoha,en7581-eth.yaml?

That binding only requires reg and compatible on airoha,eth-mac and
airoha,eth-port nodes and omits phy-mode, pcs-handle, and fixed-link in its
examples.  A missing phy-mode on any enabled node now aborts airoha_probe()
for the entire controller, and even with phy-mode present,
phylink_of_phy_connect() in airoha_dev_open() fails with -ENODEV when
phy-handle, fixed-link, and managed =3D "in-band-status" are absent.

[Severity: Low]
Should this log with dev->eth->dev instead of &netdev->dev?

airoha_setup_phylink() runs during airoha_probe() before
airoha_register_gdm_devices() calls register_netdev(), so netdev->dev has no
driver or name yet and prints "(null): incorrect phy-mode".

> +	if (port->id =3D=3D AIROHA_GDM1_IDX) {
> +		config->mac_capabilities =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +					   MAC_10000FD;
> +
> +		__set_bit(PHY_INTERFACE_MODE_INTERNAL,
> +			  config->supported_interfaces);
> +	} else {
> +		config->mac_capabilities =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
> +					   MAC_10 | MAC_100 | MAC_1000 |
> +					   MAC_2500FD | MAC_5000FD | MAC_10000FD;

[Severity: Medium]
As reported by Jakub Kicinski on v22 [2], should half-duplex modes and 10M
over USXGMII be excluded from config->mac_capabilities?

MAC_10, MAC_100, and MAC_1000 include MAC_10HD, MAC_100HD, and MAC_1000HD,
but neither airoha_mac_link_up() nor airoha_pcs_link_up() configures duplex,
leaving the hardware in full duplex if a half-duplex link is negotiated.

Separately, PHY_INTERFACE_MODE_USXGMII is enabled alongside MAC_10 and
phy_caps_from_interface() allows 10M for USXGMII.  In out-of-band USXGMII
mode at SPEED_10, airoha_pcs_link_up() hits default: return; before clearing
the AIROHA_PCS_XFI_*_STOP bits, leaving the XFI datapath stopped while
phylink reports carrier up.

> +
> +		config->num_possible_pcs =3D fwnode_phylink_pcs_count(dev_fwnode(confi=
g->dev));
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

[Severity: High]
Does unconditionally setting fill_available_pcs and pcs_interfaces fail
probe whenever a GDM2/3/4 node has no pcs-handle?

When pcs-handle is absent (including on AN7583, which has no PCS driver in
airoha_pcs_of_table), fwnode_phylink_pcs_count() returns 0 while
fill_available_pcs and pcs_interfaces remain set.  phylink_create() rejects
that mismatch with -EINVAL and aborts airoha_probe() for the whole Ethernet
controller, tearing down GDM1 as well.

Guarding fill_available_pcs and pcs_interfaces under
if (config->num_possible_pcs) matches Documentation/networking/pcs.rst.

[1] https://lore.kernel.org/r/ams72wEsCiACYh-k@lore-desk
[2] https://lore.kernel.org/r/20261121232656.1365664-1-kuba@kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208134922.2366=
84-1-ansuelsmth@gmail.com?part=3D15
