Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677027;
	b=c6Pwq1o0GgqOXDAvoySrqfz87RhOB4yH5zjDPt/xG/tiksJHF/MRAq4GEp6hNx/Agfhm
	 iKjj2q8ub1uVkAMxEXtK04pbU9o1Wpbamf6EjN0LXeuh6Q5w3LtqVX5mPX78ojuUkNcqH
	 1hM/1GH+f0uNUyeY5kH566awIxKTqlUQTfWhP/qTorNxjaLtFRcNT4XIvuXKPSvKqANsj
	 zc55PJtUwz3UIuOgo4S6DSym/YnTF6q7l+4ThqV7WT5i7kY8JEcc2qITP+nvahwUTS8pO
	 D//NnS//pWND9h0Yt+056A4MBwd8xlo45JLrwnqoc2enPaF/9RNqd/eky0lTug/59bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vMbBsunhXFK/vPYK6ytf2T43pxijHK5OXej0BkBDy3g=;
	b=KM4E5dX+YuIOjh8F9d+bMwtDfxyb39P8/jWcQDlSsaw49M/qeEpmbzjLcb7bcP7Je+2j
	 SykMd96ESXITV8UEGvraMtMlQCcAI7NVYtG91bKX9zsxP5+cTebLi592v9C5tqq/RneRk
	 8wVNsZquPjH29HAq6AbfKAra0Nm3PhVnJriWeyiS/LbjOtEyhe+cQUiThW/pP2aKfbXrk
	 cX1q7SwdgpGAb6S5P//ownnv3IVpPY8H6WScN1GjSiFnLxyVObeyo0+VTs2ISLxmLq7gt
	 fUkVJWI+MWUKIBvyu9kINrVBtGoOeXZmJueikwuY3d17cGnRIgGkbG6BDp0SvpstGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC57whHC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2593606A31F;
	Thu, 31 Dec 2026 00:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC57whHC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371C21F000DB;
	Thu, 31 Dec 2026 00:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798677027;
	bh=vMbBsunhXFK/vPYK6ytf2T43pxijHK5OXej0BkBDy3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lC57whHCgZIuguMslYDHqikGLlu53PITYMTfkiQYpLcUu2hOH3sRHDN9kn77zGqly
	 f43WvdRTXqoSoyek215fz32UAs5MDvvyH/03UW3RGuhhKkub7KLSKlpxs54HmDzvxv
	 lC1VSkVlAvZjnIBu+bcafLmdc98+kgnaRLNBzXgXRtlqih5/avEGFUYAT7uzv5fTU4
	 gFRQtyonObn1pMVTb5VBYgsjlw7wo8EJJvdoZV3kVHl1ZtnlaxFIfo/patGFJ6BW1n
	 iWWipUqOFiaTsQVXmUrzqUkUGprPBgH7YVOVF61hGn8aElKUPC723Vugi7QPVV99Xv
	 SZx3D8nS/fMDg==
Message-ID: <sashiko-outbox-293421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: nord: Add GPU and GMU nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu1-v3-1-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
 <20261231-nord-gpu1-v3-1-85d21872d466@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 00:30:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: nord: gmu_0 memnoc wired to GPUCC instead of
  NWGCC
- [Medium] arm64: dts: qcom: nord: gmu_opp_table_0 500 MHz mismatches
  gpucc-nord
--

commit 2067c73fece39c2204fd82922d86418fed8cffe7
Author: Shivam Rawat <shivrawa@qti.qualcomm.com>

arm64: dts: qcom: nord: Add GPU and GMU nodes

This commit adds the Adreno 753 GPU and GMU nodes to nord.dtsi and wires up
their clocks, power domains, interconnects, and OPP tables in
nord-embedded.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boo=
t/dts/qcom/nord-embedded.dtsi
> index bedbdac1dbde6..e364af8780f7c 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -76,6 +76,85 @@ &crypto {
>  	status =3D "okay";
>  };
> =20
> +&gmu_0 {
> +	clocks =3D <&gpucc GPU_CC_AHB_CLK>,
> +		 <&gpucc GPU_CC_CX_GMU_CLK>,
> +		 <&gpucc GPU_CC_CXO_CLK>,
> +		 <&nwgcc NW_GCC_HSCNOC_GPU_AXI_CLK>,
> +		 <&gpucc GPU_CC_MEMNOC_GFX_CLK>,
> +		 <&gpucc GPU_CC_HUB_CX_INT_CLK>;
> +	clock-names =3D "ahb",
> +		      "gmu",
> +		      "cxo",
> +		      "axi",
> +		      "memnoc",
> +		      "hub";

[Severity: High]
Should the memnoc clock be wired to <&nwgcc NW_GCC_GPU_HSCNOC_GFX_CLK>
instead of <&gpucc GPU_CC_MEMNOC_GFX_CLK>?

Other Qualcomm SoC device trees wire the GMU memnoc clock to the GCC/NoC-si=
de
clock rather than GPU_CC_MEMNOC_GFX_CLK.

In drivers/clk/qcom/nwgcc-nord.c, nw_gcc_gpu_hscnoc_gfx_clk is not critical
or CLK_IGNORE_UNUSED and has no DT consumer.  clk_disable_unused() will gate
it off and a6xx_gmu_resume() will never enable it, breaking GPU and GMU
memory transactions across HSCNOC.

[ ... ]

> +	gmu_opp_table_0: opp-table {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-500000000 {
> +			opp-hz =3D /bits/ 64 <500000000>;
> +			opp-level =3D <RPMH_REGULATOR_LEVEL_SVS>;
> +		};
> +
> +		opp-625000000 {
> +			opp-hz =3D /bits/ 64 <625000000>;
> +			opp-level =3D <RPMH_REGULATOR_LEVEL_SVS_L1>;
> +		};
> +	};

[Severity: Medium]
Does opp-500000000 match the Nord GMU clock plan?

In drivers/clk/qcom/gpucc-nord.c, ftbl_gpu_cc_gmu_clk_src only defines
416666667 Hz and 625000000 Hz.  At boot, a6xx_gmu_resume() sets the core
clock to 416666667 Hz while a6xx_hfi_send_perf_table() sends 500 MHz at SVS
and 625 MHz at SVS_L1 from this table to the GMU firmware.

If the firmware expects the gpucc-nord.c clock plan, advertising 500 MHz at
SVS can fail perf-table validation or cause a frequency/voltage mismatch;
otherwise, gpucc-nord.c is missing the 500 MHz entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu1-=
v3-0-85d21872d466@oss.qualcomm.com?part=3D1
