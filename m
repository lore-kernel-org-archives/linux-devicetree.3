Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046562;
	b=AhhWzP+H643WvXN6m/LW2eYjleYRVAD4xMKLHvKs0P0FkWWoyAqD1rlYZLmbe0PvA9Ez
	 urOW0sr68DEOzcgHuMBZc3HY5s3cEhmYeHtiXMkuGLnhkJo8fEv9RtoUQjjdhRJf1zsAD
	 1LRb9Brk2ikyZ+vOxQMLDri1xHekI/P3vT3HjJh/yG+AAQA/nb6tg8NyuZJheHkknutcg
	 rCrFLoxBZ2jU5UT+fUydUu3Ap9xjOUq9ha+4G9TFaFZtMfJjWiXsTtwVuPMIhwqeoQWx8
	 AO0HRg69LsOmN6b6tT2K9N2eZsu2n+5G3QNFsIy1D9f85BK9Nndnbj7f5CgbvR4o1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A0zpEWOF3Y7Mm1odhjJoDDezqpZVW+P6HGM3K4CCgbQ=;
	b=AbBxSvQNrWCQvPW3bwqaKzB31iQn2pSTH6UF2zlyV4PBUyqOMRR87cDPmrhc80gv0BMe
	 VoR27m92C6By07MBA48hg5vZXKzLZNiHprsJFxKAkT6Xek4oEIrpbrEB94Q/7QN9x1KMK
	 LbaLDWv5CU20gYgS/JBiCPA2EjVbjsE/1eUbJEEr0jVI6tuxTn+EkfW/887ar5R1FtRkl
	 KfJFIuJWx/P+A06QA6h6uGKfvbm9Adu9zm8JUMgwPcq4dBvvI8Lt0vzb5JuRxfyfRkt/r
	 9NiKOdXWwtG+gr+jQvliQTttL3cy8OZB27J/vRtq07txw92wy54Rl9vETvHkBnI8noA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8LHzywA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43193606A31A;
	Wed, 23 Dec 2026 17:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8LHzywA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF87B1F000D9;
	Wed, 23 Dec 2026 17:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046562;
	bh=A0zpEWOF3Y7Mm1odhjJoDDezqpZVW+P6HGM3K4CCgbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b8LHzywA7N33i4+Q+rQQr9wD+JkH8/F8tNUApOkeX7VF20LwugoubE7rHLXkcsOge
	 YCX5HYKjazfhIg3yCIWjeg9FhSNrHUOVXYOj6707ebrZo/eRxEW60hsRHilXuh7e4v
	 +v9ZOizhwWoiyaYk9P2JcK9fL3pYcl4LgWttpb0gExLzaRaCEqTXvnxut92Pm3UbkB
	 mkNYqF6/b6wft8NFWTKxHOPYCkJeHudjCFFjdPsyXf4bDK/ewxfzt7jeHqVEnY2V5K
	 IdtynzCaUIhOEtJWGb+ppXVgSwj2Wel5A5q97ZCA27d8+AK6Ll57O5SXR3g//fhoZl
	 9EP5sB59LrlJA==
Message-ID: <sashiko-outbox-286469@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 04/11] net: pcs: xpcs: Support Clause 37
 USXGMII instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-4-8c0578d96f8a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:22:41 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] net: pcs: xpcs: xpcs_config_aneg_c37_usxgmii() hardcodes
  PHY-side TX_CONFIG
- [Medium] net: pcs: xpcs: xpcs_identify() skips ID check for
  DW_XPCS_USXGMII_C37_AN
- [Medium] net: pcs: xpcs: Clause 37 USXGMII never clears AN status or
  checks PCS link
- [Medium] net: pcs: xpcs: xpcs_do_config() ignores neg_mode for
  DW_AN_C37_USXGMII
- [Medium] net: pcs: xpcs: Clause 37 USXGMII hardcodes full duplex in
  state and link_up
- [Medium] net: pcs: xpcs: missing DW_VR_RST reset in
  xpcs_config_aneg_c37_usxgmii()
--

commit ea474e0faef141eb968df83945fab163603a9408
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: pcs: xpcs: Support Clause 37 USXGMII instances

This commit adds Clause 37 USXGMII configuration and link-state support to
pcs-xpcs, selected by the DW_XPCS_USXGMII_C37_AN platform flag with a
dedicated USXGMII-only descriptor.

> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index 3ecba4c57a9a0..4fc0cd8190646 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c

[ ... ]

