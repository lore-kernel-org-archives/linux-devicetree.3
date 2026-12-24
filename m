Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096990;
	b=JZZqB64ZtkKGnM3Sx6aD175reGg8FO+Fnnv70o2b33SvHVCM+q6g4DUaboWXM+N2Zhuw
	 Rlx7z+nQmxtDZyPPPRm6gyb7jFdRpfgbNOX0uukW1I04Gwhia6jBNeGTLv/Si9A4/7muE
	 qZ7q6HshnPiAkdMCq83DJpww+EHtJEi2ASH4Y1/wCreIDFI16bBqdp9U+Qq414pr6gFt8
	 9NcAZ/Ybsh109cpI/5QRIM+tPOL0tuiWQBl8HY/fajy+Id7jdbU1HuLuPla1nQ2yaxHU3
	 qN6CmynVGFv3yf1osDI5qjHBt5pZAuWAhN9+qaRPjN+RgczyvPMYD0wOySVvVbwNmMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096990;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F1rZ8yVZ8sFI901qOJStjK19EgCODnyhj103gGTlhrA=;
	b=cTW62T8/DKen7mxwO8jLnD9jxFiUp/DSJaEFvVAymEGSJpFwXZHkF5mSqj7KEclbuGfF
	 qUfAjzkN/BJTNU90Tzk13YcljIIXe8HqPk7mmrdy3tl0zoWRwNBuC8Rm6qcJ20sRC1Zfh
	 4bszi+9vZ7u9eW5+qjxrgvT6gtbukWP5lUREvyBkb6YiV52VbVZZ7bgqq9xZUPE2jxLOA
	 GKV5WTSkQs5EbCIYqMP6PkHLrax66FXV6yU3ES63cZmEZVqLVQdQZwOYdsjJMkFbcRQYz
	 t9V2QY/PPHJoAswJJTytUucsbmuuRcS44v3EAwjqUjdwAJ9ApIQ/8dGNrvE6G1tizDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL3wvvwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E99D606A33F;
	Thu, 24 Dec 2026 07:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZL3wvvwh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A061F000D9;
	Thu, 24 Dec 2026 07:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798096989;
	bh=F1rZ8yVZ8sFI901qOJStjK19EgCODnyhj103gGTlhrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZL3wvvwhqd1PbVyZO9QhuYoEQFlid4KeoNLNt/sJ4bSnzSQnTpSFRMATTvKlkhuGs
	 DqHpMSvSOBnf6Q+3Sng5wRPYmwyLTJseIn1pye6aBShs0JGNVWZ0OWGVJZHBYxAr4b
	 p3GEfGl10NPu8p9KwmkK7LUkYvW/NaLu/7NXVOPSlapVmBu7PgAiFnLbCxJ2V1wGAP
	 7NbjG5caqZiJ1EajtZ+32zYMZwmrG5h7sxRsXiVM8qY99tycTc3mOL980GeNoN6QGQ
	 gdcCE6U3G7L/mDo8l0+OXVZMJd2H+gRsNCbOE1VDHsFhz+tlKWvW1MsFfF44qiGZTC
	 H/Busj16oy50g==
Message-ID: <sashiko-outbox-286993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: maili: Add DCP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-b4-jshekhar-maili-dcp-enable-v2-2-f984855a485d@oss.qualcomm.com>
References: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
 <20261224-b4-jshekhar-maili-dcp-enable-v2-2-f984855a485d@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 07:23:08 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] arm64: dts: qcom: maili: undocumented compatibles and
  unallocated VirtIO ID
- [High] arm64: dts: qcom: maili: invalid power-domains and unparsed
  iommu-ranges
- [High] arm64: dts: qcom: maili: dcp-power outside /soc@0 breaks enum
  and dma-ranges
- [High] arm64: dts: qcom: maili: iommus on virtio display-subsystem
  never attached
- [Medium] arm64: dts: qcom: maili-mtp: regulator_late_cleanup() turns
  off panel VDD
