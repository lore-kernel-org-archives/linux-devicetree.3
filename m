Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699219;
	b=l08anHWIB/CMo3ZH0Fs90ytH+oMTZHSOBqIzhtsRHtTr7hRo00oaJgo7NmiJVBEf/8FO
	 0lmah1RejV0o/RYTvqbVryfkWKCEIaNm7Tf6ZDHLdG8gXo/dNxi7HKWxhkH91MxagavDN
	 6K5mSEZXHbbRKHQ8NJImm3dkYjOPaZpA7d1lgmlWpCY1PSbOMRma9nUr+1KMxuc9Rb807
	 edG9sv5jQnwL+Jx8UsPwKMItWRcgxTzh7wQRkK5m0zmeo1VHZCwdya/ArpIEFdL1zhMBX
	 jUanoHuUg6UnXU21NpyaSKWssJ84n5lCBR5DJOkCPZwebcRvpALy2ejRh8wlheWUAuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QS7w4dJz3W5mCkS9IWO71Q9SufGeDuOC2i5VEgr/TY8=;
	b=DUTkBN33WdOKui6Ow2eLMfTSse9wIhxwUQrR/3UIo9Fglpigm7/gGaTdvRjolH6RCJxD
	 /YAIrfDOPKyexlbIwAYNWnisDJ7ZfYta9E379HLNFbdfTqh4bL9tEc4Ld121bf3rgou5H
	 hdS+6B2w5OScSwMAIHRto565RHM/bgvPKfyFCOI9KkQHHC/7xHfl+6MYyUUSXgjA2zVLh
	 2P+pYavpjR3aVDM98dhU9wNFw1C4NmdKcjdr4e3mk9PPGTkmTYmR2Px0u17FDaZHYIw4d
	 URhevqD3J0Ix2f46t9obyH7wXJSQQ4XCv/Y3nB2SxwF5XHCGzQ6GvR2Pf7IBN+W62Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmggcvnO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD6A606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 16:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmggcvnO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6EF1F000DB;
	Sat, 19 Dec 2026 16:53:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797699219;
	bh=QS7w4dJz3W5mCkS9IWO71Q9SufGeDuOC2i5VEgr/TY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EmggcvnOQp/+hM/cIT2X6JeRaM7MErP86JzkTHJVsmz2uWtxlgX4ttn/dUCwvkM4P
	 IH9hoZTvOigKKOAlRV9/NrIDtdicSHHytJMCKlQdt6WjXe+kdmtZfdgg/ZAfkTPL0t
	 iVzzjYJLp57nwsMhiFJgswEcaUxzHHqPJP6asRYAe9qgeJg/ElAyfLus33L294DZru
	 lHLnae1QkHW4NNNKBPbiYaR56l2Myw8GZNs6Y92mKRrK+gTHpF0r98KcZtcVE11P/K
	 nPewB3IfZQdghcJLRyJ6AOAu4+P3ROugerk7gOfXS9aH19t9BgRmL+SO+P7O1bSFrL
	 +EUdc4RzmsrFA==
Message-ID: <sashiko-outbox-279691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet
 node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 16:53:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: rgmii-id causes double RX delay with KSZ9031
  PHY
- [Low] arm64: dts: qcom: unnamed GCC_EMAC_BCR reset ignored by stmmac
--

commit f7213277b679542290222c6f44eafa6d8f75480c
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

arm64: dts: qcom: talos-evk: enable ethernet node

This patch enables the Ethernet controller on the Talos EVK board,
configuring its RGMII KSZ9031 PHY, reset GPIO, interrupt, and pinctrl
states.

> diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts=
/qcom/talos-evk.dts
> index 2ec3710a227af..c95ed55eab6b5 100644
> --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
>  	};
>  };
> =20
> +&ethernet {
> +	pinctrl-0 =3D <&ethernet_default>;
> +	pinctrl-names =3D "default";
> +
> +	phy-handle =3D <&rgmii_phy>;
> +	phy-mode =3D "rgmii-id";
> +
> +	status =3D "okay";

[Severity: Low]
Will stmmac silently ignore the GCC_EMAC_BCR reset when this node is enable=
d?

Commit "arm64: dts: qcom: talos: add ethernet controller" defines
resets =3D <&gcc GCC_EMAC_BCR> on &ethernet in talos.dtsi without reset-nam=
es.
stmmac_probe_config_dt() requests resets only by name ("stmmaceth") via
devm_reset_control_get_optional(), so plat->stmmac_rst stays NULL.

Simply adding reset-names =3D "stmmaceth" would make stmmac_dvr_probe() ass=
ert
GCC_EMAC_BCR after qcom_ethqos_probe() calls ethqos_set_func_clk_en(),
clearing RGMII_CONFIG_FUNC_CLK_EN before DMA reset.  Consider dropping the
unused resets property in talos.dtsi or fixing the reset order in the drive=
r.

> +
> +	mdio {
> +		compatible =3D "snps,dwmac-mdio";
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +
> +		rgmii_phy: ethernet-phy@1 {
> +			compatible =3D "ethernet-phy-id0022.1620";

[Severity: High]
Does combining phy-mode =3D "rgmii-id" with the KSZ9031 PHY apply double RX
clock delay?

qcom_ethqos_probe() never sets plat_dat->has_internal_rx_delay, so
stmmac_pltfr_probe() skips phy_fix_phy_mode_for_mac_delays() and passes
PHY_INTERFACE_MODE_RGMII_ID unchanged to the PHY.  The KSZ9031 driver then
programs 1.80 ns of internal RX delay in ksz9031_config_rgmii_delay().

At the same time, ethqos_rgmii_macro_init() unconditionally enables a 1.8 ns
MAC-side RX delay at 1000 Mbps in SDCC_HC_REG_DDR_CONFIG (and external RX
delay at 10/100 Mbps).  The combined ~3.6 ns RX skew across a 4.0 ns 125 MHz
DDR half-cycle breaks Gigabit RX timing or prevents the link from working.

Either dwmac-qcom-ethqos should set has_internal_rx_delay (or gate its MAC
RX delay on phy_mode), or the board DTS should match the MAC delay behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-qcs615_eth=
-v6-0-540d2af629e1@oss.qualcomm.com?part=3D3
