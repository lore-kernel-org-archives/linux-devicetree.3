Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356256;
	b=X8PN/+X1NdliHLTPCp8jHaiFVDsCQfltqJoSYw7BHhPJRBdO/bU8wVeWm9xa7BIByQqV
	 aJPMjv/jy/dq141TQqQn2L4Larb0WQau4BebNhZlj9hVdq/GskZ6pZ13MqMv0RCp5QToe
	 +3KCgJ39W+91r6HmRZj04NAyLQfA2NOb9yrhN9qe5csCmEwgcz3so+xcQRbjW7QE4DVxa
	 nqV2m3rC9Zk2WvO9dmVC22aVlrrPUzCbgD5uplwpJgI7Hx1xA8+iwwGOnkc5tpbsF8rkH
	 SnJrr/om5kopJ60wcC1ER+tO3bO7TDNf5aERut6KgQ8lWIaYXWXKvLmhTSaxYThyysQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356256;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7MlYN44ZLJ9cei19/joaynwol4CBgv/VJrwQH/L3y2A=;
	b=2OZ6k9wya/A/h5cI9PN5ZEH3Xd7aozrgez2iTIbMwGdQV2rGRUYRLna0Udy64fYzcaq8
	 9COxXwMO/QAR++frcH6U6wAe3ptpX9G73sU/SpSoDYvGug2wHDyPK9ajguOURcai1wYGo
	 3Zt4BNxdA3MJBjV+p7feepGdIlGOT/hBJbT4ugANU+Gk23Bct4SS/q4YVVm0wSIl8mt1L
	 derowiy2+0CNRCm07BJklIfRt/0rnRWI3sn1eDb1ZuMwzp/a3PKQAVVwyE9AlbLQ6Pscy
	 1j+DqfSARNg8vINTfFTZAhyJKpfoF1HnRHl+e9nujuIGVy+heTvgFpoxC6NMouN7kOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiRG6rVx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17867606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jiRG6rVx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B351F00936;
	Tue, 15 Dec 2026 17:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356255;
	bh=7MlYN44ZLJ9cei19/joaynwol4CBgv/VJrwQH/L3y2A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jiRG6rVxFgTd2oc8AVNkkjhAt1nqSUiVPS63CbNs/no91noorJV1rTm4il5rBY+8T
	 FWlxx7Maq53cV5JyC2kG3x6Oe/bXc2XhB/ZVXsoMnB/rcudGkST8B/SbNRRh5ALXmh
	 TBiKrSlCUWx91jK0GGk7rrspS+bMWnHoUZSizrD9Oq1uBhHrqr1Ocy6oaRy/+fYxrM
	 5YjeQHAdaluW+3CcmNgqueaaHt9XHwax+BL9+MM2EBRo0Pnx0CJ6zC6D705pMqGS8/
	 yP4zDj+oqjZvEBUH1Gx3L13jTvnaIym+aOKOI44V/nht1yGQYjnNUK0EVyzlsMP1O6
	 FsSfXy0O52mcg==
Message-ID: <sashiko-outbox-271171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/14] ARM: dts: qcom: msm8974: add the USB3
 controller and its PHYs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-13-355309fd8af2@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 17:37:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ARM: dts: qcom: USB3 PHYs hold clocks active after usb3 drops
  VDDCX vote
- [Low] ARM: dts: qcom: msm8974 USB3 nodes placed out of unit-address
  order
--

commit 52862df743d8a7c9ee4a3df6fafa3c35a7ba07f2
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs

This commit adds the DWC3 USB3 controller and its high-speed and SuperSpeed
PHY nodes to the MSM8974 SoC devicetree.

> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts=
/qcom/qcom-msm8974.dtsi
> index e405cf754c57a..f427c92eebb03 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> @@ -714,6 +714,71 @@ blsp2_i2c6: i2c@f9968000 {
>  			#size-cells =3D <0>;
>  		};
> =20
> +		usb3: usb@f9200000 {

[Severity: Low]
Should usb3 (usb@f9200000), usb3_hs_phy (phy@f92f8800), and usb3_ss_phy
(phy@f92f8830) be placed between saw3 (power-manager@f90b9000) and sdhc_1
(mmc@f9824900) instead of after blsp2_i2c6 (i2c@f9968000)?

The other /soc child nodes in qcom-msm8974.dtsi are ordered by ascending
unit address per Documentation/devicetree/bindings/dts-coding-style.rst.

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

[ ... ]

> +		usb3_hs_phy: phy@f92f8800 {
> +			compatible =3D "qcom,msm8974-usb-phy-hs";
> +			reg =3D <0xf92f8800 0x30>;
> +			clocks =3D <&gcc GCC_USB30_MOCK_UTMI_CLK>,
> +				 <&rpmcc RPM_SMD_XO_CLK_SRC>;
> +			clock-names =3D "ref",
> +				      "xo";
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
> +			clock-names =3D "ref",
> +				      "xo";
> +
> +			#phy-cells =3D <0>;
> +
> +			qcom,rx-eq =3D <3>;
> +			qcom,tx-deamp-3_5db =3D <22>;
> +
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Can runtime suspend of usb3 drop the MSM8974_VDDCX nominal OPP vote while
the PHYs keep the shared GCC clocks and RPM XO/diff clocks enabled?

In host mode, dwc3_suspend_common() skips dwc3_phy_exit() and calls
phy_pm_runtime_put_sync() on both PHYs.  qcom_ipq806x_usb_phy_probe() in
phy-qcom-ipq806x-usb.c never enables runtime PM, so
phy_pm_runtime_put_sync() returns -ENOTSUPP and leaves their clocks on.

dwc3_qcom_suspend() then drops only the controller's references to
GCC_USB30_MASTER_CLK (125 MHz) and GCC_USB30_MOCK_UTMI_CLK (60 MHz),
leaving them enabled along with RPM_SMD_XO_CLK_SRC and RPM_SMD_DIFF_CLK,
while genpd_runtime_suspend() drops usb3's MSM8974_VDDCX vote to 0.

Since usb3 is the only rpmpd_opp_nom voter on MSM8974_VDDCX, VDD_CX can
drop below the nominal corner while the clocks and PHYs are still active,
risking hardware instability and blocking XO/diff clock power savings.

Enabling runtime PM in phy-qcom-ipq806x-usb to gate the PHY clocks on
suspend would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b3-v2-0-355309fd8af2@oss.qualcomm.com?part=3D13
