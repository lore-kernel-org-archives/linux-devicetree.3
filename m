Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990682;
	b=REJTZ1Hn+1lWNNhscW4g73d58Espme24g4gg5VO0sPy3wPatN+d1R1GrZ7fdD+VSWVkO
	 kHlXO+WDDBC01o+0flWlMwOCNC/vNLmqfI2mFcZrs7ytikYbSm95sj5ekvK8S6xfuFMn+
	 nHeyHS1lKLVxHkWrDn+7qM6OtGCZPau2eIgFuthm+UpsMogZALRc5PbiVhOVLZs6Igopd
	 Bd5+DgdPOhsqRZ5xTHhWLxuFnYdGPfYKd+WAOb34SNMOmH0V8SMPrfxVqvTdzRyhd/G9R
	 PZBwelaFzTZ2XDYLumn388mOF2PkfkkQrJgNYzY+oQRSv7LhgQmNoRTDSfL2BZjl+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=skSYInW9vXC4PidkE+6rfjH9VNaWw98B4svmLYrgacA=;
	b=STHn48l5XhHUqbac8DiFYEe9xlJR3Q44ZB02RiS3iHKtlJl7VAypI5EhDHWtoklOoj/I
	 6fQMzhpyGf4hfiYkRNC5/YlMA5axgUEQbUp+4DR2X69uO4cwxHExGrW7H6xODQpOhR1Te
	 nI06MGBVgR/LgR2QpHGsAirrWuPjvFOG5Yq0j8ydVZZaK35cl/K6sqLfhORI7pefJUMuV
	 mZLPoGtdBK1Axx0Qxw4Y9mTXWg6zB9XHcMRjuW8/e6FsXMAx7mlS31ccvzVLtS9PV5mqx
	 wQ3JzWC4SuYYiKJDeEx1st6MFCFtEu/J1ykNyeEhRDLaLRk7eUcnM9VIZE0f8WAzueA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW3SsFFF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF70606A31C
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 22:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dW3SsFFF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8541F00898;
	Sun, 29 Nov 2026 22:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795990682;
	bh=skSYInW9vXC4PidkE+6rfjH9VNaWw98B4svmLYrgacA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dW3SsFFFNVy4MRONJHL4on7/DhJUblwfju5KqsQU1qo6U04Wtv/LRvwNb13KzGLXT
	 GELvO8ZBt3NQ2lEea52wK0y0e/Jw7LexoNnzAKgutfWrtkB8eZU6MBuKc0l8VSgPe5
	 MAPhy3eI4MiekovNxXg86PsULoJ939OvuPdwvHg/REq1ADAQ2MqvJl49TA1DS/IQsH
	 pLIe+Y8TusfOFR2BVlVWKP+ncZXeqpDMT7IxUhzvrmB5SblTKfbB15YCksKWPqx60v
	 Yry1o66yP07wktTt05seVQ4+JgpYvVG9MdRM97UeG3XsYoxvpGLv1++u+QeXFMaROO
	 L7sVchv+JlwnQ==
Message-ID: <sashiko-outbox-240074@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: Add Lenovo IdeaPad Slim 5x
 14Q8X9
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261129-x1-ideapad-slim5x-v2-3-2afd9ddee194@oldschoolsolutions.biz>
References: <20261129-x1-ideapad-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz>
 <20261129-x1-ideapad-slim5x-v2-3-2afd9ddee194@oldschoolsolutions.biz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 22:18:01 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: swapped vdda-phy and vdda-pll supplies on
  USB QMP PHYs
- [Medium] arm64: dts: qcom: missing EC reset GPIO 65 reservation on
  IdeaPad Slim 5x
--

commit 59c5244ea7a55016f989af6bca0f341c60ee44d4
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

arm64: dts: qcom: Add Lenovo IdeaPad Slim 5x 14Q8X9

This commit adds a common DTSI and board device trees for the LCD and OLED
variants of the X1P42100-based Lenovo IdeaPad Slim 5x 14Q8X9 laptop.

