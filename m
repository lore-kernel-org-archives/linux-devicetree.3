Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797058684;
	b=twD2utHgzAXNVPxw6LM8FjbrYeXTRSq58+LDpI8THXwDZCZ1FwWIHIGFRKCdklMbR2Os
	 oHEFmnFDh8+g61iibM6w4QqK+AevUgaT+ZvaeJgsfWMB8auwp3hr5IIQTVG5h9lVl+4jt
	 4Dl3H503w1Q4vGuLxbH9xolMzS8j2o3CxJfYvY2YB0HRR0oe8px76tCjt3+67zlJHxPhl
	 QTijKOGIYf0KgHmqrQ8C7sK9My7V2wqzYDnvWxXfzNqQyFpVE7ePIgkj/MRpLmtP2Z3Ap
	 lKvhtKczQ7gprm24Mz4dvv1F9w0goz1aQYNWfXdveQr+U1uDPZGMgYHaEVaJ3m/qIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797058684;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JDvZsria8neLLKeXr72oLl0dAqif9mrTLCXHA8vr7j8=;
	b=i2vH774U4oLrdZKVFVapPDhCGsJa6kt7qEx/jh+EUFaJfpslDX9dlsSm3xV6FAN0MtMg
	 rWMCAfY/C2wNcr97XEzdurjDWCAbj704mAWXUZRKzbeckG3dnDseoN6Turc/iD5pzGQY6
	 oxzhWhRBnQlLjw8i/LMeWL1Y/5zNPMz5OW24BXfvJY8jgZJo6yQnu2nj0lbne8pIjEGYs
	 iRTnUkSiy1dTAbzlcbNXQtGl/CeuRngMXBmk+d9woHDJo1vZ4xEfsRbtB2Q2Pf/Oj9iEt
	 ECi1WH1eIeKSPXOtFT5HqCQrjgXShgmUJ8qIafpz0DXLr1HwLGQ+7GNo39ipaXSxPEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2O8uIao;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4BC606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y2O8uIao
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81741F00936;
	Sat, 12 Dec 2026 06:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797058684;
	bh=JDvZsria8neLLKeXr72oLl0dAqif9mrTLCXHA8vr7j8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y2O8uIaotZ+LrTfknxfWj8E4uzXD3ukgXkhQ5bq9gPmUztUbqD+NbRM5GKm4VDhGi
	 2ApdTDR7R7J+H1n8Cr6hPruPJ0aJx5Pu/cNxRrcQlAfjr/2rn8ESYv5X+0PWr9kMxd
	 WkYNZhVXKDsRH6BvKYw9xu0n1vpfU2SEbrUDP+Wlv726j40EErnW8OTWXxI1J7a9gh
	 yCr7cZyeqJUqUUeiyVNslEwTlxsTN0g0bYUDOiQw/YoZReMr5lvyLgCJKpD7iYnNSv
	 /spa58PY+2mo/tS2sg58KQR3Y8rnsG0l34vBZdFl7gvmyJcgoyIRPkY8VqVla4YL3y
	 L+DhKwerg5iwA==
Message-ID: <sashiko-outbox-265143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ARM: dts: apple: Add Apple iPhone 4S (N94AP /
 S5L8940X) device tree
Reply-To: sashiko-reviews@lists.linux.dev
To: Shashwath <shashwath.manjunath@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-b4-n94ap-dts-v1-1-cba70d523765@gmail.com>
References: <20261211-b4-n94ap-dts-v1-0-cba70d523765@gmail.com>
 <20261211-b4-n94ap-dts-v1-1-cba70d523765@gmail.com>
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
Date: Sat, 12 Dec 2026 06:58:03 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] ARM: dts: apple: out-of-tree platform, bindings, and
  compatibles
- [High] ARM: dts: apple: invalid UART compatibles break
  s3c24xx_serial_probe()
- [Medium] ARM: dts: apple: s5l8940x-iphone4s.dts not wired into Kbuild
- [Medium] ARM: dts: apple: simple-framebuffer placed under root, not
  chosen
- [Medium] ARM: dts: apple: pl310 cache-controller has two reg entries
- [Medium] ARM: dts: apple: sibling nodes overlap pmgr MMIO register
  range
- [Medium] ARM: dts: apple: unverified pmu and charger enabled against
  comments
- [Medium] ARM: dts: apple: bringup bootargs and dummy initrd in chosen
- [Medium] ARM: dts: apple: cs-gpios placed on SPI child touch@0 instead
  of spi1
