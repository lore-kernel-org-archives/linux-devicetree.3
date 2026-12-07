Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680827;
	b=2PnzddcBw66t9Csur16YOpxKnxGYSvwH8OMVQO6wnGN1Vb4w4y5lrCS2hbJzKU0wHtN3
	 AY7XC149YjULXOc7EZjpwDo0yue0JwK3pjaY24p5frf3zgCdksZrUev7Oh65DSI5I98uk
	 odDVbbU3uGi2Ey9VeBAWP0ottc1s4628+QHsKPvmi+DRmgMHNXdE6S840YUtAOn+y5ttx
	 WiLbPLrsfG5obHGb8BZZdxQdK9ARQVl7DFk8WHpd6RRlma36ro9/jHJADj8T8TBJWw7+p
	 z+3boPugZA+eFo+SKla64Dm/ty4VF+FEQSg1NYwZAM2Y+W9Fa+KI6ZYDigf2Zi6QOSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680827;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0MkTuteovMf5n3eru+kxAoW2TecJL71oRkXTGjkC1dE=;
	b=brzvRu1bBsKI4IclaYj62q0N0UTgVbNlPPDe0/1TD2n/WfPpBhAMdAxNRUxkfIV/eC27
	 nBffjpn/eshLqGX5KZeFl5PdxrJoWYJEWlLt4WWUS1/pKmW/E5D7o/XyrZ7JLCTZJBEh+
	 xHUSvq4ImGh6ahFKpWOnXfh/BhBUUUzOubm00J4YSfjk6JxJeY0zn/P+xo5TUv0J8qjUw
	 p1ZWfHHHfbMrM0NhAGa0TnUAdw1n2tfYi+TA4lFeNklRokKPkPbl+3R3tNiLW1kFR+4RN
	 RMM+MGSiJD3iAfeFvDunzRYKF9PlZM8Ptdi/j/Fr/kPJXumP5M9B/Ktck3fpKgouFuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/8aBLj0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EC4606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/8aBLj0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7FF1F0093B;
	Mon,  7 Dec 2026 22:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680826;
	bh=0MkTuteovMf5n3eru+kxAoW2TecJL71oRkXTGjkC1dE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n/8aBLj0eeQGccCReGVSHQeyXT/MJ+RDP41YhkUIiG1aa55y0QVlMZpD63QND2Z8E
	 VJUCb3Gr0xVKu76JpnuIhbp/U1Y8Y9hPoyrgiI+XhL/v0X2kwL5KU6rKUPesKi4BGW
	 2WpaILZrAsjRMtk/T2AtZtgSp29s1oPwL1qfJfd/rlqrzy2D8FIy8/jJeZkjDn0aTO
	 Ee0jObB1zl1NTA9PPMfieps8NRiP45CvP56Vea5RZZuscJIsWZeWC6rni6nl65ULTy
	 LnCkBamHqyxkAhQ6QM3eXVgXsNA8SLLC0RqJ5PGr8XIXKtAFV1kRZNh8bMXTC9ZhWs
	 BWPSdMlIx2nTw==
Message-ID: <sashiko-outbox-255225@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 3/3] ARM: dts: BCM5301X: enable gmac0 alongside gmac2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207210426.70691-4-rosenp@gmail.com>
References: <20261207210426.70691-1-rosenp@gmail.com>
 <20261207210426.70691-4-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:00:25 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ARM: dts: BCM5301X: enabling port 5 reverts DSA CPU port from
  port 8 to port 5
- [High] ARM: dts: BCM5301X: WAN MAC offset on gmac0/gmac2 causes
  LAN/WAN MAC collisions
- [High] ARM: dts: BCM5301X: missing gmac0 MAC on Meraki MR26 and MR32
- [Medium] ARM: dts: BCM5301X: missing gmac0 nvmem-cells duplicates MAC
  on 5 Luxul boards
- [Medium] ARM: dts: BCM5301X: enabling gmac0 in bcm-ns.dtsi probes
  unconnected AC88U GMAC
- [Medium] ARM: dts: BCM5301X: enabling gmac2 in bcm-ns.dtsi orphans
  gmac2 on 8 boards
- [Low] ARM: dts: BCM5301X: stale gmac2 comment in
  bcm47094-dlink-dir-890l.dts
--

commit 45c63f09efe17e73efbc0ecaebe407ed9cefb38e
Author: Rosen Penev <rosenp@gmail.com>

ARM: dts: BCM5301X: enable gmac0 alongside gmac2

This commit enables gmac0 and gmac2 by default in bcm-ns.dtsi, removes
port@5 status =3D "disabled" across Northstar board DTS files, and
reassigns NVRAM MAC address offsets between gmac0 and gmac2.

