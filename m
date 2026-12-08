Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726652;
	b=FDRzxWPjhP4PhtrBKzscgRpWrtYkkEC+XF+LBAQp7rNy/U5vm2ONf8FcnU8gzEO+CNF3
	 0TSG06jX5lMCMR1dY5LGg3h8LEmQYE3lFx0xAQuZaz+SEH7y3mj9WC2mnYNECpaWCLKYe
	 MDd2ahBaFMPUuZlZcM+FtahxPDh02CII6H54BL4vPqCvUhiyGR293XTkHqqoizPZAG5b6
	 8slXtJV+foKjzRc/Bk28oR5EEA5FN7iN/hm5Yro/aHMl9dHNxHvJwjwVA+hpZMYC4YEt0
	 v8NGvhFC4vRiWkYmfuc+JcLSuVeF3PYJa5lSPF9fIroahUGj1ptldA9srgHiNMYr15w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KnNvXwCAxq/Kvo8mzQHeYUmxasBT7NuVxaBo5u6VbQA=;
	b=4gsXinH7RUVVHC6S0XTRN1GRUiL30jbqyYqtfg3e4HJpEm5s0RYCzWrTpgW4FTxAnBKM
	 Z4/tKklq2Z2e9qg5uKvfHLXE/5Wy1bEfUiFTPcz/pUYQUBoLxCWUIA15QOl+xyqLeKHix
	 aAkN1KZc30uVlkikklVCF1YqduCi5nGbFAU+WPeqZZXod8nH0TcEwQv+1fEnxFmf/OrXh
	 lMKe/YKFkL7yOzGl6BWIoRVsieAWgx9L25Oj6b5BAjILTGoVpFoXCNm9vfcPor+kaI0It
	 z4rO1+fXODqXFTW7z9Nurz1MCk7Hv8JjWSerG0WZvZKseuLMT7DWgRLzFVmuConk66A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2GnSebj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5B5606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B2GnSebj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090191F0092B;
	Tue,  8 Dec 2026 10:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796726652;
	bh=KnNvXwCAxq/Kvo8mzQHeYUmxasBT7NuVxaBo5u6VbQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B2GnSebjHO9iGIV3dDksLKIIpQOw5yi8zHs6Ox88uDhkAJ3OwzvvTrbLrpcDe7Fbd
	 McmQczERSUTKLei1MI+KL/Jewa399R5Y4b//3i/LGuIjayHX7leEV+Kr7xPa77xXJQ
	 nGwY7yCAm22VkKapgnFDNLe6va/vclsMirNhJ/l6h+ZmHuUxWusCIbR6BS+X9hznE+
	 ecSj1ObZa1hhnVM86i+C9lX2jXoLADzbUjbapsxlLKHVcQy9DrjbaooZjibhiqCnJP
	 SJ9GDQeIvQaE8pBcU3BHVsyQYMRzFYicEVjW/7K+tIbRpoITaD5J5dF6uexu67d6wN
	 vpytv52Qrxctg==
Message-ID: <sashiko-outbox-256224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wenmeng Liu" <wenmeng.liu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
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
Date: Tue, 08 Dec 2026 10:44:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: x1e80100: commit message lists 2 x CSID
  instead of 3
- [Low] arm64: dts: qcom: purwa inherits unsupported 300 MHz CSIPHY OPP
  from hamoa
--

commit 3cad14b3c752954994c287d420de66ae1bfae055
Author: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

arm64: dts: qcom: x1e80100: Add CAMSS block definition

This commit adds the CAMSS, CSIPHY, and CSIPHY OPP table nodes for
X1E80100 in hamoa.dtsi.

> 4 x CSIPHY
> 3 x TPG
> 2 x CSID
> 2 x CSID Lite
> 2 x IFE
> 2 x IFE Lite

[Severity: Low]
Should this say 3 x CSID?  The camss node in hamoa.dtsi defines three
full CSID blocks (csid0, csid1, and csid2) in both reg-names and
interrupt-names.

> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qc=
om/hamoa.dtsi
> index bccc5781a76a5..d941c1086c47b 100644
> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> @@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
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

[ ... ]

> +	csiphy_mxa_opp_table: opp-table-mxa {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-300000000 {
> +			opp-hz =3D /bits/ 64 <300000000>;
> +			required-opps =3D <&rpmhpd_opp_low_svs_d1>,
> +					<&rpmhpd_opp_low_svs_d1>;
> +		};

[Severity: Low]
Does purwa.dtsi inherit an unsupported 300 MHz OPP from
csiphy_mxc_opp_table and csiphy_mxa_opp_table?

purwa.dtsi includes hamoa.dtsi directly, and commit "arm64: dts: qcom:
purwa: Add camss node" leaves opp-300000000 in place.  Unlike
camcc-x1e80100, ftbl_cam_cc_cphy_rx_clk_src in camcc-x1p42100.c only
supports 19.2 MHz, 400 MHz, and 480 MHz.

With a sensor link frequency at or below 1200 MHz (such as 480 MHz in
commit "arm64: dts: qcom: purwa-iot-evk-camera-og0va1b: Add DT overlay"),
phy_qcom_mipi_csi2_set_clock_rates() selects opp-300000000 and votes
rpmhpd_opp_low_svs_d1 on mmcx and mx.

dev_pm_opp_set_rate() then rounds CAM_CC_CSIPHY0_CLK up to 400 MHz
without updating those performance states, leaving the rails reliant on
camcc's own low_svs floor.  purwa.dtsi could delete opp-300000000 from
both tables to match the X1P42100 clock table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-hamoa_evk-=
v4-0-dd77cb623734@oss.qualcomm.com?part=3D2