- [Medium] ARM: dts: apple: USB dwc2/ehci/wifi@3 violate DT bindings and
  driver ABI
- [Medium] ARM: dts: apple: l2, uart0/uart3, and gpio-keys violate
  upstream DT schemas
- [Medium] ARM: dts: apple: arm,full-line-zero-disable triggers PL310
  Early BRESP disable
- [Low] ARM: dts: apple: non-generic DT node names and underscores in
  PMU children
--

commit a1b726b214e4fccbcad0ea7c56112bfe6c509495
Author: Shashwath <shashwath.manjunath@gmail.com>

ARM: dts: apple: Add Apple iPhone 4S (N94AP / S5L8940X) device tree

This commit adds a devicetree source file for the Apple iPhone 4S
(N94AP / S5L8940X) under arch/arm/boot/dts/apple/.

> diff --git a/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts b/arch/arm/boo=
t/dts/apple/s5l8940x-iphone4s.dts
> new file mode 100644
> index 0000000000000..fb0d8561012e9
> --- /dev/null
> +++ b/arch/arm/boot/dts/apple/s5l8940x-iphone4s.dts

[Severity: Medium]
Can Kbuild compile or validate s5l8940x-iphone4s.dts?

This commit adds a new arch/arm/boot/dts/apple/ directory without wiring
it into arch/arm/boot/dts/Makefile or adding a local Makefile.  Even after
commit "dt-bindings: interrupt-controller: Add Apple AIC1 binding and
Makefile" creates arch/arm/boot/dts/apple/Makefile using
CONFIG_ARCH_APPLE_S5L, arch/arm/boot/dts/Makefile still omits
subdir-y +=3D apple and CONFIG_ARCH_APPLE_S5L does not exist in arch/arm/,
so make dtbs and make dtbs_check never build this file.

[ ... ]

