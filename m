Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223364;
	b=o61MMfs50V9jz3vSZH7DXIqY8OA65RH2NBWtzGcPxLqbz/1Fsp8ZyemTEDdg2ruHc/G/
	 cXz8BPFSMCCUhTCIxNfyGcvKOXFT6KpZU75nGIkZyJkpv/F8vgX+ecpjRwE6tP+yYJXIs
	 mL50+kQY/TLvkZWKiR7730teajvsDOC1ReBvAf/RQ46Tr6lM7iXVd5DRudxlrCGtTZxN2
	 qZk0aMhjcZeRAOOUTZjlE4qKXuR1DtP0umHN4cBJ8yKxys/FiHuHm2raQsgkfwQUn2GZA
	 FAt8LgtNbjGTGyfbpE0euNgt5brXGYmEDaiqCwET275PI/WaHgTYWFuP68hKR1NVscQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=OOyJ4qpOy5rHONwmkSDRmMddEJw5T0TOjSjFen9XIfQ=;
	b=nGZ1I7gLQ/U0dLbWT+y3vdE2ye66i6ZT1b5qt9p7o+65EEv/75fl1xmsyvWVug1DVDjs
	 sAiB05/f/W321sBZNqK+CkzB40hMe6kB8Hpf14T5qK0rk4wfqSbsIEDTdyghddEzTVLwi
	 /1MFNSH+x8BH8fQ3jEcy6q4BAu2RYrDEQpZfCW9OxrBmv6HfXsWf6mkJE8zfvaUUGmMbk
	 VQ/xxbHZDz7jaMmrs4TL4M7CbOD/o9Bz6+EP7NB0rll56+Pc0Fr/6w5crHVGMRrZ1r+hM
	 /K31dPF/cm2yOAmVuIUZI5o1PloNRqYC++cMCfUweIWimcwzvKFTSdl/jvueWHIiJig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJdAt4tM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D537606A334
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 14:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJdAt4tM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C601F0182F;
	Wed,  2 Dec 2026 14:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223363;
	bh=OOyJ4qpOy5rHONwmkSDRmMddEJw5T0TOjSjFen9XIfQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KJdAt4tMXZP4btNZ/d9s8gf3ddaXJRXClcwjrpqey1HNP34aMz+5d5YXF9nd70//4
	 2KO+0t2Lmpud09OKykSv4VShy1ho0gLBV3OKcSJYmM3i1LEdy4YC55QFURxnxuvbCD
	 m6ERBbViqKi0CIOdNoZorwMs1AtW+XpQ8OMvBPH2Nrv0JbgBWgpaVU4Mmv0znrpfeR
	 KVU7R8l8RQq+vy8XwxJwsYL7DqKOS5Ts1U9hp6szulkELHmDlQL7FWkSu/264oF1xF
	 HTZw9Y/odXlG528/jNlNxm+vWWEKRr9F2c6wSK0JzKjXVqY4bk4C7Twi9sg3O24G2Q
	 yTnmqvgb2x5cQ==
Message-ID: <sashiko-outbox-246020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v26 1/4] arm64: dts: qcom: kaanapali: Add CAMSS and
 CSIPHY block definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hangxiang Ma" <hangxiang.ma@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202-kaanapali-camss-v26-1-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
 <20261202-kaanapali-camss-v26-1-1b7285860a7d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:56:03 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: kaanapali: csiphy_mxc_opp_table uses invalid
  300 MHz OPP
- [Low] arm64: dts: qcom: kaanapali: unused phy.h include and
  opp-table-mxc order
--

commit b7929ea53a4609ad74d3aaa49a2d3680b0247558
Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

arm64: dts: qcom: kaanapali: Add CAMSS and CSIPHY block definitions

This commit adds device tree nodes for the CAMSS camera subsystem, six
CSIPHY instances, and the CSIPHY MXC OPP table on the Qualcomm Kaanapali
SoC.

> diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dt=
s/qcom/kaanapali.dtsi
> index 132577d540bfb..807bca6d5bfa7 100644
> --- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
> @@ -20,6 +20,7 @@
>  #include <dt-bindings/interconnect/qcom,kaanapali-rpmh.h>
>  #include <dt-bindings/interrupt-controller/arm-gic.h>
>  #include <dt-bindings/mailbox/qcom-ipcc.h>
> +#include <dt-bindings/phy/phy.h>
>  #include <dt-bindings/phy/phy-qcom-qmp.h>
>  #include <dt-bindings/power/qcom-rpmpd.h>
>  #include <dt-bindings/regulator/qcom,rpmh-regulator.h>

[Severity: Low]
This isn't a bug, but dt-bindings/phy/phy.h is not used in this file.
Also, the top-level opp-table-mxc node added below sits between soc@0 and
thermal-zones instead of in alphabetical order by node name (between
memory@a0000000 and pmu).

[ ... ]

> @@ -6566,6 +6943,28 @@ pdp_tx: scp-sram-section@100 {
>  		};
>  	};
> =20
> +	csiphy_mxc_opp_table: opp-table-mxc {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz =3D /bits/ 64 <300000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};
> +
> +		opp-400000000 {
> +			opp-hz =3D /bits/ 64 <400000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs>,
> +					<&rpmhpd_opp_low_svs>;
> +		};

[Severity: High]
Should opp-300000000 in csiphy_mxc_opp_table be 266666667 Hz instead?

The CSIPHY core clocks (CAM_CC_CSIPHY0_CLK through CAM_CC_CSIPHY5_CLK)
derive from cam_cc_cphy_rx_clk_src, which uses clk_rcg2_shared_ops
(ceiling rate lookup) with the following frequency table:

drivers/clk/qcom/camcc-kaanapali.c:
static const struct freq_tbl ftbl_cam_cc_cphy_rx_clk_src[] =3D {
	F(266666667, P_CAM_CC_PLL0_OUT_MAIN, 4.5, 0, 0),
	F(400000000, P_CAM_CC_PLL0_OUT_MAIN, 3, 0, 0),
	F(480000000, P_CAM_CC_PLL0_OUT_MAIN, 2.5, 0, 0),
	{ }
};

When phy_qcom_mipi_csi2_set_clock_rates() powers on a CSIPHY for a sensor
link frequency at or below 1.2 GHz (link_freq / 4 <=3D 300 MHz),
dev_pm_opp_find_freq_ceil() selects opp-300000000 and
dev_pm_opp_set_rate() votes RPMHPD_MMCX and RPMHPD_MXC to
rpmhpd_opp_low_svs_d1 before requesting 300 MHz on the core clock.
Because 300 MHz exceeds 266666667 Hz, the RCG rounds the core clock up to
400 MHz while leaving MMCX and MXC at rpmhpd_opp_low_svs_d1 instead of
the rpmhpd_opp_low_svs level required for 400 MHz, and 266.67 MHz can
never be selected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-kaanapali-=
camss-v26-0-1b7285860a7d@oss.qualcomm.com?part=3D1
