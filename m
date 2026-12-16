Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381960;
	b=iI9AWiegYb+ID971sVoJyVVAHJCPXRoJhPIK9dt9psa0QjIwuFAKXXqQwuk9Ycm1l4pd
	 F+VLvb4XItGuqsVuZbdoOF174RFkobP4ceiu98WQ5DQkbONtELMAx0OqpwxJ08wfnJbKu
	 c5O8CDdfHWwSNALkUEUOmv1SDzMaTDP7/KHqS/X5O3txANBjFZd3St2YLw8REJh5IYNQQ
	 JqjbpWYFv28amvNR7UhO0Y2dPzDPEableR18jD3FszhknUc3vl3heH8PRxZSgB3XW3jy/
	 J4wcw9uqpj3kqk5Rkd5Obqcmod2HqncW2i/CWEmCDRW6laDdukJsCzn1ZjGWLvOPtqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381960;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=75LRtUDdlZIA/1kDpvsbjCGiwbTXX5/PHvk17u6TCEk=;
	b=Y0KCe4u0BxCFZedHyBgMSbZHjVmVd3jlU9YS0LTiv4bDWywydvDeCiv5ib1nPlC/YLhQ
	 ESmNlMns79oe6vwxlKyUJUhe4yGGX1NuLbCFft/Ha1YNxiHMaWvrQhB1RH10y9ed76qwX
	 Xznw7xNf/P69zh5AVPGbpwOKDAc0XuwBzupoN5WzhVCFsFWeXMM2HflNJpNSuqwaLZVaK
	 IsSxkfuDE/RzSR7yqDaqAtXmaRzPCbl+V+BZbKI3LhqvdqSjZdO+73dQOxoRaDttDxEc2
	 mqt7U6VvvFKOZhzP9Kq0jb7FZSGTHhkUGTui3/SJh6HcoC4O/gxEOKPlIRoFdlqPVVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Urf4HPcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA56606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Urf4HPcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E151F00936;
	Wed, 16 Dec 2026 00:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381960;
	bh=75LRtUDdlZIA/1kDpvsbjCGiwbTXX5/PHvk17u6TCEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Urf4HPcM7IIg1s66J3IViLXdh+hg4Wl4c4MciJ3IAydaNOLSVgQrrBovrYasClgfS
	 3n3XGInOUvphjWqHrWBeKVkQwWSTgLzzMhd2F7l7L67nVCovTdmEiunb5D6wqJIXnH
	 iFzgQtVlWaMxMW164+XJ24w9VickFDhAJlFT1Es+D1cSec2oMDL7qJsAJi3oye6F/d
	 I3ta4fPsyMK/Fp+pIJVJ2XjXlYSSw+c4ntvQNlnHfkFue8E8Nbv+Bk9M3uRR3A4n9H
	 /zCxL3iDIx8HoAnxdvl9mJLdyCaRx1QtTveTxF6WvTuyP/fkB3jehmYWNut1MReVyq
	 2+oVPJnEwyOGQ==
Message-ID: <sashiko-outbox-271731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/18] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-17-22f424155c58@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 00:45:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: qcom: msm8974 USB3 PHYs keep clocks active after
  VDDCX drop
--

commit 9f11ca78241ac3f3e8e3be5c069b49280b37a32e
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs

This commit adds the DWC3 USB3 controller and its high-speed and SuperSpeed
PHY nodes to the MSM8974 SoC devicetree.

> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index e405cf754c57a..bc90520d52474 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -497,6 +497,73 @@ saw3: power-manager@f90b9000 {
>  			reg =3D <0xf90b9000 0x1000>, <0xf9009000 0x1000>;
>  		};
> =20
> +		usb3: usb@f9200000 {
> +			compatible =3D "qcom,msm8974-dwc3", "qcom,snps-dwc3";
[ ... ]
> +			clocks =3D <&gcc GCC_SYS_NOC_USB3_AXI_CLK>,
> +				 <&gcc GCC_USB30_MASTER_CLK>,
> +				 <&gcc GCC_USB30_SLEEP_CLK>,
> +				 <&gcc GCC_USB30_MOCK_UTMI_CLK>;
> +			clock-names =3D "cfg_noc",
> +				      "core",
> +				      "sleep",
> +				      "mock_utmi";
> +			assigned-clocks =3D <&gcc GCC_USB30_MOCK_UTMI_CLK>,
> +					  <&gcc GCC_USB30_MASTER_CLK>;
> +			assigned-clock-rates =3D <60000000>, <125000000>;
> +			resets =3D <&gcc GCC_USB_30_BCR>;
> +
> +			power-domains =3D <&rpmpd MSM8974_VDDCX>;
> +			required-opps =3D <&rpmpd_opp_nom>;
> +
> +			phys =3D <&usb3_hs_phy>,
> +			       <&usb3_ss_phy>;
> +			phy-names =3D "usb2-phy",
> +				    "usb3-phy";
[ ... ]
> +		usb3_hs_phy: phy@f92f8800 {
> +			compatible =3D "qcom,msm8974-usb-phy-hs";
> +			reg =3D <0xf92f8800 0x30>;
> +			clocks =3D <&gcc GCC_USB30_MOCK_UTMI_CLK>,
> +				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
> +			clock-names =3D "ref",
> +				      "xo";
[ ... ]
> +		usb3_ss_phy: phy@f92f8830 {
> +			compatible =3D "qcom,msm8974-usb-phy-ss";
> +			reg =3D <0xf92f8830 0x30>;
> +			clocks =3D <&gcc GCC_USB30_MASTER_CLK>,
> +				 <&rpmcc RPM_SMD_DIFF_CLK>;
> +			clock-names =3D "ref",
> +				      "xo";

[Severity: Medium]
Can runtime suspending usb3 drop its MSM8974_VDDCX nominal OPP vote while
the PHYs keep the shared USB30 clocks and analog supplies active?

When usb3 runtime-suspends in host mode, dwc3_suspend_common() skips
dwc3_phy_exit() and calls phy_pm_runtime_put_sync().  Since
qcom_ipq806x_usb_phy_probe() never enables runtime PM on the PHY device,
that call returns -ENOTSUPP and leaves the PHY clocks and supplies on.

dwc3_qcom_suspend() then drops GCC_USB30_MASTER_CLK (125 MHz) and
GCC_USB30_MOCK_UTMI_CLK (60 MHz) only from refcount 2 to 1, while
RPM_SMD_XO_CLK_SRC, RPM_SMD_DIFF_CLK, and the PHY regulators stay enabled.
genpd_runtime_suspend() then clears usb3's rpmpd_opp_nom vote.

Because usb3 is the only MSM8974_VDDCX consumer requesting rpmpd_opp_nom
here and gcc-msm8974 does not vote for VDDCX, VDD_CX can drop below the
nominal corner while both PHYs and their clocks remain active, risking
hardware instability or hangs and blocking XO and regulator power savings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-msm8974-us=
b3-v3-0-22f424155c58@oss.qualcomm.com?part=3D17
