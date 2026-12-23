Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005399;
	b=H99luIYsKXO0NKMjkm6NOgBPt9BMXkq544M0bpkG+jreZn8daP/zQa/gpjb3d6GBi5Gz
	 YS+ixJi0jx1NXEN1ObSskmpSOapcR3jy2IQB0kNTGpluEYRNbempl1850wqXUJi4FrhmU
	 xoZOoaZBHybcKAOUKXKJ3EF0gEzOHAIHPdvCiWlPYhutSsRu++NokPNUqtQPsKdB/d4iZ
	 hUg/NQGyTm3IjfnZUySIJJAH6VtzqcuLYrimg6d4G349Uh6vnNX/mmrCt7wU1Lw7fbJlJ
	 pIHBgXKwHdmk3zVH5rbxkpe7956rDbqySKWECSHWFHrsVJ/MCLXolAcNtnnenm6ToTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BHiaQdNToa+lLW6/XHNluYoegoFGoFiCXJBEhzdUsmQ=;
	b=jc6VJkFdIZ8ngNq5lLzfRVFVhFGrELQjTftayxvyUMnKSaIXAVIekS8tRr58So8V2nAd
	 EIamN5HjtailzHa9MsFVg2ybjFPw2ySTI3cDA6mmpxmgP1vjk4nNj2ZCB+v5Jo+SS3MvN
	 7J9IZpy6uGrQVa4y+GkqrZk83VN+fPo1sH7WrN1e+fCgctYNdF1i74oDTVOZ+rC7tTWle
	 FCTnouoQNX/tv7xfPHEuFYLb0rov7kPwLASVdwyAHdl8BrDFBIIhduQIvYeQgaEKaAGy/
	 CMG2OvWjQwBsoRH/YCgwuaolJXGWtf3LltAvthqgYhtATaS3DR/v38j+5b5wTY2oJXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6KaqfbQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834B2606A31A;
	Wed, 23 Dec 2026 05:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H6KaqfbQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 913641F000D9;
	Wed, 23 Dec 2026 05:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005399;
	bh=BHiaQdNToa+lLW6/XHNluYoegoFGoFiCXJBEhzdUsmQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H6KaqfbQE9Sf+3XGZ+uH340zcv2e6/W9wpu/FvtFe8G1O9qLjjQAcMN1gfXWb2Pa6
	 YyXpg3pwUu7J19Xcg0e3sWNsRXuaQCAy8XEbBXqXmnztjdazxU3FCgclQgIhjYqh1B
	 v3nK12V4TImksvrk9Sv4E9C2MmYFFMfrKCaEI2m+yAK58fkZkPs+lBYsL4J+MqLzdt
	 6mD+/WgxuemS6wBn2KTbcuOZy/axNjn5Nbl6Hk4fdaOoUC0eCqVtJ5CyLLXiCwR7rM
	 Oyn9J1FQ8TYU9e/jJ3g4QI+zSKmBcA/oWDADfVE2Ev+oKRvEQ92E+d51FtQiYi1O7k
	 /78gs+k6SZjFA==
Message-ID: <sashiko-outbox-285608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/22] arm64: dts: qcom: kodiak: Add OPP tables for PCIe
 controllers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Krishna Chaitanya Chundru" <krishna.chundru@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-qcom_pcie_opp-v1-2-972210baf487@oss.qualcomm.com>
References: <20261223-qcom_pcie_opp-v1-0-972210baf487@oss.qualcomm.com>
 <20261223-qcom_pcie_opp-v1-2-972210baf487@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 05:56:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: kodiak: opp-level overwrites SC7280_CX
  performance state
--

commit e6bfd948442a47032f54a7b448c42b842f53a29d
Author: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

arm64: dts: qcom: kodiak: Add OPP tables for PCIe controllers

This commit adds OPP tables for the pcie0 and pcie1 controllers on Kodiak
to describe power domain performance states and interconnect bandwidths
for each supported link speed and width.

> diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/q=
com/kodiak.dtsi
> index 47c8bdba66484..d1672a226110c 100644
> --- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
> +++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi

[ ... ]

> @@ -2316,6 +2318,34 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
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
> +					required-opps =3D <&rpmhpd_opp_svs>;
> +					opp-peak-kBps =3D <984500 1>;
> +					opp-level =3D <3>;
> +				};
> +			};

[Severity: High]
Does combining opp-level with required-opps here (and in pcie1_opp_table
below) overwrite the SC7280_CX performance state vote?

Each controller has a single power domain (GCC_PCIE_0_GDSC or
GCC_PCIE_1_GDSC) under SC7280_CX that forwards performance states 1:1 to
rpmhpd_set_performance_state().  With one domain, __genpd_dev_pm_attach()
sets opp_table->required_devs[0] to the PCIe device itself.

When qcom_pcie_set_max_opp() runs during probe or resume, _set_opp() sets
the required-opps corner and then immediately overwrites it on the same
device with opp->level:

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

That drops the SC7280_CX vote from rpmhpd_opp_svs (128) or rpmhpd_opp_nom
(256) to 3, which rpmhpd_set_performance_state() clamps to enable_corner
as it is below every active corner.  Unless another consumer holds CX
higher, this breaks corner scaling and risks link training failures.

Dropping opp-level from these entries avoids the overwrite, since none of
the entries with a shared opp-hz differ in required-opps or bandwidth.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-qcom_pcie_=
opp-v1-0-972210baf487@oss.qualcomm.com?part=3D2
