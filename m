Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096979;
	b=fdaOLHVgR+2RTx2AlgbpjZjXT3Fndvr/G7+8u13LYwcEXDF7JX/5hN0G5FU7Fo3X06Hj
	 agihw37bvggnPpJG+Y3kPhGf69GWsoD9BYF7DAv6onJoVKZSI0Q6qlf6FUb7KKiu+dUeV
	 NsTgbZ2DJhGqHQoVlvJ3wDjJfAw0Anzp1MZMpbgI3BfKywCwy66wvOt8At9jEh96FBYh6
	 NARmTQLFv93QYMPSvxPOQR7A6t/vvodA7PaDuM3sGzJU4Z3NjDDucDM8moIkEsfXu8ZB/
	 pA7mzMY2OveZ62VUlAL/j1hBBE40xWb5RO2QHyoUJb97bMmlDjQu6XXQ5BD+vdQ04sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096979;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VCU7qRlcgeLxCx27jSQoCECb4kt2oLJsAgePOGuPza8=;
	b=sWFMgPqDyBycbtRZvKV9ATtK5qtKwnkFqe37ne4paIGluXNUQ/Aed6fSD8HtJyRaE9EL
	 O352xgUOz/E/YJd+Q3VdXXVZ8u5Cj5ETtzNQWCLHATlU1vh5Is1PoRyMU88IFOHLpgcBN
	 WWKe/eeAXjDIEWUZ+a4BdkGAsDVX1NumcHcH0YEiQ9N6Z/GnAAn+rc/gCMm2J1JhYXkW1
	 0N0w7Wl+L9TL3OZbvvcx/pRuXgzum+AoNlzNUtLC1/V7iY8bvqu6H9I0pINw3JJUP1xkG
	 jWtA8quoIug0do9YENhuiIpg3TiLiDULrHfvWSIT9gVSVwFTVE80/y3kSazCVVnLYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDtIfPOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBD0606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 17:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDtIfPOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7DE1F00936;
	Sat, 12 Dec 2026 17:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096979;
	bh=VCU7qRlcgeLxCx27jSQoCECb4kt2oLJsAgePOGuPza8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PDtIfPOuGdvJJFz40uN2E2670pSwShOi8KTt28q8fl9o6NgUAoOgqFKV7AaQKaIEY
	 53CBVyknDifdI7drA+z79z46V7lj6EPSQV30OqtVou5KWdsEQZWKNEanO2r1XJchRs
	 p+uguqE4kZpCrMxiNbElRbAoGhqDhFKVnHdxbBtILjehMlms/wW2iTMCr2dXONx833
	 k/IA3lbfz9fp+f6m4twoJsHWA+knLjrBva0tax1RKR+oKynZL7WR8OoMIGWuH44Vx5
	 y7VzsxYC+fVnJlYUpTtfy+NydrfjEVSFaRoUkQfO6aaLGDp39ZZl8bef16uRuUxyxm
	 CZFhdPfhpCCMA==
Message-ID: <sashiko-outbox-265840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] ARM: dts: apple: Add Apple iPhone 4S (N94AP /
 S5L8940X) device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-1-0d0516171be4@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-0d0516171be4@gmail.com>
 <20261212-b4-n94ap-dts-v1-1-0d0516171be4@gmail.com>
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
Date: Sat, 12 Dec 2026 17:36:18 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] ARM: dts: apple: ehci wifi@3 GPIOs use byte-swapped OIPG pin
  numbers
- [High] ARM: dts: apple: l2 CIF second reg violates schema and breaks
  when dropped
- [High] ARM: dts: apple: no-map cpu-reset@80000000 breaks ARM32 paging
  and SMP
- [Medium] ARM: dts: apple: omit subdir-y +=3D apple from
  arch/arm/boot/dts/Makefile
- [Medium] ARM: dts: apple: s5l8940x-iphone4s.dts violates upstream DT
  bindings
- [Medium] ARM: dts: apple: invalid UART compatibles and missing
  s5l8940x on uart0
- [Medium] ARM: dts: apple: chosen framebuffer lacks cells/ranges,
  display, dup reg
