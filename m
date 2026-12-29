Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567154;
	b=2nIhUncrwRAeyAiwEW5WZu4ZiiI7nt8IDOTba6aCFUWTbXEYPP06NIuFt1HWMEVHW+Sk
	 ayUURbRG9ZOUf0oe8YsbioOVs/FBJKPp7gGDmEn8jBZyM8XLAYzvh7M+LcqsWl/QGyGYJ
	 gPRzR3jKZ6S+ipiodQqbNpJu7bkntaRTyxEf2SvOroASTHj5OVnLhJwSqy8cwIoAe1fN6
	 ubmuY4UEWbHfjOjkioQOA7rUV/mIlT56b9KzSLWKHg87fXqMpzgo8hstcjYhetV3aUcZV
	 6XYkVO60PWxGBw94zqn7z+65tzA+SkoQml56DYR8mVlQ4HD83naBA0DODnUbLCxZ1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dH6phZJ2C5oKTELyaNwvQ+2qZyq6Af7svE9yI3bpL7k=;
	b=sqa8IUdqDJsRCDscnla4MtEWFe2oEGm9EwLVMFw/7k0YSMF1gfufSHqDLnwj7KCpwmIq
	 Mbqw48tXcz6UNSpPoqybTGRVlX7YCMm1fZ497rIULJv3aowsDJnS6XfAMYowerhegb8rJ
	 JFGtaj7qCZbAO0Nctnc+CpcpqfB4wJIlY9YHuQ8pHJKpSDntODH3Klj80baX5nebNwtbj
	 r5vSMQ969SgyifA922zXww3ldeWkfA2ul9vTAvaZZaoSmyyZrVteHgQ7O3XxBFkrwTWYK
	 aKCeo2qvDWeB+6+ytrSDE3GY/OjBgssrkZBGrj/Se19dqzGG4zB8qEU515Z6y0CMJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RB4/7esV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7A2606A31F;
	Tue, 29 Dec 2026 17:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB4/7esV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABD1C1F000D9;
	Tue, 29 Dec 2026 17:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567153;
	bh=dH6phZJ2C5oKTELyaNwvQ+2qZyq6Af7svE9yI3bpL7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RB4/7esVeK0DvTC1PyoLlZDZ1aFQyBxkjdZgQwz+5TxchUfMGn3bUYoZfQeJ0gDlB
	 DN2ToNj3G+RvB2W9QKXZa4pW8hNgBt9yktKpmO9ls/xtG9UZbH8ti1ANeD1f+pb9P5
	 1gdEQsw49qS1+aAnAKY8jwKb7XP5rmNuS96Ek9rCTPQdUfg3dhocWXN9dEQZg1ECqL
	 Cbzahxfeb96daseRHjLHgwmbMv3+hQZ0BFovQmOr2dhgauDuQjotxT42a+j6onl9rD
	 rNhFXkZlV5NOAzNoZ5H/w8b7IwFzGQ+722WWD+Wi4SemOTavggmIEnPSHR+fMAghk7
	 fWtX4NrcvSyXw==
Message-ID: <sashiko-outbox-291931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/6] arm64: dts: qcom: msm8998: add interconnects
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261229-msm8998-icc-v3-5-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
 <20261229-msm8998-icc-v3-5-2a9e88f2cf4c@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 17:59:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: msm8998: mnoc breaks simple-framebuffer on
  OnePlus 5/5T
- [Medium] arm64: dts: qcom: msm8998: adreno_gpu OPP pins BIMC at 412
  MHz on suspend
- [Medium] arm64: dts: qcom: msm8998: venus interconnects starve
  bandwidth to 1000 kBps
--

commit f47e0b6a488622b2a96c03d60ba3db3e7eefe7ff
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8998: add interconnects

This commit adds the eight NoC interconnect provider nodes to msm8998.dtsi
and wires up interconnect paths and OPP bandwidth entries for the GPU,
MDSS, Venus, PCIe, UFS, USB, SDHC2, and BLSP controllers.

> diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/=
qcom/msm8998.dtsi
> index bd8b69e323e12..bf9dcecd89814 100644
> --- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi

[ ... ]

