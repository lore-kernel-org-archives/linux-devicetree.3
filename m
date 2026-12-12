Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059774;
	b=fRcipZKsluyPjA5HTxCgZvaKyeveiXY7xss55+09Nh0MzoAwI3tKyXIka+W+Ev4Xo7L7
	 OLTnvwliHEno1v6aGAkDSnVFo0BNSlBEJsNzc91b2lAmBy4gwqbEqsW0/Ng7QGxxe2La4
	 Am4shSyBJQA9fkOuzX+MIeuyTm0mr6R0xWXHtPKU5UB+jS1+wmCSpW/oAR7hOzg4JLhfj
	 SKSCBumY8qDzfoZnuRXnbHsB5wkpKkQ6lFPbjy+vlGCCzXbFSUuHNhP5SnKmYW8vshZuN
	 YhLN/yoor9afbEvLezKCZjWAkoUOyPtqN9+QLIWcgehA4e+BG5IPPoxXlBH3cM/mFPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059774;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N/yApR/N0GzpWO4XMiKYdW7YzAj3W6HgbIxnBj4/54U=;
	b=AywQTSUn8TEQV+NAW5/1IGYk5QnmwWA8HUjwSKN0dMstyv/zNIAsBgkjGr5uGyLPfMhx
	 rRsI3cK/yrV+pOj/e83PihOuaCYAqSWBd6ZrXl35Lt6UtBFGDQ5vsG2PdCr93d65YNeF8
	 gCyCc504dz9bxKB6EWYe3VRNu5UOuOwQrP7ZvqCHgHkI4N/Qk5wWYAVsHkWHNtdbRg91e
	 c9Hmg0VxI50EMQlz/mutuNaniIzQy7ZFWJORexzN2j4XXD8y/9uO3dLejBGle8ISYt7qH
	 xyHfu3GQrYKlfxyuJQ2ylCq9cHbXHaeXtMAdjoz3Z6m8PXWE6UF9q8YIrW5w40PD2yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODXYWIaQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8FE606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODXYWIaQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593FB1F00936;
	Sat, 12 Dec 2026 07:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797059774;
	bh=N/yApR/N0GzpWO4XMiKYdW7YzAj3W6HgbIxnBj4/54U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ODXYWIaQgmWYQ4m2v8OZfUlSaY+sD7wT1OasDdyLFvm9MlGJTw1kmrUWDIU+8sHa2
	 jPN4WF0EAc9giE21Fu+83KIAmvEYHPJKqYSihWhTTGrAdJVXBTnlpVEwBx1rQ1e7v/
	 WhIWgj3YSK/uTA/Za+H6I00u3UOq2h3QRiX3YuPrBxQCJXZE+8L9T/WEccdjLCIcj7
	 E7O/EyxTVwVCC4YL0D4VHqs+Q1fipzNwOEtoTM42AvDpZrJF44Q1hO/bHfW+LGMN3z
	 +FRGQ5OkgoMxc57RMTLvH2E2HE2Hah/IJO90ergDPLGjAaB3tZ4/zdd1hboMlMPRow
	 d+bRTxowK/GBg==
Message-ID: <sashiko-outbox-265156@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] ARM: dts: apple: Add Apple iPhone 4S (N94AP /
 S5L8940X) device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-1-01c7eb3459b1@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-01c7eb3459b1@gmail.com>
 <20261211-b4-n94ap-dts-v1-1-01c7eb3459b1@gmail.com>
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
Date: Sat, 12 Dec 2026 07:16:13 +0000

Thank you for your contribution! Sashiko AI review found 20 potential
issues to consider:
- [High] ARM: dts: apple: ehci wifi@3 GPIOs use byte-swapped OIPG pin
  numbers
- [High] ARM: dts: apple: non-PMD no-map cpu-reset@80000000 breaks ARM32
  paging setup
- [Medium] ARM: dts: apple: s5l8940x-iphone4s.dts is omitted from Kbuild
  Makefiles
