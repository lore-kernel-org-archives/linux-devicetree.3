Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580830;
	b=qBr/YhQxoqCh53gYB8sAMEUWmGJInYrxdnCvcPt/rweb6Xsb9ZuqqpOLlWLg/LYgAcEN
	 lzjEQwCXQj03Q20PXwMe6AOF0f2im6FNnX5BvMzszS2DAHGpsrZ6MwH0nIiCLrkCPo8BK
	 3FcharLOMxlOzzv9nWOOuF56nl2r4rYfbml82PIiazIag45XZzvauWqQRCbqEF7HRzAiC
	 noI8RQ6GNS4zdd26Tfmc6Uw3Zns6UUdMI3blmGLOQkqGzaLWgolHs/oQAYb8qlPdjcHVH
	 5jAZXr2pTtK2pw5RCcHsg1vjoEavOpLWqiufZQPaBwkd+DvB8zciu+ZBrbjMXP2B52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580830;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5VC13NKuFE7Ky7NNElwK8pjxdN3ETDrPRNdIzs2RXgg=;
	b=Mi3vJd1P7jJzuftubnxxKfrGLx2V55m4CHKPPFgSInGM7umOaFnJwCLykRXN/FBnSvb2
	 39tcMNSys7px42YXPNOp+2droWp/goP6eKxkHZm241SrbEKUdoo7IkRM+Qx2a6qVfkmIY
	 HrAd6FOoq0/iuayjWTHBmwrmT61nlJGnZ6+OwydmEV02hDD3eN+l9nhZ5p7neXLxj8RUq
	 raYMLxkuSnwFtwTNBswdgfZWTRM+X91vXxTZM2OaVHDLf2wr3JcvvoUXdAdvQlrUVykdA
	 G7wH8jDS5NWYn0ZYjKbLELwaWldQnCBvzj7kEPvbesn+Pcnd+RxoVLGeueImS0mR15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoOiuGr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B518606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoOiuGr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F1721F000D9;
	Fri, 18 Dec 2026 08:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580830;
	bh=5VC13NKuFE7Ky7NNElwK8pjxdN3ETDrPRNdIzs2RXgg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RoOiuGr3eXNeZSjEWw43UibkHyj3wLwNvUtnOduXcJ1gGL6eEmomHcHpQGSf3ukNL
	 fjibwH51N7OX+oO4J9IjFv2lNw+nh58+J4cu5KmKwJUPaeTImdT9vxiDUggr9ucJxq
	 Qc+87uRw57pOyvwt3bruffroCFHLqc3/exHwhgfzKvH7v4x8+JtR6dgUP0gHlzrLBG
	 v7LTXoVrUC+Qi8AOZyzRK1du767e6w1Np3Cbd90U868c5sKPIB3Hg4DXBjtGSClyG8
	 ct+1vAbIV7Cw/HmOPmjbIV7Yenu4RT6ao76oDthWDS8+dMID3kZMWFbHzzehaNCFFv
	 dt2gisZHWkWtw==
Message-ID: <sashiko-outbox-276961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 08:00:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qcom: qcom_dwmac_sgmii_phy_scmi_power_off() leaves genpd
  vote set
- [Low] phy: qcom: missing dev->pm_domain check in
  qcom_dwmac_sgmii_phy_scmi_probe()
--

commit a49f44ffa2ec2415ecd5295633a7cbf782b43093
Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>

phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains

This commit replaces the OPP API in the Qualcomm SCMI SGMII PHY driver
with the genpd performance domain API so multi-domain SoCs can be
supported.  It also adds power_on() and power_off() ops that apply the
stored speed level and lower it to SPEED_10 when powered off.

> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy=
/qualcomm/phy-qcom-sgmii-eth-scmi.c
> index 81bed5702bc17..8d9218d9568de 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c

[ ... ]

> +static int qcom_dwmac_sgmii_phy_scmi_power_off(struct phy *phy)
> +{
> +	struct qcom_dwmac_sgmii_phy_scmi *priv =3D phy_get_drvdata(phy);
> +	struct device *dev =3D phy->dev.parent;
> +	int ret;
> +
> +	ret =3D dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->act=
ive_pd_idx],
> +						 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
> +	if (ret)
> +		dev_err(dev, "failed to drop vote on domain %u: %d\n",
> +			priv->active_pd_idx, ret);
> +
> +	pm_runtime_put_sync(dev);
> +
> +	return 0;
> +}

[Severity: Medium]
Does qcom_dwmac_sgmii_phy_scmi_power_off() leave a non-zero genpd
performance state vote active on the domain?

Because the vote is not cleared to 0 after lowering to SPEED_10,
genpd_runtime_suspend() saves SPEED_10 in rpm_pstate.  Every later runtime
resume restores it and sends a redundant SCMI level_set request, including
on inactive domains in multi-domain configurations.

With the devm cleanup action removed, driver unbind can also leave
genpd->performance_state orphaned if runtime suspend has not completed
before pm_runtime_disable(), as genpd_dev_pm_detach() only drops
default_pstate and does not re-evaluate the domain state on removal.

Since scmi_pd_set_perf_state() returns 0 without messaging firmware for
state 0, clearing the vote to 0 here and via a devm action would avoid
both issues.

[ ... ]

> +	if (cfg->num_pds =3D=3D 1) {
> +		/*
> +		 * The device core has already attached the single performance
> +		 * domain before probe. Wrap it so the rest of the driver can
> +		 * always address the active domain through pds->pd_devs[].
> +		 */
> +		priv->pds =3D devm_kzalloc(dev, sizeof(*priv->pds), GFP_KERNEL);
> +		if (!priv->pds)
> +			return -ENOMEM;
> +
> +		priv->pds->pd_devs =3D devm_kcalloc(dev, 1, sizeof(*priv->pds->pd_devs=
),
> +						  GFP_KERNEL);
> +		if (!priv->pds->pd_devs)
> +			return -ENOMEM;
> =20
> -	ret =3D devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_drop_le=
vel, dev);
> +		priv->pds->pd_devs[0] =3D dev;
> +		priv->pds->num_pds =3D 1;
> +	} else {

[Severity: Low]
Should this branch check that dev->pm_domain is non-NULL?

If power-domains is omitted or has more than one entry in DT,
genpd_dev_pm_attach() returns 0 without attaching a domain.  Probe then
succeeds instead of failing like the else branch, leaving a PHY provider
that fails every phy_power_on() with -ENODEV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-qcom-sgmii=
-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com?part=3D2
