Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337135;
	b=bsu+LPlNQLvwtPWe12h1zyO75evaVc8MAmMvTxoLWKjW1fkI6hJMfpdRI/doDnSgnV46
	 VIFEYuBrtpKtzAzINwqwgrIygHs2rHEPp1Aj+SrxnmMN3sJWVdeFjC8UWaWXQ1tUblT3X
	 iJZySoX/sZakXMkdNnG4iuWTSYrJ023PC/195AHg/9RH5PLkzGI4+bFhanz+kWHN/ZDpo
	 M2zNpiI+AA5fJXIbhjGf9/MwLTSqsUNWJwwPMc+REhdlyt3IbNMDIKfw23dwww1DjMSLc
	 Qs76VVZPRyi2wAeQb0SySEoFzOz8yRRvodKKvjb3dvW/xJsInP5NbrJ1Fi/P4IEpNCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oGRElCRG9r2RfPTSk6wPlamnGn0yuYBYQyU/P8FfgZQ=;
	b=O9yp0yV8ZHffKhI66GjkeTW/iQ58WFfAV5fpo9kjc0gEjNtWocFb+VJwT7TU97ehsMTl
	 Ba7/tFKrPHSNMXOlJRVcjyTp43PWKkfX3jobxcSkocb4Ft11ddmznnmX+5a4TEEFUiCmv
	 wjl0e/169lhiViPxXFS+bGlDItK5RzIu3wHPayWQ8TSfxuw2/i/g/YhieEiHCPGKLD43W
	 cnDa+EL/gHAEEPhdrUa2DLfBjlSMX3uMynwcvwI46fFWe2OTdf7Uqe0Zn7j5Y++K2Rtv0
	 sqrBfdPk7T2R58PQrHvi2+TalXVJiSYpcUYzCP9NtQRpTHG3IaN7sAaaWG7rxuiZc8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLW2UlWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFAE9606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aLW2UlWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5740E1F00936;
	Tue, 15 Dec 2026 12:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337134;
	bh=oGRElCRG9r2RfPTSk6wPlamnGn0yuYBYQyU/P8FfgZQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aLW2UlWiAaRSxZpIyT/+EO5sUewe37fu9lZx1uLc3/aKpllVInvN/pXv8JeWzfR4o
	 DyKsgqyQqB5inIaFKafg9dtj23aR6j3Xpvxe4THA1A4Y6AfS6/ph9aMxkfBeWgbIAh
	 H/sSJ7J9mJ96e5m1q2Ba+LttBF0MReSQuT2jumLkDn8wqB/HzhEmAI9QKdsOISkUOu
	 IgYUC3yeRJzxYFOPX5quHwMhkjnXMi3lYWS2PGxNslIeZoWL6AJ1qZD2Vs5OWLU614
	 BIm+O+0KTrPuMLZvEYTQHykd2lcQtfeEPgLD0eRxtlhP5nbcRtstv5BPPdMYffHGcI
	 4mFz1hp0G5lrA==
Message-ID: <sashiko-outbox-270573@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes
 for Hawi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 12:18:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: hawi: undocumented camss and csi2-phy
  compatibles
- [Medium] arm64: dts: qcom: hawi: camss references unregistered
  CAM_CC_CAMNOC_DCD_XO_CLK
--

commit 8cc01233a032deef3d3b198058234776ec6ded3b
Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes for Hawi

This commit adds the CAMSS ISP, six CSIPHY nodes, and the shared CSIPHY
MXC OPP table to the Hawi SoC devicetree.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 77d704fa6cf74..7f7b9dd513ba7 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi

[ ... ]

> @@ -3874,6 +3896,383 @@ lpass_ag_noc: interconnect@8f40000 {
>  			qcom,bcm-voters =3D <&apps_bcm_voter>;
>  		};
> =20
> +		camss: isp@900b000 {
> +			compatible =3D "qcom,hawi-camss";

[Severity: Medium]
Are DT binding schemas missing for "qcom,hawi-camss" and for
"qcom,hawi-csi2-phy" on csiphy0 through csiphy5 below?

Neither compatible is documented under Documentation/devicetree/bindings/
in this series, so dtbs_check fails on these nodes.  Neither
camss_dt_match[] nor phy_qcom_mipi_csi2_of_match_table[] matches them
either, so the drivers will not bind when enabled in a board DTS.

[ ... ]

> +			clocks =3D <&camcc CAM_CC_CAMNOC_NRT_AXI_CLK>,
> +				 <&camcc CAM_CC_CAMNOC_RT_AXI_CLK>,
> +				 <&camcc CAM_CC_CAMNOC_DCD_XO_CLK>,

[Severity: Medium]
Is CAM_CC_CAMNOC_DCD_XO_CLK (clock-name "camnoc_dcd_xo") unregistered in
the Hawi camcc driver?

cam_cc_hawi_clocks[] in drivers/clk/qcom/camcc-hawi.c leaves this index
NULL and only enables its CBCR once in cam_cc_hawi_critical_cbcrs[] at
probe.  When CAMSS looks up camnoc_dcd_xo, qcom_cc_clk_hw_get() returns
NULL, so clk_get() silently hands back a NULL dummy clock.

Clock operations on it then become no-ops and hold no runtime-PM
reference on camcc.  Either camnoc_dcd_xo should be dropped here if it is
managed as a critical CBCR, or camcc-hawi.c should register
CAM_CC_CAMNOC_DCD_XO_CLK in cam_cc_hawi_clocks[].

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-maili=
-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com?part=3D1