> +		mnoc: interconnect@1740000 {
> +			compatible =3D "qcom,msm8998-mnoc";
> +			reg =3D <0x01740000 0x10000>;
> +
> +			clocks =3D <&mmcc MNOC_AHB_CLK>,
> +				 <&mmcc MNOC_MAXI_CLK>;
> +			clock-names =3D "iface",
> +				      "mnoc_bus";
> +
> +			#interconnect-cells =3D <2>;

[Severity: High]
Does enabling mnoc here break simple-framebuffer on OnePlus 5 and 5T?

Unlike msm8998-clamshell.dtsi, msm8998-oneplus-common.dtsi keeps mmcc
enabled so framebuffer0 can hold the MDSS clocks and GDSC, while leaving
mdss and venus disabled.  With all eight NoC providers enabled, mnoc
probes and all providers reach sync_state.

Because framebuffer0 has no interconnect vote and msm8998_mnoc leaves
keep_alive false, icc_sync_state() calls qcom_icc_set() to vote rate 0
for mmaxi_0_clk in both active and sleep RPM sets, gating the MMSS NoC
AXI bus clock underneath the active bootloader display scanout.

[ ... ]

> @@ -1541,6 +1635,10 @@ adreno_gpu: gpu@5000000 {
>  				"rbcpr",
>  				"core";
> =20
> +			interconnects =3D <&bimc MASTER_OXILI RPM_ALWAYS_TAG
> +					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>;
> +			interconnect-names =3D "gfx-mem";
> +
>  			interrupts =3D <GIC_SPI 300 IRQ_TYPE_LEVEL_HIGH>;
>  			iommus =3D <&adreno_smmu 0>;
>  			operating-points-v2 =3D <&gpu_opp_table>;

[ ... ]

>  				opp-257000000 {
>  					opp-hz =3D /bits/ 64 <257000000>;
>  					opp-level =3D <RPM_SMD_LEVEL_MIN_SVS>;
> +					opp-peak-kBps =3D <3296000>;
>  					opp-supported-hw =3D <0xff>;
>  				};

[Severity: Medium]
Will this pin bimc_clk at 412 MHz during GPU runtime suspend and system
sleep?

Adreno 540 suspends via a5xx_pm_suspend() -> disable_clk(), which calls
dev_pm_opp_set_rate(&gpu->pdev->dev, 27000000) rather than dropping the
OPP.  Because 27000000 is non-zero, dev_pm_opp_set_rate() selects
opp-257000000 instead of disabling the OPP table.

With RPM_ALWAYS_TAG on gfx-mem, that 3296000 kBps vote stays in both
active and sleep RPM sets, keeping bimc_clk (buswidth 8) at or above
412 MHz whenever the GPU is suspended after its first resume.

[ ... ]

> @@ -3181,6 +3395,12 @@ venus: video-codec@cc00000 {
>  				 <&mmcc VIDEO_AXI_CLK>,
>  				 <&mmcc VIDEO_MAXI_CLK>;
>  			clock-names =3D "core", "iface", "bus", "mbus";
> +
> +			interconnects =3D <&mnoc MASTER_VENUS RPM_ALWAYS_TAG
> +					 &bimc SLAVE_EBI RPM_ALWAYS_TAG>,
> +					<&gnoc MASTER_APSS_PROC RPM_ACTIVE_TAG
> +					 &mnoc_ahb SLAVE_VENUS_CFG RPM_ACTIVE_TAG>;
> +			interconnect-names =3D "video-mem", "cpu-cfg";
>  			iommus =3D <&mmss_smmu 0x400>,

[Severity: Medium]
Should wiring up the venus interconnects wait until msm8998_res in
drivers/media/platform/qcom/venus/core.c has bandwidth tables?

Without bw_tbl_enc and bw_tbl_dec, load_scale_bw() falls back to voting
1000 kBps average and 0 peak on video-mem.  On boards enabling both mmcc
and venus, once icc_sync_state() drops boot votes, MNOC and BIMC only get
that 1000 kBps vote during streaming, starving video bandwidth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-msm8998-ic=
c-v3-0-2a9e88f2cf4c@oss.qualcomm.com?part=3D5
