Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058672;
	b=1cg4koD2ubCKBQ4+pAD8EIJzgBvjHVLFO6d4RCESDiyzoqzJe/Ce65Gax7TQopEhS5pF
	 XIuVquLbr3ug7FfySf6BDhBdwKf7L3JL0iIgE7vGVuTkPo7uNDzcrBvZXNFeTxwfXtLG3
	 HT8rjQGK60m8YGX6G/fimkty9zdHGtD85wQBTZvC1tBjAGVdOXD+RuNGd4V4cOcCKSrhE
	 ZyebPTpoMGuSSZAlWKA4wZUkYJ4Nz2FDA6wEkLgQJnv3B97l291YgrC/R2BRnFaQSpZS1
	 038akM8mpSUQ4KuPVbiDVXKrfEGRwIWj4YarErQ19jRMmE2X6SGGRLML66R89DNKLvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7rz8DdGRD6ZUI3wS1YFkK0mA1ZAIa/eRb2ALczb+m6A=;
	b=CAeC+HEwP0fBNbeKy3/k0Zk2N2YoBerjpWIxvNnarSsYKe1+OOPTk1CC2eNIgq4lbyeE
	 N1mznzLYuB/bnSE52tqd67n8WY+Ze9ZoJw7DjFHjEX9gJ/Ub19Rbu8D1AND9Ao96mjFjd
	 WCGdsH7MW6rOGaS3ubvaUP4YZPAFQbN0o6vvhQP/fxAwV8fCGDR7G3mVKGYVylCukI5Tb
	 Eu6Bd7kTFDHSqKj6T4Y+443/E4jKZPCaoqyQYpGvQbNKX5s4LcwX4kovIvfOmTUnBVqWT
	 G58lXqMzC7VqqtmyUD6mxtYvCKM+LAjICNkT7RrMRBNWApW1K+T0+BMFDnKBzY8ic1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdWczvfa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B3D606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AdWczvfa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5924D1F01562;
	Sat, 12 Dec 2026 06:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058671;
	bh=7rz8DdGRD6ZUI3wS1YFkK0mA1ZAIa/eRb2ALczb+m6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AdWczvfaW4VMV148i1sgqev3aAAxE02T4CgG5Vt6HG8EJJ1lpThfiOe3ySvoOA54P
	 ugkwbVmm0IkQxKEifveom98w6nSbUnwU6iVthV7ylmKOoAGp6s7j6NZboGbaGaxfQf
	 Ekm9Hehk34ngDWw6dwUGOljOShxZO6/g9B8plKNvpzOpv820WdpSHBYVKzuH00hBJB
	 6eTKHYSKKAtnK98WewllCj0N6aWzCyyfS2xdJr3U42XXCNg8pE2zCPx5jVszfiSpY+
	 KxCN4oKErNXIbeSqXS4kx4jGd/9WkIlQHplsutpQhRAukR8+Shzw3ul9r2GJsqQjpq
	 IqXgjbdNfEYDg==
Message-ID: <sashiko-outbox-265142@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X)
 device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-1-6c99c9cd67e9@gmail.com>
References: <20261211-b4-n94ap-dts-v1-1-6c99c9cd67e9@gmail.com>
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
Date: Sat, 12 Dec 2026 06:57:50 +0000

Thank you for your contribution! Sashiko AI review found 22 potential
issues to consider:
- [High] ARM: dts: apple: missing Kbuild Makefile integration for
  s5l8940x-iphone4s.dts
- [High] ARM: dts: apple: undocumented out-of-tree compatibles and
  missing support
- [High] ARM: dts: apple: unaligned no-map cpu-reset@80000000 breaks
  ARM32 lowmem
- [High] ARM: dts: apple: stale byte-swapped OIPG GPIOs in ehci wifi@3
  node
- [High] ARM: dts: apple: invalid UART compatible breaks
  s3c24xx_serial_probe()
- [Medium] ARM: dts: apple: bootargs hardcodes iomem=3Drelaxed bypassing
  IO_STRICT_DEVMEM
- [Medium] ARM: dts: apple: bootargs hardcodes keep_bootcon,
  ignore_loglevel, and lpj
- [Medium] ARM: dts: apple: pl310 cache-controller has two reg entries
  ignored by driver
- [Medium] ARM: dts: apple: peripheral nodes violate upstream DT
  bindings schemas
