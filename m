Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284011;
	b=E8gHTpaYjKiqiG4QOVJ075lDdn3ByHyvpR0e7BYPiFnSN61dZnjbZvBNXWwPUSVb1orv
	 pvq9rtgTRCY6vl7HvOejCDEjX/O60l0DuWl8pm+EKOCROmKXSolL9m2zIOt1//sS3Eq7V
	 82gwPZC4SAnWQ915mbgn48tmdyXfRoWxx/pd7rMbsklbhXwkpa8G/386/KjR984YbEzCL
	 nDGOHj5XTv3rqkAnpaZ+CX7DOpaDYXIEd3SylJgO5djuFP56+l8VUZeCIkvcW9aghD1cV
	 YsslPxM8JntwkTgPWkl29eC83cjeRuW3iFfBsRH792Uzt7fApnqOtDZJ8XF3hPyhMfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284011;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3Tgrlc6rTfNVXOS22+hcihMQZ8Ph9GTH4alZy1G7bE4=;
	b=zO06ImgKWP/ONlbHdzgzWVcO2BOgysEtKRa1ynF+xn9eg6u2XH8cBwqSqYXf8E+E3YKe
	 glf7WCFutZNiuXnR0UBOWs8SGJCIEwa3l2hvqCc7BGWi99xDOr6c/AXoZIuyJl/duIgin
	 vgd+jgrnDVLt5Aq3kORlNjWOS+p3dUecAJRZt1dubyOZ2spUiZ06qBMuzmIiAXwmy2/Ks
	 8LICovtb6g2o2+1LokGhMBnHpiOIY9uSU+4wgCc4yVpaMjkPoQRTxQn6WHkdOfqdRM9Y1
	 u9AMbufkSAPO8F5kza4kOcJnAz4LM1d4rHENS6oyjXhubhGd8/92rQ95Sb/msG2ejfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaqgpHMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB78B606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 07:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iaqgpHMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8501F000C1;
	Thu,  3 Dec 2026 07:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796284011;
	bh=3Tgrlc6rTfNVXOS22+hcihMQZ8Ph9GTH4alZy1G7bE4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iaqgpHMKhQywaRpRaby0kf6Vu09fBHqLjJVpNpTxmQ4ZsQzetls5l2lenhRRZPXBs
	 ua/NTaHI3cvEcFv5eUzfkM60Y6OqK0jdpFCYovdG9u05ps9xrjSduRAsWYuTsxoG9P
	 7Ov9sc7xHLkPS0+LIWIxJhRM3WTqyZt144ywLTm3ZmPgr7aGuFXT3jKWJbxlf0D+1N
	 LiHWUkuV/ieIXRTSKQFS4LlGVv6y6bDju3tlvcxduo7gKgKCw1OX6mjCIJ75HEFK9h
	 3vEwfKGxsjKRNrIgM1LZSoOBJeFgUGzGM79/+c2iMToTJGhI4XNfoj45W+pxGtYRh+
	 ekvgMg4xkJJDg==
Message-ID: <sashiko-outbox-247320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 17/17] wifi: cc33xx: Add Kconfig, Makefile
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramesh Ramalingam" <r-ramalingam@ti.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203070906.1294171-18-r-ramalingam@ti.com>
References: <20261203070906.1294171-1-r-ramalingam@ti.com>
 <20261203070906.1294171-18-r-ramalingam@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 07:46:50 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] wifi: cc33xx: inaccurate Kconfig help text copied from wlcore
- [Low] wifi: cc33xx: missing MAINTAINERS entry leaves new driver
  orphaned
--

commit 11a66065130bacaec541426cb1ff81d467c463be
Author: Michael Nemanov <michael.nemanov@ti.com>

wifi: cc33xx: Add Kconfig, Makefile

This commit adds the Kconfig and Makefile for the cc33xx wireless driver and
wires them into drivers/net/wireless/ti/.

> diff --git a/drivers/net/wireless/ti/Makefile b/drivers/net/wireless/ti/M=
akefile
> index 05ee016594f8c..4356f58b4b989 100644
> --- a/drivers/net/wireless/ti/Makefile
> +++ b/drivers/net/wireless/ti/Makefile
> @@ -3,3 +3,4 @@ obj-$(CONFIG_WLCORE)			+=3D wlcore/
>  obj-$(CONFIG_WL12XX)			+=3D wl12xx/
>  obj-$(CONFIG_WL1251)			+=3D wl1251/
>  obj-$(CONFIG_WL18XX)			+=3D wl18xx/
> +obj-$(CONFIG_CC33XX)			+=3D cc33xx/

[Severity: Low]
Should this series also add a MAINTAINERS entry for cc33xx?

Because MAINTAINERS has no entry for cc33xx, the wildcard
"F: drivers/net/wireless/ti/" under TI WILINK WIRELESS DRIVERS leaves
drivers/net/wireless/ti/cc33xx/ marked Orphan with no maintainer, and
Documentation/devicetree/bindings/net/wireless/ti,cc33xx.yaml uncovered.

Adding a dedicated MAINTAINERS section for cc33xx covering the driver and
devicetree binding, together with an "X: drivers/net/wireless/ti/cc33xx/"
exclusion under TI WILINK WIRELESS DRIVERS, would ensure get_maintainer.pl
routes patches properly.

> diff --git a/drivers/net/wireless/ti/cc33xx/Kconfig b/drivers/net/wireles=
s/ti/cc33xx/Kconfig
> new file mode 100644
> index 0000000000000..3296201ef7c15
> --- /dev/null
> +++ b/drivers/net/wireless/ti/cc33xx/Kconfig
> @@ -0,0 +1,24 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +config CC33XX
> +	tristate "TI CC33XX support"
> +	depends on MAC80211
> +	select FW_LOADER
> +	help
> +	  This module contains the main code for TI CC33XX WLAN chips. It abstr=
acts
> +	  hardware-specific differences among different chipset families.
> +	  Each chipset family needs to implement its own lower-level module
> +	  that will depend on this module for the common code.
> +
> +	  If you choose to build a module, it will be called cc33xx. Say N if
> +	  unsure.

[Severity: Low]
Does this help text accurately describe the cc33xx module architecture?

The text is copied from drivers/net/wireless/ti/wlcore/Kconfig, where wlcore
exports symbols for separate chipset-family modules.  Unlike wlcore, cc33xx
exports no symbols and implements the platform driver directly, relying on
CC33XX_SDIO to instantiate the platform device in sdio_cc33xx_probe().

Users configuring the kernel may enable CONFIG_CC33XX without
CONFIG_CC33XX_SDIO and end up with a driver that cannot bind to hardware.
Rewriting the help text to describe the cc33xx core driver and mention that
CC33XX_SDIO is required would avoid confusion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203070906.1294=
171-1-r-ramalingam@ti.com?part=3D17
