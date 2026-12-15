Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346493;
	b=PmFX4bzn0AVdfrf/zKqodM2/K75x3zKQC2zsN3FluDSKhdx58pFDqdanDnoePqoTpLXa
	 2elwRc3sB5LWQDFm0L1TEvnBL5QhVTF90ytJoELr55g+66LoxT830M2iPjjhFPxJ+APMw
	 TQS4OP01nRoZlaQLxTg2LjNfNnnQqLJIps4NJU7y+JfW/wZNuGmIviVNXr6fB1LrygXZ+
	 Ewns24K7HgmyetFAX235S/oUSM3EKfdzdRYK56nN68vAMLMXuixYAlnsm9KMKn1bbXHS6
	 QOV8cijcaeTD+i4/NSv7T9jn3GlMCf8JNmd59uzfMBwAqIljtMzwqI+hm9TA7/T3/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346493;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S96GKRfVBOe20PJG+fYarK/aS9+dbNFqRkRKGVFRa7Q=;
	b=lR9kYNloUnrIHjoVvdtWsjxDg6Ohkmp082PwNQJlnFlXeMu+NBh8BVUojgYyH5T4M/BE
	 5g8+HshN+80ITHpOtalxzsSbHGgvL4yD8axYIK5JvC+GpOJgQKQhl825786AIQjY8Tciq
	 BHHv4G5Fgr0xdnvYmnSU8v1SLF+9DjYffGf6WkdhqNNQTSdMa14k9Y/ezZlEEL9Fqa+eH
	 hE2aOrwzfMMFeEFp2LVITXi0CQCsSgEKuoDHaWASvsE4BKDGo3GDYQqTSMRt/eHFZmqB2
	 4I3N6UCtdzC1Pr0arnMsa7NANhhVG7l9WBNZVe/nHOOVZu7APuOaWTS60thn1Ot9Tdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJ2xhhYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBC5606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJ2xhhYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764441F00936;
	Tue, 15 Dec 2026 14:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346493;
	bh=S96GKRfVBOe20PJG+fYarK/aS9+dbNFqRkRKGVFRa7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QJ2xhhYTpqIj87XtuQp80I+a5umskM6JEoXUbBpeKJbQhikUftRYN11aF/Nq6lb8j
	 MsqB0usQ5A8KjC/DC7E8S8JHhFxivzb0ikW7MiZWlOPi7yczcaPWV2uLTht7Qq/jWy
	 cfaOYxLhkxEMs/M4j/7dci2/aS63xM7NLFFXGJqxofidk+lsPdPJ2VdF6v3IiAMfr4
	 f7NEoQwzdllDSrGfgVH0CC35ShjwEQb1xfW9p7imEf3lf+fgGCV01+fpJjeeILvyF4
	 ajoGnrmqTa2+RnHByEc3jH0yYPVdjOYSUo9upCA4zXfiHOUxLQAiAhW44DKJ0+gIsc
	 pP7mgpsCsXTjw==
Message-ID: <sashiko-outbox-270889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 14:54:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: stmmac: qcom-ethqos: DLL-bypass omits POR reset and
  INTF_SEL clear
- [Medium] net: stmmac: qcom-ethqos: rgmii_setmask() sets all 15 bits of
  RSVD_CONFIG15
- [Medium] net: stmmac: qcom-ethqos: probe warns instead of rejecting
  non-rgmii-id mode
- [Low] net: stmmac: qcom-ethqos: probe dev_warn() repeats on deferred
  probes
--

commit 7abacb06a170af744a1eb24b1fd8f9d898274e7f
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add DLL-bypass for PHY-managed RGMII delays

This commit adds a DLL-bypass configuration path and 100M/10M link clock
rate handling for RGMII_ID on platforms with PHY-managed delays, guarded by
a new phy_managed_delays flag.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index f2428f0467bbb..d14bfbcabbdff 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

> @@ -515,6 +528,58 @@ static void ethqos_rgmii_macro_init(struct qcom_ethq=
os *ethqos, int speed)
> +static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int s=
peed)
> +{

[ ... ]

> +	if (speed =3D=3D SPEED_1000)
> +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONF=
IG2);
> +	else
> +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONF=
IG2);

