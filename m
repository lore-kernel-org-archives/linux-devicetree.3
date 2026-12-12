Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096700;
	b=f3YveB3Ho8MG//t3r00CkwFgWC58K0zebabKT1qt8xxLtTvflYYVpBwtX7mFnpxW/TbV
	 tqiNluPKWlyNRHAWMbj+OB8s8OxebofYUFXVx1B8jE1p8l2C4YiAdKhAB6ktLDoslFOuK
	 CSyx6JsvoHCO82iulOGczklO+zT+B8naWfprC4oNqGJb2/bIOlaX9iINcc9w9/5cVaOwa
	 O8rHlIYmHBJD8QvG+vUh57y2+Xw+YNRkKizChxESF38N5HM6Uj6OdqZ1VFgd5Igv9BmpY
	 moCaQyJ6vcUHRosPyG4kT1bPTIdLGm3q/Hk+6tqZGdUrYl6KzlRsbuBBLhpIFmpugbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096700;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qsIttuv1YLrW4Pq4jQsRJz03CyehIpj31fFFAnLytSA=;
	b=0r8EeVzo8Y9SJbazkzNg6L2bdSfoDFWxeabJ8DEkPwaU29vMMIrn/C/SqP1om4LQQsLn
	 gDN7oTdSw323SjYE/lgzaLng2DSF8U2Xh/ixy4jKWk64RcracNxtk3vTcw4ojRX1Aj4iG
	 T6CQf4Qe6hUnqwZRvXSnw8DT9dfQiJQUH2PI1/1uDefWDxbwwpis6X4PvDH716wtTzdA5
	 O7UUuJYETSGYk51X2q/emSLwCj7hkCrvo2RNyIwp6yDLaEVvSzrwIJMh1/a692G0l5Y2e
	 UZzNZ7LKTtzEUh9t3djSrgVE7sRihVFpYcz0itxvvw1/wwUKH6mA98z/wvlF20nZzjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Dovj2D/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBA7606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dovj2D/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ACBA1F01562;
	Sat, 12 Dec 2026 17:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096699;
	bh=qsIttuv1YLrW4Pq4jQsRJz03CyehIpj31fFFAnLytSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dovj2D/jZNt+bq7bxqmX4mYZOh/wDFtvGiS4AiSIC+TSAP0z+2sNeL91+oST1L8SW
	 cktaNtDobBiOyYsUidVner1mKmkWV8DxqTrjvA7RqD6zeY0TUOn4sfGXPxCDX5UvY5
	 5cYGf4nTx2qvoMLX+H8rjRokRhULpMv83b77UdJsdVoii0ZH6wymyjnHW7ueE5tsKM
	 WlBhC/CZyzWfGp5ayfpPuJxddOs4tra0j+5bsMEiFLxVMZGbrCFO0TFfDQPDcRWiO+
	 7+H+6WfukQ7lkqUamEs/x6wBYqjP44E3RejZfVRW0tETp1p+/cwimbwJC/C+yKlyZw
	 gCwRXI/1/l90A==
Message-ID: <sashiko-outbox-265839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] ARM: dts: apple: Fix PMD alignment, chosen
 framebuffer, and aic1 example
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-6-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
 <20261212-b4-n94ap-dts-v1-6-0d0516171be4@gmail.com>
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
Date: Sat, 12 Dec 2026 17:31:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] ARM: dts: apple: dropping l2 CIF reg breaks
  apple_s5l_cif_l2_on()
- [High] ARM: dts: apple: 2 MiB cpu-reset no-map overlaps kernel and
  breaks SMP
- [Medium] ARM: dts: apple: chosen framebuffer@9f8f4000 lacks parent
  ranges/cells
- [Medium] ARM: dts: apple: memory@80000000 extension conflicts with
  apple_s5l_reserve()
- [Medium] ARM: dts: apple: undisclosed DTS behavioral changes and stale
  comments
- [Low] ARM: apple: MMIO mapping leak on error path in
  apple_smp_prepare_cpus()
--

commit 2c9c742031b33e9133bae6745f0b7fac9a4b2ab5
Author: Shashwath <shashwath.manjunath@gmail.com>

> ARM: dts: apple: Fix PMD alignment, chosen framebuffer, and aic1 example
>
> Signed-off-by: Shashwath <shashwath.manjunath@gmail.com>

[Severity: Medium]
Should the commit message describe the other DTS changes in this patch?

The subject only mentions PMD alignment, the chosen framebuffer, and the
aic1 example, while the diff also replaces bootargs, removes
linux,initrd-start and linux,initrd-end, extends memory@80000000, and drops
the second reg entry from l2.  The comments directly above bootargs and l2
still describe the removed values and now contradict those properties.

