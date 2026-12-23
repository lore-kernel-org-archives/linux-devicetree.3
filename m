Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005925;
	b=KgxnX17omvnx3dwtbPjawk7mAVrEKTfJ1pDp9MCJvM/MPcWQBbwt2olMfAw5Ot+XcujG
	 d+kwm0lc64SVzjI/vhYz84L161tkLrOI4PJBCJzHwDCq4NNBC8lKKeam8gvUVPw3X39qD
	 x7gu/LJg74ik5ExlZyGJ6sf+162/h5JghqEdj3KA4skyN//F/BZlXZlEmIojubs2A1lwf
	 CgzIDhRTHeOJIXzkfeUL40RVSS33F1hlaZ8IXGJopXNzKqeXUAgrZJJafBwmTuC7LaP3U
	 yWzgk7ATTkyUUBNR4fPkStLZhLFrKyAM8cRq2fRjHNPggMJ9m8KZcP75ijVolARrtxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7dDrArPYAKpJ6Kcn42r+zxFo7V2ydawgGEDHSe0N1+I=;
	b=ABZa6Agv58cWhq+mDMVkRldl5vuH31vRaArspE2HeIKJUbzr798Hb/0kVL5x8z48ROnr
	 MD1Jzz8ukCCsckdZUuJno9v66UG4Cu3iOy46oiWI77goGvxeNQvsRj1ea1UZ5ep7RPn/0
	 3OLhplIWepeZs7JfGdbrc+ZR/6hlQiLGjbB7dI0wKQ6os0Xj1OPMKPx56G/6vnpNzcbAx
	 ojMRk2lk5anWVe0PXy/E9DuI32Dw3y/lh/Sc+Dd3EJauWO7uTmrdVmTZ/2w9j2uFqjkjZ
	 V2T9RoQjroWwlH3G27rNpmcziBu5gQ4HtmLwatWNwb3hv2TPoAQjc0HPrv9i5skY+lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZVSZaFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11C5606A31A;
	Wed, 23 Dec 2026 06:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZVSZaFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1611F000D9;
	Wed, 23 Dec 2026 06:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005925;
	bh=7dDrArPYAKpJ6Kcn42r+zxFo7V2ydawgGEDHSe0N1+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RZVSZaFg2j4xya+DBkKfn2ywQ5nfveOCe47GGEekxBBo3jfa+gv9sT7WiN/1WvuC8
	 cKHoAotTeBZnpNJf47XretxDkuaOLLVQGeCtbx6ifK+H+t7ERpqVgpumS+p4ueL2K2
	 pku2GXkd2bBcrjk/ubOTDK5Gm/mFqiYLvYiz+4PNhSs+V2KRdX/RWI54OuYys2zUZO
	 SUnc2AzWNlNUmN5D4QxfO8vwHoXbE0FuIaT1qulK/buTHvJ6FIYZUQ1JTApP5HDz0K
	 hA24zNrTkwXLVAkfe7RDdSExHFYcsA088qv0fk5cTpK3VI06VJVbLtA6wAEBeFhipq
	 3+zQwvWjUEQLg==
Message-ID: <sashiko-outbox-285623@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/22] arm64: dts: qcom: sdm845: Add OPP tables for PCIe
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-18-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-18-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 06:05:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: sdm845: inverted Gen2/Gen3 PCIe OPP tables
  for pcie0/pcie1
- [High] arm64: dts: qcom: sdm845: opp-level clobbers required-opps
  rpmhpd corner
--

commit aab0ebea180623718e17c38bdfdb6128311930da
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sdm845: Add OPP tables for PCIe controllers

This commit adds operating-points-v2 tables for the pcie0 and pcie1
controllers on SDM845 to describe their link speeds, interconnect
bandwidths, and required power-domain performance states.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/q=
com/sdm845.dtsi
> index ca706f5a5f38e..7596a28cf0ca9 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi

[ ... ]

