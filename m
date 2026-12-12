Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099485;
	b=lbbY3HNPIGAdm1khlnduz9oBVey1WLYxB8zJ094EC4tu+1Tcbz3O+bmOQiiZDR9ON/qn
	 32I4PQT+HqZXjZ3YFWFKHAcOwxAqdYgz17IHyLTmE4eIEux/tS6YPy0l9GLzs/MKfz0eS
	 ZSpF9I7l41FaE2Twa0zEXjlzPpHPw64/mzBKAB7dxz0de9DPZOBaJ0Locp3B1gYuVv0I4
	 e/v3Swwn0s4N7Vt7bMI9YEKdEYboq8VaICwxA2aWMnFKl5JOhWb6VWxGyV5NLlE4WMWed
	 ZUGb5GmBox21qEVKXjwKZytqRYTKIYfiwianq0wYZyvZD/zpM7qkkvqm2xT52J5JDhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XejKh0t+9/zrRvksX8awU4BlzVCKT5U6k4o5d69MDI0=;
	b=l8oehTwRn35EoQjvIBA6XJa8AFOOgpyTriavR8rwvemeECMJb0JhWiB8IcedxVuzeQhn
	 Lp7T5zSuQYHNxTxe0u/ydFLQbqS7DY09VkWS3Uz9+IyZxOYaOnoD/YbmXO/YCkUamSOnM
	 BMx+zJgUcNEWyXbvfd3TkxfsvWMjlzYjw9C/GSTi7FnpIx4reLzZ/d/i/S8qGJcFfOxux
	 0cr8ZBfXTl76MYZL9gz23n+GrD9T/1zyiZc6kF+LwGqe46Ift7XA4EXg0IjmDNvDf+DC0
	 BCOF9NVkdHx5VzLIBK5k9LPBlgmegFEa1FRjRdH7G//D6XzIbIDfhq11xwEHFOFtcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=my+EUZ0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14681606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 18:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=my+EUZ0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 800C01F01565;
	Sat, 12 Dec 2026 18:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099484;
	bh=XejKh0t+9/zrRvksX8awU4BlzVCKT5U6k4o5d69MDI0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=my+EUZ0qDQfxEknsoAkvW/yZ36R7R5zO2FTkO61Kag06azPJHlOUsHpKacvR1OSdF
	 Y8uxTfSskt1rWkd3s8/fCW6nnQ4sKrLMFUwpbLnTG6ZEECmav7tDvQpziETS5WrXWh
	 hMQYVmSjdPgsYWGdA/4d7RDeGjG30ROS2TSY9mJ6iJ73M2+GS+/oZLjjUC1qWL6nnu
	 QybopZJjMb4tjdsyIVplbEZuqu52oA24j4vuzPap638/Qi7WKy552+73nWEY6/Ihpd
	 sp6epCXDkgZXCcixwasSORd4bvjZ+/G00fq0pgqufirxyk/3+HVhz9gZXfaA+N9F57
	 MWI3uaT5Uctpg==
Message-ID: <sashiko-outbox-265864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] ARM: dts: apple: Add Apple iPhone 4S (N94AP /
 S5L8940X) device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-n94ap-dts-v1-2-77da2825c743@gmail.com>
References: <20261212-b4-n94ap-dts-v1-0-77da2825c743@gmail.com>
 <20261212-b4-n94ap-dts-v1-2-77da2825c743@gmail.com>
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
Date: Sat, 12 Dec 2026 18:18:04 +0000

Thank you for your contribution! Sashiko AI review found 18 potential
issues to consider:
- [High] ARM: dts: apple: 2 MiB no-map cpu-reset@80000000 breaks boot
  and SMP
- [High] ARM: dts: apple: ehci wifi@3 GPIOs use byte-swapped OIPG pin
  numbers
- [Medium] ARM: dts: apple: Makefile unwired from Kbuild and missing
  SPDX header
- [Medium] ARM: dts: apple: s5l8940x-iphone4s.dts violates DT binding
  schemas
- [Medium] ARM: dts: apple: uart0 omits apple,s5l8940x-uart, clearing 24
  MHz clock bit
- [Medium] ARM: dts: apple: gyro@6a uses I2C address 0x6a invalid for
  L3G4200D
