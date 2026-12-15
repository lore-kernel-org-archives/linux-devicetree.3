Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346494;
	b=FJNGhZMXQR4G0ETUKY+6daFt7SqxZaIuuZdAliwbuqP9iUf7+p3ktoWzNFzzbBYJ4zm/
	 +SgqanQOfnchbRpH/fZxu/kfSl8vMEIFabsmH6SVZyWq7fegXqx15tF6wy3JI2d5zHZw9
	 sUwk4rf1OJe4HpipcvRM4KCvDg/6n0NeFiO9QjNKCCuwzYZv5neaBGF0QLnF7lFrDpjIg
	 sqJF3y6opE+ocgGzm03iJRHfPcRxy3IWtD7gpXFb6nr7vqggDlNRBcyGLid7H79mjVqsz
	 B03ZF3ZNWjBqUWbTMQCRN30/RlC1jR3pqsim0PDBU8cBoirBg9+D90+NbgJYroSvHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XChHTJno1nPcx4ElUiJxzzXgex2F+/5TuugvUh9kcZE=;
	b=yyqAv5OHGemjNBBVzUUS8LQSXWae29u0HOW4uVoe1UiSj8ps0RzTt2y4mAioDexnQjDp
	 IaqqH/1bflBVOaBGgd029kC8oXaDmqh0pQB7HTzd4Iv//UYr1sExKwkNr3Snzag6HpJi3
	 Qqy+Faj6hO/2jyz+9rG8+vUYHmF+K05AV8ciAoDiOl16bvYtRIe7Nvk+Fx6ZWCdH5fek0
	 kzNR1bjOgogpt/gshcHd1Iwoy7S4CGzHpGuAMKXaTU9kZmKJTuVSiDEHAEYr9AeymPoOq
	 gbsABEsiOpYCgfn+pOhG/4P5BsYKOVoOkYtgBPntzFJDM/0AKc21F16K+sUhYUfTrzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqq0puYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C8E606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqq0puYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C2F61F00936;
	Tue, 15 Dec 2026 14:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346494;
	bh=XChHTJno1nPcx4ElUiJxzzXgex2F+/5TuugvUh9kcZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bqq0puYkd2SSSiv50CMvM9QodLE4+OWS9zYZ2ix4SPoe61tE983VFtu45mh7ewXXx
	 OxiIXs9tvrWoxK65lE9FGGYjg0MlU9fs7Pf9LGT9w6yWGnyFEznV+VaF+TaPD5hHUN
	 wrzAoMOU9H7M4fe0Lrkef3Rp06WMN0nMZBnpWafl6t4tssU4KDtGOPOFW7nI37Px7X
	 taU/4BEAOhpJPBHFsmzMPpvVirMKzS9YP+yaHTyHUjdBWgey41L/Am/dQ9JhXCI6Zc
	 0q08hyX+lRV6ab94wDjqnsVJvGWmHZJDuamYN2geWGc4mCBgK5cICL8WzqXxYv4mlJ
	 PFbWb/N3PpNJA==
Message-ID: <sashiko-outbox-270892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
 <20261214-shikra_ethernet-v5-8-ea0221089a80@oss.qualcomm.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: stmmac: qcom-ethqos: stmmaceth clocked without VDD_CX
  OPP vote
--

commit ea7e68eec7072f0a89bfb7f517c2cd106b4ba02c
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: add per-platform NOC clock voting

This commit adds per-platform NOC clock lists and multi-clock OPP voting
in dwmac-qcom-ethqos.c, selecting PM_OPP in Kconfig and toggling the NOC
clocks and OPP vote from ethqos_clks_config().

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index 0d626247c61f8..1da727fb8c592 100644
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
> @@ -746,7 +795,12 @@ static int ethqos_clks_config(void *priv, bool enabl=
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
Can voting the NOC OPP inside ethqos_clks_config() leave stmmaceth clocked
without a VDD_CX SVS vote on Shikra?

On Shikra, stmmaceth (gcc_emac0_axi_clk) is part of the NOC OPP table and
shares the gcc_emac0_axi_clk_src RCG, which requires VDD_CX at SVS at its
OPP rates.  Core stmmac also enables and disables stmmaceth as
plat_dat->stmmac_clk outside ethqos_clks_config().

During runtime suspend, ethqos_clks_config() parks the RCG and drops the
OPP vote before genpd_runtime_suspend() saves rpm_pstate, so genpd does not
restore SVS on resume.  On runtime resume, core stmmac then enables
plat_dat->stmmac_clk before calling clks_config():

drivers/net/ethernet/stmicro/stmmac/stmmac_platform.c:stmmac_bus_clks_confi=
g() {
	...
		ret =3D clk_prepare_enable(plat_dat->stmmac_clk);
		if (ret)
			return ret;
	...
		if (plat_dat->clks_config) {
			ret =3D plat_dat->clks_config(plat_dat->bsp_priv, enabled);
	...
}

Enabling plat_dat->stmmac_clk runs clk_rcg2_shared_enable(), unparking
gcc_emac0_axi_clk_src to its cached high OPP frequency before
qcom_ethqos_set_opp() votes VDD_CX to SVS.

The reverse also happens on driver remove and on error unwind in
ethqos_clks_config(), where dev_pm_opp_set_rate(dev, 0) drops the vote
while plat_dat->stmmac_clk is still enabled.

Running gcc_emac0_axi_clk_src at its OPP rate without VDD_CX at SVS
violates voltage-before-frequency ordering and can cause under-voltage bus
hangs or SoC instability when no other consumer holds VDD_CX at SVS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-shikra_eth=
ernet-v5-0-ea0221089a80@oss.qualcomm.com?part=3D8
