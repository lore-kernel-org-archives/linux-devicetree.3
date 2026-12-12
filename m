Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059362;
	b=lr2poh/ti8cXFajYeKuDmtZV90n9k86tabl9gXyCUfjTnN1XmZFNSjNoX+M2ggeYeAd8
	 MIcS5Yinyco6HjG0+dPA04VwMZtxDGwUYsmKR66ihAlVKdeVPRKQaZ7gf4qUF6kyOqmZy
	 KgEySPdoAn60A5IFIVNiW6hQYhta+LiNZjwD7Si3EbC0T+CkAFkgOXD5bxZT4Jlr3Y7e9
	 iM6BGyJGofq6JO+EXZFrxEhWkw0GYs9wKxvsssPZ0Zgq49QSy0oys+Kdrrctw6Wc6oNz5
	 pIFn7lwlY4dKCJ8TO9RAvsErLzW75SgovWbhStCCmGzDveNueuFCqZL6OlWZCUvZ7Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059362;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ClL2DA0fZW4T84lEmXvk+kbiOgGrdeojVyGHfPQZkoo=;
	b=tYcGOqm5Zn2wzjeD4Nlz7minaerDBth9PnDxb7JMESSlEn8c2nXyzERY4a3CRsJjAC5F
	 B2qPFJS4lhwz+ke9Ijrcst9sdCSOaSvmBo+gaeaByzEt+y5yGI1Juk63CYAyFd/C+Vyrh
	 iFCsZ+ecSuDH1fT02UtIUU7sWs/vRlX8gm2TJIffaeb7pwH0HwRaPwkY8BD+5LttQMJkm
	 6rvRur47luvUmsc/GC1QInzW1WM7+zvCgIYRp1QuDsXfmK1CYGJg2l1P1Bcr3uqinGI+y
	 WXlL7aj/xDctKKfcCD3CeCMIibaySrr3SnBaOUKEkGIbKA8Ezn3g8oqmgespylAyk8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YHO75Oz/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049FE606A325
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHO75Oz/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 425081F00936;
	Sat, 12 Dec 2026 07:09:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059361;
	bh=ClL2DA0fZW4T84lEmXvk+kbiOgGrdeojVyGHfPQZkoo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YHO75Oz/m1TEyL4Bduje+lruF5aIW1DF3tLECYx/hYJA6Rx7ra6EdI8f/qo8yTUL2
	 X1PjxaBQoTGyW86fsENFD9Ud0s60Ka9sk8/WCczKiJGQbvrQn9nkpdeSJ9tis22nvk
	 9+tArL7p+N7/2o8a2Nsm0O0M6X7bnSLVxwyqi08jQYoyadixMvSZRKjhBXMcCf3p6f
	 SthXn4lkAiUUQ69c2Szu7meU+12nI/5968xdEjqT0iWH4f1JmhxPK/esZqoH499dPG
	 +YF9loEsp6BLSN3WgXt7HCHE83eJJ2hVHgRAbEUYtmit/XrxFlkPahS8tJMXiOUO+J
	 9i7GNJuQ74lPg==
Message-ID: <sashiko-outbox-265151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] ARM: dts: apple: Add Apple iPhone 4S (N94AP /
 S5L8940X) device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-1-e8a88c9bd011@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-e8a88c9bd011@gmail.com>
 <20261211-b4-n94ap-dts-v1-1-e8a88c9bd011@gmail.com>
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
Date: Sat, 12 Dec 2026 07:09:20 +0000

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [High] ARM: dts: apple: 4 KiB no-map cpu-reset@80000000 corrupts ARM32
  lowmem
- [High] ARM: dts: apple: missing subdir-y +=3D apple in
  arch/arm/boot/dts/Makefile
- [Medium] ARM: dts: apple: simple-framebuffer outside /chosen with reg
  and no display
- [Medium] ARM: dts: apple: chosen hardcodes iomem=3Drelaxed, debug
  bootargs, and initrd
- [Medium] ARM: dts: apple: invalid compatibles and missing DT bindings
  in s5l8940x DTS
- [Medium] ARM: dts: apple: chosen bootargs selects s3c6400 earlycon
  instead of s5l
- [Low] ARM: dts: apple: pmgr reg window overlaps four sibling nodes on
  soc bus
- [Low] ARM: dts: apple: gpio-keys child names violate gpio-keys.yaml
  pattern
- [Low] ARM: dts: apple: underscores, non-generic node names, and
  duplicate 24MHz clk
- [Low] ARM: dts: apple: wifi@3 compatible usb05ac,12a0 has leading zero
  in VID
- [Low] ARM: dts: apple: l2 cache-controller reg exceeds l2c2x0.yaml
  maxItems: 1
- [Low] ARM: dts: apple: underscores and non-generic node names violate
  DTS rules