- [Low] ARM: dts: apple: underscored PMU names, non-generic names,
  duplicate clock
- [Low] ARM: dts: apple: gpio-keys child names violate gpio-keys.yaml
  schema
- [Low] ARM: dts: apple: comments contradict active nodes and cite
  out-of-tree paths
- [Low] ARM: dts: apple: incompatible UART compatibles violate
  samsung_uart.yaml
- [Low] ARM: dts: apple: pmgr overlaps sibling MMIO ranges and is
  disabled
- [Low] ARM: dts: apple: simple-framebuffer duplicates reg and omits
  display
- [Low] ARM: dts: apple: PL310 node defines two reg ranges violating
  l2c2x0.yaml
- [Low] ARM: dts: apple: dwc2, ehci, and wifi@3 violate USB DT bindings
- [Low] ARM: dts: apple: cpus uses unlisted enable-method and
  undocumented prop
- [Low] ARM: dts: apple: aic node uses generic apple,aic1 without SoC
  compatible
- [Low] ARM: dts: apple: aic has unused apple,main-cpus and omits PMGR
  gate
- [Low] ARM: dts: apple: undocumented ti,ts3a8235 and cirrus,cs42l63
  compatibles
--

commit a68d159550178e2517b163d2827a5ffd6b4b1de4
Author: Shashwath <shashwath.manjunath@gmail.com>

ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree

This commit adds the Apple iPhone 4S (N94AP / S5L8940X) devicetree source
and a new arch/arm/boot/dts/apple/Makefile entry to build its DTB.

> diff --git a/arch/arm/boot/dts/apple/Makefile b/arch/arm/boot/dts/apple/M=
akefile
> new file mode 100644
> index 0000000000000..39958e03cc09d
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/Makefile
> @@ -0,0 +1 @@
> +dtb-$(CONFIG_ARCH_APPLE_S5L) +=3D s5l8940x-iphone4s.dtb

[Severity: Medium]
Should arch/arm/boot/dts/Makefile also add subdir-y +=3D apple?  Even after
commit "ARM: apple: Add S5L8940X (A5) SoC and driver support", Kbuild never
descends into arch/arm/boot/dts/apple/, so s5l8940x-iphone4s.dtb is never
built by make dtbs, make dtbs_check, or CONFIG_OF_ALL_DTBS=3Dy.

This Makefile is also missing an SPDX-License-Identifier header.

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
> +	model =3D "Apple iPhone 4S (iPhone4,1)";

[Severity: Medium]
Does this root compatible list fail make dtbs_check against
Documentation/devicetree/bindings/arm/apple,s5l8940x.yaml?

That binding defines compatible as a flat single-string enum rather than an
items list, and Documentation/devicetree/bindings/arm/apple.yaml uses
"apple,arm-platform" rather than "apple,arm".  Several other nodes in this
DTS also fail schema checks or use undocumented compatibles and properties
(including pmgr's "apple,s5l8940x-pmgr", "syscon" and sgx's
apple,brn-31195).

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

[Severity: Low]
Will setting both reg and memory-region here trigger a boot warning?  Both
simpledrm (simplefb_get_memory_of()) and simplefb (simplefb_parse_dt()) log
a warning preferring memory-region over reg when both are present.

This node also omits the display phandle to display-controller@a104000
required by simple-framebuffer.yaml for native display handover.  In
addition, fb_region sits above memory@80000000, so its no-map property has
no effect on memblock.memory.

[ ... ]

> +	/* 512 MiB from 0x80000000; the framebuffer iBoot leaves sits above
> +	 * this, at the top of DRAM. */
> +	memory@80000000 {
> +		device_type =3D "memory";
> +		reg =3D <0x80000000 0x1f8f4000>;
> +	};
> +
> +	reserved-memory {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		ranges;
> +
> +		/* 640 x 960 x 4 =3D 2.4 MiB, at iBoot's address (above this RAM
> +		 * node's end, so Linux never allocates over it) */
> +		fb_region: framebuffer@9f8f4000 {
> +			reg =3D <0x9f8f4000 0x258000>;
> +			no-map;
> +		};
> +
> +		/* a core leaves reset at physical 0, an alias of this page;
> +		 * platsmp.c keeps its trampoline here (2 MiB PMD-aligned) */
> +		cpu_reset_page: cpu-reset@80000000 {
> +			reg =3D <0x80000000 0x200000>;
> +			no-map;
> +		};
> +	};