[Severity: Medium]
Should this set all 15 bits of RGMII_CONFIG2_RSVD_CONFIG15 at 100M and
10M?

RGMII_CONFIG2_RSVD_CONFIG15 is GENMASK(31, 17), so rgmii_setmask() writes
0x7fff across all 15 reserved bits.  If the hardware expects a specific
bit or value via FIELD_PREP() rather than all ones, setting the remaining
reserved bits risks undefined behavior on 10M/100M links.

[ ... ]

> +static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int sp=
eed)
> +{
> +	ethqos_set_func_clk_en(ethqos);
> +
> +	/* For rgmii-id mode, the PHY should add the required delays.
> +	 * Therefore, power down the DLL and program it in bypass mode.
> +	 * Program the IO_MACRO as per the settings recommended by the
> +	 * programming guide for bypass mode. This will ensure that the
> +	 * MAC core doesn't add any additional delays.
> +	 */
> +	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
> +	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
> +
> +	ethqos_rgmii_id_macro_init(ethqos, speed);
> +}
> +
>  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
>  				       phy_interface_t interface, int speed,
>  				       unsigned int mode)
> @@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_pri=
v,
>  	unsigned int i;
>  	u32 val;
> =20
> +	if (ethqos->data->phy_managed_delays &&
> +	    ethqos->phy_mode =3D=3D PHY_INTERFACE_MODE_RGMII_ID) {
> +		ethqos_configure_rgmii_id(ethqos, speed);
> +		return;
> +	}

[Severity: Medium]
Can ethqos_configure_rgmii_id() leave active IO_MACRO mode and clock bits
misconfigured after kexec or firmware initialization?

This early return skips the rgmii_por reset loop, and
ethqos_rgmii_id_macro_init() does not clear RGMII_CONFIG_INTF_SEL (unlike
ethqos_rgmii_macro_init()) or the clock-selection bits
RGMII_CONFIG2_RGMII_CLK_SEL_CFG and RGMII_CONFIG2_CLK_DIVIDE_SEL.

Unlike the bypassed DLL and DDR delay fields, those bits are in the active
RGMII datapath, so non-POR values left by a bootloader or prior kernel
would break link bringup.  It also leaves SDCC_DLL_CONFIG_DLL_EN and
SDCC_DLL_CONFIG_CK_OUT_EN untouched.

[ ... ]

> @@ -908,6 +979,12 @@ static int qcom_ethqos_probe(struct platform_device =
*pdev)
>  	data =3D of_device_get_match_data(dev);
>  	ethqos->data =3D data;
> =20
> +	if (data->phy_managed_delays &&
> +	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
> +	    ethqos->phy_mode !=3D PHY_INTERFACE_MODE_RGMII_ID)
> +		dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; con=
figured %s\n",
> +			 phy_modes(ethqos->phy_mode));
> +
>  	if (WARN_ON(!data->setup))
>  		return -EINVAL;

[Severity: Medium]
Should qcom_ethqos_probe() return -EINVAL here instead of warning and
continuing?

Allowing probe to succeed lets a non-rgmii-id DT fall through to the
legacy DLL path in ethqos_fix_mac_speed_rgmii() without a POR reset table
and doubles 100M/10M clock requests to 50/5 MHz in
ethqos_set_clk_tx_rate().  On platforms whose RGMII clock table lacks a
5 MHz entry (such as gcc-shikra.c), the 10M request silently rounds up to
25 MHz.

[Severity: Low]
Can this dev_warn() repeat on every deferred probe?

data->setup(), devm_phy_optional_get(), and devm_stmmac_pltfr_probe() all
run after this check and can return -EPROBE_DEFER, re-emitting the warning
on each attempt despite the commit message saying it warns once.  Using
dev_warn_once() (if this is not rejected with -EINVAL) would avoid the
duplicate log lines.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-shikra_eth=
ernet-v5-0-ea0221089a80@oss.qualcomm.com?part=3D5
