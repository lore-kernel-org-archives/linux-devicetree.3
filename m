Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253268;
	b=2yZ3OO1DwcP2IetnPJ196q7EjZUU+qBOwXjWu7HXAyUgM2pmsyApp5XCLO1s7rEivrTu
	 oquYJlLwwLgsqvvVxl1nacU5SImvvk/+CJJ9heVdOnl7WytSnllG4rTwyNyzLpaEMou4q
	 6rBkOGu2eDBVYofqGBUJE7AbO9p5tyv8mW2Z59ljFq2ZvEptJIPLc4CE9KLvVFI83agE6
	 26khO0APJovHqqCIsAm9Sjai3e75zONwk+55NU+nG0BISPdJRINWoI2klXJeN9c/25/cs
	 iJEXBIKTmJKlaxKnZVkw9XqPk7juBGeCNd/19fl+fmBCemgntEHp1gZ2UZR6qsRN2Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bzd12DQot3XUW5550KRcDyQueK+fWF7OTuhkxGdf51k=;
	b=sCvS5CtPdcAnPHkNnVRttTPw034H8gWD9K+/wi3NQVGOC2yNAx2cWL8WuTEVS/H8KV47
	 9zVXsJhxJfe667XFHuMvFJBkZbcI5aX7+cqmx+P4WfyPfffpulf/UMHjH7BRer/GxEQFb
	 xldHOSBU+jZSWpxuJNfr2CJDA/+b40ZC7snlFPomIp27EWjCObrRiGl0ZJkE8ln2bo5hQ
	 AP4S995cB8AiYCddydQqONr0cMvLqmOQnQ+OIpmPdV3+l+PKvmJUE/B/SzxjiaINZla7B
	 vUhv68qS7rAO9qNmYJbRHWXYL07VFDobgjkux5ta8gv1IqMPTCEe3nfVyoLYI+IQu3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy7maPM7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CA5606A321
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 02:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dy7maPM7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13771F000DB;
	Sat, 26 Dec 2026 02:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798253268;
	bh=Bzd12DQot3XUW5550KRcDyQueK+fWF7OTuhkxGdf51k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dy7maPM7H0tm1/eBmDkUsO29kk7ERDMvk44ZRNqWJA+xZhbPWspqbezpR2tOR+ksX
	 i1fBk6ZcWaX68E7ltt6+/leqL+OrSzQvkrI0yzVsWIn/6V/wAie61Hw+nFYb6nIt7e
	 XHudGp15xkjk4nch2/RdK5/Fd1KXLCqVaWMzHAPplAo9iD66VfqMvvCMPEazImI2pG
	 8AZH9bdMtG5GylB0ziAUapOoP1JLBpGd01NvwdWuhgUn5gSUlUYYfK3reIP7KUa/c6
	 Pk3so9n4oTBJ9CHIh6AVEecBFYIkr9kufTY8LrtW+hxErjc51MaLtDz3lL/Y/XNpTq
	 Un/ykZfNdlhAg==
Message-ID: <sashiko-outbox-288613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC net-next v21 5/5] net: dsa: motorcomm: Add support for
 Motorcomm YT922x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyle Switch" <kyle.switch@motor-comm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225024717.3956627-6-kyle.switch@motor-comm.com>
References: <20261225024717.3956627-1-kyle.switch@motor-comm.com>
 <20261225024717.3956627-6-kyle.switch@motor-comm.com>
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
Date: Sat, 26 Dec 2026 02:47:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: dsa: yt922x_port_up() clears YT922X_PORT_FC_AN set by
  pcs_config
- [Medium] net: dsa: yt922x_pcs_config() omits YT922X_PORT_FORCE_OP
  trigger
--

commit 4279287c1c1ba522842039ff90f980217f3ce031
Author: Kyle Switch <kyle.switch@motor-comm.com>

net: dsa: motorcomm: Add support for Motorcomm YT922x

This commit adds initial DSA switch, phylink MAC, and SerDes PCS support for
the Motorcomm YT9224 switch alongside the existing YT921x driver.

> diff --git a/drivers/net/dsa/motorcomm/chip.c b/drivers/net/dsa/motorcomm=
/chip.c
> index 057459660183d..fb8ad0650298c 100644
> --- a/drivers/net/dsa/motorcomm/chip.c
> +++ b/drivers/net/dsa/motorcomm/chip.c

[ ... ]

