Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402268;
	b=Nd3TImkn3WIVfZzV+3lmP3IqqT8PvthGqejaAkpQTeCY7KiZ2Wt3mxhQO9VCC/e4w2aN
	 4HV87uF8NCZ2uM77hD7BmZr0Zz1YgYF6vyvrWNP1bq3b1rAsluAEfTxtbfC+g55A4DmaO
	 x26exg4cRV5wQSNKfV0NqgmH5vr8mJGdGHoVggw0DtZPghzYtfye35UzO471J1o7EDWt5
	 nX7Tw1WfJjsewn9nTqP8DtlnCFTs3LPP2kt7fGR5lsG4k231NCC6W7mrQ3M78UrL6nMBE
	 qggE8Eas3G9PbuBsoLX0LoHMnkg2fx/YV5VNtsIvT0UhjneVAGnYdJgeJ3m/P6LUlkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K+0RFZjjnZEbm7I52Mc3OIiEMoc9Gz9I8XIVgkaQX3s=;
	b=RI+8nhRAdgmZhag5x4QrkMKESDiVFbvVFwPnMVKnbS/Ngwttm8kDD/sCYg3+uHF2V9RO
	 CUCGqAYwP4sdPm3aN6QIBv3OfN+PhZFak7iOwTLaJVcCip8YnpUP4+AogixlqzabfV6n6
	 qffZ+8sVbSSHghvC5UEIHG5wClspSXm5wTNfEC84Sj9FWvDMAbsiDF6AkfuQurR7tkSCS
	 M5NIrcg+JxOUku4HPjtSqoR8AtG5HI5U1HlzzvpRxr23pPdOmRZubbC9Wt9I27E61zkOc
	 ILzPB/UER39X57urWvsEV5BFZ/bUnF0AKDDZpPA8HyGFW6PgtALhL56W5MKWg4usLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRhxjtsf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE16606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRhxjtsf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0ED21F00936;
	Wed, 16 Dec 2026 06:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402267;
	bh=K+0RFZjjnZEbm7I52Mc3OIiEMoc9Gz9I8XIVgkaQX3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MRhxjtsfQiNJbyw1miQkhxqozSdN1IFMvCQb9z3yHwDQDOwecT4s3Es3s9XXUV9Ya
	 tt/T9WEiiK2ZtOyALrcPuzf1+Ax65NfnrYdqJbjbNPpGhTENy6BdYWv33zSdcLcAhc
	 u39R3O6nocAbSbdpUpD0bRhA9gw5JiV+adJVUvPFOoEYx7gw/O5B3QTlcaWqnWjckM
	 H4xveoTQJwS6VHuxMzqQgVx5XqMow5WhjXrxlq6O7V+yF1PbUGLgSPwfl5XewqsfKh
	 LUuOXLbynNZmHkuP76h2Y3toSdx9o8Ml1PBXKsCNRuVIicO39dcGZuLNVCYjytyBij
	 CToqog1LilkKw==
Message-ID: <sashiko-outbox-272297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
 <20261215-qcs615_eth-v5-2-9866182bb24d@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 06:24:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: rgmii-id causes double RX delay in
  ethqos_rgmii_macro_init()
- [High] arm64: dts: qcom: generic c22 PHY compatible probes before
  reset-gpios
- [Medium] arm64: dts: qcom: missing reset-names causes stmmac to ignore
  GCC_EMAC_BCR
--

commit a87838ce4bb739250cb146d4a05561d92f918d3a
Author: Yijie Yang <quic_yijiyang@quicinc.com>

arm64: dts: qcom: qcs615-ride: enable ethernet node

This commit enables the Ethernet controller on the QCS615 Ride board,
adding the RGMII PHY node and board-specific interrupt, reset, and PPS
pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/d=
ts/qcom/qcs615-ride.dts
> index 142dafb04324b..56a226906b6dc 100644
> --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> @@ -346,6 +346,33 @@ vreg_l17a: ldo17 {
>  	};
>  };
> =20
> +&ethernet {
> +	pinctrl-0 =3D <&ethernet_default>, <&ethernet_phy_intr>,
> +		    <&ethernet_phy_reset>, <&ethernet_pps>;
> +	pinctrl-names =3D "default";
> +
> +	phy-handle =3D <&rgmii_phy>;
> +	phy-mode =3D "rgmii-id";

[Severity: High]
Does setting phy-mode =3D "rgmii-id" cause both the MAC and the external
PHY to apply internal RX clock delays?

qcom_ethqos_probe() never sets plat_dat->has_internal_rx_delay, so
stmmac_phylink_setup() passes PHY_INTERFACE_MODE_RGMII_ID unmodified to
the PHY driver.  In drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c,
ethqos_rgmii_macro_init() only checks ethqos->phy_mode for TX delay and
unconditionally enables the MAC internal RX delay in
SDCC_HC_REG_DDR_CONFIG (1.8 ns at 1000 Mbps on EMAC < v3).

The combined ~3.8 ns RX delay against a 4 ns RGMII DDR half-period
causes RX framing errors or a broken link.  Should this use "rgmii-txid"
instead, or should dwmac-qcom-ethqos handle RGMII_ID/RGMII_RXID without
doubling the RX delay?

> +
> +	status =3D "okay";

[Severity: Medium]
Will stmmac ignore GCC_EMAC_BCR when this node is enabled?

Commit "arm64: dts: qcom: talos: add ethernet controller" declares
resets =3D <&gcc GCC_EMAC_BCR> in talos.dtsi without a companion
reset-names =3D "stmmaceth" property.  devm_stmmac_probe_config_dt() calls
devm_reset_control_get_optional(&pdev->dev, "stmmaceth"), which silently
returns NULL when reset-names is absent.

As a result, plat->stmmac_rst stays NULL and the EMAC block is never
reset during stmmac_dvr_probe() or asserted on stmmac_dvr_remove().
Adding reset-names =3D "stmmaceth" in talos.dtsi fixes the lookup.

> +
> +	mdio {
> +		compatible =3D "snps,dwmac-mdio";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		rgmii_phy: ethernet-phy@7 {
> +			compatible =3D "ethernet-phy-ieee802.3-c22";
> +			reg =3D <0x7>;
> +
> +			interrupts-extended =3D <&tlmm 121 IRQ_TYPE_LEVEL_LOW>;
> +			reset-gpios =3D <&tlmm 104 GPIO_ACTIVE_LOW>;
> +			reset-assert-us =3D <11000>;
> +			reset-deassert-us =3D <70000>;
> +		};

[Severity: High]
Can MDIO probing run before GPIO 104 releases the PHY from reset?

With the generic "ethernet-phy-ieee802.3-c22" compatible,
fwnode_mdiobus_register_phy() fails fwnode_get_phy_id() and calls
get_phy_device() over MDIO before phy_device_register() acquires and
deasserts the per-PHY reset-gpios.

If GPIO 104 holds the PHY in reset at boot, get_phy_device() fails with
-ENODEV.  Even if firmware leaves it deasserted on initial boot,
phy_device_remove() drives GPIO 104 low on driver unbind or module
unload and pinctrl-msm leaves it driven low, so rebinding or reloading
fails with -ENODEV until power cycle.

Using the PHY's "ethernet-phy-idXXXX.XXXX" compatible string or moving
reset-gpios to the mdio bus node ensures reset is deasserted before
probing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-qcs615_eth=
-v5-0-9866182bb24d@oss.qualcomm.com?part=3D2
