Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768074;
	b=4jbrVFbpyIaRvZwAeskPDd+C41bxLptStOSbPRiekb4Q3dGmm9PXJYbrfU5nSUH+7/qn
	 eBQBZaAA6tI2HIplCm5Dzd1RHwXbxv7kHNeRgrVyCYXXYhEHRB2VFR53h/r2vyUX8uzhC
	 ZoJc+rWXa64Eok9YwDEsIPWWWy2FHpNFhCHD93eKEbM7pwVjf3zDN5Xvk1/ZwxvKwmKbA
	 mXS6TVmszASNfERmrXyXMuCC6SSGHfC8cots+nrfnLsiDmIZMoUIDX9eXpr6L5gNXv7uy
	 Nw86J9RYJHoM5JGVxKLM8HidqD64RZPTVMMirqfy/BB/IX7YgGIehG2PtFpVQroH0Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sT/ubL9fmE/IGJsFzGcWMZ5U2Mrlzxm/+oF/72quhtk=;
	b=yzoknJmAqJkwOBdZq6YWvGI4zGogwdRDE1iTkKOaNs11fh1ahrM2dtbHB4qR+DxdCPXw
	 Lns6Ay1o1GxNnEQy6nClhSAlcb2Trw2cvsN9HrnJu1xJ1AS5RYeXHdUyU/DCSZvdq/lrU
	 A8zMqmb5Du7cYRURZyE37pdL0WIaM5vwr0UiSDXCaONHz0fbc6FxHEwCjJ1NrMcCWMHSC
	 YonF7cLeru3rQLrzfUBYuDFSW2uaxNN4pY4Ti8J9VmPOurBUfWW5nlxmo6Kaaz6o8aApe
	 7/AxTK8FP6vuLTwa3UmTH3pYbCKHG2pH4vdWpORsvVkOpZJI+NLwLVSCnaILUI72z9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZdTSzsf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F433606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 22:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZdTSzsf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C971F0092B;
	Tue,  8 Dec 2026 22:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768074;
	bh=sT/ubL9fmE/IGJsFzGcWMZ5U2Mrlzxm/+oF/72quhtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZdTSzsfBL0ZvEO+yOgDmc/s6IUfHLgo0S3dbmXvFJWwIwWF8/Imwu3LmBF29bZyl
	 3PvjXI1euEp7HronO6cxwslhhsCIjwQKmfGutA1uLiT1vWTqd398JgYH6MSchysO1T
	 4a4pRZkrODUPLRA8qIqZas7yh0rVcp0QZ97gAUMvwuPS19jey/ND8Q4+Cum9+k7b3C
	 QRx2d9JO/WOjKw+igqn1CoOp1IIjNHJ/YunVHO6VwDV+zAFVH+Qa4mjQFeaPNgKKrA
	 JxI83YdK+qPUoAKMYqSJCVPLaEJaABnq85c7fLAPEIsJL/ajnjiqOKYKB67uUfGeuO
	 zxLkUBPeTWIOA==
Message-ID: <sashiko-outbox-257610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device
 tree
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207221352.64396-3-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-3-wafgo01@gmail.com>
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
Date: Tue, 08 Dec 2026 22:14:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: dsa: b53: reset-gpios requested after probe/detect
  register reads
- [Medium] net: dsa: b53: non-sleeping gpiod_set_value() in
  b53_switch_reset_gpio()
- [Medium] net: dsa: b53: b53_switch_init() ignores
  devm_gpiod_get_optional() errors
--

commit f02a397cd0329cf6dea589e43c330eb97ac21905
Author: Wadim Mueller <wafgo01@gmail.com>

net: dsa: b53: Get reset GPIO from device tree

