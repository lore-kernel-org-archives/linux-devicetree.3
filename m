Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575262;
	b=mDNhf4YRugko2z+Wi+Z1w4Dauw7+qH4MtRrg8hLFO9bpzyEXi4PguU+nh7/hDInxQqyC
	 yX/lfDJIuKDDy1pFuKBTeDiOH3gPdm4jwJQJEypOShsYfrfIhY+7UgRPA16DOEOkq2Psm
	 r1WIZMBPIxtGpHawV6eKsdSvPEl3qIlYDSZY4pipqzXH8FRayp2Cl0AbAdKy0erWkyfli
	 AeIRbNsPjT2ob4/J91N/BZBRxxSXBVvJnViB9NgAHj2NBIvjObOK3N4ILr0ACG27jk+ji
	 elH49hWc4Aa7p6Vau3rkC10saVR094clmxqzHXXMiqBLZ7K5INH2ikNVCQTpXrkOvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lOyh6h0mOvj/E1PZlHfI1HpkISSo/pYQXOEgWi6f5Tg=;
	b=qQ1zTHwqq20C3v8c3bPa3U3HDuAeOGKwYuLvjUeiTMmSzQFa0mK80zXmi54ZOadK6Fd4
	 zvOcwzdWCmx6rev9gnH5JrBKUdNexH482a3DlScR+aK8gve0Uc5EWRPwJ3/XQY18B9wt3
	 SjplkcIhT9RQOGLx0+2nohS55Raq8ypU4dYxG3cFlbRwHZssu+U0OmYCufvHNTJlg80/q
	 ED1v7lSHJqj0UTTKxNucpKjofzH4PVg+GLv0qljF00O9bJdrSoe9VyqeqN42qdKBsa3B6
	 HM4mX4vWyKnExCwJ+1WxmfLGSWi/ISj2Y/8Ms8YMZvnv5tI1rS9cG4mj63jIrHhm11w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oECb0tbK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E08606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oECb0tbK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577141F000D9;
	Fri, 18 Dec 2026 06:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575262;
	bh=lOyh6h0mOvj/E1PZlHfI1HpkISSo/pYQXOEgWi6f5Tg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oECb0tbKIeb/SLZ1d1+0V3593Pj9qg7YmYxHetgjH/+vpiL5KHHL27MVYRrPRsZhD
	 kuyNrgs/ukveR0ymWZ0zkiAvxZphQ2Vy2g4KVJ9aHABjJ/AnxedbE+JXyXnISBTNLC
	 LxNDcy52+DoYnAB0MuMW/IEVM47U0okcMAtEpGymKylBU0eHKiQKEKw4qHx6UxiS4N
	 8jHxjgdX2KtCyd+ZJ29Q5rbHwu4NFO3k772aCL8aKlA8gX6DeSlawxYE7ckSRsdtwz
	 at/vkKuGItipWeJzpJjaROnGq0EkI6lWy1vfEouNm+g0ak0xIBLkkp9wN7FdJG4WEV
	 NUmOOoz8jMdvg==
Message-ID: <sashiko-outbox-276833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 16/17] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-msm8974-usb3-v4-16-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
 <20261218-msm8974-usb3-v4-16-c57330e55b5e@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 06:27:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: qcom: msm8974: USB3 PHYs permanently pin VDDCX at
  NOM corner
--

commit fbc9ad4e53a2ed14f63ef48a36090168fda6547d
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs

This commit adds the DWC3 USB3 controller node along with its HS and SS
PHY nodes to the MSM8974 device tree, including their clocks, resets,
and VDDCX power domain votes.

> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index e405cf754c57a..75ef02f2a6756 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -497,6 +497,79 @@ saw3: power-manager@f90b9000 {

[ ... ]

> +		usb3_hs_phy: phy@f92f8800 {
> +			compatible =3D "qcom,msm8974-usb-phy-hs";
> +			reg =3D <0xf92f8800 0x30>;
> +			clocks =3D <&gcc GCC_USB30_MASTER_CLK>,
> +				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
> +			clock-names =3D "core",
> +				      "ref";
> +
> +			power-domains =3D <&rpmpd MSM8974_VDDCX>;
> +			required-opps =3D <&rpmpd_opp_nom>;
> +
> +			#phy-cells =3D <0>;
> +
> +			status =3D "disabled";
> +		};
> +
> +		usb3_ss_phy: phy@f92f8830 {
> +			compatible =3D "qcom,msm8974-usb-phy-ss";
> +			reg =3D <0xf92f8830 0x30>;
> +			clocks =3D <&gcc GCC_USB30_MASTER_CLK>,
> +				 <&rpmcc RPM_SMD_DIFF_CLK>;
> +			clock-names =3D "core",
> +				      "ref";
> +
> +			resets =3D <&gcc GCC_USB3_PHY_BCR>;
> +
> +			power-domains =3D <&rpmpd MSM8974_VDDCX>;
> +			required-opps =3D <&rpmpd_opp_nom>;

[Severity: Medium]
Will these power-domains and required-opps properties permanently pin
MSM8974_VDDCX at the nominal corner once a board enables the PHYs?

During platform_probe(), dev_pm_domain_attach() invokes
genpd_set_required_opp() and votes rpmpd_opp_nom immediately.  Because
qcom_ipq806x_usb_phy_probe() never enables runtime PM, phy_create()
leaves runtime PM disabled on the child PHY device too.

As a result, genpd_runtime_suspend() never runs to drop the performance
state, and system suspend does not drop it either.  MSM8974_VDDCX then
stays powered on at the nominal corner when USB is idle or suspended,
preventing VDD_CX from scaling down to SVS or retention until unbind.

Enabling runtime PM in qcom_ipq806x_usb_phy_probe() would let the PHYs
drop their vote when unused.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-msm8974-us=
b3-v4-0-c57330e55b5e@oss.qualcomm.com?part=3D16
