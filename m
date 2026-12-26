Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291716;
	b=5dNJ+OkYbJAef4l0Ufrq6Qq3WkrftQ8sEzv7wCxJuFvAzxkP2/9gV3O8CbcHry20l+rL
	 UZdtWp3Dx7YefLdrVEyCfnIUQJtAuV6AD6iXuwoxK8PmAjFoR5G3Y+clvHbl8GPDw2p+6
	 OtS+sqLzHfEsFC6TdCcZ4ai1WNgk4OOSl8PUCGtwt2t7lGd4kCAiYRPUHk6CDfjYv0tFI
	 bL2iSGMadunBl676AYzi+xB8szMsVXHGmvNk1JVSzin2aXGMet3GOLR10+JdV5Q/Dfo+X
	 hvE9CJ8YszhpxM1gDkbRvYmDKxEDmurnmdQjs8m4Gbw+0y8R8J+FNyJ41acwUiAtuXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291716;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bIVQOMz0IPQCl5X6O5DKw6VXVBGF85Un4rGZ14z2Yx0=;
	b=VlBelKbXS2vqD/BRLRr2kQuReLFF9wv8iFzY7dEa1myArrLtXQxa0DrbU9TjKuPbuk/G
	 orslTocQMRYWWoAyeS1YPx9NEWztmt9IRbtvkhAy3Kcl7U64QMF8pmz42ZVMt/AFRR5jg
	 FVvrHlZem4v8HataV4ElMOwYtc8foPOpplvXGOTRoOG4ygj4MelITQP+cV0XDuTZCN6Th
	 6LvbtLOYksNBy8MRujp8QubTlTN6UlZMx59/EdGwyKQbMNt6o/wRBT3wG/RkKjmcwlA8l
	 MyKEpTCKLi0RPJFVolt6x3pTLRSN9knlW0peMfl4KzyduP+umME8MIkJsvdnmA/xBtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hrmj0gg+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E943606A31A;
	Sat, 26 Dec 2026 13:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hrmj0gg+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2981F000D9;
	Sat, 26 Dec 2026 13:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291715;
	bh=bIVQOMz0IPQCl5X6O5DKw6VXVBGF85Un4rGZ14z2Yx0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Hrmj0gg+jSiO/8a3GuluI/uTGjjHmfZtsOttCcP8skB2h/0fve8KycOVB7SSQOUvI
	 ts+Jkig34vH6K7Dlj+pIQXiJGZOrubqtQNDxbkXCGWaoJnmHcQqZHLoE6xlAo6c0kJ
	 D+YOs/tBAT6UQWkvmwK6hd5bp+9o0YhsGuo5feUM0v3ROag3iXpnz9CUAFFgQLcyX8
	 deW3el0AHaC/RYvax6f7hHo9hNcazueu36vV2pLzinR6lNymTK4x6x0vwiWEI1t7Zh
	 6a4DSLEIsViH826eZsOwfcFjHAXmadIW3NKYi+XRcZkokwxRJHTym04c6aS8Mkc2AN
	 DtOedEvdqRJig==
Message-ID: <sashiko-outbox-288968@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm6150: Add Samsung Galaxy A70
Reply-To: sashiko-reviews@lists.linux.dev
To: "Giulio Barbagallo" <giulio.b@blu.it>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226131203.15121-3-giulio.b@blu.it>
References: <20261226131203.15121-1-giulio.b@blu.it>
 <20261226131203.15121-3-giulio.b@blu.it>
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
Date: Sat, 26 Dec 2026 13:28:35 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] arm64: dts: qcom: missing GCC display clocks on
  simple-framebuffer
- [Medium] arm64: dts: qcom: unconsumed boot-on vreg_l18a_3p0 disabled
  after boot
- [Medium] arm64: dts: qcom: missing PM6150/PM6150L LDO parent supply
  bindings
- [Low] arm64: dts: qcom: missing DRMS properties on UFS supply
  regulators
- [Low] arm64: dts: qcom: deleting aggre1_noc clocks skips QoS setup
--

commit 1e45d50c4de11b71a46b77addfd6a5c3082939c2
Author: Giulio Barbagallo <giulio.b@blu.it>

arm64: dts: qcom: sm6150: Add Samsung Galaxy A70

This patch adds an initial device tree for the SM6150-based Samsung Galaxy
A70 (SM-A705FN) smartphone, enabling regulators, UFS, USB, SD card,
simple-framebuffer display, pstore/ramoops, buttons, flash LED, haptics,
Hall effect sensor, RTC, and thermal zones.

> diff --git a/arch/arm64/boot/dts/qcom/sm6150-samsung-a70q.dts b/arch/arm6=
4/boot/dts/qcom/sm6150-samsung-a70q.dts
> new file mode 100644
> index 0000000000000..3254bfd4d600f
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm6150-samsung-a70q.dts
> @@ -0,0 +1,645 @@

[ ... ]

> +		framebuffer {
> +			compatible =3D "simple-framebuffer";
> +			memory-region =3D <&cont_splash_mem>;
> +			width =3D <1080>;
> +			height =3D <2400>;
> +			stride =3D <(1080 * 4)>;
> +			format =3D "a8r8g8b8";
> +		};

