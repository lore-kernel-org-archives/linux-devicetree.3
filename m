Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270559;
	b=ijOCkmM8vvvdb5Cxi9aYn0wgpnNeuXKtOWCXGtiKCGMu7Ht//7vzYS1blPhbMV9CAjo4
	 IHug2Ew+UOUOb//zi/l16uyYt5i4Xpzz3qVyuGxeMJv0MPP9QPT2O1z9pn6nseEvbhNQS
	 b55YUPm9tU7CYkylUqzY7ZhJ/rafRZmgNrHvwY7pzFercqjvfK6bdHExXBkx3yBJYkmK1
	 MO3ERGElkt3BjCdZ+aHEo2/XUVVFZV1K9DIITypbLmbKQuYQSAfLiDFLJSRouzwnirRF+
	 wyw06WbxuWne89lyUjF7EIxxrcpMwV+FGlVlxefpHKXI1KjXtm4XZ/F4OPPXEeB6DaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZVHO7LfVKzSSnKKULWNvHHiwnwTyBO4kH3G1a+4f/pI=;
	b=0ts1eIUMNDAqvvMTWt4UytuMoVOxpnkDKNvP8UrdXQG3jui72CBTNozwyTzzcu6yRoIV
	 rtMWzhKDIOfIc2+9E53v83H/lq/m6UOfHBOywwOxs9TKUahHPYTWJksf1TZljgLuncN9r
	 RSV9zyFYTksMj3FUtOkSTXyveFtTCO9p9te0UgYVWktLM+0eFlsi7zf0GKWJnpXGy46Zn
	 D7V85y67E5lJMexMgmQW2ybj/zrI2ARJ0gs2dZcTiHQ5mzGukFiOygpexDbtce0yQKghK
	 KkdIJMUhAtjXBmosSo/WedX8rUZ2cHqQZRHS+AVx96Onj5RspIOHlTUz7nMulrqa+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnmxDB6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9866D606A322
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnmxDB6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495101F01564;
	Mon, 14 Dec 2026 17:49:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270559;
	bh=ZVHO7LfVKzSSnKKULWNvHHiwnwTyBO4kH3G1a+4f/pI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JnmxDB6d6bJvHVpiFqU8780ysh0OBumm7mey6j3hNqcnHcK8963TCWVerRibrtRW9
	 xLUcdIg/+acqRdWmD8taX+3iFjhQvOj733SM3QzKaBgF0VkSUucHllRhQlIIVGRa1+
	 F0cyoTlyl9uLsQKSiWAgvylonUfQkKPoOiOqdx1LWsqXbUrsqfIwn5S40WRl4VxnBh
	 iFSw+tbJTQpbQ5KRNXcf7PWwRVjwkTFeCvwlSb13MxgHhqmY4eLn3radKKKQSDVtZp
	 XUWHkU4EDMB9tB+GAvhOrVSVdYhIlwLH4ewDY1G1rVkjUi54ALfQHuf+TDgWkkfJ7B
	 tglUT72DmfwOw==
Message-ID: <sashiko-outbox-269195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 net-next 2/6] net: dsa: realtek: add new mmio
 interface for drivers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rustam Adilov" <adilov@disroot.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213174812.54542-3-adilov@disroot.org>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-3-adilov@disroot.org>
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
Date: Mon, 14 Dec 2026 17:49:18 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: dsa: realtek: double exclusive reset acquisition in
  rtl83xx_probe()
- [Medium] net: dsa: realtek: rtl83xx_probe() skips GPIO reset and delay
  for syscon
- [Low] net: dsa: realtek: missing OF dependency for
  NET_DSA_REALTEK_MMIO
- [Low] net: dsa: realtek: realtek-mmio.h omits driver
  register/unregister wrappers
--

commit cb1891e2d8e075c97cf05ab91259f0f10cff39f2
Author: Rustam Adilov <adilov@disroot.org>

net: dsa: realtek: add new mmio interface for drivers

This commit adds an MMIO platform interface driver for Realtek switches
that retrieves its regmap via syscon, and updates rtl83xx_probe() to
support syscon-backed regmaps.

> diff --git a/drivers/net/dsa/realtek/Kconfig b/drivers/net/dsa/realtek/Kc=
onfig
> index f1530ba0db612..aa4955fef4aa9 100644
> --- a/drivers/net/dsa/realtek/Kconfig
> +++ b/drivers/net/dsa/realtek/Kconfig
> @@ -30,6 +30,13 @@ config NET_DSA_REALTEK_SMI
>  	  Select to enable support for registering switches connected
>  	  through SMI.
> =20
> +config NET_DSA_REALTEK_MMIO
> +	bool "Realtek MMIO interface support"
> +	depends on MFD_SYSCON
> +	help
> +	  Select to enable support for registering switches connected
> +	  through MMIO.
> +

[Severity: Low]
Should NET_DSA_REALTEK_MMIO also depend on OF like NET_DSA_REALTEK_MDIO
and NET_DSA_REALTEK_SMI?

