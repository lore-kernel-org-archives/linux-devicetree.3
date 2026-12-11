Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990162;
	b=tmEhHIGgCqQyfwRKFaoVcGnVJSfkjwsg0Twjph0Uv1w4IHGfQsn0ab1q1xL6VjdowGCl
	 uVqRvSyOrG44qloCHDNYLUDArW2ZY+0J2D1Q8z0TMGVkM4EDhHUY70FCgwzDRZNMMWltt
	 YK3OaM9A3K54nfnwyhddWkcWk1XPv3HVTmgps79BhZRpPrDhgou+4QYKOwkeI0vtFRfeR
	 Leg+O7VeSDpVtkkWcFe6HA3m1Ysxv9edq44+G/DTs1Au3dBxPUt4i5sngAQHghYu3xxCP
	 aEpQS4e2qP/CoQWZMGUe4bmbZ8NHi3X6mW5i+1BLct3/LTW3PblevdyCo6cQWx5CmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8BuLii9rtGcowebr1r3sIeDEm2gHpPvXm0usnDSl7ho=;
	b=hspvgWvEJLheMRpp+yrB5+5QBd3c/6ELaQ83ZhE/fFhqUmVp0tEmCgaaVbM+qD5GP6aI
	 4On+CHsMo4NTF6g7h6t833v1Po3Q8ZCci2tJKyJm8LWGAbhmGAcniTEari4Zx3nUOcifV
	 1RSVFMkybo/AWMHnTXAhrtyxSyn5+odFSfUowhU5ix3xA//VqNO6ly9FSephtkQTotb+N
	 A6nGfqiVYT1bLN1Rw7lDqJ08dVxuTtH9TusGIzRjRKB+rwdMfG+PXm8VeGZh/nVKFLwXY
	 QBaiCIqFIou18XIzTSwznBBW6NkBGYzQSAL1KN7tnfnj0yA6oxyxnVwtubQW788RH3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBhColuK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C31606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBhColuK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87AEE1F0092B;
	Fri, 11 Dec 2026 11:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990162;
	bh=8BuLii9rtGcowebr1r3sIeDEm2gHpPvXm0usnDSl7ho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBhColuKEnHwcv+KLJo80TGFZXZmM97AAWE3kCnZlkWlSvWuxevqmyANS5nptPtAg
	 tP/fXfCDVph4M73mMQvnvX5DiepMVWs2CO/2wZcwYPl8O7rBF1qGmBeksA4zLpfvlI
	 qSxYLloQqtqUqNT3sc3PZDTGgAFsTVoEYpfD0E54cF09HjAC10g6uWGEpm4LkI4utf
	 lSodp22KwvhFKDrvmZrFSFxJhPpYJxq937o1xe0EJLBD2ogfBN2jmVscELNccb7+RK
	 gVp9scLpsJqjgwpFae8iXTKyMYs4P95xUTWXWZrC1cbBCnFEc6735ejJWQe+BR4fHQ
	 c1RgWEDePNxNA==
Message-ID: <sashiko-outbox-263315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/10] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-nord-drv-dt-v5-9-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-9-e33a86730caa@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 11:56:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: qcom: edp: TXn_TX_BAND reordered past
  com_resetsm_cntrl() on power-on
--

commit 835a0b4d7e69ce54fecb0024b82c6472e055efc2
Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

phy: qcom: edp: Generalize power-on path for per-SoC overrides

This commit adds tx_res_config(), set_voltages(), and dcc_calibrate()
callbacks to phy_ver_ops along with per-SoC register offset and bias
fields in qcom_edp_phy_cfg.  It moves the default TX_BAND and
RES_CODE/TX_EMP/TX_DRV_LVL writes out of qcom_edp_phy_power_on() into
qcom_edp_tx_res_config_default().

> diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/p=
hy-qcom-edp.c
> index 5e773843d6e62..29b764ebe8ccb 100644
> --- a/drivers/phy/qualcomm/phy-qcom-edp.c
> +++ b/drivers/phy/qualcomm/phy-qcom-edp.c

[ ... ]

> @@ -645,6 +654,22 @@ static int qcom_edp_ldo_config_v4(const struct qcom_=
edp *edp)
>  	return 0;
>  }
> =20
> +static int qcom_edp_tx_res_config_default(const struct qcom_edp *edp)
> +{
> +	writel(0x04, edp->tx0 + TXn_TX_BAND);
> +	writel(0x04, edp->tx1 + TXn_TX_BAND);
> +	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
> +	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
> +	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
> +	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
> +	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
> +	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
> +	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
> +	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
> +
> +	return 0;
> +}

[ ... ]

> @@ -1121,21 +1163,19 @@ static int qcom_edp_phy_power_on(struct phy *phy)
> =20
>  	/* TX Lane configuration */
>  	writel(0x05, edp->edp + DP_PHY_TX0_TX1_LANE_CTL);
> -	writel(0x05, edp->edp + DP_PHY_TX2_TX3_LANE_CTL);
> +	writel(0x05, edp->edp + edp->cfg->tx2_tx3_lane_ctl);
> =20
>  	/* TX-0 register configuration */
>  	writel(0x03, edp->tx0 + TXn_TRANSCEIVER_BIAS_EN);
>  	writel(0x0f, edp->tx0 + TXn_CLKBUF_ENABLE);
>  	writel(0x03, edp->tx0 + TXn_RESET_TSYNC_EN);
>  	writel(0x01, edp->tx0 + TXn_TRAN_DRVR_EMP_EN);
> -	writel(0x04, edp->tx0 + TXn_TX_BAND);
> =20
>  	/* TX-1 register configuration */
>  	writel(0x03, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
>  	writel(0x0f, edp->tx1 + TXn_CLKBUF_ENABLE);
>  	writel(0x03, edp->tx1 + TXn_RESET_TSYNC_EN);
>  	writel(0x01, edp->tx1 + TXn_TRAN_DRVR_EMP_EN);
> -	writel(0x04, edp->tx1 + TXn_TX_BAND);
> =20
>  	ret =3D qcom_edp_set_vco_div(edp, &pixel_freq);
>  	if (ret)

[ ... ]

> @@ -1159,15 +1199,9 @@ static int qcom_edp_phy_power_on(struct phy *phy)
>  	writel(0x00, edp->tx1 + TXn_TX_POL_INV);
>  	writel(0x10, edp->tx0 + TXn_TX_DRV_LVL_OFFSET);
>  	writel(0x10, edp->tx1 + TXn_TX_DRV_LVL_OFFSET);
> -	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
> -	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
> -	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
> -	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
> -
> -	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
> -	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
> -	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
> -	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
> +	ret =3D edp->cfg->ver_ops->tx_res_config(edp);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Is it safe to defer the TXn_TX_BAND writes past qcom_edp_set_vco_div(),
the DP_PHY_CFG reset sequence, and com_resetsm_cntrl()?

Previously, qcom_edp_phy_power_on() wrote TXn_TX_BAND before the VCO
divider setup, the DP_PHY_CFG reset toggles, and com_resetsm_cntrl().
Sibling QSERDES DP PHY drivers such as phy-qcom-qmp-combo.c also program
TX_BAND before those reset and calibration steps.

Moving these writes into qcom_edp_tx_res_config_default() changes the
power-on sequence for all existing v3, v4, v6, and v8 SoCs, risking TX
clocking or link-training regressions.  Keeping TXn_TX_BAND at its
pre-reset position via a separate hook or field would preserve it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-nord-drv-d=
t-v5-0-e33a86730caa@oss.qualcomm.com?part=3D9