[Severity: High]
Does simple-framebuffer need a clocks property here to keep the display
alive past late_initcall_sync?

With dispcc disabled later in this file and mdss disabled in talos.dtsi,
GCC_DISP_HF_AXI_CLK and GCC_DISP_GPLL0_DIV_CLK_SRC have no Linux consumers.
In drivers/clk/qcom/gcc-qcs615.c, neither clock sets CLK_IS_CRITICAL or
CLK_IGNORE_UNUSED and neither is listed in gcc_qcs615_critical_cbcrs[].

Without a clocks reference on framebuffer, clk_disable_unused() will gate
those bootloader-enabled clocks during late_initcall_sync and blank or
freeze simplefb scanout on every boot.  Adding clocks =3D <&gcc
GCC_DISP_HF_AXI_CLK> (and GCC_DISP_GPLL0_DIV_CLK_SRC if active in the
bootloader display RCGs) would keep them enabled.

[ ... ]

> +&aggre1_noc {
> +	/*
> +	 * FIXME: Disable clocks since the probe triggers a
> +	 * stall when configuring QoS.
> +	 */
> +	/delete-property/ clocks;
> +};

[Severity: Low]
Deleting clocks on aggre1_noc causes qcom_icc_rpmh_probe() to take the
skip_qos_config path (since qcs615_aggre1_noc sets qos_requires_clocks),
bypassing static QoS setup for all aggre1_noc masters including UFS, SDHC2,
and USB.

Should the underlying SM6150 QoS or clock incompatibility be handled in the
SoC dtsi or interconnect driver instead of removing real SoC clock links in
a board dts?

> +
> +&apps_rsc {
> +	regulators-0 {
> +		compatible =3D "qcom,pm6150-rpmh-regulators";
> +		qcom,pmic-id =3D "a";
> +
> +		vdd-s1-supply =3D <&vph_pwr>;
> +		vdd-s2-supply =3D <&vph_pwr>;
> +		vdd-s3-supply =3D <&vph_pwr>;
> +		vdd-s4-supply =3D <&vph_pwr>;
> +		vdd-s5-supply =3D <&vph_pwr>;

[Severity: Medium]
Can omitting the vdd-l*-supply parent bindings here allow vreg_bob to be
disabled while active PM6150 LDOs still depend on it?

regulators-0 lists vdd-s1-supply through vdd-s5-supply (despite defining no
SMPS child nodes) while omitting all vdd-l*-supply properties for its 16
LDOs, and regulators-1 omits vdd-l1-l8-supply for ldo1 and ldo8.  Under DT
full constraints, regulator_resolve_supply() binds each unlinked LDO to
dummy_regulator_rdev, so PM6150 LDOs such as vreg_l17a_3p1 (used by
usb_1_hsphy) hold no parent reference on vreg_bob.

Because regulators-1 wires vreg_bob (without regulator-always-on) to the
PM6150L LDOs used by sdhc_2 and ufs_mem_hc, suspending those consumers can
drop vreg_bob's use_count to zero and send an RPMh disable vote while
unlinked PM6150 PLDOs remain active.

[ ... ]

> +		vreg_l18a_3p0: ldo18 {
> +			regulator-name =3D "vreg_l18a_3p0";
> +			regulator-min-microvolt =3D <3000000>;
> +			regulator-max-microvolt =3D <3008000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +			regulator-boot-on;
> +		};

[Severity: Medium]
Will regulator_late_cleanup() turn off vreg_l18a_3p0 30 seconds after boot?

vreg_l18a_3p0 sets regulator-boot-on without regulator-always-on and has no
DT consumer.  In set_machine_constraints(), boot-on calls
rpmh_regulator_enable(), changing vreg->enabled from -EINVAL to 1 while
leaving rdev->use_count at 0.

When regulator_late_cleanup() runs 30 seconds after late_initcall_sync, it
sees use_count =3D=3D 0 and _regulator_is_enabled() > 0 and sends an RPMh
disable vote, powering off whatever boot-initialized hardware vreg_l18a_3p0
feeds (or causing an unintended enable/disable cycle if unused).  If it
must stay on, it should be referenced by its consumer or use
regulator-always-on; otherwise regulator-boot-on can be dropped.

[ ... ]

> +&ufs_mem_hc {
> +	reset-gpios =3D <&tlmm 123 GPIO_ACTIVE_LOW>;
> +
> +	vcc-supply =3D <&vreg_l11c_3p0>;
> +	vcc-max-microamp =3D <600000>;
> +	vccq2-supply =3D <&vreg_l12a_1p8>;
> +	vccq2-max-microamp =3D <600000>;
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Should vreg_l11c_3p0 and vreg_l12a_1p8 also set regulator-allow-set-load
and regulator-allowed-modes?

Setting vcc-max-microamp and vccq2-max-microamp causes
ufshcd_config_vreg_load() to call regulator_set_load() when UFS transitions
between active and low-power states.  Without those DRMS properties (as set
on vreg_l4a_0p9), drms_uA_update() silently ignores the load requests and
leaves both rails in HPM during UFS idle and suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226131203.1512=
1-1-giulio.b@blu.it?part=3D2
