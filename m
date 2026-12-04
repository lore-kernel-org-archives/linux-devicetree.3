Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388298;
	b=lS1XcJg+kM2maop1WAcwQF9a8KhUyaYrAJ8Q4yjVNV6MSBgLlY9/z5bUScYNz5ndgpI3
	 46gJrH4CB99axWkix5WL88886+fp5nqCibtFiIaMEJDQ8CmC09Zoc01EXTrMGswa/Z/rj
	 0ZiuEXb2QZ40IBnza7n+9fe4yGNPIVQ5PuimWSUaQiLxNvM1dm6RNg917DC3APapg1+WP
	 YETbjkEjJCjejgvNdkm2HVOo4REAm4B4KPjr2obPLVeWeWGdr2w+xBYnUIGrnKyotGB9g
	 F3CLc/9UiDhPyRXiZOcABdJxnujQOTNRE8wSjCXIAP6PjGLJ/h3AnX7zx1clogsqaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yujL9iUl4S1C+nwXlDLSSb3+EC07ZCORLdubyEn37rM=;
	b=a+3rKNzTizfAB7bBZizwrjDH6Ma901Ld/01xIkvzAxjrYSY9wL5/CUddj8qorpdONWZg
	 K69MWhrJKmHH96gy1XInmRPLihwhdxJ95vyQ0I7sL6hOUwTKZ6dsA7D42PwJp9EoRLHV0
	 3m0nMzOXfrqO94t05LrRa9x9qQ8W5JVA1awxTM/tqP/8F+2CQlQuZROcffmxX2pET1IyF
	 LK/mF9/YN/L+Xo8PbNDqKbSIPPbqAs4SxRr1DO0Z2xUxHaTRhumuh1MnD7lrfv70j6RKw
	 hyCsF/qLGZ5QV51DQ42vbyfPXWRhlrjaWSS6/Lp26XPVUfefHd31In3qsAyD52HyPBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDtkeQIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79626606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 12:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDtkeQIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4EE21F00897;
	Fri,  4 Dec 2026 12:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388298;
	bh=yujL9iUl4S1C+nwXlDLSSb3+EC07ZCORLdubyEn37rM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NDtkeQItab2AqwocuAIYLt/hFCjtDkNU055hf4afg0cwdN1RD+ZPq8GdJXO025j7u
	 2bVBjELkLPklz+hK5zhdlTm/+F15V6U+DA0OjpTZKfEJr7S3mdU8bkaG5kczWX5CW3
	 ZhD9Bzc+L7w+g9LdgRsMP+DmN/TJXvCSU/U+bkPB8xP+oFLKLs7cZQydKwNejMQg3B
	 8TGhAr570I02/3BEv2M40CeEk0PIxW9ZylWCHcEyBN/dQd0wVTEhaG7UT8O6KAO6g3
	 DwZBb76Jz8FXmnAksfbUwgw8s5HUgmUEd/9IAgE4/dKfm//ZpDeT6SotME3R/yfMTJ
	 bgLwjc0h9BsfA==
Message-ID: <sashiko-outbox-249832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm7125-samsung: add thermistors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Erikas Bitovtas" <erikas99876@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-sm7125-samsung-thermistors-v1-1-df7032c1aed2@gmail.com>
References: <20261204-sm7125-samsung-thermistors-v1-1-df7032c1aed2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:44:57 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: missing high-impedance pinctrl for
  ADC5_GPIO2_100K_PU
--

commit 81475f753ef96794d320afe13c002f6726fe87e1
Author: Erikas Bitovtas <erikas99876@gmail.com>

arm64: dts: qcom: sm7125-samsung: add thermistors

This commit adds PM6150 ADC thermistor channels, ADC thermal monitor nodes,
and thermal zones to the SM7125 Samsung common device tree for the Galaxy
A52 and A72.

> diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/a=
rm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> index 59ef4921f31e9..be8ab2fd8602e 100644
> --- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi

[ ... ]

> @@ -379,6 +437,72 @@ &dispcc {
>  	status =3D "disabled";
>  };
>
> +&pm6150_adc {

[ ... ]

> +	channel@53 {
> +		reg =3D <ADC5_GPIO2_100K_PU>;
> +		qcom,ratiometric;
> +		qcom,hw-settle-time =3D <200>;
> +		qcom,pre-scaling =3D <1 1>;
> +		label =3D "sdm_skin_therm";
> +	};
> +};

[Severity: Medium]
Does pm6150_adc need a bias-high-impedance pinctrl state for
ADC5_GPIO2_100K_PU?

Unlike the dedicated AMUX thermistor inputs, ADC5_GPIO2_100K_PU routes a
PM6150 GPIO pin into the ADC analog mux.  In pinctrl-spmi-gpio.c,
pmic_gpio_populate() never clears PMIC_GPIO_REG_EN_CTL; the digital pad is
only disabled when pmic_gpio_config_set() applies bias-high-impedance.

Without a bias-high-impedance state in pm6150_gpios bound via pinctrl-0
and pinctrl-names =3D "default" on pm6150_adc, Linux neither disables the
digital pad nor claims the pin in pinctrl.  If the pin is enabled in
hardware or claimed elsewhere, it can corrupt sdm-skin-thermal readings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-sm7125-sam=
sung-thermistors-v1-1-df7032c1aed2@gmail.com?part=3D1
