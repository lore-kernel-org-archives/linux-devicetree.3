Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840348;
	b=NYvOEnjW3mUAnBX+pNvrAnd+MEruQFlrjmMV5lU4YFPiCODYM12fB5Y8ypCYHrZuKaKT
	 b/NBqthqMRinylQuPOS/GycCa0Q7lgKTKJVnlzrtVDq3IqcaS3rl1hpC9e/EJx5PkIot8
	 2aZI8X9UfcuqOYm2VxsLLgNw7zRQI48U/LVgvN1l/Nhrr2Jx+1nMdhyety9//asaYw9r4
	 SkdDuE6tkmfNZ5TXRJu5aTz8qlt4jX48ji9QaQ+i7e9mpK2LxSYXqz6OJVndewuCVjoXQ
	 XrDaIFDU4UL4tZl9AQuUAbAuFUhCuDt6CzdiTJiKjUMQpl7/ba3hTk48fsVBROR1wXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7WuEDkPPgQy7N82Gdwud1OSt3iAF6arHUVkOA8OZsbA=;
	b=ftThHVPO7hO/t0cwANv6yz3eHS426+xadJxUWu+//stHu0zSxH8v0Bal/hkL7hvRSZZF
	 y/ubMdS1M8Sf8lJvCvBcgdQ+ONDBO+E5MOZ6J/JiwMwABxFut/plC0RMIm9AStdDp8R+x
	 en3FIjaLPWnIILRQL6TtF/w7cSeYpjLtYSgD/qJbEWI3faVESxzGSvEW21SGp3GCwzDa0
	 KODOhkYCJc9XAKVEJOOebY8JDj2LnQDSA+SocSEmkCWkg9LzIfe20+R/HJQk9nbBoFvPE
	 1rOek/bCtgpw2oA3RMFghlylA0HEUC18kib+gU8NXVAFaGDWhSXmtivmba/3VMpSQ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHahof3j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C55606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHahof3j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB691F000DA;
	Mon, 21 Dec 2026 08:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840347;
	bh=7WuEDkPPgQy7N82Gdwud1OSt3iAF6arHUVkOA8OZsbA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NHahof3jc2dbgWbXloLfTuvqeb7YCpDneuY+zyXGDFv5f4cZyAicUaVErz4p5kZPc
	 jtN1Y2PhgYnfNWDfXyYMtvHKlsXDpAkksNYu1IKOMBs5oPhoYHupkMqDB+oxCoMETI
	 xULmckxaV23UDHHNh88iECSfPQHgcVgbfhU1/0W1UvJ6Qo/mF/BlbV1Xf5/b1quuCM
	 ejgQw5fC7ScgJqb+qLr2S20dJ2TvkiPi9bSg7Wla8ZpqGnrU7gLmBTiVsqiAK0joax
	 z5mkD4+qh3/k4d0H3AGvleEZmIFT343buAgenPPzbzuL6wfbXWXBLeqeVcvF55oj/+
	 S6N9kKNRa2TVQ==
Message-ID: <sashiko-outbox-281181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jichao Zhu" <jichao.zhu@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
 <20261221-qcom-sgmii-scmi-sa8797p-v2-2-f018169fd1ae@oss.qualcomm.com>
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
Date: Mon, 21 Dec 2026 08:05:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom: synthetic incomplete dev_pm_domain_list in probe()
--

commit 2022cad2d3f7af278b89e058d4c534bdce31fdfd
Author: Jichao Zhu <jichao.zhu@oss.qualcomm.com>

phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains

This commit replaces the OPP API in the Qualcomm SCMI SGMII PHY driver
with genpd performance states and adds power_on/power_off callbacks so
the driver can support SoCs with multiple performance domains.

> diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy=
/qualcomm/phy-qcom-sgmii-eth-scmi.c
> index 81bed5702bc17..bd4ed0f896c61 100644
> --- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
> +++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c

[ ... ]

> +	if (cfg->num_pds =3D=3D 1) {
> +		/*
> +		 * The device core has already attached the single performance
> +		 * domain before probe. Wrap it so the rest of the driver can
> +		 * always address the active domain through pds->pd_devs[].
> +		 */
> +		if (!dev->pm_domain)
> +			return dev_err_probe(dev, -ENODEV,
> +					     "no performance domain attached\n");
> +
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
Should the driver be manually allocating and populating a partial
struct dev_pm_domain_list here?

struct dev_pm_domain_list is owned by the PM-domain core, which builds it
in dev_pm_domain_attach_list() and expects valid opp_tokens and pd_links
in dev_pm_domain_detach_list().  The single-domain path leaves both NULL
and adds two extra devm allocations solely to index pd_devs[0].

Outside probe(), the driver never reads num_pds, pd_links, or opp_tokens.
Using priv->pds ? priv->pds->pd_devs[priv->active_pd_idx] : dev (or
storing a struct device **pd_devs pointer in priv) avoids both
allocations and leaves struct dev_pm_domain_list to the PM core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-qcom-sgmii=
-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com?part=3D2
