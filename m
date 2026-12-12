Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101716;
	b=thC9vEG3gjbSynLeqIN8omTCDg3Fi6yCj+GXlzsxKxxoPJ/KdEZARJDxAX0rov4WlVMA
	 RJ+pSuYMyR3+830sfKtnSy+QbE9c0dfhVSZoqYlIh3G9OpXbCyBCevjHEn4Pk77s8uirM
	 npo658n0R351bgdmLmZJhx4IuvtgV/qOj/QRP6dYGbGelm1ay8wCv6CgArWuhgnDHxpug
	 skgrQQcKD/7nwFpopoYMObj8O+Ft3gBn8O3pmEga30Y3jBXxeD4eLhPUbiTXucbLGh8jB
	 tGR8E5i9ErVPt08W1PXOea+wOhmEnEpouCNZ/hcVDCLCFe+Yh7Qv8RxARBjyyUU/PzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mBHJB73nex/9NLLQgFt3QSYFnHLmYkEPqn5Gk7uN97s=;
	b=0CDwDxQxcVx+7aLAw7cWcROfVqNQiCMw2u6X8HwHsaittPZDG+jjXYZacH6QvtuT6BSB
	 7X2wUHam1OESjy6Vx7Wje6zLR4qZYQn48uc2ffg7X8fNG8hIWmxwLAV4xgTDRPgVC4om6
	 9y+vg22nudxZuNj2LWWaNV40YJyDh2qUieKlIjhpb5hbyWO6rNJRjWtGoIcBbhQByrQgE
	 Ay1TahFFFpBtCm/ZAtVa+CcZVJTYCbDIDYnTq2GC6HIEfnFbLU0Ws/p0AdBAEyoTwO43c
	 wxkVZpNzxhy1BJBTqLp6jARD8+TjffnkGTCY8mPobk3Nj4lMOIdPGDGjFC03KtP1n+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzgAlYgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5806B606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzgAlYgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A791F01562;
	Sat, 12 Dec 2026 18:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797101715;
	bh=mBHJB73nex/9NLLQgFt3QSYFnHLmYkEPqn5Gk7uN97s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BzgAlYgp3I5iv/+4XE+3cAuSWiPuBwajfgwGfheZ+pWYaxaK3endcIIRxDH6RKTDh
	 3RUGQgK80Zz+Aoxvc17Kn5xffcuGGsAqDQGkeWlUhNvNz5zmB93XGFOnA1b/teKfac
	 MnlfIgbF1JVIN6zMR3SaFRQp7PmAs9dBNAlI2xYkeYZKA3wpojjXuD2MFx8PZGWrNn
	 u9rdFgVdTBkw/1UabPH5tY/3rgLQ9SKOwhTBu/c0N6ifuYaM4yWFnDHYk3ruWEc5G7
	 6g1/EbbwC8p1UD7a1qW4E2ICGotzCusFgZwgtFAkhf0WTv+OMxQMEy7wIHVUPBYQbA
	 r0CUu1RmOe+VA==
Message-ID: <sashiko-outbox-265928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] ARM: dts: apple: Add Apple iPhone 4S (N94AP /
 S5L8940X) device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-2-4b9006995990@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-4b9006995990@gmail.com>
 <20261212-b4-n94ap-dts-v1-2-4b9006995990@gmail.com>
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
Date: Sat, 12 Dec 2026 18:55:15 +0000

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [High] ARM: dts: apple: cpu-reset@80000000 breaks reservation and SMP
  ioremap()
- [High] ARM: dts: apple: ehci wifi@3 GPIOs use byte-swapped OIPG pin
  numbers
- [Medium] ARM: dts: apple: arch/arm/boot/dts/Makefile omits subdir-y +=3D
  apple
- [Medium] ARM: dts: apple: simplefb duplicates reg, omits display,
  truncates RAM
- [Medium] ARM: dts: apple: s5l8940x-iphone4s.dts violates upstream DT
  bindings
- [Medium] ARM: dts: apple: memory@80000000 conflicts with
  apple_s5l_reserve()
- [Low] ARM: dts: apple: PMU uses raw register masks and split 32 kHz
  clock
