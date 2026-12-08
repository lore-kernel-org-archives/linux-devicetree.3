Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716118;
	b=UA0uBZyLl5lBBfN1m65eO5cDWSq8EGOpNl0Ez7quHajVYvne2fIuM+lFYCgYowV6pu86
	 P4+HghX9Qh1qjwsr5i8ANLyEIIs4C9JPYNXMTlTfQIxfC7SC8knJw+CpnVHoOYjjSYwH8
	 sUoansXkfeQLe6QUVChIgCoVOnwET7Fn58oX3IPkzX7sM0ElDSDMAotky04eVDIipR7YW
	 1NNbTkzBUvYgt/A3nT1lT3h4jFScqvM0QHS9oFIxbxa1IVblVwhwS9h/ED51aeP9bQ/oN
	 a+4ojMkXFVHygj9PbULdAD6/oikU8JDoIq6m4QoMSvicNZ2oK+F/A8OsnFohl/D3WMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j/r4mZmyaGfKxWOuc15Jh70R+nFXMJS05IN9NMPYFNw=;
	b=SSWfrHDiB/0Pn/UpGs6Se1YzvY47BRixLqgcOH7Dbkr9+/3hiYZ0XcLGYR6UvBKSJtuq
	 FRBwSRKefxi0UHSk19aszS/CZomUWIM0k+hDMRx6XbPUV9L+ZyiN1K1tlNn4ucBEhJ075
	 lGhy0ZR67WdMYCf0ZS1kigCjGBz1AxSZ/TOdMoy2hSeS+slTLqcgEcXxE+bAmCYS6oFwD
	 GJpZ+xMmm7ByjW/uqASEE669f8oBkFpUsW8ym7wCgVEvDLoc2YxF5ZWov2YgTonkgKbZS
	 P0Qaf639tCDm1nYF7yYxP6ZRoQbgEf6EZ96w2m6w2KVrNtoyQPcnoWEZBxmQPNFVtLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtTdpwrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F62606A686
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtTdpwrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE11E1F00936;
	Tue,  8 Dec 2026 07:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716118;
	bh=j/r4mZmyaGfKxWOuc15Jh70R+nFXMJS05IN9NMPYFNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JtTdpwrbmwGnRruNhOssr+OkfPEk32azmM48Y9ExsH7EQvRWB6Rs3j/UZxiSpKWtK
	 G/aM+MjxrqUyqLPfHVjm3vzEKZmPi29lVPdY3ShDwLUPHWzanPmKOCRUNQS3vM4x7S
	 EmnylA5VTCv2/bfLtP70dGtg0646Kj9IlXC6hS7mY3iVdFR8uTUNumm/91KPa9VXTj
	 0Nbk3cH/rjKtTiSqLh45sgbiMcRpwEAANlnxPfPGbvoO2tWfJW3GwOKBcCnyEvTKay
	 F1Wc3AIo4nMDoIe680jBhOBV0DhdlkxeVN91kYn2QVnDzQVGoZ8jo+DhrVPIS/c08e
	 cKou8fDKMq0UQ==
Message-ID: <sashiko-outbox-255953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: mstar: add the M7642 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Emfox Zhou" <emfox@debian.org>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208073144.2257688-4-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
 <20261208073144.2257688-4-emfox@debian.org>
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
Date: Tue, 08 Dec 2026 07:48:37 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: mstar: Makefile lists missing board DTB, breaking
  bisect
- [Low] arm64: mstar: ARCH_MSTAR selects undefined HAVE_ARM_ARCH_TIMER
  and ARM_GIC
- [Low] arm64: dts: mstar: uart0 in m7642.dtsi omits status disabled
- [Low] arm64: dts: mstar: missing GICv2 PPI CPU mask in m7642 timer
  interrupts
--

commit 2dd6b29bd918bbd1c44b17624b321ae6602cea99
Author: Emfox Zhou <emfox@debian.org>

arm64: dts: mstar: add the M7642 SoC

This commit adds platform Kconfig, MAINTAINERS, and initial devicetree
support for the MStar M7642 (MediaTek MT9652) arm64 SoC.

> diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
> index 49dcd7be82cef..65eb05f5702c2 100644
> --- a/arch/arm64/Kconfig.platforms
> +++ b/arch/arm64/Kconfig.platforms
> @@ -308,6 +308,20 @@ config ARCH_MA35
>  	help
>  	  This enables support for the ARMv8 based Nuvoton MA35 series SoCs.
> =20
> +config ARCH_MSTAR
> +	bool "MStar TV SoCs"
> +	select ARM_GIC
> +	select HAVE_ARM_ARCH_TIMER

[Severity: Low]
Does ARCH_MSTAR need select ARM_GIC or select HAVE_ARM_ARCH_TIMER?

HAVE_ARM_ARCH_TIMER is only defined in arch/arm/Kconfig and does not exist =
on
arm64, leaving an undefined Kconfig symbol reference.  Top-level config ARM=
64
in arch/arm64/Kconfig already selects both ARM_ARCH_TIMER and ARM_GIC, so
both select lines can be dropped.

[ ... ]

> diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mst=
ar/Makefile
> new file mode 100644
> index 0000000000000..ecf49c66a45c6
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mstar/Makefile
> @@ -0,0 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0
> +dtb-$(CONFIG_ARCH_MSTAR) +=3D m7642-ffalcon-65s535d-pro.dtb

[Severity: Medium]
Can this commit build without m7642-ffalcon-65s535d-pro.dts?

With subdir-y +=3D mstar in arch/arm64/boot/dts/Makefile, make dtbs and
make all fail at this commit when CONFIG_ARCH_MSTAR=3Dy or
CONFIG_OF_ALL_DTBS=3Dy, breaking git bisect.

The missing .dts file is added later in commit "arm64: dts: mstar: add the
FFALCON 65S535D Pro", so this dtb entry should be moved into that commit.

> diff --git a/arch/arm64/boot/dts/mstar/m7642.dtsi b/arch/arm64/boot/dts/m=
star/m7642.dtsi
> new file mode 100644
> index 0000000000000..10cf8eb530a06
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mstar/m7642.dtsi

[ ... ]

> +	gic: interrupt-controller@16001000 {
> +		compatible =3D "arm,gic-400";
> +		reg =3D <0x0 0x16001000 0x0 0x1000>,	/* GICD */
> +		      <0x0 0x16002000 0x0 0x2000>;	/* GICC */
> +		interrupt-controller;
> +		#interrupt-cells =3D <3>;
> +	};
> +
> +	timer {
> +		compatible =3D "arm,armv8-timer";
> +		clock-frequency =3D <12000000>;
> +		interrupts =3D <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,
> +			     <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW>,
> +			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
> +			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
> +	};

[Severity: Low]
Should these timer PPI specifiers include GIC_CPU_MASK_SIMPLE(4)?

For arm,gic-400, arm,gic.yaml defines bits[15:8] of the third interrupt cell
as the PPI CPU mask.  Using bare IRQ_TYPE_LEVEL_LOW leaves those bits zero,
describing the timer PPIs as wired to no CPUs.

While Linux ignores bits[15:8] in gic_irq_domain_translate(), non-Linux DT
consumers that follow the binding can misinterpret the mask.  Using
(GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_LOW) matches the four Cortex-A73
cores.

> +	uart0: serial@1f201300 {
> +		compatible =3D "ns16550a";
> +		reg =3D <0x0 0x1f201300 0x0 0x100>;
> +		clock-frequency =3D <123000000>;
> +		reg-shift =3D <3>;
> +		reg-io-width =3D <4>;
> +		interrupts =3D <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
> +	};

[Severity: Low]
Should uart0 have status =3D "disabled" in m7642.dtsi?

Without it, uart0 is enabled by default for every board including this SoC
file, so boards that do not route UART0 will still probe it and claim GIC
SPI 0.  The follow-up commit "arm64: dts: mstar: add the FFALCON 65S535D Pr=
o"
already enables &uart0 with status =3D "okay".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208073144.2257=
688-1-emfox@debian.org?part=3D3
