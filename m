Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614519;
	b=BHsr4qDSjNUNhTqO3YQZpTg4saYHmCzIL/cVQ13XBS6CxO8GT6puNHALtl8v/weun5Bi
	 KYKj52SqQQyjdu5JgXochU2YIMd+V8VUXdwfzYIRBGG7ud1Bl6tkuC/BPS5PngGYkxD/T
	 NE/mL/vJ2gqe3O/sUpEO1zGy0RrbkcPHj4V4ehJBaHYgxFVMhqPEITRah7Vo6mCU61hYy
	 zFf0lVUd//FdW29BRE0Vxij5I4Y1BIa58jAbQjwHlVIf0jssnAIKqHidFdhF8rQTDLaPF
	 ojoYL/UxToo9cTcOpFQCujWj5NEc2/yjCmN05yim5/Q67e239Qeu4HAihl21k49CVeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1EZXQ3OxxAZYPH0C9+bQVpbmJa/0zD7m+VcjVDxh4/k=;
	b=FH6LxR+Ss2mmdiLML0Ctf6exDLJuStiKodz4MAGYYXHzj3s9FOYX7DOF+CJABR5n8y5n
	 4VzakxzsQNuwRdJocWupNPrHbOg5qMFmKMrvSqj1EqFsGxbeleluzA4KOs9UBYcMrkjjU
	 QnBaO5jOi3eWMIPLYx/H5iLCOhkiQ9Cr3ePBwBKvAxnas8B73YeSXsEMZkcvqyNIzwXx9
	 ZDhYe2K4LQud7y67SWxqRmSTteL/scCwSJgA3Ehx/EUkC5E4l0XaP1JkoHuUoLYdx2kpH
	 AD9R2K7WMVA2RTSMT9ijPPCgoZ43jKdtZnoh+4oOgVJ96jJhWtw+kV35kofA0VKzKkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrZIBpTE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580B9606A31F;
	Wed, 30 Dec 2026 07:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YrZIBpTE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCDAA1F000DA;
	Wed, 30 Dec 2026 07:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614519;
	bh=1EZXQ3OxxAZYPH0C9+bQVpbmJa/0zD7m+VcjVDxh4/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YrZIBpTEoWSXW0gHHrCBFWD4Y4khjIsTGw9UbwtNXLESxH0nK6Vw2gqaQa+bga/iX
	 /uEAJpmp+rz1286wWjygvLMzKEnmlZoXyQVG0aoYcN/Iay94FISzp+7KBqtRZ1awR4
	 d5wpga/916itEh117pTuya2y0++siZf9zGznGHTv9lL8/RQAI5nilj8ABe4UsUgkGD
	 +etjojCoGtyiNwojLv1/cNQGkjWUW4KSVhBNYXFewFo1/bWRz+bU+RQNGl1drahquR
	 uwffvIxJbrlWYcs6tIdFQX7YzAfiWr0WwN4Z8m+TnhoJ/5dkEJTHUjxuP4B/5VNOsT
	 P+TzJj4fBAm+A==
Message-ID: <sashiko-outbox-292410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: maili: Add DCP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-b4-jshekhar-maili-dcp-enable-v3-2-eef0f904c981@oss.qualcomm.com>
References: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
 <20261230-b4-jshekhar-maili-dcp-enable-v3-2-eef0f904c981@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 07:08:38 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] arm64: dts: qcom: maili: invalid and unparsed iommu-ranges on
  dcp_virtio
- [High] arm64: dts: qcom: maili: undocumented compatibles and
  unallocated VirtIO ID
- [High] arm64: dts: qcom: maili: dcp-power outside soc@0 breaks enum
  and dma-ranges
- [High] arm64: dts: qcom: maili: iommus on virtio display-subsystem
  never attached
- [Medium] arm64: dts: qcom: maili-mtp: regulator_late_cleanup() turns
  off panel VDD
- [Medium] arm64: dts: qcom: maili: missing DCP reserved-memory regions
  in maili.dtsi
- [Medium] arm64: dts: qcom: maili-mtp: sde_dsi pinctrl claims
  unreferenced gpio209
- [Low] arm64: dts: qcom: maili-mtp: duplicate tlmm block and raw
  drive-strength
- [Low] arm64: dts: qcom: maili: DCP display nodes enabled by default in
  SoC dtsi
- [Low] arm64: dts: qcom: maili: undocumented raw IPCC signal ID 5 in
  dcp-power
--

commit 10c545555ff44605b93501e147b6b9a051cbe244
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

arm64: dts: qcom: maili: Add DCP support

This commit adds the DCP power-notify wrapper, VirtIO-MMIO transport,
display subsystem, and DSI endpoints to maili.dtsi, along with the
Novatek NT37802 panel, panel VDD regulator, and display pinctrl states
in maili-mtp.dts.

> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts=
/qcom/maili-mtp.dts
> index a5d6f4107290b..be890f28a63a2 100644
> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
> @@ -34,6 +34,19 @@ chosen {
>  		stdout-path =3D "serial0:115200n8";
>  	};
> =20
> +	display_panel_vdd: regulator-display-panel-vdd {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "display-panel-vdd";
> +		regulator-min-microvolt =3D <1100000>;
> +		regulator-max-microvolt =3D <1100000>;
> +		startup-delay-us =3D <233>;
> +		gpio =3D <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
> +		enable-active-high;
> +		regulator-boot-on;
> +		pinctrl-0 =3D <&sde_disp0_vdd_active>;
> +		pinctrl-names =3D "default";
> +	};

[Severity: Medium]
Will regulator_late_cleanup() turn off display_panel_vdd 30 seconds after
late_initcall_sync?

display_panel_vdd probes via regulator-fixed with regulator-boot-on and
without regulator-always-on, so of_get_regulation_constraints() enables
REGULATOR_CHANGE_STATUS.  Because its only consumer (panel@0) cannot probe
in this kernel, use_count remains 0 and regulator_late_cleanup() will drive
pmd8028_e1_gpios pin 2 low, cutting panel exvdd while bootloader or DCP
scanout may still be active.

[ ... ]

> +&pmd8028_e1_gpios {
> +	sde_disp0_vdd_active: sde-disp0-vdd-active-state {
> +		pins =3D "gpio2";
> +		function =3D "normal";
> +		input-disable;
> +		output-enable;
> +		bias-disable;
> +		power-source =3D <2>;
> +		qcom,drive-strength =3D <2>;
> +	};
> +};

[ ... ]

> +&tlmm {
> +	sde_te_active: sde-te-active-state {
> +		pins =3D "gpio86";
> +		function =3D "mdp_vsync";
> +		drive-strength =3D <2>;
> +		bias-pull-down;
> +	};
> +
> +	sde_te_suspend: sde-te-suspend-state {
> +		pins =3D "gpio86";
> +		function =3D "mdp_vsync";
> +		drive-strength =3D <2>;
> +		bias-pull-down;
> +	};

[Severity: Low]
Should these new pin states be merged into the existing &tlmm block in
maili-mtp.dts instead of appending a duplicate &tlmm node?

The newly added phandle overrides (&dcp_dsi0, &dcp_intf1_out,
&pmd8028_e1_gpios, &pmh0110_d_e0_gpios, &pmh0110_f_e0_gpios, and &tlmm)
are also appended unsorted after &usb_hsphy, and display_panel_vdd is
placed between chosen and clocks.  In addition, sde_disp0_vdd_active uses
raw qcom,drive-strength =3D <2> instead of PMIC_GPIO_STRENGTH_MED, and
sde_te_active and sde_te_suspend are identical definitions.

[ ... ]

> +	sde_dsi_active: sde-dsi-active-state {
> +		pins =3D "gpio210", "gpio209";
> +		function =3D "gpio";
> +		drive-strength =3D <8>;
> +		bias-disable;
> +	};
> +
> +	sde_dsi_suspend: sde-dsi-suspend-state {
> +		pins =3D "gpio210", "gpio209";
> +		function =3D "gpio";
> +		drive-strength =3D <2>;
> +		bias-pull-down;
> +	};
> +};

[Severity: Medium]
Why do sde_dsi_active and sde_dsi_suspend claim gpio209 when panel@0 only
references gpio210 in reset-gpios?

In pinctrl-maili.c, gpio209 is an egpio-capable QUP2 SE4 pin (assigned to
qup_i2c12_data_clk and qup_uart12_default in maili.dtsi).  Muxing it to
function =3D "gpio" causes msm_gpio_set_mux() to set egpio_enable, claiming
APPS ownership away from any remote subsystem and creating a pinmux
conflict if QUP2 SE4 is enabled.  If gpio209 does not control a panel
signal, it should be dropped from these states; otherwise it should be
referenced by the panel node.

> diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qc=
om/maili.dtsi
> index 081cf052c77ac..238634efc9138 100644
> --- a/arch/arm64/boot/dts/qcom/maili.dtsi
> +++ b/arch/arm64/boot/dts/qcom/maili.dtsi
> @@ -6939,4 +6939,58 @@ timer {
>  			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
>  			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
>  	};
> +
> +	dcp-power {
> +		compatible =3D "qcom,dcp-power";
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		ranges;

[Severity: High]
Does placing dcp-power directly under / outside /soc@0 prevent child
enumeration and bypass the SoC dma-ranges?

of_platform_bus_create() only recurses into nodes matching
of_default_bus_match_table, so without a driver calling
of_platform_populate(), dcp_virtio (virtio@9be8000) is never instantiated.
Even if populated later, placing it under / without dma-ranges causes
of_dma_configure_id() to miss the 36-bit dma-ranges on /soc@0, leaving
bus_dma_limit and dma_range_map unset.

The IP-specific node name dcp-power also violates the Devicetree Sources
rule requiring generic node names, and overriding interrupt-parent =3D <&ip=
cc>
here forces dcp_virtio to reset interrupt-parent =3D <&intc> instead of
using interrupts-extended.

[Severity: Low]
Should dcp-power and the DCP display nodes set status =3D "disabled" in
maili.dtsi and be enabled per board in maili-mtp.dts?

Leaving them enabled by default in the SoC dtsi exposes any Maili board
without a wired DSI panel to an active dcp-power node with an unconnected
dcp_intf1_out endpoint, and causes qcom_ipcc_setup_mbox() to allocate an
IPCC mailbox channel unconditionally.

[Severity: Medium]
Does Maili DCP firmware require no-map reserved-memory entries in
maili.dtsi?

Sibling SoC hawi.dtsi shares the same memory@a0000000 base and surrounding
reserved-memory map, and reserves 0xa0000000..0xa0480000 right below
soccp@a0480000 for dcp-dtb@a0000000 and dcp@a0080000.  maili.dtsi leaves
that 4.5 MiB region unreserved; if Maili DCP firmware uses it and the
bootloader does not inject reservations, Linux will map normal RAM over
DCP firmware memory.

> +
> +		mboxes =3D <&ipcc IPCC_MPROC_DCP 5>;
> +		interrupt-parent =3D <&ipcc>;
> +		interrupts =3D <IPCC_MPROC_DCP 5 IRQ_TYPE_EDGE_RISING>;

[Severity: Low]
Should the raw IPCC MPROC signal ID 5 be defined as a named
IPCC_MPROC_SIGNAL_* constant in include/dt-bindings/mailbox/qcom-ipcc.h?

Documentation/devicetree/bindings/mailbox/qcom-ipcc.yaml points to that
header for signal IDs, which currently only defines 0 through 3, and all
other IPCC MPROC consumers in arch/arm64/boot/dts/qcom/ use named macros.

> +
> +		dcp_virtio: virtio@9be8000 {
> +			compatible =3D "virtio,mmio";
> +			reg =3D <0x0 0x09be8000 0x0 0x1000>;
> +			interrupt-parent =3D <&intc>;
> +			interrupts =3D <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
> +			iommus =3D <&apps_smmu 0x15a3 0x0>;
> +			iommu-ranges =3D <0x0 0x84000000 0x0 0x04000000>;
> +			dma-coherent;

[Severity: High]
Does iommu-ranges fail dtbs_check and leave the firmware IOVA window
unenforced at runtime?

Documentation/devicetree/bindings/virtio/mmio.yaml restricts
additionalProperties to object nodes, so dtbs_check rejects iommu-ranges.
Nothing in drivers/of/, drivers/iommu/, or drivers/virtio/ parses
iommu-ranges (DMA windows use dma-ranges via of_dma_get_range(), and IOVA
reservations use memory-region with iommu-addresses via
of_iommu_get_resv_regions()), so virtio_mmio_probe() requests a full
64-bit DMA mask without enforcing 0x84000000..0x88000000.

That range also lies entirely within the existing no-map reserved-memory
node dsm_partition_1_mem (0x83500000..0x88680000) without any
memory-region linkage.

> +
> +			display-subsystem {
> +				compatible =3D "virtio,device34";

[Severity: High]
Do qcom,dcp-power, virtio,device34, and novatek,nt37802 (plus
exvdd-supply) lack DT bindings and drivers in the tree, and does
virtio,device34 encode an unallocated VirtIO device ID?

virtio_device_of_init() formats the compatible with "virtio,device%x", so
virtio,device34 specifies hexadecimal ID 0x34 (decimal 52), which is not
allocated in include/uapi/linux/virtio_ids.h (the highest defined ID is
VIRTIO_ID_MEDIA =3D 48).  Without bindings or drivers for these compatibles,
dtbs_check fails and the DCP display stack cannot probe.  In addition,
qcom,dcp-power omits a SoC-specific compatible string.

> +
> +				iommus =3D <&apps_smmu 0x400 0x2>;

[Severity: High]
Will the apps_smmu stream IDs 0x400 and 0x402 declared on
display-subsystem ever be attached to an IOMMU domain?

virtio_bus has no .dma_configure callback and is absent from
iommu_buses[] in drivers/iommu/iommu.c, so of_iommu_configure() never
runs for virtio child nodes.  On qcom,maili-smmu-500, qcom_smmu_cfg_probe()
keeps boot-valid SMRs in S2CR_TYPE_BYPASS until a Linux IOMMU client
attaches, leaving boot-active display streams permanently in bypass mode
and breaking display DMA translation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-b4-jshekha=
r-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com?part=3D2
