Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674292;
	b=yqjGOQg5XSi7JSJR7r+aG5/dG5rdbGV8vnSRupwEl8LjEbXlLHJt+2AIwOQhrb35is4t
	 j7BLkOdG/3oY/HkPVxd8hPbWAx/qmGmdaPz5g7UA+Oh8PbLOxG5YUBqryRBY8d3frIfTJ
	 CzxTI6FbeosOc+6GJ68Jc4JlFJdbeqPX9Lg8wEzASRdcYFkNn1Jg8MGPkxtfj64Pe1D7u
	 v88jcxdhlJvfqZI8x4AxwA2IGHdC4OwI2dZFVkQ7G8kCxhkta9UOWhZYJiJOyhf64FnZq
	 hwwiQ8Vc6MQ3VApl4fRXP+imCsNHIDprrCojUgKwgUBJMQr0YkTVww7VA7Ef2eqPbwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JXWIZp7ZwtB1l7bJpf8oUzsk0/CudiMpUIhTJEhJPK0=;
	b=eWgGs2t3dsscyZbRil1RAQ9XlrAeUbUTm0xy0MJxUZTwe/c8JDnKbTFEp08eLIY+DE0H
	 jQXBzjZeAtXYzQHuIuEsBLWIfrl0Ql0bZNZqP8nS4FziMR19/1ANhAbqEwNCBtvAn2FAJ
	 +3mWvgZ29+/nNGPXjDOnk+9gW8DHmzzT5mE0nslRuFrMNpYcdk6X5ePM5iW8mp4bbXv1d
	 8fWUDT6uDMN+FpY7c2Trgnm1PDGmVCUgBxXKXN/OMJYKWsuCNSDlMN9PHfdiitDQ8sAUt
	 kR4Ix5J88nOH0zrSpuLZ/UN9LiITyFiUEWjBUb5EeuS6NZaKSCxk1zLFJITaG3II0Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lg5vxEgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE994606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lg5vxEgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A8E1F000DB;
	Sat, 19 Dec 2026 09:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674292;
	bh=JXWIZp7ZwtB1l7bJpf8oUzsk0/CudiMpUIhTJEhJPK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lg5vxEggIIbL+Nywc6O8DetsIGHnYGTvIijfd7+bc1BkGzXzyZpkywSZeVldz27u2
	 dyDpNlE0b569f0EITTbKvNYol2nFAfUKen9oSzVHqJ0mz0TpLDDGYdz6Mh9+n/OVtf
	 sIiLvhElrS/YST9vu0SoAYmEi88UIsbyU8ba+rUNFSbC24wPKwMQjDan3VQ5YNDL6E
	 QVwOqEvkq13FwwcFEZCnjEVgOKpso++fEVXRkw+MLop5a7MpOWzj8IyDQJi5hlWbRI
	 ugy1BKJWOuHL21X+cVWbuBHNGeNdkhDxwRnpDFK/lBPa2I8LG5NvHz7CAXKziSshkX
	 K4FIecSL3OF2g==
Message-ID: <sashiko-outbox-279310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 10/10] net: stmmac: qcom-ethqos: add QCS615
 EMAC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
 <20261218-shikra_ethernet-v6-10-c0f7e076b0b3@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 09:58:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: qcom-ethqos: missing mode check and probe
  warning on qcs615
--

commit a1a797fab6ba5c6a527ce17ecf7737058d0f2a2b
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add QCS615 EMAC support

This patch adds a qcom,qcs615-ethqos match entry and driver data enabling
phy_managed_delays without the QCS404 POR table.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 73ae0797ada6b..144dfadb5afa9 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -249,6 +249,13 @@ static const struct ethqos_emac_driver_data emac_v2_=
3_0_data =3D {
>  	.setup =3D ethqos_hlos_setup,
>  };
> =20
> +static const struct ethqos_emac_driver_data qcs615_data =3D {
> +	.rgmii_config_loopback_en =3D true,
> +	.phy_managed_delays =3D true,
> +	.has_emac_ge_3 =3D false,
> +	.setup =3D ethqos_hlos_setup,
> +};
> +
>  static const struct ethqos_emac_por emac_v2_1_0_por[] =3D {
>  	{ .offset =3D RGMII_IO_MACRO_CONFIG,	.value =3D 0x40C01343 },
>  	{ .offset =3D SDCC_HC_REG_DLL_CONFIG,	.value =3D 0x2004642C },
> @@ -1117,6 +1124,7 @@ static int qcom_ethqos_probe(struct platform_device=
 *pdev)
> =20
>  static const struct of_device_id qcom_ethqos_match[] =3D {
>  	{ .compatible =3D "qcom,qcs404-ethqos", .data =3D &emac_v2_3_0_data},
> +	{ .compatible =3D "qcom,qcs615-ethqos", .data =3D &qcs615_data},
>  	{ .compatible =3D "qcom,sa8255p-ethqos", .data =3D &emac_v4_0_0_scmi_da=
ta},
>  	{ .compatible =3D "qcom,sa8775p-ethqos", .data =3D &emac_v4_0_0_data},
>  	{ .compatible =3D "qcom,sc8280xp-ethqos", .data =3D &emac_v3_0_0_data},

[Severity: Medium]
Does qcs615_data silently misconfigure non-rgmii-id modes instead of
producing the probe warning described in the commit message?

qcom_ethqos_probe() and ethqos_hlos_setup() accept all four RGMII modes
without checking phy_managed_delays or logging a warning.  On link up,
ethqos_fix_mac_speed_rgmii() and ethqos_set_clk_tx_rate() check
phy_managed_delays unconditionally without inspecting ethqos->phy_mode.

Because qcom,qcs615-ethqos previously fell back to qcom,qcs404-ethqos, a
device tree using phy-mode rgmii, rgmii-rxid, or rgmii-txid now enters
ethqos_configure_rgmii_bypass() with MAC delays disabled and halved
10M/100M link clocks, which can cause link failure or packet corruption.

If only rgmii-id is supported with phy_managed_delays, qcom_ethqos_probe()
should warn or reject other RGMII modes; if other modes are meant to use
the DLL path instead, qcs615_data also needs emac_v2_3_0_por.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-shikra_eth=
ernet-v6-0-c0f7e076b0b3@oss.qualcomm.com?part=3D10
