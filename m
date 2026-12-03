Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313032;
	b=sN8ZF2fC9KW7ywaGLr7fCsGJyLRBAvsVXsBtqvO/uRYmZhF3Ay48gIhHtw9B85P5e+Sd
	 cRcShptE29um7dmGS9QDhf2w7klIvKkMI7GV9/J+o3TKcZF9kt46mYOvBcfauh/L9BGhD
	 sVAHhEo+vDfq7sG5VPW6vkem5Pg9+HUiJ68cilbbCwUhV1wWJumCgkpmzkTzoXTmEq5en
	 OHPgEqndj0ryTLrkFOO7Ywcf/Agvvnc7j8HbhNapR1MB9iSt5J1GUmD0eV0RJUrtdONDt
	 7MmbQyNJMluSdnFpdfie0K5j+9aI2Zg4pPCIk5CI8RpCCfdIf59/3xQ2CqJz/kKDZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1oUl/D/PsXarOq8tQ9oTXL5IUqKCnOn1EUo+aG5ij1o=;
	b=vFMM61NsMd1nv7r/tuW7HfFkzLlfezze014i+wJOaomiHzMEu7XV2kpVJqOgg3ZfrsLe
	 DYRMuaW1CblGm28mWLJV7ei1RlTt+tlYoiphxXyMe0ytaZpnpA4tuBpZ2ukKSqTOwP6GL
	 uJHnSzwW54cv/sfRUYDPKDJ75RRaDTinbcgZnrpOEMs56s8bY8n+hP6qFkgbswpzuckkS
	 hphRTb1yvMWVVtWAJdZsUcU3W/Bh/z5OsGbvb0xvJ7cvfiCKaF3f5uJNwGxCr1yovzu5y
	 0ID6Cx/g8w/QnH8lrSd5eAWJh04tdiWsGSMTY1UDLFdtPNt9iVHRn+krrTiT/FqjGkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEe3FWFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A36A606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEe3FWFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9D211F00893;
	Thu,  3 Dec 2026 15:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796313032;
	bh=1oUl/D/PsXarOq8tQ9oTXL5IUqKCnOn1EUo+aG5ij1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YEe3FWFz6Y8LDs4QTcjjy5+GJC4U59jCDJOnCJgFAA+jROzsCztX4o3fN7+mTSuSR
	 CwhOusu6qBK2sjzQhAxtF9dQDOTfayOCWupl6Kr5uv/SAvKJfNj4Kvoa6WGN4nFw35
	 x/5Sp6++l6wE3ZQQ4ehfzBpI159Fe7K1Anz7DGVlEoBbFfXbb7YAOwwt5QV4fIAvKi
	 vUf+w5aLHqqm/GWJKMHezeWmgrjKeO1iQrvTtIe9HTwZzCKlEbpZg/6kKrIFwlYwvu
	 BkL5G70vxdUrcyelWiTQEc0TU0Y3t0b33J4gQxalDdMLIlKyXmew/w1bbn/QOoKnBS
	 2Nm2znD3PNN8A==
Message-ID: <sashiko-outbox-248148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 2/4] arm: novatek: Add NT9856x SoC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evan Zane" <evan.zean@fastmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <ed7f315745d79e3f223fb8a62c8babb0d2ba9e3d.1796311961.git.evan.zean@fastmail.com>
References: <cover.1796311961.git.evan.zean@fastmail.com>
 <ed7f315745d79e3f223fb8a62c8babb0d2ba9e3d.1796311961.git.evan.zean@fastmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:50:31 +0000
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
- [Low] ARM: novatek: add Kconfig-only mach-novatek instead of
  Kconfig.platforms
--

commit ba7769f3cbe176b484891f4ef714978151bd6f59
Author: Evan Zane <evan.zean@fastmail.com>

arm: novatek: Add NT9856x SoC support

This commit adds the ARCH_NOVATEK and MACH_NT9856X Kconfig options for
Novatek NT98560, NT98562, and NT98566 ARMv7 SoCs under a new
arch/arm/mach-novatek/ directory and registers the file in MAINTAINERS.

[ ... ]

> diff --git a/arch/arm/mach-novatek/Kconfig b/arch/arm/mach-novatek/Kconfig
> new file mode 100644
> index 0000000000000..0e0f2f9ad3c54
> --- /dev/null
> +++ b/arch/arm/mach-novatek/Kconfig
> @@ -0,0 +1,21 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +menuconfig ARCH_NOVATEK
> +	bool "Novatek SoC support"
> +	depends on ARCH_MULTI_V7
> +	help
> +	  Support for Novatek ARMv7 SoCs.
> +
> +if ARCH_NOVATEK
> +
> +config MACH_NT9856X
> +	bool "Novatek NT9856x SoC support"
> +	default ARCH_NOVATEK
> +	select ARM_GIC
> +	select ARM_GLOBAL_TIMER
> +	select CACHE_L2X0
> +	select PM_GENERIC_DOMAINS if PM
> +	help
> +	  Support for the Novatek NT98560, NT98562 and NT98566 SoCs.
> +
> +endif

[Severity: Low]
Should ARCH_NOVATEK and MACH_NT9856X be placed in arch/arm/Kconfig.platforms
instead of creating a new arch/arm/mach-novatek/ directory?

This platform has no machine-specific C code or Makefile.  Since commit
20e3ab9ecb37 ("ARM: Kconfig: move platform selection into its own Kconfig
file"), DT-only ARM platforms are consolidated in arch/arm/Kconfig.platform=
s,
which already hosts menuconfig/if blocks like ARCH_MOXART and ARCH_SUNPLUS.

Moving ARCH_NOVATEK between ARCH_MOXART and ARCH_NSPIRE in
arch/arm/Kconfig.platforms avoids a Kconfig-only mach-* directory, an extra
source line in arch/arm/Kconfig, and a single-file entry in MAINTAINERS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796311961.gi=
t.evan.zean@fastmail.com?part=3D2