- [Medium] arm64: dts: qcom: maili-mtp: sde_dsi pinctrl claims
  unreferenced gpio209
- [Low] arm64: dts: qcom: maili-mtp: duplicate tlmm block and raw
  drive-strength
- [Low] arm64: dts: qcom: maili: DCP display nodes enabled by default in
  SoC dtsi
- [Low] arm64: dts: qcom: maili: undocumented raw IPCC signal ID 5 in
  dcp-power
--

commit 82cf6c6086e9081107fd75b8bd0fb1529fa32bf0
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

arm64: dts: qcom: maili: Add DCP support

This commit adds the Qualcomm DCP power-domain wrapper, VirtIO-MMIO
transport, and display subsystem nodes to maili.dtsi, along with the
Novatek NT37802 panel, panel VDD regulator, and display pinctrl states to
maili-mtp.dts.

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
boot?

Because display_panel_vdd sets regulator-boot-on without
regulator-always-on, of_get_regulation_constraints() enables
REGULATOR_CHANGE_STATUS while reg_fixed_voltage_probe() leaves use_count
at 0.  Its sole consumer (panel@0) cannot probe in this tree, so
regulator_late_cleanup() disables the rail and drives pmd8028_e1_gpios
pin 2 low while bootloader or DCP firmware scanout may still be active.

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

[Severity: Low]
maili-mtp.dts already has an &tlmm override block earlier in the file;
the new TLMM pin states should be merged into that existing block rather
than appending a second &tlmm node.

In addition, the new phandle overrides are appended after &usb_hsphy
instead of keeping the file's alphabetical ordering (and
display_panel_vdd is placed between chosen and clocks), and
sde_disp0_vdd_active uses raw qcom,drive-strength =3D <2> instead of
PMIC_GPIO_STRENGTH_MED from dt-bindings/pinctrl/qcom,pmic-gpio.h.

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
Should sde_dsi_active and sde_dsi_suspend omit gpio209?

panel@0 only references gpio210 via reset-gpios, while maili.dtsi assigns
gpio209 to QUP2 SE4 (qup_i2c12_data_clk / qup_uart12_default).  Claiming
gpio209 here re-muxes it to GPIO mode on panel activation or suspend and
would conflict if QUP2 SE4 is enabled.

Separately, sde_te_active and sde_te_suspend are identical and could be
collapsed into a single state if no sleep-specific configuration is needed.

> diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qc=
om/maili.dtsi
> index 081cf052c77ac..bbceb90d208a7 100644
> --- a/arch/arm64/boot/dts/qcom/maili.dtsi
> +++ b/arch/arm64/boot/dts/qcom/maili.dtsi
> @@ -6939,4 +6939,60 @@ timer {
>  			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
>  			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
>  	};
> +
> +	dcp: dcp-power {
> +		compatible =3D "qcom,dcp-power";
> +		#power-domain-cells =3D <0>;
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		ranges;

[Severity: High]
Does placing dcp-power directly under / prevent dcp_virtio from being
enumerated and bypass the SoC dma-ranges?

of_platform_bus_create() only recurses into bus compatibles such as
simple-bus, so with qcom,dcp-power at the root node and no driver calling
of_platform_populate(), dcp_virtio (virtio@9be8000), display-subsystem,
and panel@0 are never instantiated.  Even if a driver later populates
children, placing this outside /soc@0 causes of_dma_configure_id() to
miss /soc@0's 36-bit dma-ranges, leaving bus_dma_limit unset.

Nesting dcp_virtio inside its own #power-domain-cells =3D <0> provider is
also redundant since dcp_virtio already has power-domains =3D <&dcp>.  The
node name dcp-power is IP-specific rather than generic (such as
power-controller or power-domain), and placing it after timer breaks
alphabetical root-node ordering.

> +		mboxes =3D <&ipcc IPCC_MPROC_DCP 5>;
> +		mbox-names =3D "dcp-power-tx";
> +		interrupts-extended =3D <&ipcc IPCC_MPROC_DCP 5 IRQ_TYPE_EDGE_RISING>;
> +		interrupt-names =3D "dcp-power-rx";

[Severity: Low]
Can the raw IPCC MPROC signal ID 5 be replaced with a named constant in
include/dt-bindings/mailbox/qcom-ipcc.h?

That header currently only defines MPROC signal IDs 0 through 3, and
every other IPCC MPROC user across arch/arm64/boot/dts/qcom/ uses a named
IPCC_MPROC_SIGNAL_* macro.

> +		dcp_virtio: virtio@9be8000 {
> +			compatible =3D "virtio,mmio";
> +			reg =3D <0x0 0x09be8000 0x0 0x1000>;
> +			interrupts =3D <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
> +			power-domains =3D <&dcp>;
> +			iommus =3D <&apps_smmu 0x15a3 0x0>;
> +			iommu-ranges =3D <0x0 0x84000000 0x0 0x04000000>;
> +			dma-coherent;

[Severity: High]
Are power-domains and iommu-ranges valid properties on a virtio,mmio
node?

Documentation/devicetree/bindings/virtio/mmio.yaml restricts
additionalProperties to type: object and does not list either property,
so both fail dtbs_check.  Moreover, iommu-ranges is not parsed anywhere
in the kernel (of_iommu_get_resv_regions() reads memory-region phandles
with iommu-addresses), so the intended firmware-visible IOVA window is
silently ignored at runtime.

The 0x84000000..0x88000000 range also lies completely inside the existing
no-map reserved-memory node dsm_partition_1_mem (0x83500000..0x88680000)
without any memory-region binding linking or reserving it.

> +			display-subsystem {
> +				compatible =3D "virtio,device34";

[Severity: High]
Do qcom,dcp-power, virtio,device34, and novatek,nt37802 (along with
exvdd-supply in maili-mtp.dts) have DT bindings or drivers in the tree?

None of these compatibles exist under Documentation/devicetree/bindings/
or drivers/, so dtbs_check fails and the DCP display stack cannot bind.
In addition, virtio_device_of_init() formats "virtio,device%x" in
lowercase hexadecimal, so virtio,device34 denotes VirtIO device ID 0x34
(decimal 52), which is not allocated in include/uapi/linux/virtio_ids.h
(the highest defined ID is VIRTIO_ID_MEDIA at 48 / 0x30).

qcom,dcp-power also lacks a SoC-specific compatible string such as
qcom,maili-dcp-power for DTB ABI compatibility.

> +				iommus =3D <&apps_smmu 0x400 0x2>;

[Severity: High]
Will the IOMMU core ever attach stream IDs 0x400/0x402 declared on
display-subsystem?

display-subsystem is bound as a virtio_device on virtio_bus, which has no
.dma_configure callback and is absent from iommu_buses[] in
drivers/iommu/iommu.c, so of_iommu_configure() never runs for it.  On
qcom,maili-smmu-500, qcom_smmu_cfg_probe() preserves boot-valid SMRs in
S2CR_TYPE_BYPASS until an IOMMU client attaches, leaving any boot-active
display streams permanently in bypass mode (or faulting if not
pre-configured by firmware).

[ ... ]

> +					dcp_dsi0: dsi@0 {
> +						reg =3D <0>;
> +						#address-cells =3D <1>;
> +						#size-cells =3D <0>;
> +					};
> +				};
> +			};
> +		};
> +	};

[Severity: Low]
Should the SoC-level DCP display nodes default to status =3D "disabled" in
maili.dtsi and be enabled with status =3D "okay" in maili-mtp.dts?

Other board-dependent peripherals in maili.dtsi (and display in
kaanapali.dtsi) default to disabled so boards without a connected panel
do not inherit a dangling dcp_intf1_out endpoint or an active IPCC
mailbox client in qcom_ipcc_setup_mbox().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-jshekha=
r-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com?part=3D2