- [Medium] ARM: dts: apple: gyro@6a uses I2C address 0x6a invalid for
  st,l3g4200d-gyro
- [Low] ARM: dts: apple: non-generic/underscored names and gpio-keys
  schema errors
- [Low] ARM: dts: apple: DTS comments contradict active PMU, GPIO, and
  sensor nodes
- [Low] ARM: dts: apple: cs-gpios placed on SPI child touch@0 instead of
  spi1
- [Low] ARM: dts: apple: pmgr overlaps sibling MMIO ranges and is
  disabled
- [Low] ARM: dts: apple: dwc2, ehci, and wifi@3 violate upstream USB DT
  bindings
--

commit 4caa575a7fce8b857b9633727c81a40dd96941fd
Author: Shashwath <shashwath.manjunath@gmail.com>

ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree

This commit adds the devicetree source for the Apple iPhone 4S (N94AP /
S5L8940X) under arch/arm/boot/dts/apple/.

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> new file mode 100644
> index 0000000000000..fb0d8561012e9
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts

[Severity: Medium]
Should arch/arm/boot/dts/Makefile add subdir-y +=3D apple?  Even after comm=
it
"dt-bindings: interrupt-controller: Add Apple AIC1 binding and Makefile" ad=
ds
arch/arm/boot/dts/apple/Makefile, Kbuild never descends into this directory,
so s5l8940x-iphone4s.dts is never built by make dtbs or validated by make
dtbs_check.

[ ... ]

