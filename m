Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840399;
	b=G52eT6ZRP66EEWT55G0I7Sc99x+LKEmL+ZOC4cfQUGESwD+j1+sSytfZOUGAl7o9eeai
	 l2b1MgMJL66yVzdOZ6ThuQcoDGqj3Dz4HzHeQ6gy8UqCZhSC7iLuYIiHrJg0/1zAFZFze
	 s36sHN8UiHghpHjbn0RSVmAibLOYC6oNEKLVp7i/RUNbLWg3S9k8XeFz5bRG9/gzXqKay
	 OtDv7+kTrX/Lo6N0s7ev0ApsnWw3A9ly0tfLAQJY4nzIltJ9lcyDsrR66zD1rv/EZvTYZ
	 yTofOExzL3HzobLmf4WmGoF99ZrNCpt0UReKuryme1GSUsKBslFmcDVF9ZGWlOwDmGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cUyEehmkxf8PU3zj31lyWAEPHUXBA9/p72EziAAMzqU=;
	b=kckOOlDJSd2/1kEeSg5opBrw3o56kxlr2uhP7bmFC/KARZfJ2XrDe8YDjxnK5hMY5000
	 GkHYIRDI2HtklrWClIYyUZbdVzUGHJZXxhJm0Y/bvMteZxS+6uQmmqptJEp4FZna6HJbq
	 ReI6pPwOPPMSXvB9WrOGNEosXUGki5QQimGllgtL6/fSyH0NKLTjanUXVVYrPpq9rfld4
	 nzKFBgt3zF90YemveVZjH1Z6dFlvICH5M8xOuISwrAQjX8v6NGRw6AaaSZknsv3SJCtEp
	 QHc/Bt2sME4KlQ59Zhn7UBggR2e4EDwzS3wCjZ8Vk+Z4Nq9iOSJMiGT8rWhe8Lq5HTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7Fg+QXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EDD606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7Fg+QXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EED11F000D9;
	Mon, 21 Dec 2026 08:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840399;
	bh=cUyEehmkxf8PU3zj31lyWAEPHUXBA9/p72EziAAMzqU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N7Fg+QXJH1hV0Tlqwvs5yCvK+/akuLLjxKv3YSRYl2fnZxV6KJNfkAsbp2FIsOeaS
	 UiUEjsLdR3mYwPLHO1XyTjLlujeJLUEAS3yTh8V0GEwtbgR3oNecGpKfK+aC3agzYv
	 ffMImZocRelEJ8Y7lX7vkzv5qKtqdTcfhM2ODK+j15hCbAnLrJQsfe1okva8JONG5N
	 XHAfvVQH492zRCR9K5LPuUtEx/t0U8DZmbInbTE5WMkzBgb7GukNi8zOX+uNzopNRD
	 B7cJNFPa2gbkdUqWHIBNd3cCGIDqtOmRuoEJCa+p0p6LNbXce8HvSa44fkotcAKirB
	 5RhRIR+OwN5hw==
Message-ID: <sashiko-outbox-281183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 08:06:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: qcom: SA8797P 5GBASE-R fails -EBUSY when power_on()
  precedes set_mode()
--

commit 200e7184912d9c7310488a7bd85cf241ab2120b5
Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>

phy: qcom: sgmii-eth-scmi: add SA8797P support

This commit adds SA8797P support to the Qualcomm SGMII SCMI PHY driver
with two SerDes performance domains ("serdes" and "serdes-5g"), rejects
domain changes while powered on, and adds a set_speed() op for USXGMII
bandwidth scaling.

> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy=
/qualcomm/phy-qcom-sgmii-eth-scmi.c
> index bd4ed0f896c61..d1263a2ad89eb 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c

[ ... ]

> @@ -165,15 +188,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struc=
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

[Severity: Medium]
Can this guard reject the initial PHY_INTERFACE_MODE_5GBASER configuration
with -EBUSY when phy_power_on() is called before phy_set_mode_ext()?

qcom_dwmac_sgmii_phy_scmi_probe() initializes priv->active_pd_idx to 0
(PD_IDX_SERDES) and priv->perf_state to SPEED_1000.  The Generic PHY API
(Documentation/driver-api/phy/phy.rst) and qcom_ethqos_serdes_powerup()
allow phy_power_on() to run before phy_set_mode_ext().

When phy_power_on() runs first on SA8797P, it votes SPEED_1000 on domain 0
and increments phy->power_count.  The first phy_set_mode_ext() for
PHY_INTERFACE_MODE_5GBASER (PD_IDX_5G_SERDES) then fails with -EBUSY,
breaking 5GBASE-R bringup.

For 10GBASE-R and USXGMII, calling phy_power_on() first also votes the
SA8255P SPEED_1000 level on domain 0 before any mode is set.  Deferring
the performance state vote until set_mode() runs when no mode has been
configured yet would avoid both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-qcom-sgmii=
-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com?part=3D3
