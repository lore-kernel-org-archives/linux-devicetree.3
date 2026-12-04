Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396809;
	b=H7sM8dFI5JRuk5n/4rI8HnfNSd/Z10CMpmD/s0IUoO6S+aCw3+Lp+/EsQR/mOBeUC2nl
	 AeCObZEB29Eq2ohXe7joPeQdeS7qszfYXypp0AnodL1wsc7X2fOI6VB3/8pFTCQEA0/KL
	 OABjNcYJcFtAWCeu4noh7YmtHmyDbc6jVvrNy0md/KNd9TpBQt+mkvajyCZuJBgTpo7Nd
	 VpHx4la6VLxGEv6C4DR5ZKTi/vzuZAt/1WJPWuWEk2DdNCDvaDrA5gisKe4ibO3oR0uSt
	 m/J+EJDv8cvwWq0jI3LjsnpD9zlbDdHJ77lXAad67SvpS5WRqeBl+qF5UqTFfWGq5iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ln284EjEM8iz5/4AkqmUwsfVkQ5ugmyizsDOUcgWG4o=;
	b=AY4O5Y/728lNFVIzyIlUES7gpGs2v1ZBvZAnLmKUryooYCX+jRw9+GBw3LSi/X79UCUb
	 xAIkLdpZh/LTv2IlE8bYRIDdWUkwmB2NbduI/+0tuuDOctdxjp/MLFNqZZQASv0xOZzb9
	 dcbl9AIp3RW7Bjtcu/KngqUqkO/kWN0gj745VXy6n/9MILW7HNZw1/ON3jluHIxpQB0bx
	 nCWyG1kZ56aBR7S21rPsi1hDPD5+M4ItttKnRHDxag4BNRb6v60upXIqhLlw/08JmBvAT
	 gQalRBsDUoArP+/q0ltjb/XeuT5USSzAqN8Se3O/eXj/naHno8lZVJxYc5iAyASCkCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsIKlrvy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D76A606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsIKlrvy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB491F000C2;
	Fri,  4 Dec 2026 15:06:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796396808;
	bh=ln284EjEM8iz5/4AkqmUwsfVkQ5ugmyizsDOUcgWG4o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lsIKlrvyZ16jCJX4y5Ie57S7yACTsUlPGehH0LRe83V8I8KPeEEZBWVWTMs6gwEJn
	 ZoWweNqqTAcgLHbCIpWcRm/4CV0WT02pCi7TELGU0jw1FIK47c95rlOpm0tJW45i1k
	 5hDLrbq3+bQm2UBgrieYpRCL0aChnDZ7owjGyPJxebA1jeMj/u43QObpDaKAjlfC2X
	 gyXzctHKXXEWndjINAYwche34CIPUT//sAP+9YJaCeUgfsEvNj1unEeMHAg0VMFB3u
	 jZTm9bwNbV5y5F3ds+ObmFTytAQhWu1GU86TUCdFQ+zWhoxoj9jc1pgdO3aWD3D/bo
	 58rfXQ8BweF0g==
Message-ID: <sashiko-outbox-250060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 5/5] drm/cix: add the Sky1 DisplayPort platform glue
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luo Liu" <Luo.Liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204131053.351956-6-Luo.Liu@cixtech.com>
References: <20261204131053.351956-1-Luo.Liu@cixtech.com>
 <20261204131053.351956-6-Luo.Liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:06:48 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/cix: bridge glue placed in top-level drm/cix/ instead of
  drm/bridge/
--

commit b98a65a444b1910d30b25da63d91eb6747c906fe
Author: Luo Liu <Luo.Liu@cixtech.com>

drm/cix: add the Sky1 DisplayPort platform glue

This commit adds the Sky1 DisplayPort platform glue driver under
drivers/gpu/drm/cix/dptx/ to map the RCSU video adapter registers,
configure pixel format and pixels-per-clock settings, and bind the
shared Trilinear DPTX bridge driver.

> diff --git a/drivers/gpu/drm/Kconfig b/drivers/gpu/drm/Kconfig
> index 61111d50b1c65..a1808db8b9c8a 100644
> --- a/drivers/gpu/drm/Kconfig
> +++ b/drivers/gpu/drm/Kconfig
> @@ -311,6 +311,7 @@ source "drivers/gpu/drm/aspeed/Kconfig"
>  source "drivers/gpu/drm/ast/Kconfig"
>  source "drivers/gpu/drm/atmel-hlcdc/Kconfig"
>  source "drivers/gpu/drm/bridge/Kconfig"
> +source "drivers/gpu/drm/cix/Kconfig"
>  source "drivers/gpu/drm/etnaviv/Kconfig"
>  source "drivers/gpu/drm/exynos/Kconfig"
>  source "drivers/gpu/drm/fsl-dcu/Kconfig"
> diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
> index 2c6bc093a923a..6ed7456bb993a 100644
> --- a/drivers/gpu/drm/Makefile
> +++ b/drivers/gpu/drm/Makefile
> @@ -169,6 +169,7 @@ obj-y			+=3D tests/
>  obj-$(CONFIG_DRM_MIPI_DBI) +=3D drm_mipi_dbi.o
>  obj-$(CONFIG_DRM_MIPI_DSI) +=3D drm_mipi_dsi.o
>  obj-y			+=3D arm/
> +obj-y			+=3D cix/
>  obj-y			+=3D clients/
>  obj-y			+=3D display/
>  obj-$(CONFIG_DRM_TTM)	+=3D ttm/

[Severity: Low]
Should this platform glue live under drivers/gpu/drm/bridge/trilinear/
(or drivers/gpu/drm/bridge/) instead of adding a new top-level
drivers/gpu/drm/cix/ directory?

cix_dptx.c only maps Sky1 RCSU registers and calls trilinear_dptx_probe()
with no drm_driver of its own.  Other standalone SoC bridge glue drivers
(such as th1520-dw-hdmi.c and cdns-mhdp8546-j721e.c) live under
drivers/gpu/drm/bridge/ and appear in the Display Interface Bridges menu.

Placing it there would avoid the four extra Kconfig/Makefile files under
drivers/gpu/drm/cix/ and the unconditional obj-y +=3D cix/ entry.  Earlier
v10 discussion mentioned sourcing the Kconfig from the bridge menu, but
this revision still sources drivers/gpu/drm/cix/Kconfig at the top level.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204131053.3519=
56-1-Luo.Liu@cixtech.com?part=3D5
