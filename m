Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046573;
	b=QmnHIK8atXFwuJqB6yFDMPF6quSIkondUVSBJg2dUOE9AxEiLXMErzxt1Dru/pCGDrwE
	 oIO8ywYjwGWBjo22MVEm+XAAUuoNzWBQwvYmo4sNs15eL7Cvqxl+ll4Av8dq/ZpwE+HjQ
	 UxJL13ltUMk8bRQG6F3tr/HSBhsmPS2NCJRbDmwp/7TtetJ/5srfoaoNqBe97WZGB2tay
	 wpILLbq/JIJj3XSfAS1HL+497N177fbOuU4L3Pv2g4Qto7G1eSf+JlX1HPpUseMsgHaH6
	 2v4236HvC3Wbos2HbqBmhbZLTlnl5IQ7wKShFtSxsUAeSVn0wO+vzLxUtOHr4HAkGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046573;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kJUJzxgf2MWD8/CmbCptG8AOJAYKbtzm3E1bxuaYQ9o=;
	b=HigJ8N+1aK3KDzyIF/n3ugrIgXiXPojArAqICO7VTL6NMx8nNa5sHjDFRpR2B41ymchb
	 CKiUWUBDQ9rbjtuX9d3atq0aXQTT1Wbc7ImubB7jmmThiVb6suiqhvrG8E4tSoqLKA5zb
	 fVG5qqsIhJYG1sqNzR3XLXhG4GLK/IcA+Svg/XP8ea1Vv6nW3RekI9XQNl/obDE/Vkqfb
	 pZb8nRBUFaeNzt42EUo5A0+QaJW8rdpefVlOmUgfDmMyovcs6cnePKAZbD3Ytistz6G9i
	 mR201wD7M5yZkrrLlAFSa9l8PUvZcmVuiHAIbIxTWxK4lYJO/E2ZUE9uEv2X2nDTVqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVhS5Rju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8958606A31A;
	Wed, 23 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVhS5Rju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED6951F000DE;
	Wed, 23 Dec 2026 17:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046572;
	bh=kJUJzxgf2MWD8/CmbCptG8AOJAYKbtzm3E1bxuaYQ9o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lVhS5RjuMpjvbskuQ9M6AcN9nyPav/O8xGMy1NjXIgeJ+eDqC8IjzLfhW2Fn7hkIP
	 h4/+Ok4eaHIzLTcTBt92jJrij/HrVfDDrlAHf6DAtVGrTlPlJCNT4sTy1C7+oHKUML
	 A7BSm4e9bPPzjF4EfI5u3WLmX02Nd8BRf4FQwHSNdgu5AV/uXc6qki7pUtwfMy1VWJ
	 IOy9gyXHX+071SV53VDgrGdGTcgnRJwJwBC5UagMDL3wv3Vp5b8/GyoyFB2T4Oy2Oa
	 hGURfbB5tw27BvZd79Kn5looupZFGi3e0YmrkMt7msmwMJ/tbFcp2/zW5p9VEVQZUI
	 z66d9EENs3ctw==
Message-ID: <sashiko-outbox-286476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 11/11] net: stmmac: qcom-ethqos: Add
 Qualcomm Nord support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-11-8c0578d96f8a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:22:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: stmmac: USXGMII 10M/100M unsupported and misencoded in
  dw25gmac_setup()
- [Low] net: stmmac: qcom-ethqos: board-specific EEE disable in SoC
  emac_nord_data
- [Low] net: stmmac: qcom-ethqos: USXGMII fix_mac_speed bypasses setup()
  and gating
--

commit 3c8b7337478b22fdefc0e6527a594541d9065b83
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: Add Qualcomm Nord support

This commit adds Qualcomm Nord ETHQOS support (based on DW25GMAC) to
dwmac-qcom-ethqos, including its register offsets, USXGMII wrapper speed
configuration, SerDes and loopback handling, and disabling EEE.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 8ae1fe3beffd4..11fe754de03be 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

