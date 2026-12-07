Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654752;
	b=aJvfFUZGnk2aNLz0X15qOsowxBYGanc64rk61Qa/lVGxsmktmWRiWelfKlcKcSD5Ddt3
	 zGfr5T/CD+dOsY8SP5riMDxl9AhzukNX3Fz6qKaUlLf6ZtSUORBJOuJ55WGGSOrbIs30X
	 UTvuVDbKPpkJONhEmV9lA4PHk1OpZHtHwnDnRMRo51j+g+XQ76xaHaGWhR8IwlfcOPz/w
	 vsm6EgrWnIHN6FQBQfaxtPlm83SfxVEGDlFmQv/6GQzmhYUiUXlpFzyK6Nq/EBpFj8TeI
	 af5MYDDkIAVRtrgznYzL/8T/TzXtnU7pPyWFcItR9NE2X6tjlt0nnG0V2Wy69eANlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RKofZTsbPQAKAkaHctNGf2SzJ8idYD2iYgf+Ob/lF1o=;
	b=zxgzifL43POVxWdywVckWTYXC90Tm1Gk8N6nnQFuxoGgX5BrkJ8S4KIFOwSvVbbKWwp/
	 3JhKgHUEaaJTAjkkQA6za0cQcSEmpuH2vxu494Q7u1okcKyiC3sQ3fROvMvqMOMgYrdMt
	 Gk4+cKwgi3RrIxmyXSXVDB8zDSnhYoOUmqkc4Z59FV50xGSJj1brcdfKDHAvKT+/v3FBV
	 rRNd8yjrqWSf1yZyCJMV6DHefncR3+hURNlU5ezuNAcwE7vokZQoI6vPKz8XhT/hdD7+x
	 p9/qfl4UzDJ+miIO9UlF4ldG8nrungwVE3yUUFf6fatPSdxQQAdPP5zqMJNRshRL0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGISRbIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D48E606A33C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 14:45:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGISRbIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A1741F00A15;
	Mon,  7 Dec 2026 14:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654751;
	bh=RKofZTsbPQAKAkaHctNGf2SzJ8idYD2iYgf+Ob/lF1o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cGISRbIfT+Oj1P+6u6+GQDKxVSQ0X4B0vqDp9HAO791NsV8fAJQr35p3nO0duqp71
	 38oghIfNwCf9PO+J4311BKYBhxTMjQhZToIVMuJFDrmzSYyPk8oOKWiN7Mio3KFhyX
	 ypBxeYhcrnzm1Gm3mSDyLfrLRTYA62D0w5uihlYCcvEP6ausicaK9/6eZWQeL6q6zG
	 K3EtDtJf5XvDKZFaDMoNL63rPbyWHzVEVZE0fZWCvPl/Me2l1G1f5hEbpNxgCmIGcI
	 ylxYuhOTezlEx68r5Fh4nWoYOcqyU3Y40+z3pkM2fCWor5nD4MVX950KHQr9oyAEpv
	 UNn6lN5FbMorA==
Message-ID: <sashiko-outbox-254277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/5] arm: dts: st: add bootph properties for
 STM32MP15 boards
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-upstream_uboot_properties-v9-2-f5fc541a9629@foss.st.com>
References: <20261207-upstream_uboot_properties-v9-0-f5fc541a9629@foss.st.com>
 <20261207-upstream_uboot_properties-v9-2-f5fc541a9629@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:45:51 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] arm: dts: st: deleting bootph-all on etzpc orphans uart4 on
  SCMI boards
- [Medium] ARM: dts: st: incomplete bootph-pre-ram deletion for QSPI in
  ev1-scmi
- [Low] arm: dts: st: bootph properties added to disabled or unused
  board nodes
- [Low] arm: dts: st: redundant root bootph-all and inconsistent DHCOR
  pmic tags
- [Low] ARM: dts: st: duplicate bootph properties across board DTS files
--

commit 99c2e804c1b5d93dc2d179ee820f43472835eef9
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm: dts: st: add bootph properties for STM32MP15 boards

This commit adds bootph-* properties to 19 STM32MP15 board device tree
files to mirror the boot-phase flags currently carried in U-Boot's
-u-boot.dtsi overlays.