- [Low] ARM: dts: apple: DTS comments factually contradict active
  hardware nodes
- [Low] ARM: dts: apple: invalid uart0/uart3 compatible lists and clocks
- [Low] ARM: dts: apple: dwc2, ehci, and wifi@3 violate USB DT bindings
- [Low] ARM: dts: apple: l2 cache-controller second reg violates
  l2c2x0.yaml
- [Low] ARM: dts: apple: pmgr overlaps sibling MMIO ranges and is
  disabled
- [Low] ARM: dts: apple: cs-gpios and irq-gpios misplaced on
  spi1/touch@0
- [Low] ARM: dts: apple: aic1 lacks SoC compatible and fragments
  apple,aic
- [Low] ARM: dts: apple: aic1 has unused apple,main-cpus and lacks PMGR
  clock/PD
- [Low] ARM: apple: MMIO mapping leak on error path in
  apple_smp_prepare_cpus()
- [Low] ARM: dts: apple: invalid gpio-keys, underscored, and non-generic
  node names
--

commit f0f825d9b9007463c0711426fbae88138a38efb7
Author: Shashwath <shashwath.manjunath@gmail.com>

ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree

This commit adds the devicetree source and subdirectory Makefile for the
Apple iPhone 4S (N94AP / S5L8940X).

> diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/M=
akefile
> new file mode 100644
> index 0000000000000..39958e03cc09d
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/Makefile
> @@ -0,0 +1 @@
> +dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D s5l8940x-iphone4s.dtb

[Severity: Medium]
Is arch/arm/boot/dts/apple/Makefile ever visited by Kbuild?

arch/arm/boot/dts/Makefile omits subdir-y +=3D apple both here and through
the rest of the series, so scripts/Makefile.dtbs never descends into this
directory.  As a result, s5l8940x-iphone4s.dtb is never built by make dtbs,
never checked by make dtbs_check, and never installed by make dtbs_install.

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> new file mode 100644
> index 0000000000000..893e8b1122247
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> @@ -0,0 +1,792 @@

[ ... ]