MFD_SYSCON does not depend on OF, so this option can be enabled with
CONFIG_OF=3Dn even though rtl83xx_probe() requires of_device_get_match_data=
()
and dev->of_node and will always fail with -EINVAL.

[ ... ]

> diff --git a/drivers/net/dsa/realtek/realtek-mmio.h b/drivers/net/dsa/rea=
ltek/realtek-mmio.h
> new file mode 100644
> index 0000000000000..e10e535f6b20a
> --- /dev/null
> +++ b/drivers/net/dsa/realtek/realtek-mmio.h
> @@ -0,0 +1,29 @@
> +/* SPDX-License-Identifier: GPL-2.0+ */
> +
> +#ifndef _REALTEK_MMIO_H
> +#define _REALTEK_MMIO_H
> +
> +#if IS_ENABLED(CONFIG_NET_DSA_REALTEK_MMIO)
> +
> +int realtek_mmio_probe(struct platform_device *pdev);
> +void realtek_mmio_remove(struct platform_device *pdev);
> +void realtek_mmio_shutdown(struct platform_device *pdev);
> +
> +#else /* IS_ENABLED(CONFIG_NET_DSA_REALTEK_MMIO) */
> +
> +static inline int realtek_mmio_probe(struct platform_device *pdev)
> +{
> +	return -ENOENT;
> +}
> +
> +static inline void realtek_mmio_remove(struct platform_device *pdev)
> +{
> +}
> +
> +static inline void realtek_mmio_shutdown(struct platform_device *pdev)
> +{
> +}
> +
> +#endif /* IS_ENABLED(CONFIG_NET_DSA_REALTEK_MMIO) */
> +
> +#endif  /* _REALTEK_MMIO_H */

[Severity: Low]
Should realtek-mmio.h also provide realtek_mmio_driver_register() and
realtek_mmio_driver_unregister() wrappers to pair with these #else stubs?

realtek-smi.h and realtek-mdio.h define those wrappers so multi-interface
subdrivers avoid registering a platform_driver whose probe always returns
-ENOENT when the interface is disabled.  If MMIO subdrivers always depend
on NET_DSA_REALTEK_MMIO, the unused #else stubs could be dropped instead.

> diff --git a/drivers/net/dsa/realtek/rtl83xx.c b/drivers/net/dsa/realtek/=
rtl83xx.c
> index ad42c05d0a88d..73179fe8ce04d 100644
> --- a/drivers/net/dsa/realtek/rtl83xx.c
> +++ b/drivers/net/dsa/realtek/rtl83xx.c

[ ... ]

> @@ -189,20 +188,29 @@ rtl83xx_probe(struct device *dev,
>  	if (ret)
>  		return ERR_PTR(ret);
> =20
> -	rc.lock_arg =3D priv;
> -	priv->map =3D devm_regmap_init(dev, NULL, priv, &rc);
> -	if (IS_ERR(priv->map)) {
> -		ret =3D PTR_ERR(priv->map);
> -		dev_err(dev, "regmap init failed: %d\n", ret);
> -		return ERR_PTR(ret);
> -	}
> +	if (interface_info->syscon) {
> +		priv->map =3D syscon_node_to_regmap(dev->of_node);
> +		if (IS_ERR(priv->map))
> +			return dev_err_cast_probe(dev, priv->map,
> +						  "regmap init failed\n");
> +	} else {

[Severity: Medium]
Does calling syscon_node_to_regmap() here cause a double exclusive reset
acquisition when the DT node specifies a resets property?

syscon_node_to_regmap() calls of_syscon_register() with check_res set,
which acquires and retains the node's reset control via
of_reset_control_get_optional_exclusive().

rtl83xx_probe() then calls devm_reset_control_get_optional() on the same
node, hitting WARN_ON(!rstc->shared || !shared) in
__reset_control_get_internal() and failing probe with -EBUSY.

[ ... ]

> @@ -237,7 +245,7 @@ rtl83xx_probe(struct device *dev,
> =20
>  	dev_set_drvdata(dev, priv);
> =20
> -	if (priv->reset_ctl || priv->reset) {
> +	if ((priv->reset_ctl || priv->reset) && !interface_info->syscon) {
>  		rtl83xx_reset_assert(priv);
>  		dev_dbg(dev, "asserted RESET\n");
>  		msleep(REALTEK_HW_STOP_DELAY);

[Severity: Medium]
Does skipping this block for interface_info->syscon break reset-gpios
handling and post-reset startup timing?

syscon never manages reset-gpios, so acquiring priv->reset with
GPIOD_OUT_LOW and bypassing this block skips the reset pulse and
REALTEK_HW_START_DELAY before detect() runs when var->num_supplies is 0.

Similarly, of_syscon_register() does not sleep after deasserting resets,
and a syscon pre-registered via of_syscon_register_regmap() never
deasserts them at all.  Skipping the hardware reset also contradicts the
rtl83xx_probe() kernel-doc and is not noted in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213174812.5454=
2-1-adilov@disroot.org?part=3D2