- [Low] ARM: dts: apple: multiple DTS comments factually contradict
  active nodes
- [Low] ARM: dts: apple: uart0/uart3 combine mutually exclusive UART
  compatibles
- [Low] ARM: dts: l2 cache-controller reg violates arm,pl310-cache
  maxItems: 1
- [Low] ARM: dts: apple: cs-gpios placed on SPI child touch@0 instead of
  spi1
- [Low] ARM: dts: apple: USB nodes violate dwc2, generic-ehci,
  usb-device bindings
--

commit fc1a9c370ad5ecc3e7bfb68f9b678e3433a38fa3
Author: Shashwath <shashwath.manjunath@gmail.com>

ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree

This commit adds the initial Devicetree source for the Apple iPhone 4S
(N94AP / S5L8940X) under arch/arm/boot/dts/apple/.

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> new file mode 100644
> index 0000000000000..fb0d8561012e9
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> @@ -0,0 +1,801 @@

[ ... ]

> +/dts-v1/;
> +
> +/ {

[Severity: High]
Does arch/arm/boot/dts/Makefile need subdir-y +=3D apple so kbuild descends
into this new vendor directory?

Without it, make dtbs, make dtbs_check, and make dtbs_install never read
arch/arm/boot/dts/apple/Makefile and never build or validate
s5l8940x-iphone4s.dtb, even after the rest of the series adds the apple
Makefile.

> +	compatible =3D "apple,n94ap", "apple,s5l8940x", "apple,arm";

[Severity: Medium]
Do the root and device compatibles here match the existing and newly added
DT bindings?

The root compatible uses "apple,arm" instead of the "apple,arm-platform"
convention in Documentation/devicetree/bindings/arm/apple.yaml, and fails
validation against apple,s5l8940x.yaml because that schema uses a
single-value enum rather than an items list.

Several other nodes also have binding or ABI issues that remain through
the end of the series: aic uses the unregistered vendor prefix "aic,1"
instead of "apple,aic1"; cpu0 and cpu1 use enable-method =3D
"apple,pmgr-core" without adding it to arm/cpus.yaml; headset-switch@3b
("ti,ts3a8235") and codec@4a ("cirrus,cs42l63") have no bindings; uart0,
uart3, dwc2, and ehci use undocumented or invalid compatible combinations;
and this DTS patch precedes the dt-bindings patches in the series.

[ ... ]

> +	chosen {
> +		/*
> +		 * As the iPads' (p105ap.dts and k93ap.dts say why each one is
> +		 * there), with the gadget's MACs in the iPhone 4S's own family
> +		 * so a host that has seen an iPad keeps an interface name per
> +		 * device.  earlycon on the 30-pin connector's UART0: that is
> +		 * the only console until the panel and the USB gadget are up.
> +		 */
> +		bootargs =3D "earlycon=3Ds3c6400,0x32500000 keep_bootcon lpj=3D5000000=
 root=3D/dev/ram0 rw rootwait panic=3D10 loglevel=3D8 ignore_loglevel g_cdc=
.host_addr=3D02:94:00:00:00:01 g_cdc.dev_addr=3D02:94:00:00:00:02 iomem=3Dr=
elaxed";
> +		/* the loader patches both (scripts/assemble.py) */
> +		linux,initrd-start =3D <0x88000000>;
> +		linux,initrd-end   =3D <0x88000000>;
> +	};

[Severity: Medium]
Should chosen drop iomem=3Drelaxed, the hardcoded bringup bootargs, and the
placeholder initrd bounds?

Passing iomem=3Drelaxed clears strict_iomem_checks in kernel/resource.c,
silently disabling CONFIG_IO_STRICT_DEVMEM and IORESOURCE_EXCLUSIVE MMIO
protections on every boot.  Board DTS files should use stdout-path for
console selection and let the bootloader provide runtime bootargs and
initrd addresses.

[Severity: Medium]
Should earlycon select s5l instead of s3c6400 here?

earlycon=3Ds3c6400,0x32500000 binds s3c2440_early_console_setup() with 8-bit
UPIO_MEM accesses and polls bit 14 (S3C2440_UFSTAT_TXFULL) for TX FIFO
full, whereas the Apple S5L UART uses 32-bit UPIO_MEM32 and bit 9
(S3C2410_UFSTAT_TXFULL).  With FIFO mode enabled and keep_bootcon set,
samsung_early_putc() fails to throttle writes when the 16-byte TX FIFO
fills and can overrun or corrupt early console output.  Using
earlycon=3Ds5l,0x32500000 (or stdout-path with earlycon) selects
apple_s5l_early_console_setup().

[ ... ]

> +		/* a core leaves reset at physical 0, an alias of this page;
> +		 * platsmp.c keeps its trampoline here */
> +		cpu_reset_page: cpu-reset@80000000 {
> +			reg =3D <0x80000000 0x1000>;
> +			no-map;
> +		};

[Severity: High]
Does marking a 4 KiB no-map region at PHYS_OFFSET (0x80000000) corrupt
ARM32 lowmem setup on boot?

Because the first usable memblock starts at 0x80001000 instead of a
PMD_SIZE (2 MiB) boundary, adjust_lowmem_bounds() marks the rest of
[0x80001000, 0x80200000) -- covering swapper_pg_dir and the start of
kernel text -- as MEMBLOCK_NOMAP.  prepare_page_table() then sees
memblock.memory.regions[0] ending at 0x80200000 and clears live kernel
section PMDs from PAGE_OFFSET + 2 MiB to VMALLOC_START before
map_lowmem() and map_kernel() recreate them, risking an early-boot crash
on TLB refill.

This also prevents request_standard_resources() from registering
[0x80000000, 0x80200000) and kernel_code as System RAM (breaking
CONFIG_STRICT_DEVMEM on swapper_pg_dir and kernel text), and creates
Normal-Cacheable vs Device aliasing when map_kernel() maps 0x80000000
while platsmp.c calls ioremap() on it.

[ ... ]

> +	/* iBoot's scanout, as it leaves it: the 4S's panel is portrait
> +	 * 640x960, one line 640 x 4 bytes, at the controller's own base. */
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
Should framebuffer0 be placed under /chosen without a duplicate reg
property and with a display phandle?

simple-framebuffer.yaml requires simple-framebuffer nodes to live under
/chosen, and of_platform_default_populate_init() only searches /chosen
children to call sysfb_disable(NULL) before creating the platform device.
Specifying both reg and memory-region also triggers a boot-time warning
from simpledrm/simplefb, and the binding requires a display phandle
referencing display-controller@a104000 when a display hardware node is
present.

[ ... ]

> +	l2: cache-controller@3e000000 {
> +		compatible =3D "arm,pl310-cache";
> +		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;

[Severity: Low]
Does the second reg entry on l2 fail l2c2x0.yaml schema validation?

Documentation/devicetree/bindings/cache/l2c2x0.yaml restricts
"arm,pl310-cache" nodes to reg: maxItems: 1, so dtbs_check rejects the
two-entry reg property here.

[Severity: Low]
Should the Apple CIF block at 0x3fd00000 be described as its own device
node (or under an Apple-specific compatible with a binding update) rather
than as a second reg entry on "arm,pl310-cache"?

Commit "ARM: apple: Add S5L8940X (A5) SoC and driver support" maps reg
index 1 in apple_s5l_cif_l2_on() without updating l2c2x0.yaml, which
leaves the node non-compliant with the PL310 binding.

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

[Severity: Low]
Can uart_clk and refclk24mhz be merged into a single generic 24 MHz
fixed-clock node, and the non-generic node names cleaned up?

These two nodes define the same 24 MHz fixed clock, and refclk24mhz uses
a non-generic node name.  Elsewhere in the file, several nodes also use
non-generic names (such as flash-controller@1200000, touch@0, pmu@74,
codec@4a, and gyro@6a) or underscores in PMU child node names, which
trigger dtc W=3D1 node_name_chars_strict warnings.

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
Do the home, hold, volume-down, and volume-up child node names violate
gpio-keys.yaml?

Documentation/devicetree/bindings/input/gpio-keys.yaml requires child
names to match the button/event/key/switch pattern (for example key-home,
key-hold, key-volume-down, key-volume-up), so these four nodes fail
make dtbs_check.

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
Should "samsung,s3c6400-uart" be dropped from uart0 and uart3?

In Documentation/devicetree/bindings/serial/samsung_uart.yaml,
"apple,s5l-uart" and "samsung,s3c6400-uart" are mutually exclusive: the
former restricts clocks to maxItems: 2 while the latter requires 3 clocks
(uart, clk_uart_baud2, clk_uart_baud3), making both nodes fail
dtbs_check.  Hardware-wise, the s3c6400 variant also uses different
interrupt registers, FIFO size, and 8-bit MMIO.

[ ... ]

> +			touch@0 {
> +				compatible =3D "apple,z2-multitouch";
> +				reg =3D <0>;
> +				spi-max-frequency =3D <5000000>;

[ ... ]

> +				reset-gpios =3D <&gpio 39 0>;
> +				cs-gpios =3D <&gpio 159 0>;
> +				irq-gpios =3D <&gpio 21 1>;

[Severity: Low]
Should cs-gpios be moved to the parent spi1 controller node (with
GPIO_ACTIVE_LOW) and irq-gpios replaced by standard interrupts?

Under spi-controller.yaml, cs-gpios is a SPI controller property rather
than a child property, and of_gpio_flags_quirks() treats any node with
cs-gpios as a SPI controller.  The spi-s5l8940x driver in commit "ARM:
apple: Add S5L8940X (A5) SoC and driver support" already implements
controller-level cs-gpios, though moving it requires updating apple-z2.c
to stop requesting cs-gpios on the child node.  In addition, gpio@fa00000
is already an interrupt-controller, and neither cs-gpios nor irq-gpios
is documented in apple,z2-multitouch.yaml.

[ ... ]

> +		pmgr: power-management@f100000 {
> +			compatible =3D "apple,s5l8940x-pmgr", "syscon";
> +			reg =3D <0xf100000 0x7000>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Does pmgr's reg window (0xf100000..0xf106fff) overlap four enabled
sibling nodes on soc@30000000?

spi1_ps (0xf1010e8), wdt (0xf103020), gfx_sys_ps (0xf101024), and gfx_ps
(0xf101028) all lie inside pmgr's range on the same simple-bus, which
will cause -EBUSY resource conflicts if pmgr is ever enabled and bound
via devm_ioremap_resource().  These PMGR sub-blocks should be modeled as
children of a syscon/simple-mfd pmgr node instead.

[ ... ]

> +		dwc2: usb@6100000 {
> +			compatible =3D "apple,s5l8940x-dwc2", "snps,dwc2";
> +			reg =3D <0x6100000 0x10000>;
> +			interrupts =3D <11>;
> +			phys =3D <&otgphy 0>;
> +			phy-names =3D "usb2-phy";
> +			dr_mode =3D "peripheral";
> +			g-rx-fifo-size =3D <512>;
> +			g-np-tx-fifo-size =3D <128>;
> +			g-tx-fifo-size =3D <128 128 128 128 128 128 128 128>;
> +			status =3D "okay";
> +		};

[ ... ]

> +		ehci: usb@6400000 {
> +			compatible =3D "apple,s5l8940x-ehci", "generic-ehci";
> +			reg =3D <0x6400000 0x10000>;
> +			interrupts =3D <12>;
> +			phys =3D <&otgphy 1>;
> +			phy-names =3D "usb";
> +			apple,hsic-ports =3D <0x4>;

[Severity: Low]
Do dwc2 and ehci fail dtbs_check against dwc2.yaml and generic-ehci.yaml?

Because dwc2 matches "snps,dwc2", dwc2.yaml requires clocks and
clock-names and does not list "apple,s5l8940x-dwc2".  Similarly, ehci
matches "generic-ehci", whose schema sets unevaluatedProperties: false
and neither lists "apple,s5l8940x-ehci" nor defines apple,hsic-ports.
The wifi@3 child below also has a leading zero in "usb05ac,12a0", which
violates usb-device.yaml.

[ ... ]

> +			wifi@3 {
> +				compatible =3D "usb05ac,12a0";
> +				reg =3D <3>;

[Severity: Low]
Should the compatible string on wifi@3 be "usb5ac,12a0" without the
leading zero?

Documentation/devicetree/bindings/usb/usb-device.yaml requires the
textual VID and PID in usbVID,PID to be lowercase hexadecimal with
leading zeroes suppressed.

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
Can the stale comments in this file be updated to match the active nodes?

The i2c0 comment says the PMU node is disabled and the pmu@74 comment
says there is no charger, yet pmu@74 is enabled and defines an enabled
charger child node.  Several other comments also contradict the DT:
otgphy describes wlan_reg_on as a SoC GPIO fixed regulator rather than
PMU GPIO 10 at 0x6b; the header says touch uses LDO 19 + LDO 12 (instead
of LDO 15 + LDO 19) and lists compass 0x0e / gyro 0x68 (instead of 0x0d
/ 0x6a); and wifi@3 still refers to GPIO 60 as the digitizer reset
instead of GPIO 39.

[ ... ]

> +				touch_ana: touch_ana@22 {
> +					compatible =3D "apple,pmu-pwrsw";
> +					reg =3D <0x22>;
> +					mask =3D <0x02>;
> +					enable =3D <0x02>;
> +				};
> +
> +				touch_ldo: touch_ldo@23 {

[ ... ]

> +				touch_32k: touch_32k@61 {

[ ... ]

> +				wlan_reg_on: wlan_reg_on@6b {

[Severity: Low]
Should the underscores in these PMU child node names be replaced with
hyphens and generic node names used across the DTS?

dtc's check_node_name_chars_strict() warns on underscores in node
basenames (touch_ana@22, touch_ldo@23, touch_32k@61, wlan_reg_on@6b),
and DTS conventions require generic node names (for example
touchscreen@0, clock-controller@..., syscon@f100000, audio-codec@4a,
and gyrometer@6a).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-e8a88c9bd011@gmail.com?part=3D1
