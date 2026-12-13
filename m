Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797162732;
	b=kVDOfyrUWQtNUPK6/yMWUg56WbCXex3+P6X3tF37eURfQRNY6teViD/K2VXh1IH7vGbo
	 +/Mf8n92s/zLzH4MiRP+qzkLsxRmRh2QtUPAVTWjTyX6cKnW6mF0P3g0A14svbELyDrWK
	 8zt2d6GJkx/cqs3WLX3YK33R9RF8qUxwL5ltZftdm/JMzAj9Nr010gplf8D0SK1ewUazI
	 U2Meix14/hoUvyAmSuXXBA/bEfAkSrVoGWerbHgvk9owOdQbgCsNPY8kyhnDXPWacyl+i
	 uftmA6rvhdUb2lCmH0EEbCDKGE8Ulwxkshp6Ny6bzo4aQptPHeYyXE21yGnMBoIrcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ij9DF/m083rcnEMosNB0WglLgGUW3dLFtBcBCL1y2CE=;
	b=iAO99tHah5XN8pWd4r+kp0OfVJdacToVmNau20cKrDSnhsk4FmGvbK7AuvrlbjWVdJAo
	 Ydhdda/ydLgi5pXidAjKZJZu9DFs8fSeKD8elHbyDfalmhPu6r72SV9Rg2/MXjSn9VEHO
	 YtEB/ZLvAeU/PHtIYpTbs4tIPbaWozkKKLijba5m9GGJtTOd/6BSBgNvFseRhpi/KMGuI
	 5xndcewM0YG8gUvv2IMrpNugP/DbyCUH2MbbiXq/o/MN5Y+6lyG51IxtqfIKH5XiPmCl3
	 Btgz/Ok5wjCaFYIrG9TegaE9MRfikY+B4uHBVmrpnPodRFaIUT/pbjpk/+yf9uuGUvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TA8zy/v/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5089606A331
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TA8zy/v/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FE6F1F01562;
	Sun, 13 Dec 2026 11:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162732;
	bh=ij9DF/m083rcnEMosNB0WglLgGUW3dLFtBcBCL1y2CE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TA8zy/v/s/qaXaZgY822cdbHCxxPBCePwS8rSnXIylpzD5d7W7dUAfReUOjTJRhhx
	 aB933ZJC6nDVsL0Qejz1JzkEdq2lZB1DoJnAgGMMf/nxjo3QxdfrKxbZ8IoGdilI+b
	 mrbv2pHCO9/a19DCpXi1mEA8JvjJLtHIYLO+I48RjtT9D4YuKctcvC0zmO8+rZpynl
	 W4sr7w14LdHs7dViSo0SEfIVrJNGke3degR+xVTK/TvD0cqy6lInrNZ8Yw/DMa0Az6
	 iWB337VSDvB/Y/zmeadKh50ToqQrHwOpJx1N3fvhOAqoimabD9Gn7aCoUly6ooH419
	 nJ9PbXDTQGuKw==
Message-ID: <sashiko-outbox-266744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 25/25] wifi: brcmax: add Kconfig, Makefile and
 MAINTAINERS entry
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213113411.2139181-26-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
 <20261213113411.2139181-26-wafgo01@gmail.com>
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
Date: Sun, 13 Dec 2026 11:52:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] wifi: brcmax: 32-bit link failure from 64-bit modulo in
  brcmax_tone_load()
- [Medium] wifi: brcmax: Kconfig BRCMAX does not select or depend on
  BCMA_HOST_SOC
--

commit f286209718a4392e3e84a72651d2dc9e4d22d029
Author: Wadim Mueller <wafgo01@gmail.com>

wifi: brcmax: add Kconfig, Makefile and MAINTAINERS entry

This commit wires the brcmax driver into Kconfig and the kernel build
system and adds a MAINTAINERS entry for it.

> diff --git a/drivers/net/wireless/broadcom/brcm80211/Kconfig b/drivers/ne=
t/wireless/broadcom/brcm80211/Kconfig
> index 19d0c003f6262..64b275d52a3cb 100644
> --- a/drivers/net/wireless/broadcom/brcm80211/Kconfig
> +++ b/drivers/net/wireless/broadcom/brcm80211/Kconfig
> @@ -22,6 +22,20 @@ config BRCMSMAC_LEDS
>  	  BCMA_DRIVER_GPIO driver, and it only works if LED support
>  	  is enabled and reachable from the driver module.
> =20
> +config BRCMAX
> +	tristate "Broadcom BCM47622 802.11ax SoftMAC WLAN driver"
> +	depends on MAC80211
> +	depends on BCMA_POSSIBLE
> +	depends on ARCH_BCMBCA || COMPILE_TEST
> +	select BCMA
> +	select CORDIC
> +	select FW_LOADER

[Severity: Medium]
Should BRCMAX also select (or depend on) BCMA_HOST_SOC?

BCMA_HOST_SOC defaults to n and is not selected by ARCH_BCMBCA.  Without
it, bcma_host_soc_driver is not built or registered, so the
brcm,bcm47622-wlan-axi DT nodes are never bound and brcmax_probe() is
never called on BCM47622 hardware.  Because BCMA_POSSIBLE already
depends on HAS_IOMEM, selecting BCMA_HOST_SOC here is safe.

[ ... ]

> diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile b/dr=
ivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
> new file mode 100644
> index 0000000000000..34620ca2b0d69
> --- /dev/null
> +++ b/drivers/net/wireless/broadcom/brcm80211/brcmax/Makefile
> @@ -0,0 +1,6 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_BRCMAX) +=3D brcmax.o
> +brcmax-y :=3D bmc.o cal.o core.o dma.o iqcal.o mac.o mac80211.o noise.o \
> +	     phy.o phy_ac.o radio20704.o seq.o shm.o sts.o tx.o ucode.o \
> +	     beacon.o key.o rate.o tpc.o
> +brcmax-$(CONFIG_DEBUG_FS) +=3D debugfs.o

[Severity: High]
Does adding iqcal.o to the build fail to link on 32-bit architectures,
including the 32-bit ARM BCM47622 target?

drivers/net/wireless/broadcom/brcm80211/brcmax/iqcal.c:brcmax_tone_load() {
    ...
	for (i =3D 0; i < n; i++) {
		s64 deg =3D div_s64((s64)360 * freq_khz * i,
				  BRCMAX_TONE_FS * 1000);
		struct cordic_iq iq =3D cordic_calc_iq(deg % 360);
    ...
}

On 32-bit builds, div_s64() calls the extern div_s64_rem(), so deg % 360
performs a 64-bit signed modulo by a non-power-of-two constant and emits
an undefined reference to __aeabi_ldivmod on ARM (or __moddi3 on other
32-bit targets).  Narrowing deg to s32 before the modulo, or using
div_s64_rem() with divisor 360, avoids the 64-bit modulo.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213113411.2139=
181-1-wafgo01@gmail.com?part=3D25