> +/ {
> +	compatible =3D "apple,n94ap", "apple,s5l8940x", "apple,arm";
> +	model =3D "Apple iPhone 4S (iPhone4,1)";

[Severity: Medium]
Does this root compatible match Documentation/devicetree/bindings/arm/apple=
.yaml?
The binding specifies apple,arm-platform rather than apple,arm, and several
other nodes also fail dtbs_check or introduce undocumented bindings through
the end of the series:

- cpus uses undocumented apple,cpu-reset-page and enable-method =3D
  "apple,pmgr-core", which is missing from bindings/arm/cpus.yaml.
- sgx uses undocumented apple,brn-31195.
- pmu@74 sets #address-cells =3D <1>, yet its charger child has no reg prop=
erty.
- ti,ts3a8235 and cirrus,cs42l63 have no binding schema under
  Documentation/devicetree/bindings/.

[ ... ]

> +		/* a core leaves reset at physical 0, an alias of this page;
> +		 * platsmp.c keeps its trampoline here */
> +		cpu_reset_page: cpu-reset@80000000 {
> +			reg =3D <0x80000000 0x1000>;
> +			no-map;
> +		};

[Severity: High]
Does marking cpu-reset@80000000 as no-map break ARM32 paging and SMP?

Because 0x80001000 is not PMD-aligned, adjust_lowmem_bounds() marks the rest
of the first 2 MiB as MEMBLOCK_NOMAP, turning memblock.memory.regions[0] in=
to
[0x80000000, 0x80200000).  prepare_page_table() then clears active kernel
PMDs from __phys_to_virt(0x80200000) to VMALLOC_START before map_kernel()
runs, crashing early boot, and map_kernel() vs platsmp.c's ioremap() creates
a mismatched cacheable/device alias on 0x80000000.

Widening this to 0x200000 with no-map in commit "ARM: dts: apple: Fix PMD
alignment, chosen framebuffer, and aic1 example" still fails with -EBUSY in
early_init_dt_reserve_memory() because swapper_pg_dir and kernel text at
0x80004000+ are already reserved; ioremap() in apple_smp_prepare_cpus() then
hits WARN_ON(memblock_is_map_memory(...)) and returns NULL, leaving CPU1
offline.  Dropping no-map on the 4 KiB reservation and writing the trampoli=
ne
via normal RAM mapping (phys_to_virt() or memremap() with cache maintenance)
would avoid both issues.

[ ... ]

> +	framebuffer0: framebuffer@9f8f4000 {
> +		compatible =3D "simple-framebuffer";
> +		reg =3D <0x9f8f4000 0x258000>;
> +		width =3D <640>;
> +		height =3D <960>;
> +		stride =3D <2560>;
> +		format =3D "a8r8g8b8";
> +		memory-region =3D <&fb_region>;
> +		status =3D "okay";
> +	};

[Severity: Medium]
Can framebuffer@9f8f4000 drop one of reg or memory-region and add a display
phandle?  Specifying both reg and memory-region causes simplefb_parse_dt()
and simplefb_get_memory_of() to warn on every boot, and
simple-framebuffer.yaml requires a display phandle pointing to
display-controller@a104000 when display hardware is described.

Even after commit "ARM: dts: apple: Fix PMD alignment, chosen framebuffer,
and aic1 example" moves this node under chosen, chosen still omits
#address-cells =3D <1>, #size-cells =3D <1>, and ranges, which fails dtc
reg_format checks and stops of_translate_one() from translating reg.

[ ... ]

> +	l2: cache-controller@3e000000 {
> +		compatible =3D "arm,pl310-cache";
> +		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;

[Severity: High]
Does embedding Apple's CIF as a second reg entry violate l2c2x0.yaml, and
break L2 initialization when dropped later in the series?

l2c2x0.yaml limits arm,pl310-cache to reg maxItems: 1.  Commit "ARM: dts:
apple: Fix PMD alignment, chosen framebuffer, and aic1 example" deletes
<0x3fd00000 0x2000> to fix that, but without adding a separate CIF node or
updating apple_s5l_cif_l2_on() in arch/arm/mach-apple/apple.c, which still
calls of_iomap(np, 1) on arm,pl310-cache.  As a result, CIF setup is skipped
while PL310 L2 is still enabled, causing silent dual-core freezes under loa=
d.
Modeling the CIF as its own node and looking it up there would satisfy the
binding and keep CIF initialization working.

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
Do these gpio-keys child names fail gpio-keys.yaml validation?  The schema
requires names matching a button/event/key/switch prefix or suffix (such as
key-home, key-hold, key-volume-down, key-volume-up).

A few related naming and dtc issues appear elsewhere in this file:
- soc@30000000 has a unit-address without a reg property
  (unit_address_vs_reg).
- uart_clk and refclk24mhz duplicate an identical 24 MHz fixed-clock, and
  refclk24mhz uses a name deprecated by fixed-clock.yaml.
- touch_ana@22, touch_ldo@23, touch_32k@61, and wlan_reg_on@6b use
  underscores (node_name_chars_strict).
- touch@0, pmu@74, codec@4a, gyro@6a, spi1-ps, gfx-sys-ps, gfx-ps, hdq,
  headset-switch, and power-management use non-generic node names.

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

[Severity: Medium]
Should uart0 include apple,s5l8940x-uart, and should both UARTs drop
samsung,s3c6400-uart?

Because uart0 omits apple,s5l8940x-uart, it binds to s5l_serial_drv_data
instead of s5l8940x_serial_drv_data, so s3c24xx_serial_resetport() masks UC=
ON
with APPLE_S5L_UCON_MASK (bits 11-13) and clears S5L8940X_UCON_CLK_24M
(BIT(10)) on reset.  Combining apple,s5l-uart with samsung,s3c6400-uart also
fails samsung_uart.yaml validation, because samsung,s3c6400-uart requires
three clocks while apple,s5l-uart caps clocks at two.

[ ... ]

> +				reset-gpios =3D <&gpio 39 0>;
> +				cs-gpios =3D <&gpio 159 0>;
> +				irq-gpios =3D <&gpio 21 1>;

[Severity: Low]
Should cs-gpios move to the spi1 controller node and irq-gpios become
standard interrupts?  spi-controller.yaml defines cs-gpios on the controller
(with GPIO_ACTIVE_LOW unless spi-cs-high is set), and hx_spi_probe() in
drivers/spi/spi-s5l8940x.c queries gpiod_count(&pdev->dev, "cs") on spi1 and
gets zero.  Since gpio@fa00000 is an interrupt-controller, touch@0 can use
interrupt-parent and interrupts instead of a custom irq-gpios property.

[ ... ]

> +		pmgr: power-management@f100000 {
> +			compatible =3D "apple,s5l8940x-pmgr", "syscon";
> +			reg =3D <0xf100000 0x7000>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Should spi1_ps@f1010e8, wdt@f103020, gfx_sys_ps@f101024, and gfx_ps@f101028
be child nodes of pmgr instead of overlapping siblings on simple-bus, and
should pmgr be enabled?  Their reg ranges fall inside 0xf100000..0xf106fff,
which would conflict if drivers switch to devm_platform_ioremap_resource().
Also, apple_smp_prepare_cpus() in arch/arm/mach-apple/platsmp.c maps and us=
es
pmgr to boot CPU1 despite status =3D "disabled".

[ ... ]

> +		dwc2: usb@6100000 {
> +			compatible =3D "apple,s5l8940x-dwc2", "snps,dwc2";
> +			reg =3D <0x6100000 0x10000>;
> +			interrupts =3D <11>;
> +			phys =3D <&otgphy 0>;
> +			phy-names =3D "usb2-phy";
> +			dr_mode =3D "peripheral";

[ ... ]

> +		ehci: usb@6400000 {
> +			compatible =3D "apple,s5l8940x-ehci", "generic-ehci";
> +			reg =3D <0x6400000 0x10000>;
> +			interrupts =3D <12>;
> +			phys =3D <&otgphy 1>;
> +			phy-names =3D "usb";
> +			apple,hsic-ports =3D <0x4>;

[Severity: Low]
Do dwc2, ehci, and wifi@3 fail upstream USB DT schema validation?  dwc2.yaml
matches snps,dwc2, rejects apple,s5l8940x-dwc2, and requires clocks and
clock-names.  generic-ehci.yaml matches generic-ehci with
unevaluatedProperties: false and rejects both apple,s5l8940x-ehci and
apple,hsic-ports.  In wifi@3 below, usb05ac,12a0 has a leading zero in the
vendor ID, whereas usb-device.yaml requires usb5ac,12a0.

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
Are GPIOs 61 and 59 in wifi@3 byte-swapped OIPG pin numbers?

The touch@0 and wlan_reg_on@6b comments note that OIPG records are
little-endian (port << 8) | pin and that touch reset GPIO 60 was a byte-ord=
er
mistake for 0x0407 (GPIO 39).  This comment still cites that old GPIO 60, so
bytes 07 05 and 07 03 decode to 0x0507 (port 5 pin 7, GPIO 47) and 0x0307
(port 3 pin 7, GPIO 31) rather than 61 and 59.  Because
brcmf_usb_hsic_host_ready() actively drives apple,host-ready-gpios as an
output during probe, leaving GPIO 61 here breaks HSIC Wi-Fi bring-up and
toggles an unrelated SoC pad.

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
Can the comments here and elsewhere in the file be updated to match the
active nodes?  The i2c0 and pmu@74 comments state that the PMU is disabled
and there is no charger, right above enabled pmu@74 and charger nodes.

Other comments also contradict the active DT: otgphy describes wlan_reg_on =
as
a fixed regulator on SoC GPIO port 0 pin 10 while wlan_reg_on@6b uses PMU
GPIO 10 (which uart3 attributes to Bluetooth reset), and the file header
lists touch LDO 19 + LDO 12, compass 0x0e, and gyro 0x68 instead of LDO 15 +
LDO 19, 0x0d, and 0x6a.

[ ... ]

> +			gyro@6a {
> +				compatible =3D "st,l3g4200d-gyro";
> +				reg =3D <0x6a>;
> +				mount-matrix =3D "1", "0", "0",
> +					       "0", "1", "0",
> +					       "0", "0", "1";
> +			};

[Severity: Medium]
Is reg =3D <0x6a> valid for st,l3g4200d-gyro?  The ST L3G4200D only supports
7-bit I2C addresses 0x68 and 0x69, whereas 0x6a/0x6b belong to the
L3GD20/L3G4IS family.  st_gyro_i2c_probe() will either miss an L3G4200D at
0x68 or bind st,l3g4200d-gyro to an L3GD20/L3G4IS at 0x6a with a WHO_AM_I
mismatch (0xd4 vs 0xd3) and the wrong ODR table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-0d0516171be4@gmail.com?part=3D1