> +/ {
> +	compatible =3D "apple,n94ap", "apple,s5l8940x", "apple,arm";

[Severity: Medium]
Does this file pass make dtbs_check against upstream and local bindings?

The root compatible uses "apple,arm" instead of "apple,arm-platform" from
Documentation/devicetree/bindings/arm/apple.yaml, and fails the single-stri=
ng
enum in apple,s5l8940x.yaml from commit "dt-bindings: apple: Add S5L8940X
(A5) and iPhone 4S device bindings".

Several other nodes also introduce undocumented properties or fail schema
checks: /cpus uses undocumented apple,cpu-reset-page and enable-method =3D
"apple,pmgr-core" (missing from cpus.yaml); pmu@74 sets #address-cells =3D =
<1>
but its charger child omits reg and a unit-address; and apple,brn-31195,
ti,ts3a8235, and cirrus,cs42l63 have no DT binding schemas.

[ ... ]

> +	chosen {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		ranges;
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
> +	};

[Severity: Medium]
Should framebuffer@9f8f4000 drop reg and add a display phandle?

Setting both reg and memory-region causes simplefb_parse_dt() and
simplefb_get_memory_of() to warn on every boot that memory-region is
preferred over reg.  Because display-controller@a104000 is present in the
DT, simple-framebuffer.yaml also requires a display phandle pointing to it
for framebuffer handover.

In addition, chosen hardcodes Linux-specific bootargs instead of using
stdout-path =3D "serial0:115200n8", and truncating memory@80000000 at
0x9f8f4000 places fb_region outside memblock.memory (making its no-map a
no-op) while permanently discarding ~4.7 MiB of DRAM above 0x9fb4c000.

> +	/* 512 MiB from 0x80000000; the framebuffer iBoot leaves sits above
> +	 * this, at the top of DRAM. */
> +	memory@80000000 {
> +		device_type =3D "memory";
> +		reg =3D <0x80000000 0x1f8f4000>;
> +	};

[Severity: Medium]
Does memory@80000000 ending at 0x9f8f4000 conflict with apple_s5l_reserve()
in commit "ARM: apple: Add S5L8940X (A5) SoC and driver support"?

arch/arm/mach-apple/apple.c:apple_s5l_reserve() {
	phys_addr_t phys =3D p105_fb_section();

	memblock_remove(phys, 0x9f6fc000 - phys);
}

Because P105_FB_PHYS is hardcoded to 0x9f6fc000, apple_s5l_reserve()
unconditionally removes [0x9f600000, 0x9f6fc000) on every iPhone 4S boot.
That punches a 1008 KiB hole in the middle of usable DRAM and leaves the
partial section [0x9f800000, 0x9f8f4000) below the framebuffer untrimmed.

[ ... ]

> +		/* a core leaves reset at physical 0, an alias of this page;
> +		 * platsmp.c keeps its trampoline here (2 MiB PMD-aligned) */
> +		cpu_reset_page: cpu-reset@80000000 {
> +			reg =3D <0x80000000 0x200000>;
> +			no-map;
> +		};

[Severity: High]
Does cpu-reset@80000000 collide with kernel text and break SMP ioremap()?

Because CONFIG_ARCH_APPLE_S5L uses the default TEXT_OFFSET of 0x00008000,
swapper_pg_dir (0x80004000) and kernel text (0x80008000) sit inside this
2 MiB no-map region.  early_init_dt_reserve_memory() sees the overlap with
already-reserved kernel memory and returns -EBUSY, leaving 0x80000000
unreserved.

Commit "ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and Makefile SPDX"
shrinks this region to 0x1000 and drops no-map, but without no-map
memblock_is_map_memory(0x80000000) remains true.  apple_smp_prepare_cpus()
in arch/arm/mach-apple/platsmp.c still calls ioremap(reset_page, 0x100),
which hits WARN_ON in __arm_ioremap_pfn_caller(), returns NULL, skips
arm_pm_idle registration, and leaves CPU1 permanently offline.

Either access the reserved normal RAM page via phys_to_virt() or memremap()
with explicit cache cleaning in platsmp.c, or move TEXT_OFFSET above 2 MiB
if a 2 MiB no-map window is needed.

[ ... ]

> +	l2: cache-controller@3e000000 {
> +		compatible =3D "arm,pl310-cache";
> +		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;

[Severity: Low]
Does the second reg entry on l2 violate l2c2x0.yaml?

Documentation/devicetree/bindings/cache/l2c2x0.yaml restricts reg to
maxItems: 1, and l2x0_of_init() only reads reg index 0.  Apple's CIF block
at 0x3fd00000 (mapped by apple_s5l_cif_l2_on() in arch/arm/mach-apple/apple=
.c)
should be modeled as its own DT node rather than appended to arm,pl310-cach=
e.

[ ... ]

> +	uart_clk: clock-24000000 {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +	};
> +
> +	refclk24mhz: refclk24mhz {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +	};

[ ... ]

> +	gpio-keys {
> +		compatible =3D "gpio-keys";
> +		autorepeat;
> +
> +		home {
> +			label =3D "Home";
> +			gpios =3D <&gpio 0 1>;
> +			linux,code =3D <172>;
> +			debounce-interval =3D <20>;
> +		};
> +
> +		hold {
> +			label =3D "Hold";
> +			gpios =3D <&gpio 1 1>;
> +			linux,code =3D <116>;
> +			debounce-interval =3D <20>;
> +		};
> +
> +		volume-down {
> +			label =3D "Volume Down";
> +			gpios =3D <&gpio 2 1>;
> +			linux,code =3D <114>;
> +			debounce-interval =3D <20>;
> +		};
> +
> +		volume-up {
> +			label =3D "Volume Up";
> +			gpios =3D <&gpio 3 1>;
> +			linux,code =3D <115>;
> +			debounce-interval =3D <20>;
> +		};

[Severity: Low]
Do the gpio-keys child names fail gpio-keys.yaml validation?

Documentation/devicetree/bindings/input/gpio-keys.yaml requires child node
names to match button, event, key, or switch (for example key-home,
key-hold, key-volume-down, key-volume-up), so these four children fail
dtbs_check.

There are also several other node-naming issues across this file: uart_clk
and refclk24mhz duplicate an identical 24 MHz fixed-clock while refclk24mhz
uses a name deprecated by fixed-clock.yaml; touch_ana@22, touch_ldo@23,
touch_32k@61, and wlan_reg_on@6b use underscores that trigger dtc W=3D2
node_name_chars_strict warnings; and touch@0, codec@4a, gyro@6a (gyro@68
later in the series), spi1-ps@f1010e8, gfx-sys-ps@f101024, gfx-ps@f101028,
power-management@f100000, hdq@2a00000, headset-switch@3b, and pmu@74 should
use generic DT node names (touchscreen, audio-codec, gyrometer, clock or
clock-controller, syscon, pmic, etc.).

[ ... ]

> +		aic: interrupt-controller@f200000 {
> +			compatible =3D "apple,aic1";
> +			reg =3D <0xf200000 0x10000>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <1>;
> +			#address-cells =3D <0>;

[Severity: Low]
Should aic use a SoC-specific compatible and follow apple,aic.yaml instead
of introducing apple,aic1?

apple,aic1 lacks a SoC-specific compatible (such as apple,s5l8940x-aic) and
introduces a 1-cell #interrupt-cells ABI that fragments the existing
first-generation Apple AIC binding in apple,aic.yaml, which uses
apple,<soc>-aic with an apple,aic fallback and 3-cell interrupt specifiers.

> +			apple,main-cpus =3D <2>;
> +		};

[Severity: Low]
Is apple,main-cpus needed on aic, and should aic describe its PMGR
dependency?

apple,main-cpus duplicates the /cpus node, is unconstrained in
apple,aic1.yaml, and is never read by drivers/irqchip/irq-apple-aic1.c.
Meanwhile, both irq-apple-aic1.c and apple.c note that PMGR gate 0x4D must
stay enabled for AIC, yet apple,aic1.yaml forbids clocks and power-domains
via additionalProperties: false.

[ ... ]

> +		uart0: serial@2500000 {
> +			compatible =3D "apple,s5l-uart", "samsung,s3c6400-uart";
> +			reg =3D <0x2500000 0x1000>;
> +			interrupts =3D <21>;
> +			clocks =3D <&uart_clk>, <&uart_clk>;
> +			clock-names =3D "uart", "clk_uart_baud0";
> +			status =3D "okay";
> +		};

[ ... ]

> +		uart3: serial@2800000 {
> +			compatible =3D "apple,s5l8940x-uart", "apple,s5l-uart",
> +				     "samsung,s3c6400-uart";
> +			reg =3D <0x2800000 0x1000>;
> +			interrupts =3D <24>;
> +			clocks =3D <&uart_clk>, <&uart_clk>;
> +			clock-names =3D "uart", "clk_uart_baud0";
> +			status =3D "disabled";

[Severity: Low]
Should samsung,s3c6400-uart be dropped from uart0 and uart3?

Documentation/devicetree/bindings/serial/samsung_uart.yaml defines
apple,s5l-uart and samsung,s3c6400-uart as separate single-string
compatibles, and requires three clocks (uart, clk_uart_baud2,
clk_uart_baud3) whenever samsung,s3c6400-uart is present, contradicting the
two clocks declared here.  samsung,s3c6400-uart is also not
register-compatible with the Apple S5L UART (different FIFO depth, register
width, and clock select); dropping it and documenting apple,s5l8940x-uart
with an apple,s5l-uart fallback in samsung_uart.yaml would fix both issues.

[ ... ]

> +				reset-gpios =3D <&gpio 39 0>;
> +				cs-gpios =3D <&gpio 159 0>;
> +				irq-gpios =3D <&gpio 21 1>;

[Severity: Low]
Should cs-gpios move to spi1 and irq-gpios become standard interrupts?

Per Documentation/devicetree/bindings/spi/spi-controller.yaml, cs-gpios
belongs on the SPI controller node (using GPIO_ACTIVE_LOW unless
spi-cs-high is set); hx_spi_probe() in drivers/spi/spi-s5l8940x.c even
queries cs GPIOs on spi1 and receives 0 because it is placed on touch@0.
Likewise, because gpio@fa00000 is an interrupt-controller, touch@0 should
use interrupt-parent and interrupts rather than custom irq-gpios.

[ ... ]

> +		/* Not driven; platsmp.c maps it to start CPU1 (PMGR +0x1214,
> +		 * +0x1220, the ADT's function-enable_core). */
> +		pmgr: power-management@f100000 {
> +			compatible =3D "apple,s5l8940x-pmgr", "syscon";
> +			reg =3D <0xf100000 0x7000>;

[Severity: Low]
Does pmgr overlap its sibling MMIO nodes under soc@30000000?

pmgr claims 0xf100000..0xf106fff on simple-bus, which encompasses four
enabled sibling nodes: spi1_ps@f1010e8, wdt@f103020, gfx_sys_ps@f101024,
and gfx_ps@f101028.  Its multi-string compatible also fails
apple,s5l8940x-pmgr.yaml and syscon.yaml; modeling the PMGR sub-blocks as
children of pmgr would avoid overlapping resources if drivers switch to
devm_platform_ioremap_resource().

> +			status =3D "disabled";
> +		};

[Severity: Low]
Does apple_smp_prepare_cpus() leak an MMIO mapping when one of the two
mappings fails?

In commit "ARM: apple: Add S5L8940X (A5) SoC and driver support",
of_find_compatible_node() matches pmgr even though it is marked disabled:

arch/arm/mach-apple/platsmp.c:apple_smp_prepare_cpus() {
	pmgr =3D of_find_compatible_node(NULL, NULL, "apple,s5l8940x-pmgr");
	if (pmgr)
		pmgr_base =3D of_iomap(pmgr, 0);
	of_node_put(pmgr);

	if (reset_page)
		tramp =3D ioremap(reset_page, 0x100);
	if (!tramp || !pmgr_base) {
		pr_err("apple-smp: no %s -- CPU1 stays off\n",
		       tramp ? "PMGR" : "apple,cpu-reset-page");
		return;
	}
}

Whenever ioremap(reset_page, 0x100) fails (as it currently does on every
iPhone 4S boot), pmgr_base is left mapped and non-NULL on early return,
leaking the vmalloc MMIO mapping.  The error path should iounmap()
whichever pointer succeeded and clear it to NULL, and pmgr should not be
marked status =3D "disabled" while SMP depends on it.

[ ... ]

> +		dwc2: usb@6100000 {
> +			compatible =3D "apple,s5l8940x-dwc2", "snps,dwc2";
> +			reg =3D <0x6100000 0x10000>;
> +			interrupts =3D <11>;
> +			phys =3D <&otgphy 0>;
> +			phy-names =3D "usb2-phy";

[ ... ]

> +		ehci: usb@6400000 {
> +			compatible =3D "apple,s5l8940x-ehci", "generic-ehci";
> +			reg =3D <0x6400000 0x10000>;
> +			interrupts =3D <12>;
> +			phys =3D <&otgphy 1>;
> +			phy-names =3D "usb";
> +			apple,hsic-ports =3D <0x4>;

[Severity: Low]
Do dwc2, ehci, and wifi@3 fail upstream USB DT schema validation?

dwc2 matches dwc2.yaml via snps,dwc2, which rejects unlisted
apple,s5l8940x-dwc2 and requires clocks and clock-names.  ehci matches
generic-ehci.yaml (unevaluatedProperties: false), which rejects unlisted
apple,s5l8940x-ehci and undocumented apple,hsic-ports.

In addition, wifi@3 below uses a leading zero in usb05ac,12a0 (violating
usb-device.yaml, which requires usb5ac,12a0) and adds undocumented
apple,host-ready-gpios and apple,device-ready-gpios (the latter has no
in-tree consumer).

[ ... ]

> +			 * DEVICE_READY.  ADT wlan function-host_ready is port 7
> +			 * pin 5, GPIO 61, and function-device_ready port 7 pin 3,
> +			 * GPIO 59 -- either side of the digitizer's reset, 60.
> +			 */
> +			wifi@3 {
> +				compatible =3D "usb05ac,12a0";
> +				reg =3D <3>;
> +				apple,host-ready-gpios =3D <&gpio 61 0>;
> +				apple,device-ready-gpios =3D <&gpio 59 0>;
> +			};

[Severity: High]
Are the GPIO numbers in wifi@3 byte-swapped from the old OIPG decoding?

The comment here still cites the misdecoded touch reset GPIO 60 as
confirmation, whereas touch@0 explains that OIPG records are little-endian
(port << 8) | pin (making touch reset GPIO 39, not 60).  Under that
decoding, raw bytes 07 05 and 07 03 decode to port 5 pin 7 (GPIO 47) and
port 3 pin 7 (GPIO 31), not GPIOs 61 and 59.

In commit "ARM: apple: Add S5L8940X (A5) SoC and driver support",
brcmf_usb_hsic_host_ready() actively drives apple,host-ready-gpios as an
output during probe, so leaving GPIO 61 here toggles an unrelated SoC pad
and breaks the HSIC Wi-Fi firmware handshake.

[ ... ]

> +			 *  - no charger: 0x3d reads 0x99 here, not the D1946's input
> +			 *    limit, so the encoding is this chip's own and unverified
> +			 */
> +			pmu: pmu@74 {
> +				compatible =3D "apple,pmu-d1881";
> +				reg =3D <0x74>;
> +				gpio-controller;
> +				#gpio-cells =3D <2>;
> +				#address-cells =3D <1>;
> +				#size-cells =3D <0>;
> +
> +				charger {
> +					compatible =3D "apple,pmu-d1881-charger";
> +				};

[Severity: Low]
Can the comments in this file be updated to match the active DT nodes?

The i2c0 and pmu@74 comments state that the PMU is disabled and has no
charger node, yet both pmu@74 and its charger child are enabled.  Several
other comments also contradict the active nodes: otgphy says wlan_reg_on is
SoC GPIO port 0 pin 10 while wlan_reg_on@6b uses PMU GPIO 10 (which uart3
attributes to Bluetooth reset); the header comment lists LDO 19 + LDO 12
(active nodes switch LDO 15 + LDO 19), compass 0x0e (reg =3D <0x0d>), and
gyro 0x68 (gyro@6a here, with the i2c2 comment still saying 0x6a even after
commit "ARM: dts: apple: Fix cpu-reset, uart0, gyro@68, and Makefile SPDX"
changes it to 0x68); and comments reference non-existent out-of-tree
scripts and build paths.

[ ... ]

> +				touch_ana: touch_ana@22 {
> +					compatible =3D "apple,pmu-pwrsw";
> +					reg =3D <0x22>;
> +					mask =3D <0x02>;
> +					enable =3D <0x02>;
> +				};
> +
> +				touch_ldo: touch_ldo@23 {
> +					compatible =3D "apple,pmu-pwrsw";
> +					reg =3D <0x23>;
> +					mask =3D <0x40>;
> +					enable =3D <0x40>;
> +				};

[ ... ]

> +				touch_32k: touch_32k@61 {
> +					compatible =3D "apple,pmu-pwrsw";
> +					reg =3D <0x61>;
> +					mask =3D <0x41>;
> +					enable =3D <0x41>;
> +				};

[ ... ]

> +				wlan_reg_on: wlan_reg_on@6b {
> +					compatible =3D "apple,pmu-pwrsw";
> +					reg =3D <0x6b>;
> +					mask =3D <0x02>;
> +					enable =3D <0x02>;
> +				};

[Severity: Low]
Should these raw PMU register/mask child nodes be replaced with standard
regulator, clock, and GPIO bindings?

Encoding Dialog D1881 internal register offsets, bitmasks, and enable
values directly in DTS via undocumented unprefixed properties (mask,
enable) bakes driver internals into the DT ABI.  Similarly, splitting PMU
GPIO0's 32 kHz output across a dummy fixed-clock (touchclk) and a regulator
switch (touch_32k) should instead be a clock provider (#clock-cells) on
pmu@74, and wlan_reg_on@6b should be a regulator-fixed consuming PMU GPIO
10 from pmu@74's gpio-controller.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-4b9006995990@gmail.com?part=3D2
