Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674290;
	b=s1CLh4znuvRaKS22u797D0Rz4YDFhcH1vWl16JigZZyuTmBtUkoG8nLpBnPCEKH95LGX
	 Ca+9bFjEL0EGF/hSqLzIywzP3r8dFiCvvn75FagWe1/ZlkzunkFQeM+8wAdcIpuLZadF2
	 wVVgrGTtj10aqLOIrVKI6M2XRn2iXm5Rl7LEh4YCaxBQW0xHSjoMTlwjPAvtgjqOg0zA8
	 HTBjLvmmkn7eZA1MgyvwJxEl/LCofesxBPNt0wrC9m/Hf9OJCr97HUhqjr/6DY0E2G2+1
	 Gfj1XH5+uvMReDV+4y5gaTrEelFjWdwmyQxuBEis13CkXrNMK9HBeMZpBcArVk0Kz8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/ZThEV/wHlh43l8I5v2eox94Xh9OPLsizVdXwq0coNw=;
	b=M4f5LdmWKaWUn4zekUumkHR1/M877I6XTkBLKmnufVfbVxhoon3kxqehOJPRqzS5ySEX
	 DV10kCaPIeK+yZn+u5xkh+5SwLN11iM6zRUBn7HCYVm/VOJ0rmAVgDQtiNhigu1WSUpdm
	 9vsdqALNUEhJqWDrl2CvJ2dzlUJBXd4lDz12aYzDbE9gE5o+EhWmIoO5LXqAodlrTf8KH
	 go7PAhB3oAQbd51Ysquprwro1EG3diX7VLXRVRqJCdQ6BoHnPRiNn3d4Rwngz8n4R3gz5
	 P9E0BoimmYz2zfq7/7yFpNlz/hiR8dVKQF5HUiIj7jTahPQGwtx157r/k9Ls6Tq0QYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWlIoyoj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35231606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWlIoyoj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 943201F000D9;
	Sat, 19 Dec 2026 09:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797674289;
	bh=/ZThEV/wHlh43l8I5v2eox94Xh9OPLsizVdXwq0coNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FWlIoyojJbYy+HL8OrK31FP6YBlKap6Up1j7677zqHQTY9efL2ETJqL9dHWFgDLeZ
	 oT+K5wurTGcqKTN74x2cd9TUME/R1rhaKxrFkQN5ltnwJkyCY6Y21iJ1Aup0+I/07E
	 zSfg6AnojXSHY5FgcXpTfA/tCvt11Kauc9uZU2+LqmS+he5Jwxj5Vf4VPMUOFBYX/Q
	 fW3Rpvo3ixqvwp1f2Mw9rKJsTFpshLZ0Gns7nJjcXNCe/yUOUR9Xfk54IM2j6iiPW6
	 PcQ+OxRey+/mqd3NSzG0YcvWawo+5q0z/e7YBEqVY027nHJ35OlNDc8TwvcR7wIOew
	 Cv89h7JAePhhw==
Message-ID: <sashiko-outbox-279308@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
 <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 09:58:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: qcom-ethqos: stmmaceth clocked without VDD_CX
  OPP vote
--

commit c610f89b955f10e0297b9db00a5e0e22726a7b47
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add per-platform NOC clock voting

This commit adds per-platform NOC clock-name lists and multi-clock OPP
voting to the Qualcomm ETHQOS glue driver, managing the NOC clocks and
OPP state in ethqos_clks_config().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d66acc0ecc03e..f3c5090a470d5 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

>  static int ethqos_clks_config(void *priv, bool enabled)
>  {
>  	struct qcom_ethqos *ethqos =3D priv;
>  	int ret =3D 0;
> =20
>  	if (enabled) {
> +		if (ethqos->num_noc_clks) {
> +			ret =3D qcom_ethqos_set_opp(ethqos, ULONG_MAX);
> +			if (ret) {
> +				dev_err(&ethqos->pdev->dev,
> +					"NOC OPP set failed: %d\n", ret);
> +				return ret;
> +			}
> +		}
> +
>  		ret =3D clk_prepare_enable(ethqos->link_clk);
>  		if (ret) {
>  			dev_err(&ethqos->pdev->dev, "link_clk enable failed\n");
> +			if (ethqos->num_noc_clks)
> +				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
>  			return ret;
>  		}
> =20
> +		if (ethqos->num_noc_clks) {
> +			ret =3D clk_bulk_prepare_enable(ethqos->num_noc_clks,
> +						      ethqos->noc_clks);
> +			if (ret) {
> +				dev_err(&ethqos->pdev->dev,
> +					"NOC clocks enable failed: %d\n", ret);
> +				clk_disable_unprepare(ethqos->link_clk);
> +				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
> +				return ret;
> +			}
> +		}
> +
>  		/* Enable functional clock to prevent DMA reset to timeout due
>  		 * to lacking PHY clock after the hardware block has been power
>  		 * cycled. The actual configuration will be adjusted once
> @@ -745,7 +794,12 @@ static int ethqos_clks_config(void *priv, bool enabl=
ed)
>  		qcom_ethqos_set_sgmii_loopback(ethqos, true);
>  		ethqos_set_func_clk_en(ethqos);
>  	} else {
> +		if (ethqos->num_noc_clks)
> +			clk_bulk_disable_unprepare(ethqos->num_noc_clks,
> +						   ethqos->noc_clks);
>  		clk_disable_unprepare(ethqos->link_clk);
> +		if (ethqos->num_noc_clks)
> +			dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
>  	}

[Severity: Medium]
Can this leave stmmaceth clocked without a VDD_CX OPP vote?

On Shikra, stmmaceth (gcc_emac0_axi_clk) is one of the OPP-managed NOC
clocks sharing gcc_emac0_axi_clk_src, but core stmmac also enables and
disables it as plat_dat->stmmac_clk outside ethqos_clks_config().

During runtime suspend, ethqos_clks_config(ethqos, false) drops the OPP
vote before genpd_runtime_suspend() snapshots rpm_pstate, so resume does
not restore VDD_CX.  stmmac_bus_clks_config() then enables
plat_dat->stmmac_clk before calling ethqos_clks_config(ethqos, true).

Enabling plat_dat->stmmac_clk runs clk_rcg2_shared_enable(), which
unparks gcc_emac0_axi_clk_src at its cached high OPP rate before
qcom_ethqos_set_opp() votes VDD_CX.

The same inversion happens on probe and removal (devm_stmmac_probe_config_d=
t()
enables plat_dat->stmmac_clk before ethqos_hlos_setup() and disables it aft=
er
ethqos_clks_disable()), and on the error paths above while
plat_dat->stmmac_clk is still enabled.

Clocking the AXI NOC RCG at a high OPP frequency without a VDD_CX vote
violates voltage-before-frequency sequencing and can cause bus hangs or
clock glitches when VDD_CX is below SVS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-shikra_eth=
ernet-v6-0-c0f7e076b0b3@oss.qualcomm.com?part=3D8
