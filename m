Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674289;
	b=jWL6vegYNt1ZOGz9+2DkW9Lt3dJTSq2KJ73MrmOtaXmsbHggDisAZsiv328BS41J26bm
	 jZBnz+dvwWgjiSJA2tdFFh6JwVBPMUnlz6FB1/aVYodme+48Qe7jVjn3JNT8D4zh6kGti
	 aJhvJBtlI3/bjeuuK5xamSrtKfhEuYCHP8ej44PxqmfCgw9helyMXOpXtit5AF0q+xeH6
	 xuZeZUx48EHxfcPJw8adSncyMDpucg3DucZwehJ8tB3+MsuONTyHozjE23neI/4najVwY
	 gxUl0a7MkNrToefqnPMxEE+WhmwlR3lj9Aj+m+/7TAEr3IP3+r1kFZQxDNsBv0oqyzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GWbH0jVlbDBrMk5AAdqyVsZ6Id1bEPhHmDaJMcCMnMY=;
	b=xleTs0JO5FoTRp8IjiBreCFaIYsitVqvN6cVV8hbuHkkaRgm1x65I820G+w48UvQoWBS
	 +ZZIJFcc4sDteK8oCaaE7/Urhnnp6NsydHs+frflBJq75rhdJjQzQ+netNvZ8DjVe86Nn
	 sdg/uJO+xQaDKHG0sZoKvzO0OSOpBydTT7YC1qTJKm0WVnNseTeWz+B6805/DrWsQ7xMI
	 C4jAUwYs8mhmOxQgXwmdkSgf8yQNe4mgivU3z4UDkZrr5yNUFcA2BYnlwPeM7MhnUaT6z
	 t1Z5+FexFXZfd+JG5ND+J1M1T6vyadQYh/3UHjX85C+EkpjODquyVcsySjc2JKJbi9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzLsnDfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400A7606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KzLsnDfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59C01F000D9;
	Sat, 19 Dec 2026 09:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674289;
	bh=GWbH0jVlbDBrMk5AAdqyVsZ6Id1bEPhHmDaJMcCMnMY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KzLsnDfz2kGnmDumrtOOuA9N/VuRWdl/x/AOBDthUf0reIP0httAnWaWRRZd8TiVE
	 O+D9kijGQQcDRagrqpivaDEl1ym7Lit0AcwGQENHazrwp2WFO+QvuIJxwSzwY61tdc
	 qRsj67BUwoL+PoOS6KITfNmekDSxOyOuF1gzSJHKTZe/OWlO40fiSykuyO8QsojAJA
	 hniH9XzDCVW3rmyChIIn3yKl960p8r1xHUYB4jUiqr72advrQ51Em55fzsQZumVQmP
	 jaP2cCwvNzRQqvFavb/lH58PdgwK1UBFVLKZbMnY1x1BzlUTm3VmQKUljvoXu0Gvks
	 92O87I1crhFgg==
Message-ID: <sashiko-outbox-279305@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
 <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 09:58:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: stmmac: qcom-ethqos: rgmii_setmask() sets all 15 bits of
  RSVD_CONFIG15
- [Medium] net: stmmac: qcom-ethqos: DLL-bypass skips POR reset and
  active RGMII/DLL bits
--

commit c3e75d167cb5e38a122353007be96ebf13f2c08a
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays

This commit adds a phy_managed_delays flag and a DLL-bypass RGMII
configuration path that powers down the DLL, selects DDR bypass,
configures the IO_MACRO without MAC-added delays, and avoids doubling the
link clock at 100M and 10M.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index f2428f0467bbb..3d91174816398 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

> @@ -515,6 +526,60 @@ static void ethqos_rgmii_macro_init(struct qcom_ethq=
os *ethqos, int speed)
>  		      RGMII_IO_MACRO_CONFIG);
>  }
> =20
> +static void ethqos_rgmii_bypass_macro_init(struct qcom_ethqos *ethqos,
> +					   int speed)
> +{

[ ... ]

> +	if (speed =3D=3D SPEED_1000)
> +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONF=
IG2);
> +	else
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONF=
IG2);

[Severity: Medium]
Is rgmii_setmask() with RGMII_CONFIG2_RSVD_CONFIG15 intended to set all
15 reserved bits [31:17] of RGMII_IO_MACRO_CONFIG2 at 100M and 10M?

RGMII_CONFIG2_RSVD_CONFIG15 is GENMASK(31, 17), so rgmii_setmask() writes
0x7fff across the entire reserved range, whereas ethqos_rgmii_macro_init()
only clears it.  If hardware expects a single bit or specific field value,
asserting all 15 bits risks corrupting reserved control bits at 10M/100M.

[ ... ]

> +static void ethqos_configure_rgmii_bypass(struct qcom_ethqos *ethqos,
> +					  int speed)
> +{
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	/* For PHY-managed delays, the PHY adds the delays requested by the
> +	 * interface mode. Power down the DLL and program it in bypass mode.
> +	 * Program the IO_MACRO as per the settings recommended by the
> +	 * programming guide for bypass mode. This will ensure that the
> +	 * MAC core doesn't add any additional delays.
> +	 */
> +	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
> +	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
> +
> +	ethqos_rgmii_bypass_macro_init(ethqos, speed);
> +}
> +
>  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
>  				       phy_interface_t interface, int speed,
>  				       unsigned int mode)
> @@ -524,6 +589,11 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_pri=
v,
>  	unsigned int i;
>  	u32 val;
> =20
> +	if (ethqos->data->phy_managed_delays) {
> +		ethqos_configure_rgmii_bypass(ethqos, speed);
> +		return;
> +	}
> +
>  	dev =3D &ethqos->pdev->dev;
> =20
>  	/* Reset to POR values and enable clk */

[Severity: Medium]
Can skipping the rgmii_por reset loop here leave stale active-path RGMII
and DLL settings intact after firmware initialization or kexec?

Unlike ethqos_rgmii_macro_init(), ethqos_rgmii_bypass_macro_init() leaves
RGMII_CONFIG_INTF_SEL, RGMII_CONFIG2_RGMII_CLK_SEL_CFG, and
RGMII_CONFIG2_CLK_DIVIDE_SEL untouched.  Because these interface and
clock-mux fields are in the active path, stale values break RGMII link-up.

In addition, ethqos_configure_rgmii_bypass() sets SDCC_DLL_CONFIG_PDN
without asserting SDCC_DLL_CONFIG_DLL_RST or clearing
SDCC_DLL_CONFIG_DLL_EN, SDCC_DLL_CONFIG_CDR_EN, and
SDCC_DLL_CONFIG_CK_OUT_EN if a prior stage enabled the DLL.

Because these fields are not written, this also conflicts with the commit
message statement that all fields required for no-MAC-delay operation are
explicitly configured.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-shikra_eth=
ernet-v6-0-c0f7e076b0b3@oss.qualcomm.com?part=3D5
