Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005392;
	b=uUqaeFqNbHgA83vprAltUDWjaW0KNKc4sDf6kzINWVBnzprzBGBnZwtdqk+qq4Q6mAxx
	 AEPfekTfKcLaW92Lr17yeVd9IYwE3Sx/9hBrY52sCLkl+a33N4YJfODLiX4BCPLM8Jwtd
	 gR5QSCRRHYMaj4SgCD+8dGgW2Is3j7auRVD+0fyOozjklPynmBSDVT8LY+zxhbrGrLk/J
	 Nm78JLtV2SSsnv1oP6pXnLIrp5iA6GyWYxUDVCOuTLwv7VuFG2Eq6dY9kGtL6Ka3JCM1Q
	 qnvvgSqX60Go4PeUylbmW5uTqvcsm/NYYLXoaLVeb2Qjyl1g+Q0aqqvNtjFAOtc3nqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5YRSVY6b26N/CK/N4ox5+KCPXVIxF17DfW+gNSqSk/k=;
	b=z6RaVC4BxSk3S/JBwKfVhsv0Hn3upTUc1ZJJFz+Yb+3fUvDzBhqAOZBhm2Ro3irdeLEp
	 63efiRkae4x892RMezYQxEHi7TWgWelC0XJoOhl+P6zr5knig1vm+fIUSRJQxkec/yrPW
	 MORZP9HNweMzz6i8zvOHmMNzPtdSlyR6vFKoVGEqlGlOhlQji1kiw+F8kaedW0dAzF4AJ
	 VYrmJzoYKKVgXbYATnmQEL/jf0mSN8GUO8F9KDAbYbuIt6EVGhEkfeSrLTEs4OC6AosrI
	 jMP0oySEp9/PBiqy4VpYg11D3/updE6dw9ECu7kF8KH15qdV3n5c3SjUAsTQ/wse+Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chhNLHAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4850B606A31A;
	Wed, 23 Dec 2026 05:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chhNLHAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E07BE1F000D9;
	Wed, 23 Dec 2026 05:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005392;
	bh=5YRSVY6b26N/CK/N4ox5+KCPXVIxF17DfW+gNSqSk/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=chhNLHAlnCeUtbaX6gx2k4DLP7HOkl3BIpwIyrgNPAB53le/LFfFHBf56HEjOe2NB
	 Krwd+qYiqs4DoxRTMyCcZuz5UBy90eNSHlU+enL7I+LQmMprzq098ZPjRflO5ffzmN
	 I/pd6EEoaxAS18d+Y9Mx5jDedEhYUxyJZUl06cFR0faVRjDZAM2Zm7ffY+xe3K9s9O
	 Vs51polp+53lbb3szIzxpP2bFTPRxMw7fG0BGvEUPrjvaur2P+G6Z3hqfH214VsTT1
	 h64Z4AVRVwZSg5Pwckew+jiRbFvZoGZ6jLv5YvJ57qkvqRMT9MydFZWZVNtD7dEfmV
	 c8flsHL6zYNLQ==
Message-ID: <sashiko-outbox-285607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/22] arm64: dts: qcom: sm8350: Add OPP tables for PCIe
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-7-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-7-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:56:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: sm8350: opp-level overwrites RPMHPD_CX vote
  in _set_opp()
- [High] arm64: dts: qcom: sm8350: OPP drives PCIe aux clocks with
  synthetic opp-hz
--

commit c711d3ee227140791d184f04174d9a49ffba4d18
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sm8350: Add OPP tables for PCIe controllers

This commit adds operating-points-v2 tables for pcie0 and pcie1 on SM8350 to
describe supported link speeds and widths along with their power domain and
interconnect bandwidth requirements.

> diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/q=
com/sm8350.dtsi
> index 73b6b8d2d8ee6..0e06095c4e246 100644
> --- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
> @@ -1528,6 +1528,8 @@ pcie0: pcie@1c00000 {
>  			bus-range =3D <0x00 0xff>;
>  			num-lanes =3D <1>;
> =20
> +			operating-points-v2 =3D <&pcie0_opp_table>;
> +
>  			#address-cells =3D <3>;
>  			#size-cells =3D <2>;

[Severity: High]
Does adding operating-points-v2 here cause the OPP core to halve
GCC_PCIE_0_AUX_CLK (and GCC_PCIE_1_AUX_CLK on pcie1) from 19.2 MHz to
9.6 MHz?

qcom_pcie_probe() calls devm_pm_opp_of_add_table() without opting out of
OPP clock management, so _update_opp_table_clk() calls
clk_get_optional(dev, NULL).  That resolves clocks[0] in the PCIe node
(GCC_PCIE_0_AUX_CLK / GCC_PCIE_1_AUX_CLK, shared with the PHY).

On every dev_pm_opp_set_opp(), _opp_config_clk_single() then passes the
synthetic opp-hz values (2.5 to 16 MHz) to clk_set_rate().  In
drivers/clk/qcom/gcc-sm8350.c, both aux clock sources use a two-entry
ceiling table:

drivers/clk/qcom/gcc-sm8350.c:
static const struct freq_tbl ftbl_gcc_pcie_0_aux_clk_src[] =3D {
	F(9600000, P_BI_TCXO, 2, 0, 0),
	F(19200000, P_BI_TCXO, 1, 0, 0),
	{ }
};

Every pcie0 opp-hz entry is at most 8 MHz, so qcom_pcie_set_max_opp()
always halves GCC_PCIE_0_AUX_CLK to 9.6 MHz.  On pcie1,
qcom_pcie_icc_opp_update() drops GCC_PCIE_1_AUX_CLK to 9.6 MHz live when
the link trains at 8.0 GT/s x1 or lower, risking link or PHY failures.

[ ... ]

> @@ -1595,6 +1597,34 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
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

[ ... ]

> +				/* 8.0 GT/s x1 */
> +				opp-8000000-3 {
> +					opp-hz =3D /bits/ 64 <8000000>;
> +					required-opps =3D <&rpmhpd_opp_nom>;
> +					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
> +				};
> +			};

[Severity: High]
Does setting opp-level alongside required-opps overwrite the RPMHPD_CX
performance state vote during scale-up on pcie0 and pcie1?

Both controllers attach to a single power domain (PCIE_0_GDSC or
PCIE_1_GDSC, under RPMHPD_CX), so __genpd_dev_pm_attach() sets
required_devs[0] to the PCIe device itself.  During qcom_pcie_probe() ->
qcom_pcie_set_max_opp(), _set_opp() calls both helpers on that device:

drivers/opp/core.c:_set_opp() {
	...
	if (!scaling_down) {
		ret =3D _set_required_opps(dev, opp_table, opp, true);
		if (ret) {
			dev_err(dev, "Failed to set required opps: %d\n", ret);
			return ret;
		}

		ret =3D _set_opp_level(dev, opp);
		if (ret)
			return ret;
	...
}

_set_required_opps() votes RPMH_REGULATOR_LEVEL_NOM (256) on RPMHPD_CX,
and _set_opp_level() immediately overwrites it with raw opp->level (3).
rpmhpd_set_performance_state() clamps raw levels 1-3 to its lowest corner
(RPMH_REGULATOR_LEVEL_MIN_SVS, 48), leaving RPMHPD_CX under-volted.

Neither table needs opp-level for disambiguation here, since pcie0 has
unique opp-hz values and pcie1's two 5000000 entries share identical
required-opps and opp-peak-kBps; dropping opp-level avoids clobbering the
required-opps vote.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D7