This commit obtains the optional "reset" GPIO from device tree on
non-BCM47XX platforms and updates b53_switch_reset_gpio() to use logical
GPIO values while marking the BCM47XX GPIO active low.

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_c=
ommon.c
> index ee2d27732c0c8..8db0251952187 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1020,15 +1020,15 @@ static void b53_switch_reset_gpio(struct b53_devi=
ce *dev)
>  {
>  	struct gpio_desc *gpio =3D dev->reset_gpio;
> =20
> -	if (IS_ERR(gpio))
> +	if (IS_ERR_OR_NULL(gpio))
>  		return;
> =20
>  	/* Reset sequence: RESET low(50ms)->high(20ms)
>  	 */
> -	gpiod_set_value(gpio, 0);
> +	gpiod_set_value(gpio, 1);
>  	mdelay(50);
> =20
> -	gpiod_set_value(gpio, 1);
> +	gpiod_set_value(gpio, 0);

[Severity: Medium]
Should these calls use gpiod_set_value_cansleep() instead of
gpiod_set_value()?

Now that dev->reset_gpio can come from device tree, it may be backed by a
sleeping GPIO controller such as an I2C or SPI expander.  Calling
gpiod_set_value() on a sleeping chip triggers WARN_ON(desc->gdev->can_sleep)
in gpiolib, while b53_switch_reset_gpio() already runs in sleepable context
via b53_setup() -> b53_reset_switch() -> b53_switch_reset().

[ ... ]

> diff --git a/drivers/net/dsa/b53/b53_priv.h b/drivers/net/dsa/b53/b53_pri=
v.h
> index df00a5ae46c9d..c407f1ce5f878 100644
> --- a/drivers/net/dsa/b53/b53_priv.h
> +++ b/drivers/net/dsa/b53/b53_priv.h

[ ... ]

> @@ -495,12 +496,15 @@ static inline struct gpio_desc *b53_switch_get_rese=
t_gpio(struct b53_device *dev

[ ... ]

>  #else
>  static inline struct gpio_desc *b53_switch_get_reset_gpio(struct b53_dev=
ice *dev)
>  {
> -	return ERR_PTR(-ENODEV);
> +	return devm_gpiod_get_optional(dev->dev, "reset", GPIOD_OUT_LOW);

[Severity: Medium]
Is b53_switch_get_reset_gpio() called too late for switches held in reset at
probe time?

b53_switch_init() only requests reset-gpios at the end, after earlier probe
paths have already read switch registers.  b53_mdio_probe() reads the PHY ID
registers and aborts with -ENODEV before b53_switch_register(), and
b53_switch_register() runs b53_switch_detect() before b53_switch_init().

On a board where reset is asserted at probe time, probing fails with -ENODEV
or -EINVAL (or misdetects an SPI switch returning 0x00 as BCM5365_DEVICE_ID=
),
and a deferred GPIO controller fails permanently instead of returning
-EPROBE_DEFER.  Deasserting via GPIOD_OUT_LOW also leaves no settle delay.

[Severity: Medium]
Does b53_switch_init() silently discard non-EPROBE_DEFER errors from
devm_gpiod_get_optional()?

drivers/net/dsa/b53/b53_common.c:b53_switch_init() {
	...
	dev->reset_gpio =3D b53_switch_get_reset_gpio(dev);

	if (PTR_ERR(dev->reset_gpio) =3D=3D -EPROBE_DEFER)
		return -EPROBE_DEFER;

	return 0;
}

Unlike the previous ERR_PTR(-ENODEV) stub, devm_gpiod_get_optional() returns
NULL when absent and an ERR_PTR only on real failures such as -EBUSY or
-EINVAL.  Ignoring those leaves an error pointer in dev->reset_gpio, causing
b53_switch_reset_gpio() to skip the reset silently.

Returning NULL instead of ERR_PTR(-EINVAL) in the CONFIG_BCM47XX branch when
!gpio_is_valid(gpio) would let b53_switch_init() propagate all IS_ERR()
returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207221352.6439=
6-1-wafgo01@gmail.com?part=3D2