> diff --git a/arch/arm/boot/dts/broadcom/bcm-ns.dtsi b/arch/arm/boot/dts/b=
roadcom/bcm-ns.dtsi
> index 850b74a0fe6af..b2889d483635f 100644
> --- a/arch/arm/boot/dts/broadcom/bcm-ns.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm-ns.dtsi
> @@ -335,8 +335,6 @@ gmac0: ethernet@24000 {
>  			reg =3D <0x24000 0x800>;
>  			phy-mode =3D "internal";
> =20
> -			status =3D "disabled";
> -
>  			fixed-link {
>  				speed =3D <1000>;
>  				full-duplex;

[Severity: High]
Does re-enabling gmac0 and port@5 revert the active DSA CPU port from
port@8 (gmac2) back to port@5 (gmac0) on all 29 boards where port@5 was
disabled?

During registration, dsa_switch_touch_ports() appends ports in ascending
index order, so port@5 always precedes port@8 in dst->ports.  Because
b53_switch_ops does not implement .preferred_default_local_cpu_port,
dsa_tree_setup_cpu_ports() assigns every user and DSA port to the first
CPU port it finds (port@5 / gmac0), leaving port@8 (gmac2) unused.  Nor
can userspace switch back at runtime, since b53_switch_ops does not
implement .port_change_conduit.

In addition, b53_setup() calls b53_brcm_hdr_setup() in ascending port
order:

drivers/net/dsa/b53/b53_common.c:b53_brcm_hdr_setup() {
    ...
	b53_read8(dev, B53_MGMT_PAGE, B53_GLOBAL_CONFIG, &hdr_ctl);
	if (port =3D=3D 8)
		hdr_ctl |=3D GC_FRM_MGMT_PORT_MII;
	else if (port =3D=3D 5)
		hdr_ctl |=3D GC_FRM_MGMT_PORT_M;
	b53_write8(dev, B53_MGMT_PAGE, B53_GLOBAL_CONFIG, hdr_ctl);
    ...
}

Port 5 ORs GC_FRM_MGMT_PORT_M (0xC0) into B53_GLOBAL_CONFIG, and port 8
then ORs GC_FRM_MGMT_PORT_MII (0x80) without clearing bit 6, leaving
management frame trapping stuck on port 5 instead of port 8 and
reverting 9e649e0daaa2 ("ARM: dts: BCM5301X: use gmac2 as the CPU port").

> @@ -359,8 +357,6 @@ gmac2: ethernet@26000 {
>  			reg =3D <0x26000 0x800>;
>  			phy-mode =3D "internal";
> =20
> -			status =3D "disabled";
> -
>  			fixed-link {
>  				speed =3D <1000>;
>  				full-duplex;

[Severity: Medium]
Does enabling gmac2 globally leave it orphaned on the 8 boards that still
disable port@8 in &srab?

bcm4708-buffalo-wzr-1166dhp-common.dtsi (wzr-1166dhp and wzr-1166dhp2),
bcm4708-buffalo-wzr-1750dhp.dts, bcm47081-buffalo-wzr-600dhp2.dts,
bcm47081-buffalo-wzr-900dhp.dts, bcm47081-tplink-archer-c5-v2.dts,
bcm4709-buffalo-wxr-1900dhp.dts, and bcm953012er.dts all keep port@8
disabled without disabling &gmac2.

On these boards, bcma_register_devices() now probes gmac2 and registers
an unattached Ethernet interface whose switch peer port is disabled by
b53_disable_port(), regressing 7d53e394bbe4 ("ARM: dts: BCM5301X: enable
GMACs in boards that use them").

> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arch/=
arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> index 433e3719cab63..be027b449bc94 100644
> --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
> @@ -102,13 +102,16 @@ &usb3_phy {
>  	status =3D "okay";
>  };
> =20
> -&gmac2 {
> -	status =3D "okay";
> -
> +&gmac0 {
>  	nvmem-cells =3D <&et0macaddr 0>;
>  	nvmem-cell-names =3D "mac-address";
>  };
> =20
> +&gmac2 {
> +	nvmem-cells =3D <&et0macaddr 1>;
> +	nvmem-cell-names =3D "mac-address";
> +};
> +
>  &srab {
>  	status =3D "okay";

[Severity: High]
Does assigning the WAN port's NVRAM MAC offset to gmac0 or gmac2 cause
LAN and WAN ports to collide with identical MAC addresses?

In dsa_user_create(), every user port without its own nvmem-cells calls
eth_hw_addr_inherit() to copy the MAC address of its active CPU conduit.
On the 6 et1macaddr/et2macaddr boards (such as bcm4709-asus-rt-ac87u.dts
and bcm4709-netgear-r8000.dts), giving &gmac0 the WAN offset causes all
LAN ports inheriting from gmac0 to collide with the wan port immediately.

On the 15 et0macaddr boards like this one (plus bcm4708-netgear-r6250.dts,
which assigns offset 1 to all ports), giving &gmac2 the WAN offset will
trigger the same LAN/WAN MAC collision as soon as port@8 (gmac2) becomes
the preferred CPU port.

[ ... ]

> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts b/arch=
/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
> index eeda1a7a3ccbf..ce67577db6b2d 100644
> --- a/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm4708-luxul-xap-1510.dts
> @@ -62,8 +62,6 @@ button-restart {
>  };
> =20
>  &gmac2 {
> -	status =3D "okay";
> -
>  	nvmem-cells =3D <&et0macaddr>;
>  	nvmem-cell-names =3D "mac-address";
>  };
> @@ -84,10 +82,6 @@ port@4 {
>  			label =3D "lan";
>  		};
> =20
> -		port@5 {
> -			status =3D "disabled";
> -		};
> -
>  		port@7 {
>  			status =3D "disabled";
>  		};

[Severity: Medium]
Does leaving &gmac0 without nvmem-cells give gmac0 and gmac2 the same
MAC address on the five single-MAC Luxul boards?

Here (and in bcm4708-luxul-xwc-1000.dts, bcm47081-luxul-xap-1410.dts,
bcm47094-luxul-xap-1610.dts, and bcm47094-luxul-xwc-2000.dts), &gmac2
reads et0macaddr from DT nvmem, while bgmac_probe() for &gmac0 falls
back to sprom->et0mac, which bcm47xx_fill_sprom_ethernet() populates from
the same et0macaddr NVRAM entry.  Both active CPU ports on the switch
therefore share an identical MAC address.

[ ... ]

> diff --git a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts b/arch=
/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
> index 284d1807c4d02..dbc9b41fdcc1d 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm47094-asus-rt-ac88u.dts
> @@ -100,8 +100,6 @@ &gmac1 {
>  };
> =20
>  &gmac2 {
> -	status =3D "okay";
> -
>  	nvmem-cells =3D <&et1macaddr 1>;
>  	nvmem-cell-names =3D "mac-address";
>  };

[Severity: Medium]
Does enabling gmac0 in bcm-ns.dtsi without adding an explicit
&gmac0 { status =3D "disabled"; } override here probe an unconnected GMAC
on ASUS RT-AC88U?

On this board, sw0_p5 deletes the inherited ethernet phandle and connects
via RGMII to the external RTL8365MB switch instead of gmac0.  Without
disabling &gmac0 here, bcma_register_devices() probes an unused interface
ahead of gmac1 and gmac2, shifting eth interface numbering and regressing
7d53e394bbe4 ("ARM: dts: BCM5301X: enable GMACs in boards that use them").

[ ... ]

> diff --git a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts b/arc=
h/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
> index 234fb73f23202..f189af385119e 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm47094-dlink-dir-890l.dts
> @@ -119,16 +119,19 @@ et0macaddr: et0macaddr {
>  	};
>  };
> =20
> -&gmac2 {
> -	status =3D "okay";
> +&gmac0 {
> +	nvmem-cells =3D <&et0macaddr 0>;
> +	nvmem-cell-names =3D "mac-address";
> +};
> =20
> +&gmac2 {
>  	/*
>  	 * The NVRAM curiously does not contain a MAC address
>  	 * for et2 so since that is the only ethernet interface
>  	 * actually in use on the platform, we use this et0 MAC
>  	 * address for et2.
>  	 */
> -	nvmem-cells =3D <&et0macaddr 0>;
> +	nvmem-cells =3D <&et0macaddr 1>;
>  	nvmem-cell-names =3D "mac-address";
>  };

[Severity: Low]
This isn't a bug, but the comment in &gmac2 still states that et2 is the
only ethernet interface in use and reuses et0's MAC address, which
contradicts the newly enabled &gmac0 (offset 0) and &gmac2's updated
offset 1.

[ ... ]

> diff --git a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts b/arch/a=
rm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
> index ddbaf5b7f362e..fba8682aae5f4 100644
> --- a/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
> +++ b/arch/arm/boot/dts/broadcom/bcm53015-meraki-mr26.dts
> @@ -58,8 +58,6 @@ &uart1 {
>  };
> =20
>  &gmac2 {
> -	status =3D "okay";
> -
>  	nvmem-cells =3D <&macaddr_board_config_66>;
>  	nvmem-cell-names =3D "mac-address";
>  };
> @@ -126,10 +124,6 @@ port@0 {
>  			label =3D "poe";
>  		};
> =20
> -		port@5 {
> -			status =3D "disabled";
> -		};
> -
>  		port@7 {
>  			status =3D "disabled";
>  		};

[Severity: High]
Does re-enabling gmac0 and port@5 without assigning a MAC address to
&gmac0 cause the poe port on Meraki MR26 and MR32 to get a random MAC?

Both this board and bcm53016-meraki-mr32.dts keep their factory MAC
nvmem-cells only on &gmac2 and have no Broadcom NVRAM et0macaddr in
SPROM.  When bgmac_enet_probe() probes gmac0, it logs an invalid MAC
error and calls eth_hw_addr_random().

Because DSA currently selects port@5 (gmac0) as the conduit and port@0
(poe) has no explicit MAC address, dsa_user_create() inherits gmac0's
random MAC instead of the board's factory MAC on every boot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207210426.7069=
1-1-rosenp@gmail.com?part=3D3
