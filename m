Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468934;
	b=kKaIUfDFasJjaY3JmXnY5EP/+1uVry1KQnFxWRa4XlCDAMcRTPkh/CLqmmmpKA7gjjJf
	 BjbiSVjui6ys4r6GiZsSRrh+fFfAdcg+ppkriTkhjURRT2WQa+1DglzVjmmOGEYEVkSws
	 eFlkKPQAttdXhdMAn146uCunnX8+fO7X2nmZ9Piu2jEc34jKwJU+BgxIVap6U+KqgiRKr
	 xbbL4fmJS7y3Sj5taQZWAvvD1fslphYScFUMHvDfvBcUb6YkQ1N20yKZygV8jNPZ4RRYG
	 7SBmwJQWFxcnawNYzCfi1FAKqZx/B3LN34um3JNrawzYtfy+JpdfMyw7RN3SwgxvRjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=CgappEECybzNvNWMW/40q5Uzg66qPNK6MqCWoV8EPME=;
	b=EmChD1l4/N2aywN36u2FVw71Z40L541wx4J7peb1fVMHSJ3n8Kc5KVkl/86cPiFAneL0
	 4e7DOLq4C4oK/mXhp1+GPBHxOr/TwiuH8LGHEUYrM0nR1p6n/2ZhTfVM8kkPvaHIHeSm9
	 jxl5/6/prXrejH7VrXz4Z+zQauGiehA9YhNV9VQbg47+5Z8Jy/0r4n9o9LrcK6n9xbdid
	 +8HHww/NBmSR53SpDznggaLWVjoqP6bux5cvAJ8fmLimzWV/iI5WYwhqAiYv2ahnKetLi
	 15r05QvR3tTGRwjKoAzIOGcKUCscHrsHxkMbMQ7AznHr0Z0cWtXXhwmNJZMfK/rxvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E7nlgx/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346F7606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 11:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7nlgx/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C35841F0092B;
	Sat,  5 Dec 2026 11:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468934;
	bh=CgappEECybzNvNWMW/40q5Uzg66qPNK6MqCWoV8EPME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E7nlgx/TKKLkcCawDbiDobJapxiTQPoWw8i2z6dJZ48uHmG+RH0OZIhkhsw8TFaES
	 ckYmTu3lvPU4LJM3Ls0voKCX4b326H53+eIq4TPLzymORKTq7FEsmjTyHvygCCgRNZ
	 tKQS0ntzU/KtfxhSYZKfTMReeyYhJ56JEB0uJNXczASmMsEUk3M963R0uoeFV1Mud0
	 Lkzzhx4Z9q10vB4cYCkHKWkPiHzCwFcVT82qf8Y4RckPMcQf6403VlLFJ9f6SEyHYn
	 MmZaKkZPrj3m8Th5FUNVUNz5fkXj2iryUqGCBOu5aCZGb0DQ5bFlKkWwvksnGLbpLm
	 cVlunnylUWu0A==
Message-ID: <sashiko-outbox-251453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 12/12] ARM: dts: turris-omnia: Describe the WAN
 port multiplexer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maxime Chevallier" <maxime.chevallier@bootlin.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-13-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 11:08:52 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ARM: dts: turris-omnia: removing eth2 sfp breaks WAN SFP when
  PHY_MUX=3Dn
- [Medium] ARM: dts: turris-omnia: mii-mux-handle fails mvneta_open() if
  mux absent
- [Medium] ARM: dts: turris-omnia: wan_mux breaks mvneta_mdio_probe()
  WoL and speed_up
--

commit 6cfa2117998086601c4b50faf6694fb1b3114fac
Author: Maxime Chevallier <maxime.chevallier@bootlin.com>

ARM: dts: turris-omnia: Describe the WAN port multiplexer

This commit describes the Turris Omnia WAN port MII multiplexer in
devicetree, enabling the SFP node unconditionally and wiring eth2 to
the mux instead of referencing the SFP node directly.

> diff --git a/arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts b/arch=
/arm/boot/dts/marvell/armada-385-turris-omnia.dts
> index 83fe00abd6523..0501686e26427 100644
> --- a/arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts
> +++ b/arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts
> @@ -103,13 +103,24 @@ sfp: sfp {

[ ... ]

> +	wan_mux: mii-mux {
> +		compatible =3D "mii-mux-auto";

[Severity: Medium]
Can adding this mii-mux-auto node break eth2 bring-up when
CONFIG_MII_MUX_AUTO is disabled or built as a module?

With CONFIG_PHY_MUX=3Dy, mvneta_open() -> phylink_of_phy_connect() ->
phylink_attach_mux() calls fwnode_phy_mux_attach().  If mii_mux_auto is
not built or not yet probed (such as during IP_PNP DHCP with
CONFIG_MII_MUX_AUTO=3Dm), fwnode_phy_mux_attach() returns -EPROBE_DEFER.

phylink_attach_mux() turns -EPROBE_DEFER into -ENODEV without falling
back to phy-handle, and drivers/of/property.c has no
of_supplier_bindings[] entry for mii-mux-handle to order probing via
fw_devlink.  As a result, mvneta_open() fails even on copper RJ45.

[ ... ]

> @@ -199,16 +210,12 @@ &eth2 {

[ ... ]

>  	status =3D "okay";
>  	phy-mode =3D "sgmii";
>  	phy-handle =3D <&phy1>;
> +	mii-mux-handle =3D <&wan_mux>;

[Severity: Medium]
Does attaching eth2 through wan_mux break Wake-on-LAN and
phylink_speed_up() in mvneta?

With mii-mux-handle, pl->phydev stays NULL after phylink_of_phy_connect()
until phy_mux_state_machine() asynchronously selects port@1 after
phylink_start().  mvneta_mdio_probe() calls phylink_ethtool_get_wol()
before phylink_start(), so wol.supported is 0 and can_wakeup is cleared.

Because mvneta never re-enables can_wakeup after port selection,
mvneta_ethtool_set_wol() -> device_set_wakeup_enable() silently fails
with -EINVAL.  This leaves device_may_wakeup() permanently false and
prevents mvneta_stop_dev() from calling phylink_speed_down().

In addition, mvneta_start_dev() calls phylink_speed_up() right after
phylink_start(), before mux->state_work populates pl->phydev, turning
phylink_speed_up() into a no-op.

>  	phys =3D <&comphy5 2>;
> -	sfp =3D <&sfp>;

[Severity: High]
Does removing sfp =3D <&sfp> from eth2 regress Turris Omnia WAN SFP
networking when CONFIG_PHY_MUX=3Dn or when an older kernel boots this DTB?

Neither CONFIG_PHY_MUX nor CONFIG_MII_MUX_AUTO defaults to y or is
enabled in mvebu_v7_defconfig or multi_v7_defconfig.  When
CONFIG_PHY_MUX=3Dn, phylink_register_mux_sfp() gets NULL from the stub
fwnode_phy_mux_find_sfp_port() and falls back to phylink_register_sfp().

With sfp =3D <&sfp> deleted from eth2, pl->sfp_bus stays NULL while the
enabled sfp node probes unattached with TX_DISABLE asserted, breaking
WAN SFP networking even with U-Boot's boot-time FDT fixup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204110622.1106=
492-1-maxime.chevallier@bootlin.com?part=3D12