> +/ {
> +	compatible =3D "apple,n94ap", "apple,s5l8940x", "apple,arm";

[Severity: High]
Does mainline Linux have platform support, bindings, or drivers for this
devicetree?

The root compatible uses apple,arm instead of the upstream
apple,arm-platform convention in
Documentation/devicetree/bindings/arm/apple.yaml, and arch/arm/ has no
Apple machine or SMP support for apple,cpu-reset-page or
enable-method =3D "apple,pmgr-core".

The sole interrupt controller uses compatible =3D "aic,1" with no matching
driver in drivers/irqchip/, leaving the SoC without a root interrupt
controller.  Nearly all peripheral nodes (such as apple,s5l8940x-otgphy,
apple,s5l8940x-gpio, apple,s5l8940x-spi, apple,z2-multitouch,
apple,s5l8940x-wdt-timer, apple,s5l8940x-sgx, apple,s5l8940x-i2c, and
apple,pmu-d1881) also rely on undocumented compatibles and out-of-tree
drivers, and comments throughout the file reference downstream tools and
files absent from this tree.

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
Should bringup command-line options and placeholder initrd bounds be
dropped from chosen in favor of stdout-path?

Passing iomem=3Drelaxed clears strict_iomem_checks in kernel/resource.c,
bypassing CONFIG_IO_STRICT_DEVMEM and IORESOURCE_EXCLUSIVE and exposing
driver-claimed MMIO and no-map regions to /dev/mem.  Keeping earlycon
active via keep_bootcon together with loglevel=3D8 and ignore_loglevel
forces all kernel messages synchronously through the polled busy-wait
loop in samsung_early_busyuart_fifo() for the entire uptime, while
lpj=3D5000000 overrides timer-derived delay calibration in calibrate_delay(=
).

The static rootfs, panic, and g_cdc MAC parameters and the zero-length
linux,initrd-start/end placeholders belong in the bootloader rather than
the static board DTS.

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
Should framebuffer0 live under /chosen rather than the root node?

Documentation/devicetree/bindings/display/simple-framebuffer.yaml requires
simple-framebuffer nodes to be children of /chosen.  Placing framebuffer0
under / causes of_platform_default_populate_init() to miss it when looking
under of_chosen, skipping sysfb_disable(NULL).

In addition, setting both reg and memory-region triggers a runtime warning
in simpledrm and simplefb, and the required display phandle pointing to
display-controller@a104000 is missing.

[ ... ]

> +	l2: cache-controller@3e000000 {
> +		compatible =3D "arm,pl310-cache";
> +		reg =3D <0x3e000000 0x1000>, <0x3fd00000 0x2000>;

[Severity: Medium]
Does l2 violate the arm,pl310-cache binding by providing two reg entries?

Documentation/devicetree/bindings/cache/l2c2x0.yaml restricts reg to a
single entry, and l2x0_of_init() in arch/arm/mm/cache-l2x0.c only maps
resource index 0, so the second Apple CIF window at 0x3fd00000 is silently
ignored.  Both addresses also fall within the range claimed by
soc@30000000 even though l2 is declared outside the soc bus node.

[ ... ]

> +		arm,shared-override;
> +		arm,full-line-zero-disable;
> +		arm,dynamic-clock-gating =3D <1>;

[Severity: Medium]
Does setting arm,full-line-zero-disable without arm,early-bresp-disable
unintentionally disable Early BRESP on Cortex-A9?

When l2c310_of_parse() sets l2x0_flz_disable without l2x0_bresp_disable,
l2c310_enable() first enables L310_AUX_CTRL_EARLY_BRESP and then clears it
in the else-if branch:

arch/arm/mm/cache-l2x0.c:l2c310_enable() {
	...
	if (cortex_a9 && !l2x0_flz_disable) {
		...
	} else if (aux & (L310_AUX_CTRL_FULL_LINE_ZERO | L310_AUX_CTRL_EARLY_BRESP=
)) {
		pr_err("L2C-310: disabling Cortex-A9 specific feature bits\n");
		aux &=3D ~(L310_AUX_CTRL_FULL_LINE_ZERO | L310_AUX_CTRL_EARLY_BRESP);
	}
	...
}

This logs a spurious error on every boot and turns off Cortex-A9 Early
BRESP write buffering.

[ ... ]

> +	refclk24mhz: refclk24mhz {
> +		compatible =3D "fixed-clock";
> +		#clock-cells =3D <0>;
> +		clock-frequency =3D <24000000>;
> +	};

[Severity: Low]
Several nodes in this file use non-generic names or disallowed characters:
refclk24mhz duplicates the identical 24 MHz uart_clk node directly above
it and uses a name deprecated by fixed-clock.yaml, while
flash-controller@1200000, touch@0, power-management@f100000,
display-controller@a104000, pmu@74, codec@4a, and gyro@6a should use
generic Devicetree node names (such as nand-controller, touchscreen,
syscon, display, pmic, audio-codec, and gyrometer).  In addition,
touch_ana@22, touch_ldo@23, touch_32k@61, and wlan_reg_on@6b under pmu@74
contain underscores, which trigger dtc node_name_chars_strict warnings
under W=3D2.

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

[Severity: Medium]
Do the gpio-keys child nodes (along with l2 and uart0/uart3) pass
dtbs_check?

In gpio-keys, the child nodes home, hold, volume-down, and volume-up do
not match the patternProperties in
Documentation/devicetree/bindings/input/gpio-keys.yaml, which require a
button, event, key, or switch prefix or suffix under
additionalProperties: false.  The same dtbs_check run also fails on l2
having two reg entries against l2c2x0.yaml and on uart0/uart3 combining
mutually exclusive compatibles with mismatched clock counts against
samsung_uart.yaml.

[ ... ]

> +		uart0: serial@2500000 {
> +			compatible =3D "apple,s5l-uart", "samsung,s3c6400-uart";
> +			reg =3D <0x2500000 0x1000>;
> +			interrupts =3D <21>;
> +			clocks =3D <&uart_clk>, <&uart_clk>;
> +			clock-names =3D "uart", "clk_uart_baud0";
> +			status =3D "okay";
> +		};

[Severity: High]
Will s3c24xx_serial_probe() fail with -ENODEV on 32-bit ARM for both
uart0 and uart3?

Because apple,s5l-uart precedes samsung,s3c6400-uart, __of_match_node()
selects the apple,s5l-uart entry in s3c24xx_uart_dt_match[], whose driver
data is S5L_SERIAL_DRV_DATA.  In drivers/tty/serial/samsung_tty.c,
S5L_SERIAL_DRV_DATA is only populated under CONFIG_ARCH_APPLE, which is
defined only on arm64, so it expands to NULL on 32-bit ARM and
s3c24xx_serial_probe() returns -ENODEV.

Additionally, samsung_uart.yaml defines apple,s5l-uart and
samsung,s3c6400-uart as mutually exclusive compatibles with conflicting
clock requirements (2 vs 3 clocks), apple,s5l8940x-uart on uart3 is
undocumented, and chosen/bootargs selects earlycon=3Ds3c6400 (byte-width
UPIO_MEM and bit 14 TXFULL) instead of earlycon=3Ds5l (UPIO_MEM32 and
bit 9 TXFULL).

[ ... ]

> +				reset-gpios =3D <&gpio 39 0>;
> +				cs-gpios =3D <&gpio 159 0>;
> +				irq-gpios =3D <&gpio 21 1>;

[Severity: Medium]
Should cs-gpios be placed on the parent spi1 controller node instead of
touch@0?

Documentation/devicetree/bindings/spi/spi-controller.yaml defines cs-gpios
on the SPI controller node, and spi_get_gpio_descs() in drivers/spi/spi.c
reads cs-gpios only from &ctlr->dev.  As written, the SPI core never
acquires GPIO 159 as chip select 0 for the touch digitizer.

[ ... ]

> +		pmgr: power-management@f100000 {
> +			compatible =3D "apple,s5l8940x-pmgr", "syscon";
> +			reg =3D <0xf100000 0x7000>;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Do spi1_ps, wdt, gfx_sys_ps, and gfx_ps overlap pmgr's MMIO range?

pmgr claims 0xf100000..0xf106fff directly under soc@30000000, while four
enabled sibling nodes (spi1_ps at 0xf1010e8, wdt at 0xf103020, gfx_sys_ps
at 0xf101024, and gfx_ps at 0xf101028) claim sub-ranges inside that same
window.  If pmgr is enabled and bound as a syscon/platform device, this
will cause MMIO resource conflicts; per apple,pmgr.yaml, PMGR sub-blocks
should be modeled as children of a syscon/simple-mfd pmgr node instead.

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
> +
> +		/*
> +		 * EHCI/HSIC port 3 is the Wi-Fi combo (ADT usb-ehci/wlan, port 3,
> +		 * port-type 3; HCSPARAMS reports three ports, so ehci-hcd scans
> +		 * it).  Its power is the PMU's wlan_reg_on, taken by the host PHY
> +		 * as hsic-supply.
> +		 *
> +		 * apple,hsic-ports =3D 0x4 is bit 2 =3D port 3, the iPads' value: an
> +		 * HSIC port needs 20 ms to end a reset, not the 1 ms a wired port
> +		 * does (ehci-hub.c reads the mask).
> +		 */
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

[ ... ]

> +			wifi@3 {
> +				compatible =3D "usb05ac,12a0";
> +				reg =3D <3>;
> +				apple,host-ready-gpios =3D <&gpio 61 0>;
> +				apple,device-ready-gpios =3D <&gpio 59 0>;
> +			};

[Severity: Medium]
Do dwc2, ehci, and wifi@3 conform to the upstream USB bindings and driver
expectations?

dwc2 uses an undocumented apple,s5l8940x-dwc2 compatible and omits clocks
and clock-names required by dwc2.yaml.  ehci uses undocumented
apple,s5l8940x-ehci and apple,hsic-ports, which fail generic-ehci.yaml
validation and are not parsed by upstream ehci-hub, so the required 20 ms
HSIC port reset timing is never applied.

In wifi@3, usb05ac,12a0 includes a leading zero in the vendor ID contrary
to usb-device.yaml (which expects usb5ac,12a0), and upstream brcmfmac
neither matches 05ac:12a0 nor parses apple,host-ready-gpios or
apple,device-ready-gpios.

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
Why are pmu@74 and its charger child enabled when the comments warn that
the PMU is disabled and the charger registers are unverified?

Both pmu@74 and charger omit status =3D "disabled" (defaulting to okay),
which would allow a matching driver to write unverified PMU/charger
registers despite the warning right above them; charger also lacks a reg
property under a parent with #address-cells =3D <1>.

There are also several internal contradictions elsewhere in the file:
memory@80000000 ends at the iPad framebuffer base 0x9f6fc000 instead of
0x9f8f4000 (leaving about 2 MiB of DRAM unmapped), the otgphy comment
describes wlan_reg_on as a SoC GPIO fixed regulator while wlan_reg_on@6b
defines it as PMU GPIO 10, and the header comments disagree with the
active nodes on the touch LDOs, touch reset GPIO, and compass/gyro I2C
addresses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-n94ap-d=
ts-v1-0-cba70d523765@gmail.com?part=3D1