[Severity: High]
Does reserving 2 MiB at 0x80000000 with no-map conflict with swapper_pg_dir
and the kernel image on ARM32 boot?

With PHYS_OFFSET =3D 0x80000000, arm_memblock_init() reserves swapper_pg_dir
at 0x80004000 and the kernel image at 0x80008000 before
early_init_fdt_scan_reserved_mem() runs, so early_init_dt_reserve_memory()
rejects this 2 MiB no-map region with -EBUSY.  As a result,
[0x80000000, 0x80004000) is handed to the buddy allocator, and in commit
"ARM: apple: Add S5L8940X (A5) SoC and driver support"
apple_smp_prepare_cpus() calls ioremap(0x80000000, 0x100), hitting
WARN_ON(memblock_is_map_memory()) in __arm_ioremap_pfn_caller() and
returning NULL so CPU1 never boots.  Even if the no-map reservation
succeeded, prepare_page_table() would clear early boot PMDs above
PAGE_OFFSET + 2 MiB.

Reserving a 4 KiB page at 0x80000000 without no-map (using mapped RAM with
cache maintenance in platsmp.c), or starting memory@80000000 above the
hardware-reserved region, would avoid this conflict.

> +	cpus {
> +		#address-cells =3D <1>;
> +		#size-cells =3D <0>;
> +		apple,cpu-reset-page =3D <&cpu_reset_page>;
> +
> +		/* MPIDR 0x80000900, the S5L8940X's cluster id 9 (as the iPad
> +		 * 2's; the mini's 32 nm part is 0xa).  The ADT's
> +		 * function-enable_core masks are 1 and 2. */
> +		cpu0: cpu@900 {
> +			device_type =3D "cpu";
> +			compatible =3D "arm,cortex-a9";
> +			reg =3D <0x900>;
> +			enable-method =3D "apple,pmgr-core";
> +		};
> +
> +		cpu1: cpu@901 {
> +			device_type =3D "cpu";
> +			compatible =3D "arm,cortex-a9";
> +			reg =3D <0x901>;
> +			enable-method =3D "apple,pmgr-core";
> +		};
> +	};

[Severity: Low]
Will make dtbs_check reject enable-method =3D "apple,pmgr-core" and
apple,cpu-reset-page?

Documentation/devicetree/bindings/arm/cpus.yaml does not list
"apple,pmgr-core" under enable-method (commit "dt-bindings: apple: Add
S5L8940X (A5) and iPhone 4S device bindings" placed it under compatible in
apple,s5l8940x.yaml instead), and apple,cpu-reset-page is undocumented.

