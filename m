Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510425;
	b=kjPr4JfYwh8+5AHBwGWKDRoHWeooOEtIg2RFcUvpwkYJ5FHcyf8intvzB7QRu5wY2rIS
	 zahGsfaXplk7J4NJE1JSR0njowBgPMDmijtmRsEHrneeT49r5TvsT/wIJgFqGzLijnBd8
	 IxNAA8TUGSZegLX8DtzW+FQm+CPeuLSjHihl3UDJZN3xL/5QjLqnARyxpAKbVX2ISKnJ3
	 11GYg/4ipsaAWXeGalw49pIa9JTDSd3rivXxzIFBcEMOO8wnbveFxMtUHfbFfCSwOq3r8
	 N6lKvWSCXcbccNFT5XEi2/aMSRvTofqVQv3SdbAY3S/pFutcfBCc/Y24OYKl+KC0xgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510425;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DCBmjeINlo9WHLJi3+ZPK1jT2tzLWOQzRUJCbhDLxX0=;
	b=5IEk3hqBV4hJIXI6tvLyEMZTs1D7mc4XsN1RUkDC65uYy4thkh45hvqlk4u3YMkIYyeA
	 Rr6dta9NpSBtVtiEkqpi+2fpHwN6ATczdP8XOY1oUOCI/kc4GFbxFh5uFuMLUNeDkwBgZ
	 pZzG5t4utTyKZy+YchysgUqJnvbWIziMMThsLvvwVO5VyvN8SDCaW7sH6R4p07C2bYnBN
	 5mgbKE9M8ztGnAy7W/eOLTJ/ICARJBQsF5e5ydAGwRCffN5fw9bVgxmCw01iuGzrEtNNr
	 9zi3zOdDUp9wnTEzjTyZ6QXMTAfOQErLYqprozzn3L7wFTsvf7Cw8wf8hM1CL8wAnRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1+RFFk8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602CF606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 12:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P1+RFFk8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED431F01566;
	Thu, 17 Dec 2026 12:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797510425;
	bh=DCBmjeINlo9WHLJi3+ZPK1jT2tzLWOQzRUJCbhDLxX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P1+RFFk8huoCMtglQOLAW0kf2jp5+rHFy0a54vUL5H2ibU6iSyYdb1XkqJr0NBKQX
	 QlpXwSzBVIovlJ/qf0Lj6e9gQcWueiQU66QcvF+bLpCqHq67yDCAmML3our/HaWQyE
	 VanTIy+9SinqGYKnwGsHZUI5qC249ET42zzsU6WUbQaZMTEkxDrGVrVBivIHTKCdd7
	 K67i7lZCTrB5AO4Q7+Cx0/TusMviwF9dENFkugB3FUwMYMWzVbs65SQ1/ufGfGc9Bh
	 Ovd9E2CNG1GFTfrkFRi3Gy3cgFrVBQkY1e5aQ5LUsz5lspwIbTWGi0PxXp7zhh46FV
	 5Jprt2vX/Om0Q==
Message-ID: <sashiko-outbox-275212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/10] arm64: dts: qcom: lemans: Add support for
 TSCSS node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Imran Shaik" <imran.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-tscss-v3-6-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-6-28cc093b4321@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 12:27:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ptp: qcom: leak ahb_clk enable and devres on
  qcom_tsc_enable_clocks() error
- [Medium] arm64: dts: qcom: lemans: missing CX power-domain and SVS_L1
  OPP on tscss
--

commit 1dfe70f4c005d4e88a00260d5b78a555f8ea35d6
Author: Imran Shaik <imran.shaik@oss.qualcomm.com>

arm64: dts: qcom: lemans: Add support for TSCSS node

This commit adds the Timestamp Counter Subsystem (TSCSS) node to the
Lemans SoC devicetree along with its clock configuration in
lemans-embedded.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/b=
oot/dts/qcom/lemans-embedded.dtsi
> index 0be39bb9de1e1..073b755e9f3e7 100644
> --- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
> @@ -3310,6 +3310,15 @@ data-pins {
>  	};
>  };
> =20
> +&tscss {
> +	clocks =3D <&gcc GCC_TSCSS_AHB_CLK>,
> +		 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
> +		 <&gcc GCC_TSCSS_ETU_CLK>;
> +	clock-names =3D "ahb", "cntr", "etu";
> +	assigned-clocks =3D <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
> +	assigned-clock-rates =3D <15625000>;
> +};

[Severity: Medium]
As reported by Konrad Dybcio on v1 [1], should &tscss specify
power-domains =3D <&rpmhpd SA8775P_CX> and
required-opps =3D <&rpmhpd_opp_svs_l1>?

The SA8775P clock plan calls for SVS_L1 here, while rpmhpd_opp_table
defines SVS, LOW_SVS, and MIN_SVS below it.  Once rpmhpd_sync_state() runs
and a board enables &tscss, SA8775P_CX can drop below SVS_L1 when other
consumers are idle or vote lower corners, leaving TSCSS undervolted.

Adding power-domains and required-opps will also require documenting them
in the binding added by commit "dt-bindings: ptp: Document the TSCSS on
Qualcomm SA8775P and QCS8300 SoCs".

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/q=
com/lemans.dtsi
> index 4e1755a7f2cdc..25a2098919b18 100644
> --- a/arch/arm64/boot/dts/qcom/lemans.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
> @@ -1732,6 +1732,15 @@ pcie1_ep: pcie-ep@1c10000 {
>  			status =3D "disabled";
>  		};
> =20
> +		tscss: ptp@1c80000 {
> +			compatible =3D "qcom,sa8775p-tscss";
> +			reg =3D <0x0 0x01c80000 0x0 0x2000>,
> +			      <0x0 0x01c90000 0x0 0x10000>;
> +			reg-names =3D "tsc", "etu";
> +
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Does the driver bound by this node (added in commit "ptp: qcom: Add PTP
driver for the Qualcomm TSC hardware") leak tsc->ahb_clk enable counts and
devres actions when qcom_tsc_enable_clocks() fails partway through?

drivers/ptp/ptp_qcom_tsc.c:qcom_tsc_enable_clocks() {
	...
	ret =3D clk_prepare_enable(tsc->ahb_clk);
	if (ret)
		return ret;

	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->ahb_=
clk);
	if (ret)
		return ret;

	ret =3D clk_prepare_enable(tsc->cntr_clk);
	if (ret)
		return ret;

	ret =3D devm_add_action_or_reset(tsc->dev, qcom_tsc_clk_disable, tsc->cntr=
_clk);
	if (ret)
		return ret;

	tsc->clocks_enabled =3D true;
}

If clk_prepare_enable(tsc->cntr_clk) or the second
devm_add_action_or_reset() fails, tsc->ahb_clk stays enabled and
tsc->clocks_enabled stays false.  Because qcom_tsc_settime() calls
qcom_tsc_enable_clocks() on every settime64 attempt, repeated retries
accumulate leaked ahb_clk enable counts and devres allocations until
unbind.

Unwinding tsc->ahb_clk on cntr_clk failure and disabling the clocks in
qcom_ptp_tsc_remove() after ptp_clock_unregister() avoids both the leak
and runtime devres allocations.

[1] https://lore.kernel.org/r/a93f11c5-d0cf-4acd-a959-53fecc996e5f@oss.qual=
comm.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-tscss-v3-0=
-28cc093b4321@oss.qualcomm.com?part=3D6
