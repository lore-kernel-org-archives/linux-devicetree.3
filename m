Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076257;
	b=JBlN0BvvCJWtAuv+0DCsc1ptx20kausvFbP49IlD92tRaYVho0sJKJoIJxxS4R4jQ0+C
	 mnkTX30MMWVSCgEeP/tNlIFo7CsOZvQFJtog+QaU0tImEhkjek8MYhHK3yUFJG8+jcPFV
	 T9kbjlfC8neYUnQ7+1A3BzLZIxTUnpOLrqILdZ+r60p2xgDt7pjCNI3qLl0b95bEG8iJ4
	 vTmWClAReQsDyFYBxM0FnO144RbbjdSl/yd+spTUPrFbgIj48BkYLgEvuITYlMeYPpkdS
	 OV5f9US+Y13cBDwY1rGVF5tJFeQSSwyPybkG01i64KcJGnpbBubFl4GqQDlpgnfQMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PtK8dJJr6t2kRYEKLOGjvlFFfGI9Iy1l8U8M8SPWLhA=;
	b=eVS3mmp+xZtjiPh1SeV4pgii0Ct0FxSHbwi9jYPoO8dyHH1IyoIj71TgR7L3BmtNGBNV
	 TjmRf2wnkxqbCtFo++Fqr5LgTLrNMFy+JMG6ON4To/a2/ZbERllvjKGVmX4NB/LwjpwDj
	 0zC++m3FFGat4vCimTbsGcRVMX4Rd1z0Gq2gHrIyBES1q5O/mW0eDnObF6Lhej+GuS6DC
	 wC8lpZsZX4Hd6y1eFoUH9gQqrZmHrUpGtThbV+5VU+XFPTjcQVxFI7IxcnHbJbTAVlnWF
	 hfa3KQ5nsAv/ZlbAcuVAFQrKoiH++ZTSeJY8inPSvXGuUgK4fbTLN8NGEclVaeuUc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6ch9mcc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2563C606A32D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b6ch9mcc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89DF41F01562;
	Sat, 12 Dec 2026 11:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797076256;
	bh=PtK8dJJr6t2kRYEKLOGjvlFFfGI9Iy1l8U8M8SPWLhA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b6ch9mcc7k1I8LjQyQPoO6/2Btbklo/Ak/5xZ0WhNyMNvTiMrU0+gCT1gZH9jFbHX
	 XapDz34VDI4STNgctUrCC24kpQvRh9q5vMwXbQwtZKKT0fiY4yvC7mUHxAm0z74ixJ
	 B/devUwAxaogDN/Ifgnx5rw8dSaDI3+VWb/ulg/to92ArBpxsx+uxeqbzv3OtPAKZf
	 MDARhB2FXbaN9n8ekbpVkfHCGlZUZ6YYHcAYV9Ztu+3kXKLAz0D01EvijGumSPjnPP
	 700eFjHFcCbydMMY912n4ujScx/MK0Q+qhNqRNk+WhYA0VGGm6dYuEaA2AL0LB2vCD
	 LthzH30pDeMIQ==
Message-ID: <sashiko-outbox-265497@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Motorola Moto G5S
 (montana)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261212-b4-montana-dts-v2-2-df7648bf1c51@proton.me>
References: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me>
 <20261212-b4-montana-dts-v2-2-df7648bf1c51@proton.me>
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
Date: Sat, 12 Dec 2026 11:50:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: conflicting dr_mode peripheral and
  usb-role-switch
--

commit 4576e1449fafa7ddab2694b35910244e5be61cd1
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: Add Motorola Moto G5S (montana)

This commit adds a minimal devicetree for the MSM8937-based Motorola Moto
G5S (montana), enabling PM8937 regulators, eMMC, microSD, USB, WCNSS, NFC,
touchscreen, proximity/light sensor, and volume keys.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937-motorola-montana.dts b/arch=
/arm64/boot/dts/qcom/msm8937-motorola-montana.dts
> new file mode 100644
> index 0000000000000..654fa17144b82
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/msm8937-motorola-montana.dts
> @@ -0,0 +1,421 @@

[ ... ]

> +	connector {
> +		compatible =3D "gpio-usb-b-connector", "usb-b-connector";
> +		label =3D "micro-USB";
> +		type =3D "micro";
> +		id-gpios =3D <&tlmm 97 GPIO_ACTIVE_HIGH>;
> +		pinctrl-0 =3D <&usb_id_default>;
> +		pinctrl-names =3D "default";
> +
> +		port {
> +			usb_con_hs: endpoint {
> +				remote-endpoint =3D <&usb_hs_drd_sw>;
> +			};
> +		};
> +	};

[ ... ]

> +&usb {
> +	dr_mode =3D "peripheral";
> +	usb-role-switch;
> +	status =3D "okay";
> +
> +	port {
> +		usb_hs_drd_sw: endpoint {
> +			remote-endpoint =3D <&usb_con_hs>;
> +		};
> +	};
> +};

[Severity: Medium]
Does setting dr_mode =3D "peripheral" conflict with usb-role-switch and the
gpio-usb-b-connector ID-pin wiring here?

In drivers/usb/chipidea/core.c, dr_mode =3D "peripheral" causes ci_hdrc_pro=
be()
to skip ci_hdrc_host_init() and ci_get_role() to leave OTGSC_IDIE disabled,
while still registering the usb_role_switch.

When an OTG cable pulls gpio97 low, usb_conn_detect_cable() requests
USB_ROLE_HOST via ci_usb_role_switch_set(), which drops VBUS and returns 0.
With OTGSC_IDIE disabled, ci_irq_handler() ignores the ID event, so the role
switch records USB_ROLE_HOST while the controller reports USB_ROLE_NONE.

If dual-role switching is intended, dropping dr_mode =3D "peripheral" inher=
its
dr_mode =3D "otg" from msm8937.dtsi; if peripheral-only mode is intended,
usb-role-switch and the connector wiring can be dropped instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-b4-montana=
-dts-v2-0-df7648bf1c51@proton.me?part=3D2
