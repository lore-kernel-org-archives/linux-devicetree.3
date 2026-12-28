Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458198;
	b=M4ENr+nzKmTvB1Ks2VmB8cfMOr0isB0l3m0eYDskESqJNgkoKVjfBHumxdeI7n0FQvyo
	 C+QuJM414c+abNJbK/ufkiTdk4CB/xXbxVj/MaAshhE20Id3Yx4HT5X3pOt/pFWWS961h
	 UHQZfFLJBKLHnpcXWncQOhEJz+cTWpYil88vxLJtC/w84bLruIEu77WZ93lHAVrxVoGbm
	 BPsEpJcgF1axn3ajcFZu1TcZwVAOKq8mEaF8sPr7GiGJwoU0wPWbK8GWDuiUtE+2a8jje
	 32IWUIHPf0GZASGGgp4NySaKgbkdXrWeXvzC1p5/T03gCGS9qniomYwdLZ2EHKhHbVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NrndLnWgB4h0S6ce3xYe8YXf5VUwNYGU14Um5qKaNnE=;
	b=geJSd7td8BQyv8xJUafE4AcIkaAaeFqn4p5GIXae5RKIPhW3nma0nc0WjxjnQeWjjgEc
	 mvgnAAQRoVddoYNlEiN0zfUVxNgV0SROw0FNEuS8hut+uPnRbvnOy0RswnDBf02QOKlHm
	 9m7+9EFQAt7d04zdGAT2Gt7LXAdto67Dd6AEWSmmXFD7NoRKlGRx1fsfSt4b5w5Wt7mSd
	 yLHqQwo7xAzlJVoVUCnlG2eAiPaVLd97DJy7p9anSLWxDRPFudlpHgTZT+VtDpQUIHT9J
	 CxxVeUOmpl14B7TX6KqwXs1+xYyyqcRHRqzYK9IMCm2MorO8w0YzycI/lr8O3qh6n1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvTq3bYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05501606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 11:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvTq3bYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690551F000DB;
	Mon, 28 Dec 2026 11:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458197;
	bh=NrndLnWgB4h0S6ce3xYe8YXf5VUwNYGU14Um5qKaNnE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FvTq3bYexHQ6KTiXqXr8Ncr3Wmg0Qbw4KJgRDwFh/x/XyA0MZ4J2+/IIUJXIxy+ug
	 Mr1geQBv5tHmZwTSRpvW317HH5CMpVI3wJJVNPQjN7rJXBzOyEV+yYY0OWgGIH1mln
	 PB0+anu0Upw0aeyrln0eF1R5aXOvcxFTIfWbHX/vQRrABJUjOc/MQ3qyaSEPKM70I6
	 bTn7NIvgV5gJq2CWjGlA380AomiUDP+rxXKTDpKJkbrDA8khS5o34+sYRW/hWl4map
	 VtvicZlU6epGsFX8Maq3egCEnDq1nknJQUZ4Irs3y0fCj4QfUE7rzR7R0lrHcFlrRI
	 E7LNytQuNQGXA==
Message-ID: <sashiko-outbox-290328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 09/11] ARM: OMAP2+: enable shared gpios
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-9-d33db8c0c0b5@kemnade.info>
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
Date: Mon, 28 Dec 2026 11:43:17 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ARM: OMAP2+: HAVE_SHARED_GPIOS breaks Exynos regulator fwnode
  GPIO lookups
- [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS triggers can_sleep WARN_ON in
  tlv320aic3x
- [Medium] ARM: OMAP2+: HAVE_SHARED_GPIOS defers shared-GPIO consumers
  without proxy
--

commit 62b3746a5f8fad842636c0a7bbc81b9f2a70b24a
Author: Andreas Kemnade <andreas@kemnade.info>

ARM: OMAP2+: enable shared gpios

This commit selects HAVE_SHARED_GPIOS for ARCH_OMAP4 so that OMAP4
platforms can use the shared GPIO infrastructure for a shared reset pin.

> diff --git a/arch/arm/mach-omap2/Kconfig b/arch/arm/mach-omap2/Kconfig
> index 79f8afe3a6bfa..c137e5e8f9caf 100644
> --- a/arch/arm/mach-omap2/Kconfig
> +++ b/arch/arm/mach-omap2/Kconfig
> @@ -35,6 +35,7 @@ config ARCH_OMAP4
>  	select ARM_GIC
>  	select HAVE_ARM_SCU if SMP
>  	select HAVE_ARM_TWD if SMP
> +	select HAVE_SHARED_GPIOS
>  	select OMAP_INTERCONNECT
>  	select OMAP_INTERCONNECT_BARRIER
>  	select PL310_ERRATA_588369 if CACHE_L2X0

[Severity: High]
Can selecting HAVE_SHARED_GPIOS break Exynos regulator GPIO lookups in
multi_v7_defconfig builds?

Selecting HAVE_SHARED_GPIOS forces CONFIG_GPIO_SHARED=3Dy in
multi_v7_defconfig.  On exynos4412-midas.dtsi, ldo22_reg (eMMC
vmmc-supply) and buck8_reg share <&gpk0 2 GPIO_ACTIVE_HIGH>, which
max77686_of_parse_cb() requests via fwnode_gpiod_get_index().

With CONFIG_GPIO_SHARED=3Dy, gpiochip_setup_shared() sets GPIOD_FLAG_SHARED
on that pin.  fwnode_gpiod_get_index() passes a NULL consumer to
gpiod_find_and_request() -> gpio_shared_add_proxy_lookup(), which returns
-EOPNOTSUPP before the GPIOD_FLAGS_BIT_NONEXCLUSIVE fallback runs.

max77686_of_parse_cb() then silently clears config->ena_gpiod, leaving the
eMMC vmmc-supply regulator without GPIO enable control at boot.

[Severity: Medium]
Will this trigger can_sleep warnings in tlv320aic3x on Nokia N900?

Both omap2plus_defconfig and multi_v7_defconfig enable ARCH_OMAP3
alongside ARCH_OMAP4.  On omap3-n900.dts, tlv320aic3x@18 and
tlv320aic3x@19 share reset-gpios =3D <&gpio2 28 GPIO_ACTIVE_LOW>, which
previously used the non-sleeping gpio-omap chip directly.

With CONFIG_GPIO_SHARED=3Dy, gpiolib-shared routes both codecs through
gpio-shared-proxy, which unconditionally sets gc->can_sleep =3D true.
Calling gpiod_set_value() in aic3x_set_power() will then trigger
WARN_ON(desc->gdev->can_sleep) on every codec power transition.

[Severity: Medium]
What happens to built-in shared-GPIO consumers when
CONFIG_GPIO_SHARED_PROXY is modular or disabled?

Selecting HAVE_SHARED_GPIOS forces CONFIG_GPIO_SHARED=3Dy, while
CONFIG_GPIO_SHARED_PROXY defaults to m and is not set to y in
omap2plus_defconfig or multi_v7_defconfig.  gpiochip_setup_shared() still
reserves every shared GPIO and redirects lookups to proxy devices.

Until gpio-shared-proxy binds, gpio_desc_table_match() returns
-EPROBE_DEFER.  Built-in consumers such as CONFIG_GPIO_PCA953X=3Dy on
am3874-iceboard.dts will defer until userspace loads
gpio-shared-proxy.ko, or never probe if CONFIG_GPIO_SHARED_PROXY=3Dn.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-b2-panel-v=
ia-bridge-v2-0-d33db8c0c0b5@kemnade.info?part=3D9