> @@ -344,6 +394,32 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> +static const struct ethqos_emac_por emac_nord_por[] =3D {
> +	{ .offset =3D RGMII_IO_MACRO_CONFIG,    .value =3D 0x00C04D03 },
> +	{ .offset =3D SDCC_HC_REG_DLL_CONFIG,   .value =3D 0x2004642C },
> +	{ .offset =3D RGMII_IO_MACRO_CONFIG2,   .value =3D 0x00222060 },
> +	{ .offset =3D RGMII_IO_MACRO_SCRATCH_2, .value =3D 0x4c },
> +};
> +
> +static const struct ethqos_emac_driver_data emac_nord_data =3D {
> +	.rgmii_por =3D emac_nord_por,
> +	.num_rgmii_por =3D ARRAY_SIZE(emac_nord_por),
> +	.dma_addr_width =3D 40,
> +	.flags =3D STMMAC_FLAG_EEE_DISABLE,

[Severity: Low]
Should STMMAC_FLAG_EEE_DISABLE be set unconditionally for the entire
qcom,nord-ethqos SoC compatible?

The commit message attributes the instability to the AQR113C PHY on the
Nord RRD board, but setting STMMAC_FLAG_EEE_DISABLE in emac_nord_data
suppresses LPI/EEE capability registration in stmmac_phylink_setup() for
every Nord board, even when paired with PHYs or SFPs that support EEE.

Unless this is a Nord SoC MAC/XPCS erratum affecting all PHYs (in which
case the commit message and a comment should document it), disabling EEE
for a board/PHY combination belongs in the board device tree PHY node
via eee-broken-* properties or in a PHY driver quirk.

[ ... ]

> @@ -524,6 +600,92 @@ static int ethqos_rgmii_macro_init(struct qcom_ethqo=
s *ethqos, int speed)
>  	return 0;
>  }
> =20
> +static void
> +ethqos_fix_mac_speed_usxgmii(void *bsp_priv, phy_interface_t interface,
> +			     int speed, unsigned int mode)
> +{

[ ... ]

> +	case SPEED_1000:
> +	case SPEED_100:
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
> +			      RGMII_IO_MACRO_CONFIG2);
> +		if (speed =3D=3D SPEED_100) {
> +			rgmii_updatel(ethqos, RGMII_CONFIG_MAX_SPD_PRG_2_V4,
> +				      FIELD_PREP(RGMII_CONFIG_MAX_SPD_PRG_2_V4,
> +						 8),
> +				      RGMII_IO_MACRO_CONFIG);
> +			rgmii_updatel(ethqos, RGMII_CONFIG2_MAX_SPD_PRG_3,
> +				      FIELD_PREP(RGMII_CONFIG2_MAX_SPD_PRG_3, 8),
> +				      RGMII_IO_MACRO_CONFIG2);
> +			rgmii_updatel(ethqos, RGMII_SCRATCH2_MAX_SPD_PRG_6,
> +				      FIELD_PREP(RGMII_SCRATCH2_MAX_SPD_PRG_6, 1),
> +				      RGMII_IO_MACRO_SCRATCH_2);
> +		}
> +		break;
> +	case SPEED_10:
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RGMII_CLK_SEL_CFG,
> +			      RGMII_IO_MACRO_CONFIG2);
> +		break;

[Severity: Medium]
Can 10 Mbps and 100 Mbps USXGMII links actually work with DW25GMAC?

dw25gmac_setup() omits MAC_10 and MAC_100 from mac->link.caps and leaves
mac->link.speed10 and mac->link.speed100 zero-initialized, where 0 is
XGMAC_CONFIG_SS_10000:

drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c:dw25gmac_setup() {
    ...
	mac->link.caps =3D MAC_ASYM_PAUSE | MAC_SYM_PAUSE |
			 MAC_1000FD | MAC_2500FD | MAC_5000FD |
			 MAC_10000FD | MAC_25000FD;
	mac->link.duplex =3D 0;
	mac->link.speed1000 =3D XGMAC_CONFIG_SS_1000_GMII;
    ...
}

Because those caps are missing, phylink strips 10M and 100M from the
attached PHY.  If Clause 37 USXGMII in-band AN resolves SPEED_100 or
SPEED_10, stmmac_mac_link_up() writes 0 (XGMAC_CONFIG_SS_10000) to
MAC_CTRL_REG while the wrapper is set for 100M/10M, breaking traffic.

Either initialize MAC_10 | MAC_100 and mac->link.speed10 / speed100
(XGMAC_CONFIG_SS_10_MII / XGMAC_CONFIG_SS_100_MII) in dw25gmac_setup(),
or drop 10M/100M handling here if the 25GMAC core does not support them.

[ ... ]

> @@ -947,6 +1111,10 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
>  	case PHY_INTERFACE_MODE_SGMII:
>  		plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
>  		break;
> +	case PHY_INTERFACE_MODE_USXGMII:
> +		plat_dat->fix_mac_speed =3D ethqos_fix_mac_speed_usxgmii;
> +		plat_dat->mac_finish =3D ethqos_mac_finish_serdes;
> +		break;
>  	default:
>  		dev_err(dev, "Unsupported phy mode %s\n",
>  			phy_modes(ethqos->phy_mode));

[Severity: Low]
Should plat_dat->fix_mac_speed for USXGMII be assigned inside
data->setup() rather than in qcom_ethqos_probe()?

Commit acf1e3db9151 ("net: stmmac: qcom-ethqos: factor out linux-level
setup into a separate function") moved all fix_mac_speed assignments
into ethqos_hlos_setup(), so setting it here splits phy_mode dispatch
across two functions.

Because PHY_INTERFACE_MODE_USXGMII is accepted before match data is
checked, an older GMAC4 SoC with phy-mode =3D "usxgmii" would write
Nord-only registers, while Nord with RGMII or SGMII would bind legacy
GMAC4 callbacks.

Moving the fix_mac_speed assignment and supported phy_mode validation
into data->setup() keeps the platform setup consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom_xpcs_=
nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com?part=3D11
