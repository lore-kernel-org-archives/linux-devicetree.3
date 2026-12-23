Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005327;
	b=mwIkec0s0Q0U5qR5TbGPshvXIOj2eYEVQdX7H4wNbLdsWY5ZzpXJs7mRt+15vAhoIKqi
	 q8xxNs2OmpfwV7EjTicirRT62zw6t/nJNs+2Q534hyp19rA5wsSAkhNi147DsHECDzyIr
	 ecT1ZrbLBGHpRyYM9QZikOMFMA0RZEdoqcIGS7kDe/NlVV5TLoC2CyZIo7oXmhlUuqJjs
	 I7ncU2Mj9PmU0UTyo7DUbSoPQMLLEd0X7vXG7hZl57KOWQR3S9hjeSFS1Ikc3wwFzIEQR
	 d61TDPbWaviHpWu0eTg/Bfd6zqCji7ZdxzVsKFMsbsp+KcExI5YGsKs/PyVK2ZmhWkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AgOdZjhTQGRygJYQ9iDzimlI379itDf3/gKAccr9xRU=;
	b=m4kiUTXPlr39kJILt+I0ZLNoePXuOu+rzBndjF3MYfdXnfeOUcpB9S1ooKete4enYHYv
	 Pc7VFbkSTmk8cDrlpXH0h+e0yZbQD8EifUKthCJVeZVa3nRVO1ZwP1eGJzZNTGwTxc6Gy
	 oOApSYfT3MVSSKFcOHDFrHntbmv3KMV7sLGorqW+HTMsJWJ6kZGHSQg9ACNc3aEkc+jN0
	 +4bwnDmpKEpM4PRmBUnUy1XLmt21uwhpO5nT0AFnfBLPa4VEiuLvKBKFdiLgiuy6uqNdT
	 9vHJ9sRp+i4ZS+lw74JW3dmh/Tk7BHL1bM5judBAb2WtuUKNuzX5j1jK2nATA6J5J2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XswxXwaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640C0606A31A;
	Wed, 23 Dec 2026 05:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XswxXwaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E6A1F000D9;
	Wed, 23 Dec 2026 05:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005327;
	bh=AgOdZjhTQGRygJYQ9iDzimlI379itDf3/gKAccr9xRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XswxXwaLcNFMNc6YB3K7o84Cl6YLeNykCdHEe59IDWa3OZGQreHopZRMRlaq6fvQu
	 aJQaLSmrEi2OnefAsu/gvML7/dsH0DWRAaQZ7n7DTrhsl6tSjhkVODiVDqQmo3fHwR
	 hl9mAjNHx7s6l5iIEQH2E/unx92OxetyfPBWrUIIczdhJqYOTR2zRBx4idI/UExRbE
	 gyt7qSgntpN5HghqA4jVG2JL6PUVBO9UZDG5hGwLievJuwcyiYAqCmQM9IlUTDCx2Z
	 H+9LWq01YP83zyeF2B2RMB27X0bOMdgzBy4eVFyHwVZDg5dorFlrCEl26Zxq5ZmNwi
	 C7ek/j3ew3TlA==
Message-ID: <sashiko-outbox-285604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/22] arm64: dts: qcom: sm8250: Add OPP tables for PCIe
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-5-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-5-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:55:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sm8250: opp-level clobbers PCIe RPMHPD_CX
  vote on scale-up
--

commit 2b7d2f0a068c5bab8b8d000018f11a19c92618de
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sm8250: Add OPP tables for PCIe controllers

This commit adds operating-points-v2 tables for pcie0, pcie1, and pcie2
on SM8250 describing the supported link speeds, widths, required RPMHPD
performance states, and interconnect peak bandwidths.

> diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/q=
com/sm8250.dtsi
> index 28101b7c68a48..180a2b4328efb 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi

[ ... ]

> @@ -2221,6 +2223,34 @@ &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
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
> +					required-opps =3D <&rpmhpd_opp_nom>;
> +					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
> +				};
> +			};

[Severity: High]
Does setting opp-level alongside required-opps overwrite the RPMHPD_CX
voltage corner vote on scale-up?

Each SM8250 PCIe controller has one power domain (PCIE_*_GDSC, under
RPMHPD_CX), so __genpd_dev_pm_attach() sets opp_table->required_devs[0]
to the PCIe device itself.  During qcom_pcie_probe() ->
qcom_pcie_set_max_opp(), _set_opp() runs both calls on that same dev:

drivers/opp/core.c:_set_opp() {
	...
	/* Scaling up? Configure required OPPs before frequency */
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

This replaces the rpmhpd_opp_nom (256) or rpmhpd_opp_low_svs (64) state
with opp->level (1, 2, or 3).  Because levels 1..3 are below MIN_SVS
(48), rpmhpd_set_performance_state() clamps RPMHPD_CX to enable_corner,
risking Gen3 link training failures, speed demotion, or instability.

The same applies to pcie1_opp_table and pcie2_opp_table.  Since
pcie-qcom falls back to dev_pm_opp_find_freq_exact() without opp-level,
and the shared 5000000 entries on pcie1/pcie2 have identical
required-opps and opp-peak-kBps, dropping opp-level avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D5
