Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924279;
	b=3mZdzaFQ+GeEh3rKOU/iRaNBOHGfATWVXJl567f7iVWAouTzSKs2wvXhuOMdaugLVe+N
	 ZtCmRB9qQCc409vPrPESbjnsOgKibi8Pm2DYaEJcEpqPnDTRR5WKzXvFyQooEa5UfU7lu
	 KwL2J4rYi1KEjAe5p4wvRzMQ+fJUgFS9jrUBn6VixDvSgmvMsFkSLafoQTUJQgu2w6EAT
	 J8oKbSjkUQPL4R1B9MHKOdfnnVp7HDacw+/EZA0mMYut0IbtOv6Ypz4aVK6ubqqT6Uk3m
	 KKubr9nXnxv7f74HNwQoZp6U1sn/MrwqUdVe3l+XKER/lyHFp6S4JX2HfK0tON1cdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924279;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xK/xRyuBasvAVdtqlH/YlcOx+ReH3AwS8HRzFzQcqa0=;
	b=WSjW32nJWp3YzEScTRxD9BWblQ4muiFEE3rI02ZZLvC72Dk+f3Hi21lJs6qpRnsymWjF
	 Sjtanh0DBm90TzqtDwYDphcL+yuP2icpj+J5g3dUZJTWLbslqx37Va2Laqjsj3ZC6sLKn
	 9J8BdBlEzLgOAVUqGEW0p5hJg7eWGB5bQItzPylrxbFE/K4X7BxfYOWuIl3k4pHpJrvoi
	 0IupFHFQP6amAAdbslpNsLCGTo+2J0ejcIoaGveWCAJ+yesHq74qPWLWi1HsWR6VzS4Oy
	 kdTlH+3DpGY76N846YRAYWnGmRtzyFklQkoXzxtr9dUpWB+h9S/KnVYRWUxvaVJqroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7tpAYA7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55432606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 17:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7tpAYA7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70EA41F0092B;
	Thu, 10 Dec 2026 17:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924278;
	bh=xK/xRyuBasvAVdtqlH/YlcOx+ReH3AwS8HRzFzQcqa0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l7tpAYA7P26BVekPWDchnSRbEUqlmAsORR8OWRK7KUCCkbLB2HBIc+ubcN/QXlxkV
	 KqkXl28zs2PTavU2zbB1RiN1sQtw2e0eGy2g9zbJXRlqX8bjft+rI8+uf+gDoz2ZWo
	 EhhxLthVgnWAX88StfR5e6crW5LtxqER9AYvIUg+AzIPJkeS9svHU4zbOaM24PFoEC
	 MpaKBXgz9B/Zl6P5Hc2DmQM+lKPc7MRi7zZOXE2VlM4mpzB5mkCc+ZXzwGVpXjyfg8
	 x4ibmTVUgo5Hp1FGnFTVdpK1SPM5FHY/gjrR7Baefoor3E8i4Tfb0APkK+mFlB1Ier
	 Ceg8pGR0dS28w==
Message-ID: <sashiko-outbox-261761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] reset: add Synaptics SL2610 reset controller
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jisheng Zhang" <jszhang@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210170432.7850-3-jszhang@kernel.org>
References: <20261210170432.7850-1-jszhang@kernel.org>
 <20261210170432.7850-3-jszhang@kernel.org>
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
Date: Thu, 10 Dec 2026 17:37:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] reset: sl2610: missing MFD_SYSCON dependency in Kconfig
- [Medium] reset: sl2610_reset_assert() returns -ENOTSUPP on shared
  pulse lines
--

commit e864b997cf364fc76de7feee39a6e04071f71b43
Author: Jisheng Zhang <jszhang@kernel.org>

reset: add Synaptics SL2610 reset controller support

This commit adds the reset controller driver for Synaptics SL2610 SoC
and MCU system controllers, supporting both pulse and sticky reset lines
through the parent syscon regmap.

> diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
> index 23ab18cee1527..f1bb18f663c23 100644
> --- a/drivers/reset/Kconfig
> +++ b/drivers/reset/Kconfig
> @@ -371,6 +371,18 @@ config RESET_SUNXI
>  	help
>  	  This enables the reset driver for Allwinner SoCs.
> =20
> +config RESET_SL2610
> +	tristate "Synaptics SL2610 Reset Driver"
> +	depends on ARCH_BERLIN || COMPILE_TEST
> +	depends on OF && HAS_IOMEM

[Severity: Medium]
Should RESET_SL2610 select MFD_SYSCON?

sl2610_reset_probe() unconditionally calls syscon_node_to_regmap(), and on
arm64 ARCH_BERLIN does not select MFD_SYSCON or REGMAP.  When
CONFIG_MFD_SYSCON is disabled, syscon_node_to_regmap() compiles to a stub
returning -ENOTSUPP, so the driver builds cleanly but every probe fails.

[ ... ]

> diff --git a/drivers/reset/reset-sl2610.c b/drivers/reset/reset-sl2610.c
> new file mode 100644
> index 0000000000000..c5b65a176d5b8
> --- /dev/null
> +++ b/drivers/reset/reset-sl2610.c

[ ... ]

> +static int sl2610_reset_assert(struct reset_controller_dev *rcdev,
> +			       unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv =3D to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg =3D &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return -ENOTSUPP;
> +
> +	return regmap_clear_bits(priv->regmap, cfg->reg, cfg->bit);
> +}
> +
> +static int sl2610_reset_deassert(struct reset_controller_dev *rcdev,
> +				 unsigned long id)
> +{
> +	struct sl2610_reset_priv *priv =3D to_sl2610_reset_priv(rcdev);
> +	const struct sl2610_reset_cfg *cfg =3D &priv->cfgs[id];
> +
> +	if (!cfg->sticky)
> +		return 0;
> +
> +	return regmap_set_bits(priv->regmap, cfg->reg, cfg->bit);
> +}

[Severity: Medium]
Does returning -ENOTSUPP from sl2610_reset_assert() break shared-reset
consumers on non-sticky pulse lines?

For non-sticky lines, sl2610_reset_deassert() returns 0, so a shared-reset
consumer such as dw_wdt on RST_SOC_APBWDT succeeds in probe with
deassert_count at 1.  In __reset_control_assert(), the reset core only
treats a NULL ops->assert pointer as a no-op for shared resets:

drivers/reset/core.c:__reset_control_assert() {
    ...
	if (atomic_dec_return(&rstc->deassert_count) !=3D 0)
		return 0;

	if (!rcdev->ops->assert)
		return 0;
    ...
	return rcdev->ops->assert(rcdev, rstc->id);
}

Because sl2610_reset_ops.assert is non-NULL, dw_wdt_suspend() calling
reset_control_assert() decrements deassert_count to 0 and fails with
-ENOTSUPP without rolling back the count.  A later suspend retry or
unbind then hits WARN_ON(atomic_read(&rstc->deassert_count) =3D=3D 0).

Splitting pulse and sticky lines into separate reset controllers so pulse
lines leave .assert NULL would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170432.7850=
-1-jszhang@kernel.org?part=3D2
