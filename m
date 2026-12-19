Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699218;
	b=0/9gObl9gzdrKHnAiU/7AbHkNzB8whZK4S0wYmkHsvfFqy35JV/H9sc0dibaxhTpvyIT
	 aSvb17ESNcIHT1QsHIqk9wkY2ZtX4MiGeq1AqRp6ErCr7vnyWHgLp/swfUifgnu2pKf0Z
	 z53wxgu3EeFngMMFcv1MPqP3jwZL0r5MmRWAsIa5oSOlQOzduYxtB68XZhbhIu6T/1/AA
	 FxTVZHw9Z6f8omJzUVov14yJVmi16rhVSR/HCFTSaKyI6le94+h8/7mx+6xkS9ICMT+v3
	 vpltOcMlX45REeLvSIoK0RFogkZbmPArLoNhDNFYg+Z6hk6FUc0pSX95GUcDUJvnOXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IeCBBySbZzB4n7Wa2/R+vlm4KQAbgwGfwftwXBv4jEE=;
	b=Cjy3CSef5V2Il6EHplr/d/iMIeIji0a5ajJWBd6Z/z7Ynjz9vlBaVk3KRzkRR6jdxFrt
	 +4mMOc4m/9P5CqIR9L2dPZ6Lo6SShtCOftvoFrsz//WSW8ITI2fJnIk4Ikr0naBSjfkYj
	 06Mab0IzM1enhXuO8w+d4XKvmfPANOVdwFUgEm/CxOJXBd80Ce+e0UgxYhjs/RpCKxvtP
	 KOlDzQpmEcPZOeNPq7ARQFrWIgzI+ppyNOK8tBUHKXmdQCNLjoQK+qpryeoS3MXwlWgN0
	 vXOWYoJkUX3bJy2BzgyN2DKfZ35rV0nsF8HcvJqT+wiCE8eTXAzzLHihrBV5AiQCdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdyZTfvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED39606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdyZTfvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 479CF1F000D9;
	Sat, 19 Dec 2026 16:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699218;
	bh=IeCBBySbZzB4n7Wa2/R+vlm4KQAbgwGfwftwXBv4jEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JdyZTfvkQ/EKX6rqW7fVRlDcBeKt53ls771dasyPOJHa+dI36BcO/iFcquC3AYczb
	 0WdOZ+U/28hjrYoKbQ7/6Zq2/ECYxwtMQXt7IlEYbLm7lMfdMv1UWLjAs6xtSyq0gn
	 VJcj7ZQvMNIRTqKLq4PLTyp1x2Mgch13sNFAXNBmfOY1bELUtmmVvmH62dOdMXrJ5K
	 Hx9tU2tnqDhk28RxEwZSE20mcgWSOqoy/UO2j0dCCId3tprkAWn4OAk2XzY4xlphRt
	 n/qX42KODKHgaqTCfEgQxG90CxQqkLt0UH8x1crkZXwSD7VkL8xmBTUjsfHV8b2oCn
	 Dc72I0aiR/oUg==
Message-ID: <sashiko-outbox-279690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 16:53:37 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: rgmii-id causes double RX delay in
  ethqos_rgmii_macro_init()
- [Medium] arm64: dts: qcom: missing reset-names causes stmmac to ignore
  GCC_EMAC_BCR
--

commit a8bcdfbcb65cb32220d814174944d327ff4c7d29
Author: Yijie Yang <quic_yijiyang@quicinc.com>

arm64: dts: qcom: qcs615-ride: enable ethernet node

This commit enables the Ethernet controller node on the QCS615 Ride board
and configures the RGMII PHY node along with its interrupt, reset, and PPS
pinctrl states.

> diff --git a/arch/arm64/boot/dts/qcom/qcs615-ride.dts b/arch/arm64/boot/d=
ts/qcom/qcs615-ride.dts
> index 142dafb04324b..3e036d7056b3f 100644
> --- a/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs615-ride.dts
> @@ -346,6 +346,35 @@ vreg_l17a: ldo17 {
>  	};
>  };
> =20
> +&ethernet {
> +	pinctrl-0 =3D <&ethernet_default>, <&ethernet_pps>;
> +	pinctrl-names =3D "default";
> +
> +	phy-handle =3D <&rgmii_phy>;
> +	phy-mode =3D "rgmii-id";

[Severity: High]
Does setting phy-mode =3D "rgmii-id" with the KSZ9031 PHY result in double
RGMII RX clock delay?

qcom_ethqos_probe() never sets plat_dat->has_internal_rx_delay, so
stmmac_pltfr_probe() passes PHY_INTERFACE_MODE_RGMII_ID unmodified to
ksz9031_config_rgmii_delay(), which enables 1.80 ns of PHY RX delay.

Meanwhile, ethqos_rgmii_macro_init() unconditionally enables the MAC intern=
al
RX delay (1.8 ns at 1000 Mbps, plus extended delay at 10/100 Mbps) regardle=
ss
of ethqos->phy_mode.

The combined ~3.6 ns RX delay at 1000 Mbps violates RGMII timing and causes
RX data corruption or a non-functional link.  Either dwmac-qcom-ethqos.c
should set has_internal_rx_delay (or respect phy_mode for RX delay), or this
board should use "rgmii-txid" or "rgmii".

> +
> +	status =3D "okay";

[Severity: Medium]
Does enabling &ethernet here leave GCC_EMAC_BCR silently ignored because
reset-names is missing?

Commit "arm64: dts: qcom: talos: add ethernet controller" defines
resets =3D <&gcc GCC_EMAC_BCR> on ethernet@20000 without reset-names.
stmmac_probe_config_dt() looks it up by name with
devm_reset_control_get_optional(&pdev->dev, STMMAC_RESOURCE_NAME).

Because reset-names is absent, __fwnode_reset_control_get() silently returns
NULL, so GCC_EMAC_BCR is never asserted or deasserted in stmmac_dvr_probe()
or stmmac_dvr_remove().  This leaves the EMAC unreset across probe,
unbind/rebind, or kexec if prior state left it dirty.

Should reset-names =3D "stmmaceth" be added in talos.dtsi (after checking r=
eset
ordering with ethqos_set_func_clk_en() in qcom_ethqos_probe()), or should t=
he
unused resets property be dropped?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-qcs615_eth=
-v6-0-540d2af629e1@oss.qualcomm.com?part=3D2