> diff --git a/arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-slim5x.dtsi=
 b/arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-slim5x.dtsi
> new file mode 100644
> index 0000000000000..b876bebbf8a1a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/x1p42100-lenovo-ideapad-slim5x.dtsi

[ ... ]

> +&tlmm {
> +	gpio-reserved-ranges =3D <34 2>, /* Unused */
> +			       <44 4>,
> +			       <72 2>; /* Secure EC I2C connection (?) */

[Severity: Medium]
Should gpio-reserved-ranges also reserve <65 1> for the EC reset line, as
done on other Purwa and Hamoa laptops such as in d15d83967b11 ("arm64: dts:
qcom: x1p42100-thinkbook-16: Mark the EC reset gpio as reserved")?

Leaving TLMM GPIO 65 unreserved allows it to be requested or reconfigured,
which resets the embedded controller and can leave the laptop unable to
power up until the battery is disconnected.

[ ... ]

> +&usb_1_ss0_qmpphy {
> +	vdda-phy-supply =3D <&vreg_l2j_1p2>;
> +	vdda-pll-supply =3D <&vreg_l1j_0p8>;
> +
> +	status =3D "okay";
> +};
> +
> +&usb_1_ss0_qmpphy_out {
> +	remote-endpoint =3D <&pmic_glink_ss0_ss_in>;
> +};
> +
> +&usb_1_ss1 {
> +	dr_mode =3D "host";
> +
> +	status =3D "okay";
> +};
> +
> +&usb_1_ss1_dwc3_hs {
> +	remote-endpoint =3D <&pmic_glink_ss1_hs_in>;
> +};
> +
> +&usb_1_ss1_hsphy {
> +	vdd-supply =3D <&vreg_l3j_0p8>;
> +	vdda12-supply =3D <&vreg_l2j_1p2>;
> +
> +	phys =3D <&smb2360_1_eusb2_repeater>;
> +
> +	status =3D "okay";
> +};
> +
> +&usb_1_ss1_qmpphy {
> +	vdda-phy-supply =3D <&vreg_l2j_1p2>;
> +	vdda-pll-supply =3D <&vreg_l2d_0p9>;
> +
> +	status =3D "okay";
> +};

[ ... ]

> +&usb_1_ss2_qmpphy {
> +	vdda-phy-supply =3D <&vreg_l2j_1p2>;
> +	vdda-pll-supply =3D <&vreg_l2d_0p9>;

[ ... ]

> +&usb_mp_qmpphy0 {
> +	vdda-phy-supply =3D <&vreg_l3e_1p2>;
> +	vdda-pll-supply =3D <&vreg_l3c_0p8>;
> +
> +	status =3D "okay";
> +};
> +
> +&usb_mp_qmpphy1 {
> +	vdda-phy-supply =3D <&vreg_l3e_1p2>;
> +	vdda-pll-supply =3D <&vreg_l3c_0p8>;
> +
> +	status =3D "okay";
> +};

[Severity: Medium]
Are vdda-phy-supply and vdda-pll-supply swapped on usb_1_ss0_qmpphy,
usb_1_ss1_qmpphy, usb_1_ss2_qmpphy, usb_mp_qmpphy0, and usb_mp_qmpphy1?

The QMP PHY expects the ~0.9V rail (vreg_l1j_0p8, vreg_l2d_0p9, or
vreg_l3c_0p8) on vdda-phy-supply and the 1.2V rail (vreg_l2j_1p2 or
vreg_l3e_1p2) on vdda-pll-supply, matching mdss_dp3_phy and the PCIe PHYs
earlier in this file as well as 7c1d0ef2969e ("arm64: dts: qcom: purwa: Fix
swapped USB QMP PHY vdda-phy/vdda-pll supplies").  Because the QMP PHY
drivers request different current loads for vdda-phy (21800 uA) and
vdda-pll (36000 uA), swapping them applies the wrong load votes to each
RPMh LDO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-x1-ideapad=
-slim5x-v2-0-2afd9ddee194@oldschoolsolutions.biz?part=3D3
