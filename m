Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031150;
	b=UehomiUc0Fun3QJWwNpalma8+cMIM+JGbCUjVUIeGIPpIGl9PSgemrE5tTZo7NWii4/H
	 dLmPzEI+QTqpTtriH4vQvbBdCrqF35A75UgBl2O1ibBRsZ6WQOjb3+i+kegzGFi0KvLbU
	 x4ShUp10V5+z46qheL8Gg0GWfGrDcJnwI0UUYLDK+AVMRXKP3Eh9INtGT+0LqcmqjjBy9
	 WMi634LpFn+BHDru+tPbbGbw7xhWyEG9zCDbNgsEWKjF8minqQ8D4H6bR1VQHTcYYQdeY
	 b0LmWuYen4wQcBsOqjpkUhwtpYwG8YgAcCWmyMrMrSuB4kyHf0NJ+z6IG4ApFPoikTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KJ4LewhccSbbLqoCT2q88jD+d+fsRn01nBf9EoOLWXk=;
	b=CFjykfD/Z6aeORctDInS2Y/OIWBb2dLa64jZyjJ1fTYo4bTMkPz2LD57mzmXJwFuA1oq
	 sBH7gSgb+sYmVcHH3D0RR4pe+mLUEEjJi/p15dtCbfvPKecy0hYWy8aWjv651bMzLiSZX
	 gshhRo2wj7jxqr6Zr3q3ZbhgBcx1tlv9+lypzn8rd+pMd+lslAY6+sUiYzgSB70Ya5Xxm
	 mR7xocEQaPZ+KWfHGk9H8/MWxMw8u7zVj3qFawiVatVvBvrbnIklHZQAyzuy0eOx8IR/K
	 n49nEFSt+battWObB7cxGC/PDBwHqGmQgoiCMhEBkR3zl5QCT+a6EI0wG7TTffSip2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyyfqpbJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD25606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 13:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyyfqpbJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6CED1F000D9;
	Wed, 23 Dec 2026 13:05:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031149;
	bh=KJ4LewhccSbbLqoCT2q88jD+d+fsRn01nBf9EoOLWXk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oyyfqpbJZ7LS5TEwLF/U3gYxcrJm0Zc4K+MOz76yJhshxecW04Has3X0y1CPmUA+s
	 bmhwEwxHZcO9vQZgAreG8OKJ2vkBp1VGZ4G2xth5xdhuYP3zY4WC3MdoFtmX07xYqE
	 MbGOVHXkyPrwRTmcY4K1JfTPSY0xgwDwtzv7Kcd98XqHhcbAuYR1QtTfKtSCtn0QKw
	 NgSeErsvATv7ZxTD+Gtx3XL3XbzcSddJV3wPzcjWV2SJduDenZ7gWUN86xspti9Yqr
	 OIIAzwFqByzqTKInwd4dfYWMP4FgRWnD+OojlQCPmsYJ0DeNZcjS5mweL3M1sj87Z+
	 2+WW6ypUKEvmQ==
Message-ID: <sashiko-outbox-286208@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ARM: dts: aspeed: bletchley: enable PWM and TACH
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cosmo Chou" <chou.cosmo@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223125527.1800305-1-chou.cosmo@gmail.com>
References: <20261223125527.1800305-1-chou.cosmo@gmail.com>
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
Date: Wed, 23 Dec 2026 13:05:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ARM: dts: aspeed: PWM8G0-PWM13G0 mux conflicts with
  GPIOF0-GPIOF5 line names
--

commit a06be5a62b3b4ed6120a27fa564b2e81a354e185
Author: Cosmo Chou <chou.cosmo@gmail.com>

ARM: dts: aspeed: bletchley: enable PWM and TACH support

This commit enables the AST2600 PWM/TACH controller on Facebook Bletchley,
adds four pwm-fan nodes using PWM0-PWM3 and TACH0-TACH7, and muxes
PWM8-PWM13 for the six sleds' stepper motor step clocks.

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts b=
/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
> index aaf7450f57ed9..a394fac10df68 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts
> +++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts

[ ... ]

> @@ -1582,3 +1602,34 @@ &wdt1 {
> =20
>  	status =3D "okay";
>  };
> +
> +&pwm_tach {
> +	pinctrl-0 =3D <&pinctrl_pwm0_default &pinctrl_pwm1_default
> +		     &pinctrl_pwm2_default &pinctrl_pwm3_default
> +		     &pinctrl_pwm8g0_default &pinctrl_pwm9g0_default
> +		     &pinctrl_pwm10g0_default &pinctrl_pwm11g0_default
> +		     &pinctrl_pwm12g0_default &pinctrl_pwm13g0_default
> +		     &pinctrl_tach0_default &pinctrl_tach1_default
> +		     &pinctrl_tach2_default &pinctrl_tach3_default
> +		     &pinctrl_tach4_default &pinctrl_tach5_default
> +		     &pinctrl_tach6_default &pinctrl_tach7_default>;
> +	pinctrl-names =3D "default";
> +
> +	status =3D "okay";

[Severity: High]
Does muxing pinctrl_pwm8g0_default through pinctrl_pwm13g0_default conflict
with the BMC_SLED1_STCK through BMC_SLED6_STCK GPIO lines in &gpio0?

Those pinctrl groups claim AST2600 pins D22 through A25 (GPIOF0 through
GPIOF5), which &gpio0 already exposes in gpio-line-names:

arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-bletchley.dts:&gpio0 {
    ...
	/*F0-F7*/	"BMC_SLED1_STCK","BMC_SLED2_STCK",
			"BMC_SLED3_STCK","BMC_SLED4_STCK",
			"BMC_SLED5_STCK","BMC_SLED6_STCK",
    ...
}

Because aspeed_g6_pinmux_ops sets .strict =3D true, pin_request() enforces
mutual exclusion between pinmux and GPIO requests.  Once &pwm_tach probes,
userspace GPIO requests for those lines fail with -EINVAL, and if any line
is claimed first, &pwm_tach probe fails with -EINVAL and disables all fans.

If the sled step clocks are intentionally moving from GPIO to hardware
PWM8-PWM13, should those gpio-line-names entries be cleared and the
userspace ABI change called out in the commit message?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223125527.1800=
305-1-chou.cosmo@gmail.com?part=3D1
