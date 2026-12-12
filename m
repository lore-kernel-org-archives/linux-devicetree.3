Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101302;
	b=b8bjtv/2yeFdHc2GveA9MLo8ydD3N73IjCEYnNjWfMVIN1TQ6beGS1vS1zSaE7g5Tuh4
	 W5GzI7m5Cwsqh21EdMRHLFY1cWkxmdK7Jy8ROnDDso2OUpOgeCIwpULZf9P0M00MH40CC
	 Wl8P1aPVl9fuW4wVbgzRtES1ZRlKjVWylkG00l+BLALKAOvinzdbTLz5N0B8G5OZyviqm
	 aoWQfskkPaG1tarWWC+PSTsxEj5FtEXa7zl8MFntDoCIc5tWMBdbohr/J2WEEBnDuiw0L
	 bQ2eh3KkS/x4q0NKXFErpk7iHCmD4UPQeHGuSV6oVkSrr8x6S8ILPdkYumYMLa81Hiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sYYW2ga3qpB4NGG1WYu1qGb2yOYTR5fB08U2IDF3b7Y=;
	b=mfyRrn9/MQfyZIjaDTcz+VrDV8/UPIvh183kQ3bMnnxQdF/7mdK1NAERuVnizvHdni8A
	 HjGOwxVwWsD0FZSi56EkRngvTy83W9GlwXV1yLNI4TFoLUNpFfehkLT/1jmXvkFIDIM66
	 +35kM4GuFwR7dN718IQZkS6TxfjUUUdlWIZGDMRswu7lr2PsH9S8SZ8mW8j5xDmVcuGur
	 170qctaW1jz9DCSjmGcqI7OKXitN0IO3u/9zQS8sYAG1mMltxP4QubaNBcg9KeqbC4UgD
	 bVtdbGwZGEnMxAYCHzVoXsntN1njBkoCNEWfRYTV/luPsTTAD5VN3H9eaHo5DAorfWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgjIcU15;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F44606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgjIcU15
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902341F00936;
	Sat, 12 Dec 2026 18:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101301;
	bh=sYYW2ga3qpB4NGG1WYu1qGb2yOYTR5fB08U2IDF3b7Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jgjIcU158V4JCLfeqxvJahUzz3hzaNrUXJIwxTYDpDeXdhIWwqino343IqpI43nMj
	 XgbacFd2elGX/TytE+jZzJOCoIaooLSIbG0NsW9zTQLl44cyZZyxbWvE+Exf5zCqci
	 cr9qeg9Uc4yVzn7fhFe1vK9vJPiQEX3/UnutANOKoVi6zdf8vip1AzgfbnK45QvQ0h
	 NYqoRkjH1FcsptczTh6Mt6DjS+EctObNW2ty+H/t9gG6Yb2h0pJJpM6rwukGdnuOky
	 2vWyzaE2p4MHK2ftpjOIadypSzS19Dstk9PzD/Ha0IxUq7UQdOacteR+MFcx+KP5YX
	 T3ZYvRyCGksww==
Message-ID: <sashiko-outbox-265919@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and
 Makefile SPDX
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-4-4b9006995990@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
 <20261212-b4-n94ap-dts-v1-4-4b9006995990@gmail.com>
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
Date: Sat, 12 Dec 2026 18:48:21 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] ARM: dts: apple: removing no-map from cpu-reset@80000000 breaks
  SMP bring-up
- [Medium] dt-bindings: serial: deleting apple,s5l-uart.yaml breaks
  uart0/uart3 schema
- [Medium] ARM: dts: apple: Makefile unwired in Kbuild and references
  missing ipad-mini1
- [Medium] ARM: dts: apple: memory@80000000 conflicts with hardcoded
  apple_s5l_reserve()
- [Low] ARM: dts: apple: non-generic gyro@68 node name and stale 0x6a
  comment
- [Low] dt-bindings: apple,aic1: missing SoC-specific compatible string
- [Low] ARM: apple: leak MMIO mapping on error path in
  apple_smp_prepare_cpus()
- [Low] ARM: dts: apple: undisclosed deletion of apple,s5l-uart.yaml
  binding
- [Low] irqchip/apple-aic1: duplicate IRQCHIP_DECLARE entry for
  apple,aic1
--

commit ff6e9e45e77d721dafa8358947e521fbf67681eb
Author: Shashwath <shashwath.manjunath@gmail.com>

> ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and Makefile SPDX
>
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>

[Severity: Low]
The commit subject lists only DTS and Makefile changes and has no body, yet
this patch also deletes Documentation/devicetree/bindings/serial/apple,s5l-=
uart.yaml.
Should the commit message explain why that DT binding schema is being remov=
ed?

[ ... ]

> diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/M=
akefile
> index 39958e03cc09d..33bc97a625526 100644
> --- a/arch/arm/boot/dts/apple/Makefile
> +++ b/arch/arm/boot/dts/apple/Makefile
> @@ -1 +1,2 @@
> +# SPDX-License-Identifier: GPL-2.0
>  dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D s5l8940x-iphone4s.dtb

[Severity: Medium]
Is arch/arm/boot/dts/apple/Makefile actually wired into Kbuild?

arch/arm/boot/dts/Makefile is missing subdir-y +=3D apple, so
s5l8940x-iphone4s.dtb is never built by make dtbs or validated by make
dtbs_check.  At the same time, arch/arm/boot/dts/Makefile lists
dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D ipad-mini1.dtb for a non-existent
ipad-mini1.dts, which breaks make dtbs whenever CONFIG_ARCH_APPLE_S5L is
enabled.

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> index 893e8b1122247..18fa53d5cd20d 100644
> --- a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts

[ ... ]

