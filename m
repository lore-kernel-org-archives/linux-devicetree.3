Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580780;
	b=Vrzm99NnWn1I6iQOVUXDRUXM2eU75xM87ukz7GIv90NSufTe/iGjUJ218IQgqWnqUz2b
	 W/CwLXp4UR88SIwWvBcpOU0n0keqSS12wu3NF/BSo+L4xeymWHlFI1TQQb/9r0a0psHqy
	 srQ+UdjZa423CHRIR8F6d6eeEIt6Y4cMlMkv5IZ5bTHlf7xBXSzEb78po4Dy8iMGkGze0
	 VC1zM2Os/8NSyaorLZVyXw3rNCfSv3C9QhxWXGoXls1KOCylGxeN28pdDxEq2i+egLpY3
	 e7mE3eA45ON6t3UT66L7YDWIjPtoeovKUVJshXUTJyuHPew4KAqnnZkhLyxuZMhCuUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3lU1Lui6LHTPvq27/oMxfB4OXno9jDQ2ACyuQMFNcSU=;
	b=S7DZKvvHb1DVpzF5QGjDWaKdOThwsdQmXYEWMtKFEeJz8MYWrWf4Cy5qsdZCjfnDWyLS
	 KVovT+2MANoGiEOD5qjAdnNDK3crTtR3w5GDc3xiynrjwFM97dStAQTdnXSbr266Mx7K0
	 7LDHLBahAimytjRlOu8e9wwrHXc2rJI7n42sL5rtYoD7vqfQDvnzqy95VW4z1y7A1eYxz
	 ySr0EQYp8aRvqQpgoDXDOKuQh+lrkM2xauEzAIw8slKncKUGAMrsz0CcfoNFMwCfjIfZx
	 qvugIvLG/TSuSOi1aYhgFNUbyP7aH/xo6VAgpix7U6dr6zFP7Q5Y/1UIKCQc3pgEooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNQxJ0cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502DC606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hNQxJ0cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18141F000D9;
	Fri, 18 Dec 2026 07:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580780;
	bh=3lU1Lui6LHTPvq27/oMxfB4OXno9jDQ2ACyuQMFNcSU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hNQxJ0cx3BIy9W4y4aMYt02M0gqkUiXR9/ChdJ1LURSQEOLGBVRY9jhOEymqqgRnV
	 ZkwXA1JenIpxFHyY5YdMl0+psbcZOeMEAHBWOMzYKQzvsd4vIMlBR/OcqhqWhd544V
	 cROM5OIaYhD0cUiuHyKpdngL5us6Na6IH7hICh88V1MOL1r6T4I8W/u5HxsatJrGRp
	 V0RgjFfXTEjcsF43RKObhqkY2euFM1m8mmbKxExFr7AqY0Yy1P9Ippfvhe+4+GLpW0
	 fhfIYhkGop14A5WzPUcZqkrSe5sY+xCaJh5DBULEkg9oDimIQYsbNhP56oQO505rrK
	 MX4Ama4+X5VcA==
Message-ID: <sashiko-outbox-276960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
 <20261218-qcom-sgmii-scmi-sa8797p-v1-3-c16e2ca405b7@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 07:59:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: qcom: sgmii-eth-scmi: stale genpd vote left on
  power_off()
--

commit fe4ef1a38786a8109af213f43c4805bc6c5cbdde
Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>

phy: qcom: sgmii-eth-scmi: add SA8797P support

This commit adds SA8797P support to the Qualcomm SCMI SGMII PHY driver
with two performance domains ("serdes" and "serdes-5g") and a set_speed()
op for scaling USXGMII bandwidth votes.

> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy=
/qualcomm/phy-qcom-sgmii-eth-scmi.c
> index 8d9218d9568de..e4e16f740c767 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c

[ ... ]

> @@ -160,15 +183,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struc=
t phy *phy, enum phy_mode mod
>  	if (!m)
>  		return -EINVAL;
> =20
> +	/*
> +	 * The SerDes is connected to a fixed-link switch port or to a PHY
> +	 * using a single host interface, so the mode never has to move to
> +	 * the other domain while powered on. Changing the mode within the
> +	 * same domain is still allowed.
> +	 */
> +	if (m->pd_idx !=3D priv->active_pd_idx && phy->power_count) {
> +		dev_err(dev, "cannot change performance domain while powered on\n");
> +		return -EBUSY;
> +	}
> +
>  	priv->active_pd_idx =3D m->pd_idx;

[Severity: Medium]
Can switching priv->active_pd_idx while powered off leave a stale genpd
performance vote on the previously active domain?

qcom_dwmac_sgmii_phy_scmi_power_off() sets the active domain to
QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL (SPEED_10) and calls
pm_runtime_put_sync(dev) without clearing the genpd vote to 0, so
genpd_runtime_suspend() saves that non-zero state in gpd_data->rpm_pstate.

Because SA8797P attaches both "serdes" and "serdes-5g" with
DL_FLAG_PM_RUNTIME links, the next power_on() resumes both domains and
genpd_runtime_resume() restores gpd_data->rpm_pstate via SCMI level_set.

After a cross-domain switch, this re-votes SPEED_10 (or the prior level if
lowering failed) on the inactive domain on every future power_on(), since
later power_off() calls only touch the new priv->active_pd_idx.  Even
without switching domains, every power_on() sends a redundant SPEED_10 IPC.

Dropping the genpd vote to 0 with dev_pm_genpd_set_performance_state()
before pm_runtime_put_sync(dev) in power_off() would leave
gpd_data->rpm_pstate at 0 and avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-qcom-sgmii=
-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com?part=3D3
