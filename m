Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628029;
	b=xHdfy5EOgE5pZFipVFzLXUbRC2Iut5IGFDa1+YH0MaS1e6Qz7wMKht7Z9RcE2VO8fGKn
	 L5ZOXtfWrs1QzZlQOswnba028ZbQqZa51e515seirQOrpITL9C6RY9yFi6LYFkLgZUULC
	 YENbYIzOmPP/g02ONIg5TW5z+JBKQTpfgPf9qP3eep0xR0R5/UH/Ya8UYp7yypYMw4t55
	 Z1LIH7Z4cqh4+uy+vmmimn+yLGTpXKFW/UXUFULLfI5NS9pxSA9RX2t2AbHaVq68RMstn
	 kP8ORUVzWNt4dOFTWSJQDRvJyRqdHV7JnISsAEZV+sGx+qWPEvIuPLaVL4pVikMDPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628029;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NrLziCfgZ5SqCrEvi0RhkmV3arNTiV6+7hDFAu2pvMY=;
	b=glzflRAdWKoMbHxbnDxXuZ4SecTFIeJzeyR0+ZlBWZI4B5rRwjyV0owVdb1cMqdrjfhB
	 nx47t6wjF0oit/A9n5mivEZRk9GtzkeCrHKXuXHG4kzk3B4L5exFdUQEUbkKFXgj8YtF7
	 fHlD8wCcC5nR2rO5nb4Fp2GlAxJ/JT13wxnOpf5VUkwiY3EhT2EZTyow0w4epcFcJdfj3
	 fDAW0yD09/aEs6mPTlmPdicwqmGC/1n+OIfMeD/qmPvd4pHdWRxWyLOAx4jdx0XoKKTcn
	 i0pQCpT1xzm1VwSgkVSugQvCBjRQKY8gitmWrZGn/SqmOx5hiWI2F+PMPJkoc3MXAfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ba/XHCCt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC9B606A686
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ba/XHCCt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36F071F000DA;
	Wed, 30 Dec 2026 10:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628029;
	bh=NrLziCfgZ5SqCrEvi0RhkmV3arNTiV6+7hDFAu2pvMY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ba/XHCCtMaA/doQ59PE3YCblmmDgVqj36PkA3tKYVM2/pQ9CUas5gp+1XOkYW1ELb
	 Zv5HcdIP87bOzFzQi94xV8JfiOPRbtcG/EplUrt2kB/ITyj1/EGtMBSdsmR8XKDz/x
	 LfUARdytDz/vn0nAE3EErdtaxIT1VUUhZ/215b1Bz08VhylxC3proD0ETCN19tX8W0
	 3N4HscrynZ2hOiwcluUt1jZOf3CIq3e9RdS2TGy+/PbnGFKYtocwclCzoOTtCAlQwA
	 8AoZks1cV5CMSPZXzXSsxxyRONmhWxq5+mSx66n1FSGUpF6gPw1j0isB9p6dcw0cOC
	 hQm05Y7gVVIOQ==
Message-ID: <sashiko-outbox-292720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-gs101-pd-v10-6-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
 <20261230-gs101-pd-v10-6-634993bf6c3e@linaro.org>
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
Date: Wed, 30 Dec 2026 10:53:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] pmdomain: samsung: select MFD_SYSCON without HAS_IOMEM
  dependency
--

commit af91d4900a299dc6cf557c2351d85c93a8c90fa9
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

pmdomain: samsung: allow obtaining regmap from parent PMU

This commit adds a use_parent_regmap flag to the Exynos PM domain match
data so the driver can obtain a regmap from the parent PMU syscon node
instead of mapping MMIO directly, and selects MFD_SYSCON in Kconfig.

> diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/=
Kconfig
> index f7f21953ccae7..fa22b1d8d5e0d 100644
> --- a/drivers/pmdomain/samsung/Kconfig
> +++ b/drivers/pmdomain/samsung/Kconfig
> @@ -4,6 +4,7 @@ if SOC_SAMSUNG
>  config EXYNOS_PM_DOMAINS
>  	bool "Exynos PM domains" if COMPILE_TEST
>  	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
> +	select MFD_SYSCON

[Severity: Low]
Can selecting MFD_SYSCON here cause an unmet direct dependency on HAS_IOMEM?

MFD_SYSCON is under "if HAS_IOMEM" in drivers/mfd/Kconfig, while neither
SOC_SAMSUNG nor EXYNOS_PM_DOMAINS depends on HAS_IOMEM.  On ARCH=3Dum with
NO_IOMEM=3Dy and COMPILE_TEST=3Dy, this triggers an unmet dependency warning
(breaking KCONFIG_WERROR=3Dy builds) and lacks devm_ioremap() support.

Adding "depends on HAS_IOMEM" to EXYNOS_PM_DOMAINS would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-gs101-pd-v=
10-0-634993bf6c3e@linaro.org?part=3D6