- [Medium] ARM: dts: apple: simple-framebuffer placed under root with
  duplicate reg
- [Medium] ARM: dts: apple: bootargs keep mismatched polling earlycon
  permanently
- [Medium] ARM: dts: apple: incompatible UART compatibles and wrong
  s3c6400 earlycon
- [Medium] ARM: dts: apple: gyro@6a uses I2C address 0x6a invalid for
  st,l3g4200d-gyro
- [Medium] ARM: dts: apple: s5l8940x-iphone4s.dts violates upstream DT
  binding schemas
- [Low] ARM: dts: apple: chosen bootargs hardcodes iomem=3Drelaxed
- [Low] ARM: dts: apple: chosen hardcodes debug bootargs, MACs, and
  initrd range
- [Low] ARM: dts: apple: DT schema violations and
  non-generic/underscored names
- [Low] ARM: dts: apple: l2 cache-controller violates l2c2x0.yaml reg
  maxItems
- [Low] ARM: dts: apple: pmgr@f100000 reg overlaps sibling nodes on
  simple-bus
- [Low] ARM: dts: apple: dwc2, ehci, and wifi@3 violate USB devicetree
  bindings
- [Low] ARM: dts: apple: gpio-keys child names violate gpio-keys.yaml
  schema
- [Low] ARM: dts: apple: non-generic names, underscores, and duplicate
  24 MHz clock
- [Low] ARM: dts: apple: DTS comments contradict active PMU, GPIO, and
  sensor nodes
- [Low] ARM: dts: apple: l2 cache-controller reg violates l2c2x0.yaml
  maxItems
- [Low] ARM: dts: apple: pmgr overlaps sibling MMIO ranges and is marked
  disabled
- [Low] ARM: dts: apple: memory node uses iPad framebuffer end address
--

commit 6104de7ccf62314e48542bf5a0e023db9069bb7c
Author: Shashwath <shashwath.manjunath@gmail.com>

ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree

This commit adds the devicetree source for the Apple iPhone 4S (N94AP /
S5L8940X), describing its memory map, CPUs, L2 cache, interrupt and GPIO
controllers, storage, display, USB, GPU, PMU, and I2C sensors.

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> new file mode 100644
> index 0000000000000..fb0d8561012e9
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts
> @@ -0,0 +1,801 @@

[ ... ]

