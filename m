Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402268;
	b=x23TJ0j9u9sTY1ln4vvoK70Ms6rpk+xPQzbHxrkolrrNfxlvacZNDq0BRhf5s17RJs3K
	 ZoSWNdb4+38QgiJCvXSuxoYpu9BzGUeL48n14JcqKkQ9KQOi8kgJ5KJ2CHtqsupybluWw
	 hQ6fYwMpxQ7686K91Tqk63Imrbzrpzc2ZCfS4OIaRyY5v0lGHRT+7H8a2hgzgCLjVoVMQ
	 rmnFF9/ZDjbWcCF9kQcQznYw8bI4ewA9DwyUwQzkbgbhhaafd0DCZWWPf8VyeeVQtLOp5
	 ld8P1muyjjIq3AtG0tYRZE1cAXMCvW97ZdV6j6X1sKTUDgKj8vQBnLR1mIx3RO+JXFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5bH7ci6oZKUT6vTYg6Tqpbsj37bxRRMieCkBSAt1rlI=;
	b=k7cTW+MKqTxL/md1Bm952V4aO4fDuTglaJyc6RIRUEr23MwfH7WQR7GY8pQTy9W8rUcs
	 pATOV7hVIqQ6ofwhvNRkPOPvzQH08XvyP/HUaKJJJzOJmsjCyM1QruuyQqPW+qxNt9RKf
	 ZGlhYX0gFziLSPMOFaD4K6Srd2oplkaEhBFzXQx9L4V7byblcjxjom0t/FH44hKh68yoM
	 WvMYTeP5YRDcpi/f3yeHkXvLSWeG+NtBnyAez8oJebMKwIXcj3pXpcHpkLkiHJgfLIxGn
	 m0bQXtngCi4oVf4plxqAFxAkK/qYn0QM1tX0BpTVBsmXdnAqpi2f/wjTTKpCr6onR5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnAuPXyq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB6A606A329
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnAuPXyq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF371F00936;
	Wed, 16 Dec 2026 06:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402268;
	bh=5bH7ci6oZKUT6vTYg6Tqpbsj37bxRRMieCkBSAt1rlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mnAuPXyq1N4EGGUMOPq1ghDtiinBVIcd2MVfDqhIyuG6M/Q8m4zyQJX8HkIGQiub8
	 R8XMQkZCF+iMnTXtoeHHCqwIsVFEtemYqqLLhmteZj7re8sXAdNpiMTLxD1FHQCJyA
	 qc2qkIet2a31IGrhvhXnO9bW52R4h9t04SKF44ZHgDWHi8tzveYCHXCTsTguq3X6si
	 96FxCATW+5WykOxTQjKtPgLjwwRL84/vLU7VrodJpuz20cONnMUvEj0OfIDo9T94+N
	 Y6iOBMvMBW9NgpBszrJZIbCbAwYDbSlC1S67rZ7aSilU/t1AXKQ8/AY9V+flmB0z7+
	 /oWILNv8Tj9QQ==
Message-ID: <sashiko-outbox-272298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: talos-evk: enable ethernet
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-qcs615_eth-v5-3-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-3-9866182bb24d@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 06:24:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: PHY reset-gpios with generic c22 compatible
  breaks probing
- [Medium] arm64: dts: qcom: rgmii-id causes double RX delay in
  dwmac-qcom-ethqos
- [Low] arm64: dts: qcom: unnamed GCC_EMAC_BCR reset in talos.dtsi is
  ignored
--

commit e6b6ea13b8450a3cb02fd44099ad072572be3668
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

arm64: dts: qcom: talos-evk: enable ethernet node

This commit enables the Ethernet controller on the Talos EVK board,
configuring the RGMII PHY node, its interrupt and reset GPIOs, and the
corresponding TLMM pin states.

> diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts=
/qcom/talos-evk.dts
> index 2ec3710a227af..2a9e52028e3ee 100644
> --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> @@ -112,6 +112,33 @@ vreg_v5p0_out: regulator-v5p0-out {
>  	};
>  };
> =20
> +&ethernet {
> +	pinctrl-0 =3D <&ethernet_default>, <&ethernet_phy_intr>,
> +		    <&ethernet_phy_reset>;
> +	pinctrl-names =3D "default";
> +
> +	phy-handle =3D <&rgmii_phy>;
> +	phy-mode =3D "rgmii-id";

[Severity: Medium]
Does phy-mode =3D "rgmii-id" cause double RX delay with dwmac-qcom-ethqos?

ethqos_rgmii_macro_init() unconditionally enables a 1.8 ns MAC RX clock
delay at 1 Gbps regardless of phy_mode.  Because qcom_ethqos_probe()
never sets has_internal_rx_delay, stmmac_pltfr_probe() passes
PHY_INTERFACE_MODE_RGMII_ID unchanged to the PHY.

With a PHY driver that honors rgmii-id, both ends add RX delay (~3.8 ns
total on a 4.0 ns half-period at 1 Gbps), risking RX corruption or a
broken link.  Either use a phy-mode matching the MAC's RX delay (such as
"rgmii-txid") or update dwmac-qcom-ethqos to strip RXID.

> +
> +	status =3D "okay";

[Severity: Low]
Will the GCC_EMAC_BCR reset on &ethernet ever be used?

Commit "arm64: dts: qcom: talos: add ethernet controller" defines
resets =3D <&gcc GCC_EMAC_BCR> in talos.dtsi without reset-names, and
devm_stmmac_probe_config_dt() looks up resets only by name ("stmmaceth"
and "ahb"), so __fwnode_reset_control_get() silently returns NULL.

Note that adding reset-names =3D "stmmaceth" alone would assert the reset
after qcom_ethqos_probe() calls ethqos_set_func_clk_en(), clearing
RGMII_CONFIG_FUNC_CLK_EN.  Either drop resets from talos.dtsi or adjust
the reset ordering in dwmac-qcom-ethqos.

> +
> +	mdio {
> +		compatible =3D "snps,dwmac-mdio";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		rgmii_phy: ethernet-phy@1 {
> +			compatible =3D "ethernet-phy-ieee802.3-c22";
> +			reg =3D <0x1>;
> +
> +			interrupts-extended =3D <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
> +			reset-gpios =3D <&tlmm 105 GPIO_ACTIVE_LOW>;
> +			reset-assert-us =3D <11000>;
> +			reset-deassert-us =3D <70000>;
> +		};
> +	};
> +};

[Severity: High]
Can probing rgmii_phy fail with -ENODEV when gpio105 is held low?

With compatible =3D "ethernet-phy-ieee802.3-c22", fwnode_mdiobus_register_p=
hy()
calls get_phy_device() to read the PHY ID over MDIO before
phy_device_register() acquires and deasserts the per-PHY reset-gpios.
If firmware leaves gpio105 low at boot, probing fails with -ENODEV.

Even if cold boot succeeds, driver unbind or module reload hits this
deterministically: phy_device_remove() drives gpio105 output-low via
phy_device_reset(phydev, 1), and pinctrl-msm leaves it driven low after
gpiod_put() since ethernet_phy_reset only sets bias-pull-up.

Specify the PHY ID in compatible (ethernet-phy-idXXXX.XXXX), as in
f04325e4d4d6 ("arm64: dts: qcom: sa8540p-ride: Specify ethernet phy OUI"),
or move reset-gpios to the parent mdio node.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-qcs615_eth=
-v5-0-9866182bb24d@oss.qualcomm.com?part=3D3
