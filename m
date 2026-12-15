Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345928;
	b=PYbC5t/Lvl0lyYKPDRHoEliec3JvPnZ8C3rABLZvkyrVSj0QlIwqpQgJjs+wNPZi7nZw
	 fsiqSnYc3qVM6AYIka6CC1/UnDCbxbKV/MIKC2vzKBNLMpfKp9YP3gEgTZDmtGq+NHcZF
	 K6yrEkmBbMHGnY4RXHlG/NpI2D2XIAE86ToNZ03NWmw19sk9ZoLaGVOaS/xnXawKSTUwt
	 3kNdjzEvCyB5L8jv+mYjdyegIFBOTeWs5Ybxp8YOfawrBx6yBhZ5F3BdocDZoiDg9EVC7
	 qGc5fDakAqGRrZUOEkiummITsuMSYFAdQZhW2nm0CFJchqkk0+ccBYyEBm3RXlvHh4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345928;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xRQcIrJ9/qrN+ubHSPqfEG6nlKRS4j4iaGC0hd+GnsU=;
	b=4U6aPe21uRz+REr3n7mdnXjvvmqG4j66/XuLPfD6pv0kM/4uDmP0sFiN5IYw+dJzASY2
	 9Wf6vce8TEp5BEXi/87i0MwQrs0DKUjLfLQ5cq2utMcZYvpxSUma5vvnu2TU5+7Iy5Fsy
	 ymfn68Ic6dzkNLOtXpXhNa6oO77IRbv5yUB02COU0sBuqQSogIjGTPXsQEO7ZjGYNB+hj
	 m3srfyVog/dSCAR6+nYx7EISnQGPuJI78DY5b6hufP5jCdFvDIn1mh/n1lLQbq+EnFopz
	 n7OvhqvAhW7N+gVlNm3fMMiILAXg+bYjh+mBk+BjCljuQhPciOvbcJo79I6IUZIjsPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxsw.ie;
	spf=pass smtp.mailfrom=nxsw.ie;
	dkim=pass header.d=nxsw.ie header.i=@nxsw.ie header.a=rsa-sha256 header.s=protonmail2 header.b="TjODeWL/";
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CA8606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CA8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nxsw.ie
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxsw.ie
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxsw.ie header.i=@nxsw.ie header.a=rsa-sha256 header.s=protonmail2 header.b=TjODeWL/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxsw.ie;
	s=protonmail2; t=1797345912; x=1797605112;
	bh=xRQcIrJ9/qrN+ubHSPqfEG6nlKRS4j4iaGC0hd+GnsU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=TjODeWL/E61kZQHL7/QB0fcnIFQS8Ak/jPLVo9gcdnKc8/ZUJiR2RHuwuLbgDZZqa
	 z5XUm2JRXZA8A5kd37KKyU6TEWJw6uHTjw+sE7tRZPDrPF95M3GdQyaxYZrYnOmwS+
	 V0+3SJfs9S2QWgTZdynQIPqBsh9wLCWZ1gJ1hvQam6kBMNnf9ZX8iCaotYSN+DcP2Z
	 XCTjJPWeNQwS8tZsdulj7f8LL6oT/j6LXaPpLkTqlBeGroI/ivK+YDmH8gGLzgKGCE
	 rqze4UzwvsJXaL+uWMppppugWgn7a2GL4PZ0qzrKhn6UvEAaeus6yf8wjY6mQlFRoL
	 v27HPDZk1+AAg==
Date: Tue, 15 Dec 2026 14:45:03 +0000
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
From: Bryan O'Donoghue <bod.linux@nxsw.ie>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>, linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine: add the OV7251 camera
Message-ID: <e800fea5-1353-44c0-a48b-22d8a5ce70ae@nxsw.ie>
In-Reply-To: <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com> <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
Feedback-ID: 136405006:user:proton
X-Pm-Message-ID: 124ac88a18f247c41ae69df94d72358212d1aa35
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 15/12/2026 14:01, Dmitry Baryshkov wrote:
> The navigation mezzanine on Qualcomm RB3 has an OV7251 tracking camera,
> connected to CCI I2C bus 1 and to CSIPHY3 with a single data lane.
> Commit 80b47f14d543 ("arm64: dts: qcom:
> sdm845-db845c-navigation-mezzanine: remove disabled ov7251 camera") has
> dropped the description for the camera because it wasn't complete (it
> lacked CSIPHY connection).
>=20
> Describe the camera and its link to CSIPHY3.
>=20
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 40 +++++++++++++++=
+++++++
>   1 file changed, 40 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.=
dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
> index 678a17c805f7..76d8d1ced3ec 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
> +++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
> @@ -27,6 +27,15 @@ csiphy0_ep: endpoint {
>   =09=09=09=09remote-endpoint =3D <&ov8856_ep>;
>   =09=09=09};
>   =09=09};
> +
> +=09=09port@3 {
> +=09=09=09reg =3D <3>;
> +
> +=09=09=09csiphy3_ep: endpoint {
> +=09=09=09=09data-lanes =3D <0>;
> +=09=09=09=09remote-endpoint =3D <&ov7251_ep>;
> +=09=09=09};
> +=09=09};
>   =09};
>   };
>=20
> @@ -74,3 +83,34 @@ ov8856_ep: endpoint {
>   =09=09};
>   =09};
>   };
> +
> +&cci_i2c1 {
> +=09#address-cells =3D <1>;
> +=09#size-cells =3D <0>;
> +
> +=09camera@60 {
> +=09=09compatible =3D "ovti,ov7251";
> +=09=09reg =3D <0x60>;
> +
> +=09=09/* CAM3_RST_N */
> +=09=09enable-gpios =3D <&tlmm 21 GPIO_ACTIVE_HIGH>;
> +=09=09pinctrl-names =3D "default";
> +=09=09pinctrl-0 =3D <&cam3_default>;
> +
> +=09=09clocks =3D <&clock_camcc CAM_CC_MCLK3_CLK>;
> +=09=09clock-names =3D "xclk";
> +=09=09assigned-clocks =3D <&clock_camcc CAM_CC_MCLK3_CLK>;
> +=09=09assigned-clock-rates =3D <24000000>;
> +
> +=09=09vdddo-supply =3D <&vreg_lvs1a_1p8>;
> +=09=09vdda-supply =3D <&cam3_avdd_2v8>;
> +
> +=09=09port {
> +=09=09=09ov7251_ep: endpoint {
> +=09=09=09=09data-lanes =3D <1>;
> +=09=09=09=09link-frequencies =3D /bits/ 64 <240000000>;
> +=09=09=09=09remote-endpoint =3D <&csiphy3_ep>;
> +=09=09=09};
> +=09=09};
> +=09};
> +};
>=20
> --
> 2.47.3

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>