> +/ {
> +	compatible =3D "apple,n94ap", "apple,s5l8940x", "apple,arm";
> +	model =3D "Apple iPhone 4S (iPhone4,1)";

[Severity: Medium]
Is s5l8940x-iphone4s.dts wired into Kbuild?  This commit neither creates
arch/arm/boot/dts/apple/Makefile nor adds subdir-y +=3D apple to
arch/arm/boot/dts/Makefile, and even after the follow-up patches in this
series subdir-y +=3D apple is still missing from arch/arm/boot/dts/Makefile.
As a result, make dtbs, make dtbs_check, and CONFIG_OF_ALL_DTBS never build
or validate this devicetree.

[Severity: Medium]
Does this devicetree conform to upstream DT binding schemas?  Even with the
later binding and driver commits in this series, several nodes fail
dtbs_check or introduce undocumented ABI:

- The root compatible uses "apple,arm" instead of "apple,arm-platform"
  required by Documentation/devicetree/bindings/arm/apple.yaml.
- /cpus uses undocumented apple,cpu-reset-page, and cpu@900 / cpu@901 use
  enable-method =3D "apple,pmgr-core", which is missing from
  Documentation/devicetree/bindings/arm/cpus.yaml.
- uart0 and uart3 combine mutually exclusive apple,s5l-uart and
  samsung,s3c6400-uart compatibles with contradictory clock rules in
  samsung_uart.yaml.
- l2 provides two reg entries on arm,pl310-cache (l2c2x0.yaml allows one).
- dwc2 and ehci use unlisted compatibles, omit required dwc2 clocks, and
  add undocumented apple,hsic-ports / apple,host-ready-gpios /
  apple,device-ready-gpios properties rejected by dwc2.yaml and
  generic-ehci.yaml.
- sgx uses undocumented apple,brn-31195, and ti,ts3a8235 and cirrus,cs42l63
  have no DT bindings under Documentation/devicetree/bindings/.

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
Should bootargs permanently keep a polling earlycon via keep_bootcon and
ignore_loglevel?  In register_console(), keep_bootcon prevents the CON_BOOT
earlycon from unregistering once real consoles come up, so every printk at
any log level stalls the CPU in samsung_early_putc() while performing
unsynchronized polling MMIO against the same UART0 registers driven by
samsung-uart.  In addition, earlycon=3Ds3c6400 uses UPIO_MEM byte writes and
S3C2440_UFSTAT_TXFULL instead of apple_s5l_early_console_setup()'s
UPIO_MEM32 and S3C2410_UFSTAT_TXFULL.

[Severity: Low]
Should iomem=3Drelaxed be hardcoded in the board's default bootargs?  It
clears strict_iomem_checks in kernel/resource.c, unconditionally disabling
CONFIG_IO_STRICT_DEVMEM, IORESOURCE_EXCLUSIVE, and revoke_iomem()
protections for /dev/mem on every boot.

[Severity: Low]
chosen embeds bring-up policy (root=3D/dev/ram0, panic=3D10, lpj=3D5000000),
static colliding USB gadget MAC addresses, and identical dummy
linux,initrd-start / linux,initrd-end placeholders while omitting
stdout-path.  Runtime boot policy and initrd bounds belong in the
bootloader rather than the static board DTS.

[ ... ]

> +	memory@80000000 {
> +		device_type =3D "memory";
> +		reg =3D <0x80000000 0x1f6fc000>;
> +	};

[Severity: Low]
Does reg =3D <0x80000000 0x1f6fc000> strand 2016 KiB of usable DRAM?  The
iPhone 4S framebuffer starts at 0x9f8f4000 rather than the iPad's
0x9f6fc000, leaving an unmapped 0x1f8000-byte gap between memory@80000000
and fb_region.

[ ... ]

> +		/* a core leaves reset at physical 0, an alias of this page;
> +		 * platsmp.c keeps its trampoline here */
> +		cpu_reset_page: cpu-reset@80000000 {
> +			reg =3D <0x80000000 0x1000>;
> +			no-map;
> +		};

[Severity: High]
Does marking a 4 KiB no-map region at 0x80000000 break ARM32 paging setup
during early boot?

With [0x80000000, 0x80001000) marked MEMBLOCK_NOMAP, the first usable
memblock starts at 0x80001000, which is not PMD_SIZE-aligned.
adjust_lowmem_bounds() then marks [0x80001000, 0x80200000) as
MEMBLOCK_NOMAP too, silently losing 2044 KiB of lowmem and merging
memblock.memory.regions[0] into [0x80000000, 0x80200000).
prepare_page_table() next calls pmd_clear() from __phys_to_virt(0x80200000)
to VMALLOC_START, clearing active early boot L1 entries covering the
running kernel image above PAGE_OFFSET + 2 MiB.

In addition, map_kernel() still maps physical 0x80000000 as MT_MEMORY_RWX
while platsmp.c calls ioremap(reset_page, 0x100), creating an ARMv7
mismatched memory-attribute alias (MT_MEMORY_RWX vs MT_DEVICE).  Removing
no-map here also requires updating platsmp.c to avoid ioremap() on mapped
RAM.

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
Should framebuffer0 live under /chosen instead of the root node?
of_platform_default_populate_init() only checks children of /chosen for
"simple-framebuffer" to call sysfb_disable(NULL).

Specifying both reg and memory-region also triggers an unconditional probe
warning in simplefb_parse_dt() and simplefb_get_memory_of().  In addition,
framebuffer0 omits the display phandle to display-controller@a104000
required by simple-framebuffer.yaml for driver handover, and fb_region sits
outside /memory.

[ ... ]

> +	l2: cache-controller@3e000000 {
> +		compatible =3D "arm,pl310-cache";
> +		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;

[Severity: Low]
Does giving arm,pl310-cache two reg entries violate
Documentation/devicetree/bindings/cache/l2c2x0.yaml?  That schema restricts
reg to maxItems: 1, so Apple's CIF register block at 0x3fd00000 should be
modeled as a separate node or under a dedicated binding.

[Severity: Low]
Even though apple_s5l_cif_l2_on() in commit "ARM: apple: Add S5L8940X (A5)
SoC and driver support" maps reg index 1 via of_iomap(np, 1), embedding
Apple's CIF region inside the generic arm,pl310-cache node still fails
dtbs_check against l2c2x0.yaml (maxItems: 1 with additionalProperties:
false).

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
uart_clk and refclk24mhz define two identical 24 MHz fixed-clock nodes that
can be consolidated, and refclk24mhz does not follow fixed-clock.yaml's
preferred clock-<freq> naming.  Several other nodes also use non-generic
names or underscores that trigger dtc W=3D2 warnings (touch_ana@22,
touch_ldo@23, touch_32k@61, wlan_reg_on@6b, touch@0, pmu@74, codec@4a,
gyro@6a, spi1-ps@f1010e8, gfx-sys-ps@f101024, gfx-ps@f101028, hdq@2a00000,
and power-management@f100000).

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
home, hold, volume-down, and volume-up do not match the patternProperties
in Documentation/devicetree/bindings/input/gpio-keys.yaml, which require
button, event, key, or switch as a prefix or suffix (for example key-home,
key-hold, key-volume-down, key-volume-up).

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
> +			reg =3D <0x2800000 0x1000>;
> +			interrupts =3D <24>;
> +			clocks =3D <&uart_clk>, <&uart_clk>;
> +			clock-names =3D "uart", "clk_uart_baud0";
> +			status =3D "disabled";

[Severity: Medium]
Can uart0 and uart3 combine apple,s5l-uart and samsung,s3c6400-uart?  In
Documentation/devicetree/bindings/serial/samsung_uart.yaml those two
compatibles have mutually unsatisfiable clock rules (3 clocks for
samsung,s3c6400-uart vs maxItems: 2 for apple,s5l-uart), and uart0 also
omits apple,s5l8940x-uart.

Similarly, earlycon=3Ds3c6400,0x32500000 in chosen/bootargs selects
s3c2440_early_console_setup() (8-bit UPIO_MEM writes and
S3C2440_UFSTAT_TXFULL bit 14) instead of earlycon=3Ds5l
(apple_s5l_early_console_setup(), UPIO_MEM32 and S3C2410_UFSTAT_TXFULL bit
9), risking dropped earlycon output or bus faults.

[ ... ]

> +		/* Not driven; platsmp.c maps it to start CPU1 (PMGR +0x1214,
> +		 * +0x1220, the ADT's function-enable_core). */
> +		pmgr: power-management@f100000 {
> +			compatible =3D "apple,s5l8940x-pmgr", "syscon";
> +			reg =3D <0xf100000 0x7000>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Does pmgr@f100000 overlap sibling MMIO windows on simple-bus?  Its
0xf100000..0xf107000 range encloses spi1_ps@f1010e8, wdt@f103020,
gfx_sys_ps@f101024, and gfx_ps@f101028; sub-blocks inside the PMGR aperture
should be child nodes of pmgr or accessed via syscon/regmap.

[Severity: Low]
Why is pmgr marked status =3D "disabled" when platsmp.c actively maps and
writes it to bring up and power down CPU1?  Adding a standard
of_device_is_available() check in platsmp.c would stop CPU1 from booting,
and switching these overlapping sibling nodes from raw of_iomap() to
devm_platform_ioremap_resource() would fail with -EBUSY.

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
> +			#address-cells =3D <1>;
> +			#size-cells =3D <0>;
> +			status =3D "okay";

[Severity: Low]
Do dwc2, ehci, and wifi@3 pass USB DT schema validation?  dwc2 omits the
clocks and clock-names required by dwc2.yaml and adds unlisted
apple,s5l8940x-dwc2; ehci adds apple,s5l8940x-ehci and apple,hsic-ports
which generic-ehci.yaml rejects under unevaluatedProperties: false; and
wifi@3 uses "usb05ac,12a0" with a leading zero instead of "usb5ac,12a0" per
usb-device.yaml.

> +			/*
> +			 * The combo on that port, so the USB core has a node to
> +			 * hand it (usb_of_get_device_node matches the child's reg
> +			 * against the port number).  brcmfmac takes the two
> +			 * out-of-band lines from it: the started firmware answers
> +			 * nothing until it has seen the host wake (HOST_READY low
> +			 * and high once), and tells the host it is ready on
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
Are apple,host-ready-gpios and apple,device-ready-gpios still using the
byte-swapped OIPG GPIO numbers?

As touch@0 and wlan_reg_on@6b explain, OIPG records are little-endian
(port << 8) | pin, which turned the old wrong touch reset GPIO 60 into
0x0407 (port 4 pin 7, GPIO 39).  Here the comment still cites GPIO 60 as
confirmation, so raw bytes 07 05 and 07 03 decode to 0x0507 (port 5 pin 7,
GPIO 47) and 0x0307 (port 3 pin 7, GPIO 31) rather than 61 and 59.

Because brcmf_usb_hsic_host_ready() in commit "ARM: apple: Add S5L8940X
(A5) SoC and driver support" actively drives apple,host-ready-gpios as an
output, leaving GPIO 61 toggles an unrelated SoC pad and breaks HSIC Wi-Fi
firmware bring-up.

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
Several comments in this file contradict the active DTS nodes: i2c0 and
pmu@74 state that the PMU is disabled and has no charger, yet both pmu@74
and its charger child are enabled.  Likewise, otgphy says wlan_reg_on is
SoC GPIO port 0 pin 10 whereas wlan_reg_on@6b is PMU GPIO 10 (which uart3
attributes to Bluetooth reset), and the file header lists LDO 19 + LDO 12,
compass 0x0e, and gyro 0x68 instead of LDO 15 + LDO 19, 0x0d, and 0x6a.

[ ... ]

> +				touch_ana: touch_ana@22 {
> +					compatible =3D "apple,pmu-pwrsw";
> +					reg =3D <0x22>;
> +					mask =3D <0x02>;
> +					enable =3D <0x02>;
> +				};

[Severity: Low]
touch_ana@22, touch_ldo@23, touch_32k@61, and wlan_reg_on@6b use
underscores in node names (triggering dtc node_name_chars warnings) and
non-generic names.  Together with the gpio-keys child names and missing
dwc2 clocks/clock-names, these will fail dtc and make dtbs_check once the
DTS is wired into Kbuild.

[ ... ]

> +			gyro@6a {
> +				compatible =3D "st,l3g4200d-gyro";
> +				reg =3D <0x6a>;
> +				mount-matrix =3D "1", "0", "0",
> +					       "0", "1", "0",
> +					       "0", "0", "1";
> +			};

[Severity: Medium]
Can st,l3g4200d-gyro sit at I2C address 0x6a?  The ST L3G4200D only
supports 7-bit addresses 0x68 and 0x69 (matching the file header's 0x68
note), whereas 0x6a belongs to the L3GD20 / L3G4IS family.

If the L3G4200D is at 0x68 it will not be found; if an L3GD20 / L3G4IS is
at 0x6a, binding st,l3g4200d-gyro triggers a WhoAmI mismatch (0xd4 vs 0xd3)
and applies the wrong ODR settings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-01c7eb3459b1@gmail.com?part=3D1