- [Medium] ARM: dts: apple: pmgr reg window overlaps four sibling MMIO
  nodes
- [Medium] ARM: dts: apple: enabled pmu@74 and charger nodes contradict
  safety comments
- [Medium] ARM: dts: apple: stale iPad memory@80000000 size strands 2016
  KiB of DRAM
- [Medium] ARM: dts: apple: cs-gpios placed on SPI child touch@0 instead
  of spi1
- [Medium] ARM: dts: apple: simple-framebuffer node violates binding and
  warns at boot
- [Low] ARM: dts: apple: chosen hardcodes debug policy, static MACs, and
  dummy initrd
- [Low] ARM: dts: apple: pmu@74 uses non-generic underscore names and
  contradicts text
- [Low] ARM: dts: apple: dwc2 omits required clocks and uses
  undocumented compatible
- [Low] ARM: dts: apple: leading zero in USB VID compatible string
  usb05ac,12a0
- [Low] ARM: dts: apple: gpio-keys child node names fail gpio-keys.yaml
  schema
- [Low] ARM: dts: apple: underscored and non-generic node names violate
  DTS rules
- [Low] ARM: dts: apple: memory@80000000 uses stale iPad size, dropping
  2 MiB RAM
- [Low] ARM: dts: apple: underscore and non-generic node names in
  iphone4s DTS
--

commit d9681f575c57d23bbd85a972316637a04a1a7cec
Author: Shashwath <shashwath.manjunath@gmail.com>

ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree

This commit adds a Devicetree source file for the Apple iPhone 4S (N94AP /
S5L8940X), describing its memory map, CPUs, interrupt controller,
peripherals, and boot configuration.

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> new file mode 100644
> index 0000000000000..fb0d8561012e9
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts

[Severity: High]
Should this commit wire arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts into
Kbuild?  arch/arm/boot/dts/Makefile does not add apple to subdir-y, there is
no arch/arm/boot/dts/apple/Makefile with a dtb-y entry, and CONFIG_ARCH_APP=
LE
only exists under arch/arm64, so make dtbs and make dtbs_check silently skip
this file.

[ ... ]