> diff --git a/arch/arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts b/arch/=
arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts
> index e0f828ecc2faf..b9e030846de96 100644
> --- a/arch/arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts
> +++ b/arch/arm/boot/dts/st/stm32mp151a-dhcor-testbench.dts
> @@ -14,4 +14,266 @@ / {
>  	compatible =3D "dh,stm32mp151a-dhcor-testbench",
>  		     "dh,stm32mp151a-dhcor-som",
>  		     "st,stm32mp151";
> +
> +	bootph-all;
> +	clocks {
> +		bootph-all;
> +	};

[ ... ]

> +&pmic {
> +	bootph-all;
> +	regulators {
> +		bootph-all;
> +	};
> +};
> +
> +&pwr_regulators {
> +	bootph-all;
> +};

[Severity: Low]
Is bootph-all needed directly on the root node /?  The root node is
present in every boot phase and bootph properties do not propagate to
children, so this is redundant here as well as in
stm32mp153c-dhcor-drc-compact.dts and stm32mp157a-dhcor-avenger96.dts.

Also, why do &pmic, its regulators subnode, and &pwr_regulators use
bootph-all here while the other two DHCOR boards sharing
stm32mp15xx-dhcor-som.dtsi mark them bootph-pre-ram (and the DHCOM boards
mix bootph-pre-ram on &pmic with bootph-all on &pwr_regulators)?

[ ... ]

> diff --git a/arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts b/arch/arm/=
boot/dts/st/stm32mp153c-dhcom-drc02.dts
> index b4e504f026ce7..8a07ee8310fdc 100644
> --- a/arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts
> +++ b/arch/arm/boot/dts/st/stm32mp153c-dhcom-drc02.dts

[ ... ]

> +&usbotg_hs {
> +	bootph-pre-ram;
> +};
> +
> +&usbotg_hs_pins_a {
> +	bootph-pre-ram;
> +	pins {
> +		bootph-pre-ram;
> +	};
> +};

[Severity: Low]
Should bootph-pre-ram be added to disabled or unused nodes like usbotg_hs
and usbotg_hs_pins_a?  usbotg_hs stays disabled on DRC02 and nothing
references usbotg_hs_pins_a, but because stm32mp153c-dhcom-drc02.dtb is
built with dtc -@ for overlay support, these labeled nodes are retained
in the DTB and kept by pre-RAM stripping tools, bloating the SPL DTB.

There are a few similar cases across the patch: sdmmc1_dir_pins_b is
tagged in stm32mp153c-dhcor-drc-compact.dts even though sdmmc1 only uses
sdmmc1_b4_pins_a, gpioj and gpiok are tagged on AC-package boards where
those banks do not exist, and ltdc gets bootph-some-ram on boards where
it remains disabled.

[ ... ]

> diff --git a/arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts b/arch/arm/boo=
t/dts/st/stm32mp157a-dk1-scmi.dts
> index 2f4d212de3e9c..bb416a4de8118 100644
> --- a/arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts
> +++ b/arch/arm/boot/dts/st/stm32mp157a-dk1-scmi.dts

[ ... ]

> @@ -42,6 +46,10 @@ &dsi {
>  	clocks =3D <&rcc DSI>, <&scmi_clk CK_SCMI_HSE>, <&rcc DSI_PX>;
>  };
> =20
> +&etzpc {
> +	/delete-property/ bootph-all;
> +};

[Severity: Medium]
Does deleting bootph-all from &etzpc orphan uart4 during early boot?

In stm32mp151.dtsi, etzpc (bus@5c007000) is the simple-bus parent of
uart4 (and qspi).  Removing bootph-all from &etzpc across all four SCMI
boards (dk1-scmi, dk2-scmi, ed1-scmi, and ev1-scmi) while leaving
bootph-all on soc and uart4 breaks the boot-phase ancestor chain, so
U-Boot's pre-relocation dm_scan_fdt_node() will not bind etzpc or the
early console uart4.  Keeping bootph-all (or bootph-some-ram) on &etzpc
preserves the parent bus chain.

[ ... ]

> diff --git a/arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts b/arch/arm/boo=
t/dts/st/stm32mp157c-ev1-scmi.dts
> index d14506e9b6f0e..673dcee400d2e 100644
> --- a/arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts
> +++ b/arch/arm/boot/dts/st/stm32mp157c-ev1-scmi.dts

[ ... ]

> +&qspi_cs1_pins_a {
> +	/delete-property/ bootph-pre-ram;
> +	pins {
> +		/delete-property/ bootph-pre-ram;
> +	};
> +};
> +
> +&qspi_cs2_pins_a {
> +	/delete-property/ bootph-pre-ram;
> +	pins {
> +		/delete-property/ bootph-pre-ram;
> +	};
> +};

[Severity: Medium]
Does deleting bootph-pre-ram only from qspi_cs1_pins_a and
qspi_cs2_pins_a leave &qspi with dangling pinctrl-0 phandles in pre-RAM?

stm32mp157c-ev1-scmi.dts includes stm32mp157c-ev1.dts, which tags &qspi,
flash0, and all five qspi_*_pins_a groups with bootph-pre-ram.  A pre-RAM
DTB stripper like fdtgrep will drop the two chip-select pin groups while
keeping &qspi and flash0, breaking pinctrl-0 consistency.  Should
bootph-pre-ram also be deleted from &qspi, &flash0, and the other three
QSPI pin groups (matching sdmmc1 and sdmmc2), or kept on the CS pins?

[ ... ]

> diff --git a/arch/arm/boot/dts/st/stm32mp157c-ev1.dts b/arch/arm/boot/dts=
/st/stm32mp157c-ev1.dts
> index beba90ab1a2a5..45b8f59ec6d98 100644
> --- a/arch/arm/boot/dts/st/stm32mp157c-ev1.dts
> +++ b/arch/arm/boot/dts/st/stm32mp157c-ev1.dts

[ ... ]

> @@ -73,6 +74,18 @@ panel_backlight: panel-backlight {
>  		default-on;
>  		status =3D "okay";
>  	};
> +
> +	psci {
> +		bootph-some-ram;
> +	};
> +
> +	soc {
> +		bootph-all;
> +	};
> +};
> +
> +&bsec {
> +	bootph-all;
>  };

[Severity: Low]
Can the shared bootph properties be factored into the common DTSI files
instead of duplicating them across all 19 board DTS files?

stm32mp157c-ev1.dts includes stm32mp157c-ed1.dts, so all of the non-QSPI
bootph-* properties added here duplicate what it already inherits from
ed1.dts.  Moving SoC- and SoM-level tags into the shared DTSI hierarchy
would also avoid sibling boards like
stm32mp157a-icore-stm32mp1-ctouch2-of10.dts being missed.  Separately,
stm32mp157c-ed1.dts adds a standalone &pmic phandle override even though
pmic: stpmic@33 is already defined inline in the same file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-upstream_u=
boot_properties-v9-0-f5fc541a9629@foss.st.com?part=3D2