[ ... ]

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> index d8e577ece7941..be1a61149151a 100644
> --- a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> @@ -79,17 +79,25 @@ chosen {
>  		 * device.  earlycon on the 30-pin connector's UART0: that is
>  		 * the only console until the panel and the USB gadget are up.
>  		 */
> -		bootargs =3D "earlycon=3Ds3c6400,0x32500000 keep_bootcon lpj=3D5000000=
 root=3D/dev/ram0 rw rootwait panic=3D10 loglevel=3D8 ignore_loglevel g_cdc=
.host_addr=3D02:94:00:00:00:01 g_cdc.dev_addr=3D02:94:00:00:00:02 iomem=3Dr=
elaxed";
> -		/* the loader patches both (scripts/assemble.py) */
> -		linux,initrd-start =3D <0x88000000>;
> -		linux,initrd-end   =3D <0x88000000>;
> +		bootargs =3D "console=3DttySAC0,115200n8";
> +
> +		framebuffer@9f8f4000 {
> +			compatible =3D "simple-framebuffer";
> +			reg =3D <0x9f8f4000 0x258000>;
> +			width =3D <640>;
> +			height =3D <960>;
> +			stride =3D <2560>;
> +			format =3D "a8r8g8b8";
> +			memory-region =3D <&fb_region>;
> +			status =3D "okay";
> +		};
>  	};

[Severity: Medium]
Does moving framebuffer@9f8f4000 under /chosen need #address-cells =3D <1>,
#size-cells =3D <1>, and ranges on /chosen?

Without ranges on /chosen, of_device_alloc() -> of_address_to_resource()
fails in of_translate_one() on ARM, triggering WARN_ON(rc) at boot and
leaving dev->resource[0] unpopulated, and dtc warns on the reg format.

>  	/* 512 MiB from 0x80000000; the framebuffer iBoot leaves sits above
>  	 * this, at the top of DRAM. */
>  	memory@80000000 {
>  		device_type =3D "memory";
> -		reg =3D <0x80000000 0x1f6fc000>;
> +		reg =3D <0x80000000 0x1f8f4000>;
>  	};

[Severity: Medium]
Does extending memory@80000000 to 0x9f8f4000 conflict with
apple_s5l_reserve() in arch/arm/mach-apple/apple.c?

apple_s5l_reserve() still removes [0x9f600000, 0x9f6fc000) via
memblock_remove(phys, 0x9f6fc000 - phys).  With RAM now ending at
0x9f8f4000, that punches a 1008 KiB hole in the middle of usable DRAM and
leaves [0x9f800000, 0x9f8f4000) directly below the framebuffer untrimmed.

[ ... ]

> @@ -105,26 +113,13 @@ fb_region: framebuffer@9f8f4000 {
>  		};
> =20
>  		/* a core leaves reset at physical 0, an alias of this page;
> -		 * platsmp.c keeps its trampoline here */
> +		 * platsmp.c keeps its trampoline here (2 MiB PMD-aligned) */
>  		cpu_reset_page: cpu-reset@80000000 {
> -			reg =3D <0x80000000 0x1000>;
> +			reg =3D <0x80000000 0x200000>;
>  			no-map;
>  		};
>  	};

[Severity: High]
Can expanding cpu-reset@80000000 to 2 MiB overlap swapper_pg_dir and the
kernel image, breaking SMP?

CONFIG_ARCH_APPLE_S5L uses the default TEXT_OFFSET of 0x00008000 in
arch/arm/Makefile, so swapper_pg_dir (0x80004000) and the kernel image
(0x80008000) are already reserved by arm_memblock_init() before
early_init_fdt_scan_reserved_mem() runs.  early_init_dt_reserve_memory()
then rejects the overlapping no-map region with -EBUSY, leaving 0x80000000
mapped as normal RAM.

When apple_smp_prepare_cpus() calls ioremap(reset_page, 0x100),
__arm_ioremap_pfn_caller() hits WARN_ON() and returns NULL, aborting SMP
bring-up and leaving CPU1 permanently offline.  Using a 2 MiB no-map
region at 0x80000000 requires shifting TEXT_OFFSET above 2 MiB in
arch/arm/Makefile.

[Severity: Low]
When apple_smp_prepare_cpus() in arch/arm/mach-apple/platsmp.c hits that
error path (added in commit "ARM: apple: Add S5L8940X (A5) SoC and driver
support"), does it leak the other MMIO mapping?

arch/arm/mach-apple/platsmp.c:apple_smp_prepare_cpus() {
	...
	if (reset_page)
		tramp =3D ioremap(reset_page, 0x100);
	if (!tramp || !pmgr_base) {
		pr_err("apple-smp: no %s -- CPU1 stays off\n",
		       tramp ? "PMGR" : "apple,cpu-reset-page");
		return;
	}
}

Returning early without iounmap() leaks pmgr_base when tramp is NULL (or
tramp when pmgr_base is NULL) and leaves the static pointer non-NULL.

[ ... ]

> @@ -156,7 +151,7 @@ cpu1: cpu@901 {
>  	 */
>  	l2: cache-controller@3e000000 {
>  		compatible =3D "arm,pl310-cache";
> -		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;
> +		reg =3D <0x3e000000 0x1000>;
>  		cache-unified;
>  		cache-level =3D <2>;
>  		arm,tag-latency =3D <2 2 1>;

[Severity: High]
Does dropping the second reg entry break apple_s5l_cif_l2_on() in
arch/arm/mach-apple/apple.c?

apple_s5l_init_irq() calls apple_s5l_cif_l2_on(), which uses
of_iomap(np, 1) on the arm,pl310-cache node to configure the Apple L2 CIF
registers at +0x1020 and +0x1120.  Without the second reg range,
of_iomap(np, 1) returns NULL and skips those writes while init_IRQ() still
enables the PL310 L2 cache, causing a system freeze under dual-core load.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-0d0516171be4@gmail.com?part=3D6
