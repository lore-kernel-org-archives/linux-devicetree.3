Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046568;
	b=SLZG6QOn7G6wRpfg9Aa0xBKuvgDsr6QtnSGfNi/gmSVbatX9mPRC8jZnsPgGOm0dDsTL
	 ucgVBPmLu4SfzTJH3TAxxRTc6fBZglg5rCZpJ56LyG05dg67CbftfJgag4+gHfBHWjAC5
	 fU6WSLprkp4Yu1pftkYlvlOesJmwBd8iuJsxshWvE0CEGx9Bm29tl3vAVY+FtRCOOEMf7
	 2CryEx5PaNovD8XRbNtdQw5a+U7+SvKQNN1uVOgNmuEEp8EgIHCuhSckVh1zRVUAMy3rG
	 cFQQy/Li4lyxdHPmx6U1Ryl1uWwGZxN6EpYd8fFSpBX5Kp4Bz7/ECIFeC6jQ5b/+ihQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046568;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pJCmgRdKvwpNMkhj+Y2wONKGof/Z7nhKErjiA7F4CJ0=;
	b=k3YTRDYasIlcjLJYa/mBIUYwqdrPo7HzbX0rKHIskYF5AeP9MrQtr4O3gFmgASwHI8cc
	 iRrciDVwTaLUAZ+LQKpY0wF/CfnHRKJOV/i48nWRJC/Re6K62X2d83cmckwEscnaWEcBM
	 i0KV4JziLQUtuL5Ge/SsrxtNj4HCBaxlzZPt8IyhTzAKZfUWjdezATBvQcKC5h6V8gPqw
	 RxN1JjnImrP8Xw6OPDTGRg3ysrZFBtQ9e0I7uH/BDNzYGH2B9ZcVum2Mnuz+8OxFA1YDK
	 JiXyZ9+jyz/sFqrrGAEUg2uobtPRolLcjrQlFSE9BE/aWYAknHat+Kq05+OxZeSHsdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAu58J+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33AC606A337;
	Wed, 23 Dec 2026 17:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAu58J+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9350F1F00AEA;
	Wed, 23 Dec 2026 17:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046567;
	bh=pJCmgRdKvwpNMkhj+Y2wONKGof/Z7nhKErjiA7F4CJ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kAu58J+VwZnoCJ7h7Pcco2g1xt3w/oFhCYMfkHcv5vLovVNxgRiQWMr3Ns7uqP6vC
	 0jgpZMdenaOfsWhCmIO1/ATiSk7nKReClV8+dkG6Xyzu17rJr5hdj6vyikaHrsPFsq
	 uE24V/DdRte/4JS44hOrwaPcAceWQPpTjOJLqf7VuJt+cQP9lkTovVr2stSzz5+cTj
	 x9S9ZJYko4OouDlJZJH7ldlFK4n0dciCrHN06NAPnFfI/atN/Ju6BllmnzqcIqYR4e
	 Q5zm8oZVsESHBU5NfG0Va5MujGpHKPFQ71ld6TMqiJfPGj5n29KBkATqGb3b3VREdR
	 5zNn/uWxIblXQ==
Message-ID: <sashiko-outbox-286474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next v2 09/11] net: stmmac: qcom-ethqos: Support
 external XPCS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohd Ayaan Anwar" <mohd.anwar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
 <20261222-qcom_xpcs_nord_emac-v2-9-8c0578d96f8a@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 17:22:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net: stmmac: qcom-ethqos: external XPCS lacks device link,
  causing UAF
--

commit d2b8ed8e4a23f0722efc0b2ec1673a9a731c71c7
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

net: stmmac: qcom-ethqos: Support external XPCS

This commit adds external XPCS support to the Qualcomm ethqos driver by
resolving pcs-handle in a new pcs_init callback, creating the XPCS with
xpcs_create_fwnode(), and wiring up the pcs_exit and select_pcs callbacks.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..a5f0be3dbfd15 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c

[ ... ]

> @@ -869,6 +871,43 @@ static int ethqos_scmi_setup(struct qcom_ethqos *eth=
qos,
>  	return 0;
>  }
> =20
> +static int qcom_ethqos_pcs_init(struct stmmac_priv *priv)
> +{
> +	struct fwnode_handle *pcsnode;
> +	struct dw_xpcs *xpcs;
> +
> +	pcsnode =3D fwnode_find_reference(dev_fwnode(priv->device),
> +					"pcs-handle", 0);
> +	if (IS_ERR(pcsnode))
> +		return PTR_ERR(pcsnode);
> +
> +	xpcs =3D xpcs_create_fwnode(pcsnode);
> +	fwnode_handle_put(pcsnode);
> +	if (IS_ERR(xpcs))
> +		return PTR_ERR(xpcs);
> +
> +	priv->hw->xpcs =3D xpcs;
> +	return 0;
> +}

[Severity: High]
Can unbinding the external XPCS platform device cause a use-after-free on
struct mii_bus?

qcom_ethqos_pcs_init() gets the XPCS via xpcs_create_fwnode(), which only
pins the child mdio_device and not the parent mii_bus or supplier device.
of_supplier_bindings[] in drivers/of/property.c has no pcs-handle entry,
so fw_devlink does not create a device link automatically.

If the qcom-xpcs platform device is unbound while qcom-ethqos is active,
devres teardown runs mdiobus_unregister() -> device_del(&mdiodev->dev),
dropping the parent reference on &bus->dev, and devm_mdiobus_free() then
frees struct mii_bus while xpcs->mdiodev->bus still points to it.

Because phylink polls xpcs_get_state() periodically, the next poll calls
mdiobus_c45_read() on the freed bus, locking bus->mdio_lock in freed
memory and invoking bus->read_c45() on freed state or unmapped registers.

Adding a DL_FLAG_AUTOREMOVE_CONSUMER device link to the supplier device
(as xpcs_rk_create() does in drivers/net/pcs/pcs-xpcs-rk.c) would ensure
qcom-ethqos is unbound before the XPCS provider tears down its bus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-qcom_xpcs_=
nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com?part=3D9