> @@ -360,6 +361,54 @@ static int xpcs_read_fault_c73(struct dw_xpcs *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_config_aneg_c37_usxgmii(struct dw_xpcs *xpcs)
> +{
> +	u16 mask, val;
> +	int ret;
> +
> +	/* Select BASE-R PCS mode. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_PCS, MDIO_CTRL2,
> +			  DW_PCS_TYPE_SEL, MDIO_PCS_CTRL2_10GBR);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Enable USXGMII before accessing the MII MMD registers. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_DIG_CTRL1,
> +			       DW_USXGMII_EN, DW_USXGMII_EN);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Select single-port 10G-SXGMII mode. */
> +	ret =3D xpcs_modify_vpcs(xpcs, DW_VR_XS_PCS_KR_CTRL,
> +			       DW_USXG_MODE_SEL,
> +			       FIELD_PREP(DW_USXG_MODE_SEL,
> +					  DW_USXG_MODE_10G_SXGMII));
> +	if (ret < 0)
> +		return ret;

[Severity: Medium]
Should xpcs_config_aneg_c37_usxgmii() issue a vendor soft reset via DW_VR_R=
ST
in DW_VR_XS_PCS_DIG_CTRL1 and poll for it to clear after setting DW_USXGMII=
_EN
and DW_USXG_MODE_SEL?

xpcs_pre_config() runs BMCR_RESET only once before these vendor registers a=
re
programmed, and subsequent reconfigurations skip the reset altogether.
Without DW_VR_RST (as done in txgbe_pma_init_done()), XPCS hardware whose
reset default is not 10G-SXGMII can fail to latch the USXGMII mode change a=
nd
leave the PCS datapath inconsistent.

> +	/* Disable Clause 37 AN before changing its configuration. */
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			  BMCR_ANENABLE, 0);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* Configure USXGMII per XPCS databook section 7.6. */
> +	mask =3D DW_VR_MII_AN_CTRL_8BIT | DW_VR_MII_SGMII_LINK_STS |
> +	       DW_VR_MII_TX_CONFIG_MASK | DW_VR_MII_PCS_MODE_MASK |
> +	       DW_VR_MII_AN_INTR_EN;
> +	val =3D FIELD_PREP(DW_VR_MII_TX_CONFIG_MASK,
> +			 DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII) |
> +	      DW_VR_MII_SGMII_LINK_STS;
> +
> +	ret =3D xpcs_modify(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_CTRL,
> +			  mask, val);
> +	if (ret < 0)
> +		return ret;
> +
> +	return xpcs_modify(xpcs, MDIO_MMD_VEND2, MII_BMCR,
> +			   BMCR_ANENABLE, BMCR_ANENABLE);
> +}

[Severity: High]
Why does xpcs_config_aneg_c37_usxgmii() hardcode
DW_VR_MII_TX_CONFIG_PHY_SIDE_SGMII and DW_VR_MII_SGMII_LINK_STS in
DW_VR_MII_AN_CTRL instead of MAC-side mode (TX_CONFIG =3D 0)?

USXGMII Clause 37 auto-negotiation is asymmetric: the external PHY sources =
the
configuration word carrying link, duplex, and speed, while the host XPCS ac=
ts
as the MAC side and latches the partner's word into DW_VR_MII_AN_INTR_STS.
Setting both ends to PHY-side breaks the handshake with a standard external
USXGMII PHY, and xpcs_link_up_usxgmii() later rewrites MII_BMCR speed bits
while BMCR_ANENABLE is set, altering the transmitted PHY-side AN code word.

[ ... ]