> @@ -111,8 +111,7 @@ fb_region: framebuffer@9f8f4000 {
>  		/* a core leaves reset at physical 0, an alias of this page;
>  		 * platsmp.c keeps its trampoline here (2 MiB PMD-aligned) */
>  		cpu_reset_page: cpu-reset@80000000 {
> -			reg =3D <0x80000000 0x200000>;
> -			no-map;
> +			reg =3D <0x80000000 0x1000>;
>  		};
>  	};

[Severity: High]
Does removing no-map from cpu-reset@80000000 break SMP bring-up on iPhone 4=
S?

Without no-map, early_init_dt_reserve_memory() calls memblock_reserve()
instead of memblock_mark_nomap(), leaving 0x80000000 linear-mapped.  When
apple_smp_prepare_cpus() calls ioremap(reset_page, 0x100),
__arm_ioremap_pfn_caller() hits WARN_ON(memblock_is_map_memory(...)) and
returns NULL, aborting SMP setup before installing the trampoline or
arm_pm_idle and leaving CPU1 permanently offline.

Simply re-adding no-map at size 0x1000 would also fail on 32-bit ARM because
adjust_lowmem_bounds() rounds the unaligned prefix up to PMD_SIZE (2 MiB),
colliding with swapper_pg_dir and kernel text.  Keeping cpu-reset@80000000
without no-map requires updating arch/arm/mach-apple/platsmp.c to use
memremap(..., MEMREMAP_WB) or phys_to_virt() with explicit D-cache cleaning.
Also, the comment above cpu-reset@80000000 still says "2 MiB PMD-aligned".

[Severity: Low]
In arch/arm/mach-apple/platsmp.c, does apple_smp_prepare_cpus() leak an MMIO
mapping on its error path?

When either tramp or pmgr_base is NULL, it returns early without calling
iounmap() on the mapping that succeeded or clearing its static pointer.  Wi=
th
ioremap(reset_page, 0x100) failing above, pmgr_base is leaked on every boot.

[Severity: Medium]
Does memory@80000000 in s5l8940x-iphone4s.dts conflict with
apple_s5l_reserve() in arch/arm/mach-apple/apple.c?

memory@80000000 declares usable RAM up to 0x9f8f4000, but apple_s5l_reserve=
()
unconditionally calls memblock_remove(0x9f600000, 0xfc000) using the hardco=
ded
iPad framebuffer ceiling 0x9f6fc000.  On iPhone 4S this punches a 1008 KiB
hole inside usable RAM and fails to trim [0x9f800000, 0x9f8f4000) below the
4S framebuffer.

[ ... ]

> @@ -309,7 +308,8 @@ battery: hdq@2a00000 {
>  		/* UART0: the 30-pin connector's serial console (ADT uart0,
>  		 * "boot-console"). */
>  		uart0: serial@2500000 {
> -			compatible =3D "apple,s5l-uart", "samsung,s3c6400-uart";
> +			compatible =3D "apple,s5l8940x-uart", "apple,s5l-uart",
> +				     "samsung,s3c6400-uart";
>  			reg =3D <0x2500000 0x1000>;
>  			interrupts =3D <21>;
>  			clocks =3D <&uart_clk>, <&uart_clk>;

[Severity: Medium]
Does deleting Documentation/devicetree/bindings/serial/apple,s5l-uart.yaml
while adding apple,s5l8940x-uart here break dtbs_check for uart0 and uart3?

apple,s5l8940x-uart is now undocumented under Documentation/devicetree/bind=
ings/,
and samsung_uart.yaml rejects both apple,s5l8940x-uart and this three-string
compatible list.  In addition, keeping samsung,s3c6400-uart alongside
apple,s5l-uart triggers mutually contradictory clock rules in
samsung_uart.yaml (3 clocks for samsung,s3c6400-uart vs max 2 for
apple,s5l-uart) and advertises a register-incompatible fallback.

samsung_uart.yaml should add an items entry for apple,s5l8940x-uart with
apple,s5l-uart as fallback, and samsung,s3c6400-uart should be removed from
uart0 and uart3.

[ ... ]

> @@ -780,9 +780,9 @@ accelerometer@19 {
>  					       "0", "0", "1";
>  			};
> =20
> -			gyro@6a {
> +			gyro@68 {
>  				compatible =3D "st,l3g4200d-gyro";
> -				reg =3D <0x6a>;
> +				reg =3D <0x68>;
>  				mount-matrix =3D "1", "0", "0",
>  					       "0", "1", "0",
>  					       "0", "0", "1";

[Severity: Low]
Should gyro@68 use the generic node name gyrometer@68?  Also, the comment
immediately above i2c2 still states that the gyro is at 0x6a ("0x6a is
described here"), contradicting reg =3D <0x68>.

[Severity: Low]
In Documentation/devicetree/bindings/interrupt-controller/apple,aic1.yaml a=
nd
the aic node in arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts, should
apple,aic1 allow and use a SoC-specific compatible ahead of the generic
fallback (such as "apple,s5l8940x-aic1", "apple,aic1")?

Restricting the schema to const: apple,aic1 prevents distinguishing
SoC-specific AIC1 quirks across the A4 through A6X generations without
breaking DT ABI.

[Severity: Low]
In drivers/irqchip/irq-apple-aic1.c, is the second IRQCHIP_DECLARE() entry
redundant?

Both IRQCHIP_DECLARE(apple_aic1, "apple,aic1", aic1_of_init) and
IRQCHIP_DECLARE(apple_aic1_vendor, "apple,aic1", aic1_of_init) register the
same compatible string and init callback, leaving dead metadata in
__irqchip_of_table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-4b9006995990@gmail.com?part=3D4
