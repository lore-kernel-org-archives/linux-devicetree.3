Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346495;
	b=3sdANh9ieEvzLaVRx5vG+C05qkbyZEs/lTQ7kWWLCEJTN5wzo6bjP4Zpdu5QnmvOlFY9
	 wRibGsX+KiLTsihCGv9MiZ03BdxQxfOx54D2+liYHPb/HtI/03f4ioMAIQNIK0KtKz08C
	 tm3JkBrSy9rLHifAgsf8qt5NTAVflFMLuzHSIM9rUe5/QDomQBMSRthdPeZWoQb4XZUzR
	 ttVIlAT48SH24mZR54Igmy4JwyGT0hbWX7GL5DZQlvA9SMURS3rDxc7gDX6kXHItvFTZt
	 JXqVD1VluqxEhk7CUCsZ6+3p5u8htRDxFVlVZ66EQtjc77nBcikMN5aYXtXQ1NBP6dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346495;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WW1lK1RDzWCbd5AOSXZTnAI69rTe34e4jfH2/BopNUY=;
	b=uwyzH8Kh5AjtCecA14Qvim8lHlL1jZLFsYouVkAfqLbO4oOdamhSNsyMoI7Qtk8ndh30
	 x/dLO3rl7Nz6AfkuxN+HzJrEBsKMd1PYH7cjgCeFVcU5zwzxBg8+6TidBZSS7K3vEBVW1
	 rhi4hdoT0sz3XHI2CLMbHrQrN/6bprHLLrqPFlXxtseLlA+rxr75gS8CGKqvTXrLKLpau
	 SxqVqiST9wESdbw0f+zB77erN7i5CxktOq0wwN5YONjPV1Qg1XxFmAaT8Buw4e4KTcIj7
	 nlGeFAaS28rq3OWLybw847DHIKLNhTSKkS2+Y6odnEmbPSq1TinJwVPIoHH+MzGvv+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpNFQde1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06127606A327
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpNFQde1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B07881F01565;
	Tue, 15 Dec 2026 14:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346494;
	bh=WW1lK1RDzWCbd5AOSXZTnAI69rTe34e4jfH2/BopNUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TpNFQde17Zo8+Yk45Dn5HhyYG2j+RwAbM9ViTV3wqHnMciMZdxzPT0zcJkG/pOjP5
	 uo08T0jACCgzCvZ0BNEHsnGVKFX+mfoc/tARYUOjSJPJIhqobDz4vCUOoocBLSYd61
	 D91e8eSpih93oDdMcPnasQevMMROsAfSejjy/fn12LZG3FsVxHn3/cqsysXAUGP4an
	 7GFeE5jRT5yFSDtsIAaG1MadECfPLbhM9Lk35u60majrGBT6Pp7wObrYIzij7a3UwY
	 6SW5M5B43Caz40gsSliE0WbSa0+vMxDzY/PZdzOHMyChkrmEz1X5xSg/yYe85i3cGn
	 W0o6vF0J8ATlQ==
Message-ID: <sashiko-outbox-270893@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 09/10] net: stmmac: qcom-ethqos: add Shikra
 EMAC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-9-ea0221089a80@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 14:54:54 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] stmmac: qcom-ethqos: stmmaceth enabled before VDD_CX OPP vote
  on resume/probe
- [Medium] stmmac: qcom-ethqos: devm teardown drops VDD_CX OPP before
  disabling stmmaceth
- [Low] stmmac: qcom-ethqos: shikra_data allows unsupported phy-modes to
  probe
--

commit df5bb6f7a0126e7196f5898d1ea81d61f38b6817
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add Shikra EMAC support

This commit adds the qcom,shikra-ethqos compatible and shikra_data
descriptor to enable Shikra EMAC support with 36-bit DMA, OPP-scaled NOC
clocks, and PHY-managed RGMII delays.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 1da727fb8c592..0201ba2e3158e 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -333,6 +333,24 @@ static const struct ethqos_emac_driver_data emac_v4_=
0_0_scmi_data =3D {
>  	.setup =3D ethqos_scmi_setup,
>  };
> =20
> +static const char * const shikra_noc_clk_names[] =3D {
> +	"stmmaceth",
> +	"axi-noc",
> +	"pcie-tile-axi-noc",
> +	NULL,
> +};

[Severity: High]
Does including stmmaceth in shikra_noc_clk_names cause it to be clocked at
its OPP rate before VDD_CX is voted?

The stmmac core manages stmmaceth separately as plat_dat->stmmac_clk.  On
runtime resume, stmmac_bus_clks_config() enables plat_dat->stmmac_clk before
calling plat_dat->clks_config(), which is where ethqos_clks_config() votes
VDD_CX via qcom_ethqos_set_opp().

On Shikra, gcc_emac0_axi_clk_src and gcc_emac1_axi_clk_src use
clk_rcg2_shared_ops at 75-240 MHz, so clk_rcg2_shared_enable() unparks the
RCG back to its cached OPP rate on that first enable.  When VDD_CX is below
SVS, this can cause CBCR halt-check timeouts, timing violations, or NOC han=
gs.

> +
> +static const struct ethqos_emac_driver_data shikra_data =3D {
> +	.dma_addr_width =3D 36,
> +	.has_emac_ge_3 =3D true,
> +	.noc_clk_names =3D shikra_noc_clk_names,
> +	.num_noc_clks =3D ARRAY_SIZE(shikra_noc_clk_names) - 1,
> +	.rgmii_config_loopback_en =3D false,
> +	.phy_managed_delays =3D true,

[Severity: Low]
Should unsupported phy-modes fail probe with -EINVAL when phy_managed_delays
is set without an rgmii_por table?

qcom_ethqos_probe() only warns and continues for non-RGMII_ID RGMII modes,
and accepts SGMII/2500BASE-X without warning.

In a non-RGMII_ID RGMII mode, ethqos_hlos_setup() requests a 5 MHz clock
that rounds up to 25 MHz on Shikra, and ethqos_fix_mac_speed_rgmii() skips
the bypass path and empty POR loop to run legacy DLL initialization and a
1-second atomic lock poll on un-reset registers.

> +	.dwmac4_addrs =3D &ethqos_dwmac4_addrs,
> +	.setup =3D ethqos_hlos_setup,
> +};

[Severity: Medium]
Can devm teardown drop the VDD_CX OPP vote while stmmaceth is still enabled?

ethqos_hlos_setup() registers ethqos_clks_disable() with
devm_add_action_or_reset() after devm_stmmac_probe_config_dt() has already
enabled plat->stmmac_clk and registered devm_stmmac_remove_config_dt().

On driver unbind, stmmac_dvr_remove() leaves the clocks active, so LIFO
teardown runs ethqos_clks_disable() first.  clk_bulk_disable_unprepare()
only decrements stmmaceth from 2 to 1, and dev_pm_opp_set_rate(dev, 0) drops
VDD_CX while stmmaceth stays running until devm_stmmac_remove_config_dt().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-shikra_eth=
ernet-v5-0-ea0221089a80@oss.qualcomm.com?part=3D9