> @@ -976,6 +1036,11 @@ static int xpcs_do_config(struct dw_xpcs *xpcs, phy=
_interface_t interface,
>  		if (ret)
>  			return ret;
>  		break;
> +	case DW_AN_C37_USXGMII:
> +		ret =3D xpcs_config_aneg_c37_usxgmii(xpcs);
> +		if (ret)
> +			return ret;
> +		break;
>  	case DW_2500BASEX:

[Severity: Medium]
Does DW_AN_C37_USXGMII need to check neg_mode here?

Even though xpcs_inband_caps() reports only LINK_INBAND_ENABLE,
phylink_pcs_neg_mode() still invokes pcs_config() with
PHYLINK_PCS_NEG_OUTBAND when firmware selects MLO_AN_PHY or MLO_AN_FIXED.
Unconditionally enabling BMCR_ANENABLE and returning 0 violates the phylink
contract and creates an AN mismatch if the PHY is configured with in-band
disabled; consider rejecting neg_mode !=3D PHYLINK_PCS_NEG_INBAND_ENABLED w=
ith
-EOPNOTSUPP (as lynx_pcs_config_usxgmii() does) or honoring neg_mode.

[ ... ]

> @@ -1193,6 +1258,57 @@ static int xpcs_get_state_2500basex(struct dw_xpcs=
 *xpcs,
>  	return 0;
>  }
> =20
> +static int xpcs_get_state_c37_usxgmii(struct dw_xpcs *xpcs,
> +				      struct phylink_link_state *state)
> +{
> +	u16 speed;
> +	int ret;
> +
> +	state->link =3D false;
> +	state->an_complete =3D false;
> +	state->speed =3D SPEED_UNKNOWN;
> +	state->duplex =3D DUPLEX_UNKNOWN;
> +	state->pause =3D 0;
> +
> +	ret =3D xpcs_read(xpcs, MDIO_MMD_VEND2, DW_VR_MII_AN_INTR_STS);
> +	if (ret < 0)
> +		return ret;
> +
> +	state->an_complete =3D !!(ret & DW_VR_MII_AN_STS_C37_ANCMPLT_INTR);
> +	state->link =3D !!(ret & DW_VR_MII_USXG_LINK);
> +	if (!state->link)
> +		return 0;

[Severity: Medium]
Can stale DW_VR_MII_AN_INTR_STS bits remain latched across link-down events
and reconfigurations here?

DW_VR_MII_AN_STS_C37_ANCMPLT_INTR is sticky until 0 is written to
DW_VR_MII_AN_INTR_STS, and neither xpcs_config_aneg_c37_usxgmii() nor this
link-down path clears it or asserts BMCR_ANRESTART.  Because
phylink_pcs_an_restart() does not call .pcs_an_restart for USXGMII, omitting
the clear-and-restart sequence (compare xpcs_get_state_c37_sgmii()) can lea=
ve
an_complete stale and wedge link recovery after a disconnect.

In addition, deriving state->link solely from DW_VR_MII_USXG_LINK without
checking the live latching-low PCS/MII link status register can leave
state->link stuck high if the 10GBASE-R SerDes drops without sending a
link-down AN word.

[ ... ]

> +	state->duplex =3D DUPLEX_FULL;
> +
> +	return 0;
> +}

[Severity: Medium]
Should xpcs_get_state_c37_usxgmii() decode the USXGMII duplex bit (bit 13 of
DW_VR_MII_AN_INTR_STS) instead of hardcoding DUPLEX_FULL?

Because synopsys_xpcs_c37_usxgmii_compat leaves .supported as NULL,
xpcs_validate() no longer filters out the 10/100/1000 half-duplex modes
exposed by phy_caps_from_interface(PHY_INTERFACE_MODE_USXGMII).  If a partn=
er
negotiates half-duplex, both this function and xpcs_link_up_usxgmii() (which
drops duplex and forces DW_USXGMII_FULL without clearing it in
DW_USXGMII_SS_MASK) will misconfigure the link as full-duplex.

[ ... ]

> @@ -1493,6 +1615,20 @@ static const struct dw_xpcs_compat nxp_sja1110_xpc=
s_compat[] =3D {
>  	}
>  };
> =20
> +static const struct dw_xpcs_compat synopsys_xpcs_c37_usxgmii_compat[] =
=3D {
> +	{
> +		.interface =3D PHY_INTERFACE_MODE_USXGMII,
> +		.an_mode =3D DW_AN_C37_USXGMII,
> +	}, {
> +	}
> +};
> +
> +static const struct dw_xpcs_desc xpcs_c37_usxgmii_desc =3D {
> +	.id =3D DW_XPCS_ID,
> +	.mask =3D DW_XPCS_ID_MASK,
> +	.compat =3D synopsys_xpcs_c37_usxgmii_compat,
> +};
> +
>  static const struct dw_xpcs_desc xpcs_desc_list[] =3D {

[ ... ]

> @@ -1529,6 +1665,11 @@ static int xpcs_identify(struct dw_xpcs *xpcs)
>  	if (ret < 0)
>  		return ret;
> =20
> +	if (xpcs->flags & DW_XPCS_USXGMII_C37_AN) {
> +		xpcs->desc =3D &xpcs_c37_usxgmii_desc;
> +		return 0;
> +	}
> +
>  	for (i =3D 0; i < ARRAY_SIZE(xpcs_desc_list); i++) {

[Severity: Medium]
Can xpcs_identify() silently accept absent or unclocked XPCS hardware when
DW_XPCS_USXGMII_C37_AN is set?

xpcs_read_ids() returns 0 even when MII_PHYSID1/MII_PHYSID2 read back all
zeros or all ones, and returning early here bypasses the xpcs_desc_list[] ID
match loop (leaving .id and .mask in xpcs_c37_usxgmii_desc unused).  Swappi=
ng
in a USXGMII-only descriptor also drops all other DesignWare XPCS modes such
as SGMII, 1000BASE-X, 2500BASE-X, and 10GBASE-R for any platform using this
flag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom_xpcs_=
nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com?part=3D4
