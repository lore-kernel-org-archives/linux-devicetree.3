Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988263;
	b=OkNNykVulyeFryNxIoMQIMB17yOqEHC9CQMEvsoeMxnNdhTN0yvOKIQt7b0IeVX324HF
	 Gx9F/lu0Fl4z/7BnOWwJV+GyQju0Sz644xR1nV8lfF3eVsCBwcso0qvguuggmvgYe0mHt
	 TkhrTYg64pwV9BguVocFLlct++EUlhurGCV1e+QqJlm1zo+60jDxLKpSRv/HedhE5xX8T
	 qhcucFVdQ/UuyyN552BwcSwhzfB4l88az5VD/Rec1vfh5SBPQubTUFNzWPBDv2CHdhIHl
	 R9e1x6o6nIPMiFKkprUF5pBt9Qti4i76x8VlIg4izBy/FmC1fVZnrhbcrT/DLio+OyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JlgOHHzPAHadPtcqCUDThuCR0GZ+UMHWoovt49Sy1LA=;
	b=SfgiRBxIAOW/utRwZraqFf4/jtbK4sK9SMqxpXU5zIApLq3g6QyV13YKF6g5KFDvSiLq
	 PtM7glprevAvubLtic6R0Ho6N18yGGyJJMkFIRAMFC8pVZlwEfsGvaskGdSRwyqhzj4dt
	 vbP1pRGI9QysjVtu5bu6XUFZO08t6v4gZ1jMSZu0g0jhOo1EQDhA9bbHCgnOeCjRyJpBI
	 U0v2+s8x/rRbjKU07s6C/E4LWZOLZ/F521u5H5hc2XTXZhtvIbcEhRWo8OKwTfDukcIn5
	 nsDK+CEcSrYLBtbtljlyMHJCHpFDkhLVaHEWUZhLzTI55GDvSL5ZkyJceIg2umyOwXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNzEayqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C292606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 21:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNzEayqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F92D1F000C1;
	Sun, 29 Nov 2026 21:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795988262;
	bh=JlgOHHzPAHadPtcqCUDThuCR0GZ+UMHWoovt49Sy1LA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNzEayqNqDbsKFO49uptbQWI8eJ5dsFCvmUxeq1/pvyjYtOyhkvlL2IvKg6q/x4Sx
	 ccqnnAApF9Gsp1EY2y3oMeDMCRfulL/Z6QLMQvzQG7/AqrnM36UiYFcSBb8xKymI1U
	 pLPDT4VZB0T9sONAwqFiY0DA1YgcX7YXzUygMtG1TpUqYCilGACJOmU9k+1Ji9wvz3
	 BH6eKHRfRhkSVOeecs9KBHTfStqVbY1ga3SYecHos9oLRCjkG4Vx+AQXjMF0koZ2eV
	 /SupKmPoWEXwa22CbwLS1g6BvZlQ8zC39Fqv3ltLa3viHFa51DjEdBZM6DdU7DD4FI
	 FDa4UinjSceaQ==
Message-ID: <sashiko-outbox-240056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 2/2] powerpc: dts: fsl: Add support for WatchGuard
 Firebox T30
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lefteris Koutrakis" <lefteris.koutrakis@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261129212153.2663628-2-lefteris.koutrakis@gmail.com>
References: <20261129212153.2663628-1-lefteris.koutrakis@gmail.com>
 <20261129212153.2663628-2-lefteris.koutrakis@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 21:37:42 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] powerpc: dts: fsl: usb@23000 left enabled while conflicting
  localbus is active
- [Low] powerpc: dts: fsl: redundant gpio0 properties and misplaced
  Makefile entry
- [Low] powerpc: dts: fsl: invalid m25p,fast-read property on
  everspin,mr25h256 node
--

commit 87e68c655de9f98b735030e9b8a44417840db534
Author: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>

powerpc: dts: fsl: Add support for WatchGuard Firebox T30

This commit adds initial device tree support for the WatchGuard Firebox
T30 board and enables building firebox-t30.dtb under CONFIG_MPC85xx_RDB.

> diff --git a/arch/powerpc/boot/dts/fsl/Makefile b/arch/powerpc/boot/dts/f=
sl/Makefile
> index d2cc8e1f007ea..8b5d0ac0ebadf 100644
> --- a/arch/powerpc/boot/dts/fsl/Makefile
> +++ b/arch/powerpc/boot/dts/fsl/Makefile
> @@ -44,3 +44,4 @@ dtb-$(CONFIG_GEF_SBC310) +=3D gef_sbc310.dtb
>  dtb-$(CONFIG_GEF_SBC610) +=3D gef_sbc610.dtb
>  dtb-$(CONFIG_GEF_PPC9A) +=3D gef_ppc9a.dtb
>  dtb-$(CONFIG_MVME7100) +=3D mvme7100.dtb
> +dtb-$(CONFIG_MPC85xx_RDB) +=3D firebox-t30.dtb
> diff --git a/arch/powerpc/boot/dts/fsl/firebox-t30.dts b/arch/powerpc/boo=
t/dts/fsl/firebox-t30.dts
> new file mode 100644
> index 0000000000000..f5d75e81819a6
> --- /dev/null
> +++ b/arch/powerpc/boot/dts/fsl/firebox-t30.dts

[ ... ]

> +	soc: soc@ffe00000 {
> +		ranges =3D <0x0 0x0 0xffe00000 0x100000>;
> +
> +		gpio0: gpio-controller@fc00 {
> +			#gpio-cells =3D <2>;
> +			compatible =3D "fsl,pq3-gpio";
> +			reg =3D <0xfc00 0x100>;
> +			interrupts =3D <47 0x2 0 0>;
> +			gpio-controller;
> +		};

[Severity: Low]
This isn't a bug, but pq3-gpio-0.dtsi (included via p1020si-post.dtsi)
already defines all of these properties for gpio-controller@fc00, so an
empty node is enough to attach the gpio0 label, matching spi0 and enet0
below.

Also, in arch/powerpc/boot/dts/fsl/Makefile above, firebox-t30.dtb is
added at the end of the file under the "# MPC86xx platforms" section
rather than with the other CONFIG_MPC85xx_RDB entries under "# MPC85xx
platforms".

[ ... ]

> +		spi0: spi@7000 {
> +			flash@0 {
> +				compatible =3D "everspin,mr25h256", "jedec,spi-nor";
> +				reg =3D <0>;
> +				spi-max-frequency =3D <40000000>;
> +				m25p,fast-read;

[Severity: Low]
Should m25p,fast-read be dropped from flash@0?

The Everspin MR25H256 MRAM does not support the 0x0b Fast Read opcode.
In Linux, everspin_nor_default_init() masks out SNOR_HWCAPS_READ_FAST to
prevent issuing 0x0b, so m25p,fast-read should not be set on this node.

[ ... ]

> +		usb@22000 {
> +			phy_type =3D "ulpi";
> +			dr_mode =3D "host";
> +		};

[Severity: Medium]
Should usb@23000 be explicitly disabled here?

p1020si-post.dtsi includes pq3-usb2-dr-1.dtsi, which leaves usb@23000
enabled by default.  On the P1020, USB2 shares pins with the active eLBC
controller (localbus@ffe05000).  Leaving usb@23000 enabled causes
fsl_usb2_mph_dr_of_probe() to warn about a missing dr_mode property,
fall back to host mode, and call ehci_fsl_setup_phy(), which writes
USB_CTRL_USB_EN to FSL_SOC_USB_CTRL on a controller whose pins are muxed
to the NOR flash localbus.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129212153.2663=
628-1-lefteris.koutrakis@gmail.com?part=3D2