> +	l2: cache-controller@3e000000 {
> +		compatible =3D "arm,pl310-cache";
> +		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;

[Severity: Low]
Does giving arm,pl310-cache two reg entries violate
Documentation/devicetree/bindings/cache/l2c2x0.yaml?

That binding restricts reg to maxItems: 1, so make dtbs_check will fail on
this node.  Apple's CIF register block at 0x3fd00000 belongs in its own
node or under a dedicated compatible rather than a second reg entry on
arm,pl310-cache.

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
Do the child node names home, hold, volume-down, and volume-up fail
Documentation/devicetree/bindings/input/gpio-keys.yaml?

The schema requires child node names to have a button, event, key, or
switch prefix or suffix (for example key-home, key-hold, key-volume-down,
key-volume-up) under additionalProperties: false, so dtbs_check rejects
these four nodes.

[ ... ]

> +		aic: interrupt-controller@f200000 {
> +			compatible =3D "apple,aic1";

[Severity: Low]
Should the AIC node include a SoC-specific compatible such as
"apple,s5l8940x-aic" ahead of "apple,aic1"?  Using only a generic versioned
compatible goes against writing-bindings.rst and prevents future kernels
from handling S5L8940X-specific AIC quirks without breaking DT ABI.

> +			reg =3D <0xf200000 0x10000>;
> +			interrupt-controller;
> +			#interrupt-cells =3D <1>;
> +			#address-cells =3D <0>;
> +			apple,main-cpus =3D <2>;
> +		};

[Severity: Low]
Is apple,main-cpus needed here when /cpus already describes the CPU
topology?  In commit "ARM: apple: Add S5L8940X (A5) SoC and driver
support", irq-apple-aic1.c never reads apple,main-cpus.

At the same time, irq-apple-aic1.c notes that AIC1 depends on PMGR gate
0x4D staying ungated, yet this node models no clocks or power-domains
reference (and apple,aic1.yaml forbids both via additionalProperties:
false).

[ ... ]

> +		/* UART0: the 30-pin connector's serial console (ADT uart0,
> +		 * "boot-console"). */
> +		uart0: serial@2500000 {
> +			compatible =3D "apple,s5l-uart", "samsung,s3c6400-uart";
> +			reg =3D <0x2500000 0x1000>;
> +			interrupts =3D <21>;
> +			clocks =3D <&uart_clk>, <&uart_clk>;
> +			clock-names =3D "uart", "clk_uart_baud0";
> +			status =3D "okay";
> +		};

[Severity: Medium]
Should uart0 include "apple,s5l8940x-uart" in its compatible string like
uart3 does?

In commit "ARM: apple: Add S5L8940X (A5) SoC and driver support",
drivers/tty/serial/samsung_tty.c binds "apple,s5l-uart" to
s5l_serial_drv_data instead of s5l8940x_serial_drv_data.  During
s3c24xx_serial_probe() -> s3c24xx_serial_init_port() ->
s3c24xx_serial_resetport(), S3C2410_UCON is masked with
info->clksel_mask | info->ucon_mask (which excludes BIT(10)) and ORed with
cfg->ucon, clearing S5L8940X_UCON_CLK_24M that iBoot set on the boot
console while baud divisors are still computed for 24 MHz.

> +		uart3: serial@2800000 {
> +			compatible =3D "apple,s5l8940x-uart", "apple,s5l-uart",
> +				     "samsung,s3c6400-uart";
> +			reg =3D <0x2800000 0x1000>;
> +			interrupts =3D <24>;
> +			clocks =3D <&uart_clk>, <&uart_clk>;
> +			clock-names =3D "uart", "clk_uart_baud0";
> +			status =3D "disabled";

[Severity: Low]
Does pairing "apple,s5l-uart" with "samsung,s3c6400-uart" on uart0 and
uart3 fail Documentation/devicetree/bindings/serial/samsung_uart.yaml?

That schema treats both as standalone single-string compatibles, does not
list "apple,s5l8940x-uart", and requires 3 clocks for samsung,s3c6400-uart
while enforcing maxItems: 2 for apple,s5l-uart, making the combination
unsatisfiable under dtbs_check.

[ ... ]

> +		/* Not driven; platsmp.c maps it to start CPU1 (PMGR +0x1214,
> +		 * +0x1220, the ADT's function-enable_core). */
> +		pmgr: power-management@f100000 {
> +			compatible =3D "apple,s5l8940x-pmgr", "syscon";
> +			reg =3D <0xf100000 0x7000>;
> +			status =3D "disabled";
> +		};

[Severity: Low]
Should spi1_ps, wdt, gfx_sys_ps, and gfx_ps be child nodes under pmgr
rather than overlapping siblings on soc@30000000?  Their reg ranges all
fall inside pmgr's 0xf100000..0xf107000 window, so moving those drivers
from raw of_iomap() to devm_platform_ioremap_resource() would fail with
-EBUSY.

Marking pmgr status =3D "disabled" also contradicts platsmp.c in commit
"ARM: apple: Add S5L8940X (A5) SoC and driver support", which actively maps
it to start and stop CPU1.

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
Do dwc2, ehci, and wifi@3 fail the upstream USB DT schemas?

dwc2 matches dwc2.yaml via "snps,dwc2", which rejects the unlisted
"apple,s5l8940x-dwc2" compatible and requires clocks and clock-names.  ehci
matches generic-ehci.yaml with unevaluatedProperties: false, which rejects
"apple,s5l8940x-ehci" and apple,hsic-ports.  In wifi@3 below,
"usb05ac,12a0" has a leading zero violating usb-device.yaml (should be
"usb5ac,12a0"), and apple,host-ready-gpios / apple,device-ready-gpios are
undocumented.

[ ... ]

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
byte-swapped OIPG decoding here?

The spi1/touch@0 comment explains that OIPG records are little-endian
(port << 8) | pin with 8 pins per port, and notes that GPIO 60 was the old
byte-swapped mistake for touch reset (actually GPIO 39).  Under that
corrected decoding, raw bytes 07 05 and 07 03 are 0x0507 (port 5 pin 7 =3D
GPIO 47) and 0x0307 (port 3 pin 7 =3D GPIO 31), not 61 and 59.  In commit
"ARM: apple: Add S5L8940X (A5) SoC and driver support",
brcmf_usb_hsic_host_ready() drives apple,host-ready-gpios as an output, so
GPIO 61 will toggle an unrelated SoC pad and break the HSIC Wi-Fi firmware
handshake.

[ ... ]

> +			 * Not here yet, and why:
> +			 *  - no system-power-controller: the D1946's shutdown sequence is
> +			 *    a different chip's, and the D1881's is not reversed yet
> +			 *  - no backlight: the panel is already lit by the strings iBoot
> +			 *    set up (0x3a..0x3c read 0x0a/0x0f/0x0e, and the bit the kext
> +			 *    calls the string enable, 0x10, is clear in all three), so
> +			 *    writing there would be a guess at what keeps it lit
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
Can the stale comments in this file be reconciled with the active nodes?

The i2c0 and pmu@74 comments say pmu@74 is disabled and has no charger,
yet both pmu@74 and its charger child are enabled.  Likewise, otgphy's
comment describes wlan_reg_on as a fixed regulator on SoC GPIO port 0 pin
10 (contradicting wlan_reg_on@6b on PMU GPIO 10 and uart3's comment
attributing PMU GPIO 10 to Bluetooth reset), the header cites LDO 19 +
LDO 12, compass 0x0e, gyro 0x68, and CLCD 0x3a100000 instead of the active
node values, and several comments reference out-of-tree paths such as
tools/n94-extract-firmware.py, docs/research/p105-mesa.md, and /tmp/ev0.bin.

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

[Severity: Low]
Do the underscores in touch_ana@22, touch_ldo@23, touch_32k@61, and
wlan_reg_on@6b trigger dtc W=3D2 (-Wnode_name_chars_strict) warnings?  These
should use generic hyphenated node names such as regulator@22.

Several other nodes also use non-generic names (such as refclk24mhz,
flash-controller@1200000, touch@0, spi1-ps@f1010e8,
power-management@f100000, gfx-sys-ps@f101024, gfx-ps@f101028, pmu@74,
codec@4a, and gyro@6a), and uart_clk and refclk24mhz duplicate the same
24 MHz fixed-clock node.

[ ... ]

> +			headset-switch@3b {
> +				compatible =3D "ti,ts3a8235";
> +				reg =3D <0x3b>;
> +				status =3D "disabled";
> +			};
> +
> +			codec: codec@4a {
> +				compatible =3D "cirrus,cs42l63";
> +				reg =3D <0x4a>;
> +				#sound-dai-cells =3D <0>;
> +				status =3D "disabled";
> +			};

[Severity: Low]
Are "ti,ts3a8235" and "cirrus,cs42l63" documented anywhere under
Documentation/devicetree/bindings/?  Neither compatible has a YAML schema
in this series, which triggers checkpatch UNDOCUMENTED_DT_STRING and
dtbs_check failures even with status =3D "disabled".

[ ... ]

> +			gyro@6a {
> +				compatible =3D "st,l3g4200d-gyro";
> +				reg =3D <0x6a>;
> +				mount-matrix =3D "1", "0", "0",
> +					       "0", "1", "0",
> +					       "0", "0", "1";
> +			};

[Severity: Medium]
Is 0x6a a valid I2C address for "st,l3g4200d-gyro"?

The ST L3G4200D only supports 7-bit addresses 0x68 and 0x69 (matching the
header comment's 0x68), whereas 0x6a belongs to the L3GD20/L3G4IS family.
Depending on which part is populated, st_gyro_i2c_probe() will either fail
I2C transfers at 0x6a or hit a WhoAmI mismatch (0xd4 vs 0xd3) and program
the wrong ODR table (100/200/400/800 Hz instead of 95/190/380/760 Hz).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-n94ap-d=
ts-v1-0-77da2825c743@gmail.com?part=3D2