> +/ {
> +	compatible =3D "apple,n94ap", "apple,s5l8940x", "apple,arm";

[Severity: High]
Are these compatibles and custom properties documented or backed by mainline
drivers?  Documentation/devicetree/bindings/arm/apple.yaml requires the
fallback compatible "apple,arm-platform" rather than "apple,arm", and there
is no 32-bit arch/arm/mach-apple platform or handler for apple,cpu-reset-pa=
ge
and enable-method =3D "apple,pmgr-core".

Similarly, aic uses compatible =3D "aic,1" with #interrupt-cells =3D <1> in=
stead
of apple,aic.yaml's 3-cell binding, leaving all SoC IRQs unresolvable, and
the SoC peripheral compatibles (including apple,s5l8940x-otgphy, -gpio,
-wdt-timer, -sgx, -i2c, -pmu-d1881, and apple,hsic-ports on ehci) are
undocumented, causing dwc2 and ehci to defer indefinitely on otgphy.

[ ... ]

> +		bootargs =3D "earlycon=3Ds3c6400,0x32500000 keep_bootcon lpj=3D5000000=
 root=3D/dev/ram0 rw rootwait panic=3D10 loglevel=3D8 ignore_loglevel g_cdc=
.host_addr=3D02:94:00:00:00:01 g_cdc.dev_addr=3D02:94:00:00:00:02 iomem=3Dr=
elaxed";
> +		/* the loader patches both (scripts/assemble.py) */
> +		linux,initrd-start =3D <0x88000000>;
> +		linux,initrd-end   =3D <0x88000000>;

[Severity: Medium]
Does hardcoding iomem=3Drelaxed in bootargs bypass CONFIG_IO_STRICT_DEVMEM =
on
every boot?  strict_iomem() clears strict_iomem_checks, which causes
resource_is_exclusive() to skip MMIO exclusivity checks and lets /dev/mem
access active driver-claimed MMIO regions (including DMA-capable controllers
on this IOMMU-less SoC).

[Severity: Medium]
Will keep_bootcon combined with loglevel=3D8 ignore_loglevel cause runtime
console stalls?  register_console() leaves the polling earlycon registered
permanently, so every printk busy-waits byte-by-byte in
samsung_early_busyuart_fifo() even from atomic and IRQ contexts; hardcoding
lpj=3D5000000 also skews __loop_udelay() whenever CONFIG_HZ or CPU frequency
differs.

[Severity: Low]
Should /chosen avoid baking bringup policy, static MACs, and dummy initrd
addresses into the DTS?  Upstream DT sources normally use stdout-path for
console selection rather than root=3D/dev/ram0, panic=3D10, fixed g_cdc MAC
addresses (which collide when multiple devices attach to one host), or
zero-sized linux,initrd-start/end placeholders meant for an external script.

[ ... ]

> +	memory@80000000 {
> +		device_type =3D "memory";
> +		reg =3D <0x80000000 0x1f6fc000>;
> +	};

[Severity: Medium]
Does memory@80000000 strand 2,016 KiB of usable DRAM?  0x80000000 +
0x1f6fc000 ends at the iPad framebuffer base (0x9f6fc000) rather than the
iPhone 4S framebuffer at 0x9f8f4000, permanently losing 0x1f8000 bytes on a
512 MiB board.

[ ... ]

> +		fb_region: framebuffer@9f8f4000 {
> +			reg =3D <0x9f8f4000 0x258000>;
> +			no-map;
> +		};

[Severity: Low]
Is the 0x1f8000-byte gap between memory@80000000 (ending at 0x9f6fc000) and
fb_region (starting at 0x9f8f4000) intentional?  The header comment notes
that the 4S framebuffer sits at 0x9f8f4000 rather than the iPads' 0x9f6fc00=
0,
so memory@80000000 appears to carry a stale iPad size and drops ~1.97 MiB.

[ ... ]

> +		/* a core leaves reset at physical 0, an alias of this page;
> +		 * platsmp.c keeps its trampoline here */
> +		cpu_reset_page: cpu-reset@80000000 {
> +			reg =3D <0x80000000 0x1000>;
> +			no-map;
> +		};

[Severity: High]
Does marking a 4 KiB no-map region at PHYS_OFFSET (0x80000000) break ARM32
lowmem initialization?

Because the remaining DRAM starts at 0x80001000 (not PMD_SIZE aligned),
adjust_lowmem_bounds() marks the entire first 2 MiB [0x80000000, 0x80200000)
as MEMBLOCK_NOMAP, covering swapper_pg_dir and the kernel load region.  This
makes prepare_page_table() clear active PMDs above 0x80200000, omits
kernel_code from System RAM in request_standard_resources() (letting /dev/m=
em
write kernel text and page tables even under CONFIG_STRICT_DEVMEM), and
bypasses the attribute-aliasing WARN_ON in __arm_ioremap_pfn_caller() while
map_kernel() still section-maps 0x80000000 as MT_MEMORY_RWX.

Dropping no-map (or using /memreserve/) reserves the 4 KiB trampoline page
without triggering the 2 MiB PMD-alignment NOMAP expansion.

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
Should framebuffer0 be placed under /chosen without a duplicate reg property
and with a display phandle?

simple-framebuffer.yaml requires simple-framebuffer nodes to live under
/chosen (otherwise of_platform_default_populate_init() skips
sysfb_disable(NULL)) and to carry a display phandle when a display hardware
node like display-controller@a104000 is present.  Specifying both reg and
memory-region also triggers an unconditional boot warning in
simplefb_parse_dt() and simplefb_get_memory_of().

[ ... ]

> +	l2: cache-controller@3e000000 {
> +		compatible =3D "arm,pl310-cache";
> +		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;

[Severity: Medium]
Does l2: cache-controller@3e000000 violate l2c2x0.yaml by specifying two reg
entries?  The binding limits reg to maxItems: 1, and l2x0_of_init() only
reads reg index 0 via of_address_to_resource(), silently ignoring the
0x3fd00000 CIF window; both addresses also fall inside soc@30000000's bus
range while the node sits at root.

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
Do the gpio-keys child names home, hold, volume-down, and volume-up fail
gpio-keys.yaml validation?  With additionalProperties: false, the binding
requires child node names to match the button/event/key/switch pattern (for
example key-home, key-hold, key-volume-down, key-volume-up).

[Severity: Medium]
Do several standard peripheral nodes fail upstream DT schema checks?  Along
with the gpio-keys child names above, touch@0 places cs-gpios on the SPI
child instead of spi1 (violating spi-controller.yaml), dwc2 omits the clocks
and clock-names properties required by dwc2.yaml, and wifi@3 uses a leading
zero in "usb05ac,12a0" instead of "usb5ac,12a0" per usb-device.yaml.

[ ... ]

> +		uart0: serial@2500000 {
> +			compatible =3D "apple,s5l-uart", "samsung,s3c6400-uart";
> +			reg =3D <0x2500000 0x1000>;
> +			interrupts =3D <21>;
> +			clocks =3D <&uart_clk>, <&uart_clk>;
> +			clock-names =3D "uart", "clk_uart_baud0";
> +			status =3D "okay";
> +		};
> +
> +		/*
> +		 * UART3: the Wi-Fi combo's Bluetooth half (ADT uart3/bluetooth,
> +		 * "bluetooth,n88", vendor 0x05ac product 0x12a0).  Its reset
> +		 * is a PMU GPIO (event_name-gpio10 "bluetooth"), so it waits
> +		 * for the D1881 driver; the port is described for then.
> +		 */
> +		uart3: serial@2800000 {
> +			compatible =3D "apple,s5l8940x-uart", "apple,s5l-uart",
> +				     "samsung,s3c6400-uart";

[Severity: High]
Does combining "apple,s5l-uart" and "samsung,s3c6400-uart" cause
s3c24xx_serial_probe() to unconditionally fail with -ENODEV on 32-bit ARM?

__of_match_node() scores earlier compatible entries higher, so
"apple,s5l-uart" always wins over "samsung,s3c6400-uart".  In
drivers/tty/serial/samsung_tty.c, S5L_SERIAL_DRV_DATA is only non-NULL under
CONFIG_ARCH_APPLE, which does not exist on 32-bit arch/arm, so
of_device_get_match_data() returns NULL and uart0 fails to probe.

In addition, samsung_uart.yaml defines these two compatibles as mutually
exclusive with contradictory clock-count rules (and does not document
"apple,s5l8940x-uart"), and chosen/bootargs uses earlycon=3Ds3c6400 (UPIO_M=
EM
and bit-14 TXFULL) instead of earlycon=3Ds5l (UPIO_MEM32 and bit-9 TXFULL).

[ ... ]

> +				reset-gpios =3D <&gpio 39 0>;
> +				cs-gpios =3D <&gpio 159 0>;
> +				irq-gpios =3D <&gpio 21 1>;

[Severity: Medium]
Should cs-gpios be moved to the parent spi1 controller node with
GPIO_ACTIVE_LOW (1)?  spi-controller.yaml and drivers/spi/spi.c look up
cs-gpios on the SPI controller rather than on peripheral child nodes, and
flag 0 without spi-cs-high triggers a polarity-inversion warning.

[ ... ]

> +		spi1_ps: spi1-ps@f1010e8 {
> +			compatible =3D "apple,s5l8940x-pmgr-clk-gate";
> +			#clock-cells =3D <0>;
> +			reg =3D <0xf1010e8 0x4>;
> +			clocks =3D <&refclk24mhz>;
> +			clock-output-names =3D "spi1_ps";
> +		};
> +
> +		/* The 24 MHz counter in the watchdog block: the clocksource,
> +		 * sched_clock and delay timer (apple_wdt_clkevt.c). */
> +		wdt: timer@f103020 {
> +			compatible =3D "apple,s5l8940x-wdt-timer";
> +			reg =3D <0xf103020 0x10>;
> +			interrupts =3D <4>;
> +			clock-frequency =3D <24000000>;
> +			status =3D "okay";
> +		};
> +
> +		/* Not driven; platsmp.c maps it to start CPU1 (PMGR +0x1214,
> +		 * +0x1220, the ADT's function-enable_core). */
> +		pmgr: power-management@f100000 {
> +			compatible =3D "apple,s5l8940x-pmgr", "syscon";
> +			reg =3D <0xf100000 0x7000>;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Does pmgr's reg window (0xf100000..0xf106fff) overlap four enabled sibling
nodes on simple-bus?  spi1_ps (0xf1010e8), wdt (0xf103020), gfx_sys_ps
(0xf101024), and gfx_ps (0xf101028) all sit inside pmgr's range, which will
cause resource conflicts and unsynchronized MMIO access if pmgr is enabled =
or
claimed as a syscon; per apple,pmgr.yaml, PMGR sub-blocks should be child
nodes of the PMGR parent.

[ ... ]

> +		dwc2: usb@6100000 {
> +			compatible =3D "apple,s5l8940x-dwc2", "snps,dwc2";
> +			reg =3D <0x6100000 0x10000>;
> +			interrupts =3D <11>;
> +			phys =3D <&otgphy 0>;
> +			phy-names =3D "usb2-phy";

[Severity: Low]
Does dwc2 fail dtbs_check against dwc2.yaml?  The binding requires both
clocks and clock-names and does not list "apple,s5l8940x-dwc2".

[ ... ]

> +			wifi@3 {
> +				compatible =3D "usb05ac,12a0";
> +				reg =3D <3>;
> +				apple,host-ready-gpios =3D <&gpio 61 0>;
> +				apple,device-ready-gpios =3D <&gpio 59 0>;
> +			};

[Severity: Low]
Should compatible be "usb5ac,12a0" without the leading zero?  usb-device.ya=
ml
requires VID and PID hex values to suppress leading zeroes.

[Severity: High]
Are apple,host-ready-gpios (61) and apple,device-ready-gpios (59) stale
byte-swapped OIPG GPIO numbers?

The touch@0 and wlan_reg_on@6b comments establish that OIPG records use
little-endian (port << 8) | pin (8 pins per port), and that the old touch
reset GPIO 60 came from reading the bytes backwards.  The wifi@3 comment
still places host_ready (61) and device_ready (59) either side of that old
GPIO 60; applying the verified decoding to 0x0507 and 0x0307 yields GPIO 47
and GPIO 31, so 61 and 59 toggle unrelated pads and break the Wi-Fi HSIC
handshake.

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

[Severity: Medium]
Should pmu@74 and its charger child be disabled as the surrounding comments
claim?  The i2c0 comment warns that writing unverified PMU registers can
leave the board unrecoverable and states pmu@74 is disabled, and the comment
right above pmu@74 states there is no charger because register 0x3d is
unverified, yet neither node has status =3D "disabled".

There are also hardware contradictions elsewhere in the file: otgphy
describes wlan_reg_on as SoC GPIO port 0 pin 10 while wlan_reg_on@6b uses
PMU GPIO 10 (and uart3 assigns PMU gpio10 to Bluetooth reset), and the head=
er
comment lists LDO 19+12, compass 0x0e, and gyro 0x68 while the nodes use LDO
15+19, 0x0d, and 0x6a.

[ ... ]

> +				touch_ana: touch_ana@22 {
> +					compatible =3D "apple,pmu-pwrsw";
> +					reg =3D <0x22>;
> +					mask =3D <0x02>;
> +					enable =3D <0x02>;
> +				};

[Severity: Low]
Should the pmu@74 child nodes (touch_ana@22, touch_ldo@23, touch_32k@61,
wlan_reg_on@6b) use generic hyphenated names such as regulator@22 instead of
underscored board-specific names, and should pmu@74 and charger carry
status =3D "disabled" to match the comments above them?

[ ... ]

> +			codec: codec@4a {
> +				compatible =3D "cirrus,cs42l63";
> +				reg =3D <0x4a>;
> +				#sound-dai-cells =3D <0>;
> +				status =3D "disabled";
> +			};

[Severity: Low]
Do several node names violate Devicetree generic naming rules and dtc strict
checks?  The underscored pmu@74 children trigger dtc -Wnode_name_chars_stri=
ct
warnings while charger lacks a reg property under #address-cells =3D <1>;
refclk24mhz uses a deprecated fixed-clock name and duplicates uart_clk
(24 MHz); and codec@4a, touch@0, gyro@6a, spi1-ps@f1010e8, gfx-sys-ps@f1010=
24,
gfx-ps@f101028, and hdq@2a00000 use non-generic names (such as codec instead
of audio-codec).

[ ... ]

> +			gyro@6a {
> +				compatible =3D "st,l3g4200d-gyro";
> +				reg =3D <0x6a>;

[Severity: Low]
Can gyro@6a and the other non-generic or underscored node names be renamed =
to
satisfy dtc W=3D2 and DTS maintainer conventions?  gyro@6a should be
gyrometer@6a (or gyroscope@6a), touch@0 should be touchscreen@0, refclk24mhz
should use a clock-* name (or share uart_clk), the pmgr clock gates should
use generic clock names, and the four underscored pmu@74 children should dr=
op
underscores to clear check_node_name_chars_strict() warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-1-6c99c9cd67e9@gmail.com?part=3D1
