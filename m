Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005199;
	b=0UGwzFp1XecR2Lyf+TgTqLWZwMVksYitfj1rx5Q+bwEtz4QXQAO57hI85bh94LK6smt6
	 8r8zpjDc7JKEfwJD039kxkThoCiZ3sza403H3vIUq4leCVi8I8NevNLZokQgz23g2kqlK
	 Dnygly0rcxPZ253410INAC1PWvJkO73ZGkT/usK18k6g/YUylMOuxzgBYU/Z7mvITpadv
	 RMqUId9ChHIJ2HFCVe6BHXa5ruYFJIpdluXni7jizddH2JG6C0IPup2dDqBUFHlSPwtGu
	 OiATg+L/iKWOBlkIGfjzIk2K0It5tI90UT+PkvIyOxEBbMB40Fo9t/KuZ591NtEQCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005199;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EA2Hatq9JxR53QbKsgREVySplR2pAsheBY0lMAWyCjE=;
	b=WCzS795tlgBg66mSRWuUpdGL/PKqsfywiMyLQ+0j6J+l9bEC7+4KUGXV4N+JCZ9BjZTz
	 UIUIuIVJPjRtzfSej1PanHSl2G3BkvTQVU7DGbD0sxHwfRI+dX2sOPNiu16fqgoyTxWUr
	 wV5zteMUhDNyb1ogQSHKpWDjljba+YeXhsoKpoGyYUS9DrxmPnxh+CPvs167g/yz2p+9y
	 tWTz2JK5qT7ugx1yS67BlfnryEBWq7dCndoo8WGCeTERxZ4Qd5GweEHTH8c5S+nhv3o2a
	 LfcbFIKA4NYPWBoa0pIBNB1CMEq+27K/vzLR7CGlnpDvSCfeiGD+DXavYwVpJaPzo+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRVpA06a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76904606A333;
	Wed, 23 Dec 2026 05:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRVpA06a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21F4F1F000D9;
	Wed, 23 Dec 2026 05:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005199;
	bh=EA2Hatq9JxR53QbKsgREVySplR2pAsheBY0lMAWyCjE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nRVpA06aXwVnC74fRo96vRtH6WVYxamB9jv8l7Nl/at1dOzc9y+0AJiSvPbzM1BI2
	 uEyQ2SY+jYDV4n2dWnK88gBRlv7E7Y/P51kKECrjEfDsf90Pbib9U6o7lY93db7pgv
	 p19mV3yCl6rKMZnCz4kSF91Kw14uncF5Zhxp8yguFmNme7P7uIxS9Nm08dpMIOmLLe
	 pJ1vJPuyfx1QtmOxC85Z0bLa0KLDUTUdz1bpg5ue8DVDLf6tZATUZ2XMg6uhBSKhJ6
	 NrTasTmqXsPyeBjvAPQJ6ufSahgEeLJJLqoaDiySxQCCDegYr4ZwhLum3iYOxYQwml
	 vVorVGsTlStqQ==
Message-ID: <sashiko-outbox-285598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/22] arm64: dts: qcom: sm8750: Use per-data-rate PCIe
 OPP entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-10-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-10-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:53:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: sm8750: pcie0 opp-level clobbers RPMHPD_CX
  vote
--

commit 44de191ba6406d91649910ce36d9949a66a05381
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: sm8750: Use per-data-rate PCIe OPP entries

This commit splits the SM8750 pcie0_opp_table entries by link speed and
width and adds opp-level values (1, 2, and 3) to each entry.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index 0d493359408b5..ed03ce34be219 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -5818,41 +5818,53 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
>  			pcie0_opp_table: opp-table {
>  				compatible =3D "operating-points-v2";
> =20
> -				/* GEN 1 x1 */
> -				opp-2500000 {
> +				/* 2.5 GT/s x1 */
> +				opp-2500000-1 {
>  					opp-hz =3D /bits/ 64 <2500000>;
>  					required-opps =3D <&rpmhpd_opp_low_svs>;
>  					opp-peak-kBps =3D <250000 1>;
> +					opp-level =3D <1>;
>  				};
> =20
> -				/* GEN 1 x2 and GEN 2 x1 */
> -				opp-5000000 {
> +				/* 2.5 GT/s x2 */
> +				opp-5000000-1 {
>  					opp-hz =3D /bits/ 64 <5000000>;
>  					required-opps =3D <&rpmhpd_opp_low_svs>;
>  					opp-peak-kBps =3D <500000 1>;
> +					opp-level =3D <1>;
>  				};
> =20
> -				/* GEN 2 x2 */
> -				opp-10000000 {
> +				/* 5.0 GT/s x1 */
> +				opp-5000000-2 {
> +					opp-hz =3D /bits/ 64 <5000000>;
> +					required-opps =3D <&rpmhpd_opp_low_svs>;
> +					opp-peak-kBps =3D <500000 1>;
> +					opp-level =3D <2>;
> +				};
> +
> +				/* 5.0 GT/s x2 */
> +				opp-10000000-2 {
>  					opp-hz =3D /bits/ 64 <10000000>;
>  					required-opps =3D <&rpmhpd_opp_low_svs>;
>  					opp-peak-kBps =3D <1000000 1>;
> +					opp-level =3D <2>;
>  				};
> =20
> -				/* GEN 3 x1 */
> -				opp-8000000 {
> +				/* 8.0 GT/s x1 */
> +				opp-8000000-3 {
>  					opp-hz =3D /bits/ 64 <8000000>;
>  					required-opps =3D <&rpmhpd_opp_nom>;
>  					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
>  				};
> =20
> -				/* GEN 3 x2 */
> -				opp-16000000 {
> +				/* 8.0 GT/s x2 */
> +				opp-16000000-3 {
>  					opp-hz =3D /bits/ 64 <16000000>;
>  					required-opps =3D <&rpmhpd_opp_nom>;
>  					opp-peak-kBps =3D <1969000 1>;
> +					opp-level =3D <3>;
>  				};

[Severity: High]
Does adding opp-level to pcie0_opp_table overwrite the RPMHPD_CX
performance state voted via required-opps?

Because pcie0 has a single power domain (GCC_PCIE_0_GDSC, a subdomain of
RPMHPD_CX), __genpd_dev_pm_attach() sets opp_table->required_devs[0] to
pcie0 itself.  On !scaling_down transitions, _set_opp() calls
_set_required_opps() and then _set_opp_level() on pcie0.

That second call overwrites the required-opps vote (64 or 256) with
opp->level (1, 2, or 3).  Since gcc_pcie_0_gdsc has no OPP table,
dev_pm_opp_xlate_performance_state() passes 1, 2, or 3 straight to
RPMHPD_CX, where rpmhpd_set_performance_state() clamps it to enable_corner.

In qcom_pcie_probe() and qcom_pcie_resume_noirq(), qcom_pcie_set_max_opp()
selects opp-16000000-3 before link training, dropping RPMHPD_CX from
rpmhpd_opp_nom (256) to enable_corner.  If the link comes up at 8.0 GT/s
x2, qcom_pcie_icc_opp_update() hits old_opp =3D=3D opp and leaves it there.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D10