> @@ -2697,6 +2714,559 @@ static const struct dsa_switch_ops yt921x_dsa_swi=
tch_ops =3D {

[ ... ]

> +static int
> +yt922x_port_up(struct yt921x_priv *priv, int port, unsigned int mode,
> +	       phy_interface_t interface, int speed, int duplex,
> +	       bool tx_pause, bool rx_pause)
> +{
> +	struct yt921x_port *pp =3D &priv->ports[port];
> +	int ps =3D ethtool_speed_to_yt921x(speed);
> +	u32 mask;
> +	u32 data;
> +	u32 ctrl;
> +	int res;
> +
> +	if (ps =3D=3D YT921X_SPEED_INVALID)
> +		return -EINVAL;
> +
> +	mask =3D YT922X_PORT_SPEED_M | YT922X_PORT_TX_MAC_EN |
> +	       YT922X_PORT_RX_MAC_EN | YT922X_PORT_TX_PAUSE |
> +	       YT922X_PORT_RX_PAUSE | YT922X_PORT_DUPLEX_FULL |
> +	       YT922X_PORT_LINK_AN | YT922X_PORT_CFG_RX_EN |
> +	       YT922X_PORT_CFG_TX_EN | YT922X_PORT_FC_AN |
> +	       YT922X_PORT_LINK;
> +
> +	ctrl =3D YT921X_PORT_SPEED(ps);
> +
> +	if (duplex =3D=3D DUPLEX_FULL)
> +		ctrl |=3D YT922X_PORT_DUPLEX_FULL;
> +	if (tx_pause)
> +		ctrl |=3D YT922X_PORT_TX_PAUSE;
> +	if (rx_pause)
> +		ctrl |=3D YT922X_PORT_RX_PAUSE;
> +	ctrl |=3D YT922X_PORT_RX_MAC_EN | YT922X_PORT_TX_MAC_EN |
> +			YT922X_PORT_CFG_TX_EN | YT922X_PORT_CFG_RX_EN |
> +			YT922X_PORT_LINK;
> +
> +	/* Link auto-negotiation: enable LINK_AN as long as inband is true */
> +	if (pp->inband && pp->serdes)
> +		ctrl |=3D YT922X_PORT_LINK_AN;
> +
> +	res =3D yt921x_reg_update_bits(priv, YT922X_PORTn_CTRL(port), mask, ctr=
l);

[Severity: Medium]
Does yt922x_port_up() unintentionally clear YT922X_PORT_FC_AN here?

YT922X_PORT_FC_AN is included in mask but never set in ctrl, so
yt921x_reg_update_bits() clears it on every link-up right before pulsing
YT922X_PORT_FORCE_OP.  This wipes out the in-band flow-control
auto-negotiation bit configured by yt922x_pcs_config() for 1000BASE-X and
2500BASE-X ports.

Sibling yt921x_port_up() leaves YT921X_PORT_CTRL_PAUSE_AN out of mask to
preserve the PCS configuration; removing YT922X_PORT_FC_AN from mask here
would match it.

[ ... ]

> diff --git a/drivers/net/dsa/motorcomm/pcs-922x.c b/drivers/net/dsa/motor=
comm/pcs-922x.c
> new file mode 100644
> index 0000000000000..23c8ea91f036f
> --- /dev/null
> +++ b/drivers/net/dsa/motorcomm/pcs-922x.c
> @@ -0,0 +1,326 @@

[ ... ]

> +static int yt922x_pcs_config(struct phylink_pcs *pcs, unsigned int neg_m=
ode,
> +			     phy_interface_t interface,
> +			     const unsigned long *advertising,
> +			     bool permit_pause_to_mac)
> +{

[ ... ]

> +	mask =3D YT922X_PORT_FC_AN | YT922X_PORT_LINK_AN;
> +	ctrl =3D 0;
> +	if (inband)
> +		ctrl |=3D YT922X_PORT_LINK_AN;
> +	if (neg_mode =3D=3D PHYLINK_PCS_NEG_INBAND_ENABLED && permit_pause_to_m=
ac &&
> +	    interface !=3D PHY_INTERFACE_MODE_SGMII &&
> +	    interface !=3D PHY_INTERFACE_MODE_100BASEX &&
> +	    interface !=3D PHY_INTERFACE_MODE_USXGMII)
> +		ctrl |=3D YT922X_PORT_FC_AN;
> +	res =3D yt921x_reg_update_bits(priv, YT922X_PORTn_CTRL(port), mask, ctr=
l);
> +	if (res)
> +		goto err;

[Severity: Medium]
Should yt922x_pcs_config() pulse YT922X_PORT_FORCE_OP after updating
YT922X_PORTn_CTRL(port)?

Both yt922x_port_down() and yt922x_port_up() set YT922X_PORT_FORCE_OP to
make writes to YT922X_PORTn_CTRL(port) take effect in hardware.  When
phylink_change_inband_advert() invokes pcs_config() on runtime pause or
advertisement changes while the link stays up, mac_link_up() is not called,
so the YT922X_PORT_LINK_AN and YT922X_PORT_FC_AN updates would remain
unlatched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225024717.3956=
627-1-kyle.switch@motor-comm.com?part=3D5