> @@ -2404,6 +2406,34 @@ &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> =20
>  			status =3D "disabled";
> =20
> +			pcie0_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
> +					opp-hz =3D /bits/ 64 <2500000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
> +				};

[Severity: High]
Does setting opp-level alongside required-opps here (and in the other
pcie0 and pcie1 OPP entries) overwrite the rpmhpd voltage corner?

Both pcie0 and pcie1 attach to a single power domain (PCIE_0_GDSC and
PCIE_1_GDSC, subdomains of SDM845_CX), so __genpd_dev_pm_attach() sets
opp_table->required_devs[0] to the controller device itself.  On scale-up
(including qcom_pcie_set_max_opp() during probe and resume), _set_opp()
calls _set_required_opps() and then immediately calls _set_opp_level() on
the same device, overwriting the rpmhpd_opp_low_svs (64) or
rpmhpd_opp_svs_l1 (192) vote with the raw opp-level value (1, 2, or 3).

Because values 1 to 3 are below all operational RPMh ARC levels,
rpmhpd_set_performance_state() clamps SDM845_CX down to pd->enable_corner,
leaving it at the minimum corner during link training (and afterward when
qcom_pcie_icc_opp_update() returns early on old_opp =3D=3D opp).  Since both
controllers have num-lanes =3D <1>, every link speed has a distinct opp-hz
and qcom_pcie_icc_opp_update() already falls back to
dev_pm_opp_find_freq_exact() when opp-level is omitted.

> +
> +				/* 5.0 GT/s x1 */
> +				opp-5000000-2 {
> +					opp-hz =3D /bits/ 64 <5000000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <500000 1>;
> +					opp-level =3D <2>;
> +				};
> +
> +				/* 8.0 GT/s x1 */
> +				opp-8000000-3 {
> +					opp-hz =3D /bits/ 64 <8000000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
> +				};
> +			};

[ ... ]

> @@ -2540,6 +2572,26 @@ &mem_noc SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> =20
>  			status =3D "disabled";
> =20
> +			pcie1_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
> +					opp-hz =3D /bits/ 64 <2500000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
> +				};
> +
> +				/* 5.0 GT/s x1 */
> +				opp-5000000-2 {
> +					opp-hz =3D /bits/ 64 <5000000>;
> +					required-opps =3D <&rpmhpd_opp_svs_l1>;
> +					opp-peak-kBps =3D <500000 1>;
> +					opp-level =3D <2>;
> +				};
> +			};

[Severity: High]
Are the Gen2 and Gen3 OPP tables swapped between pcie0 and pcie1?

On SDM845, pcie0 uses the Gen2 QMP PHY (qcom,sdm845-qmp-pcie-phy,
xm_pcie_0), while pcie1 uses the Gen3 QHP PHY (qcom,sdm845-qhp-pcie-phy,
xm_pcie3_1 / qxs_pcie_gen3 in drivers/interconnect/qcom/sdm845.c).  Here
pcie0_opp_table has the 8.0 GT/s x1 entry while pcie1_opp_table stops at
5.0 GT/s x1.

Because operating-points-v2 switches pcie-qcom from dynamic icc_set_bw()
to OPP lookups, when a Gen3 endpoint trains on pcie1,
qcom_pcie_icc_opp_update() finds no 8.0 GT/s OPP and skips
dev_pm_opp_set_opp(), regressing peak interconnect bandwidth from 984500
kBps down to 500000 kBps (or 250000 kBps after retraining from Gen1).
Meanwhile, qcom_pcie_set_max_opp() votes for the unsupported 984500 kBps
entry on pcie0 during probe and resume, leaving idle Gen2 slots
permanently over-voting NoC/DDR bandwidth.

Also, pcie0 uses rpmhpd_opp_low_svs at 5.0 GT/s while pcie1 uses
rpmhpd_opp_svs_l1 at 5.0 GT/s; the required voltage corners should be
verified when moving the 8.0 GT/s OPP to pcie1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D18
