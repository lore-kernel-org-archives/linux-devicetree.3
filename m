Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540424;
	b=eZlUbs7/G6WcKobudoDRSFGHVdUGBCOLSM7rDD0CR/v4AVgQMIrhnlZfr0uBPDn/9mvu
	 iTIlVjyL2X0PfJ/o+cZq6xTXOuhckIHYcmr3QHa8MUOaV+lw2qOwZGrY5AUbWl07j8T/M
	 zrwP6KIsNQbVi+CLXtZ5XaXAAqNWdZwvKTjI4WPucHWh11QTDTA4QGRGNMtJVfLo0eyv5
	 VGNG9R87MR7xUmMWrxalhJvVdhI9HB8KVR29bt8vNtPk60jTlmwABLM9TgRTwYZJuQJj3
	 956FdyObffYTrkNOJQAUwfPXlrgf3tMq5kPVKbsupaRu0l8cBB6PC5+PCbjGJjBJzVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540424;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KQfnaCJYXeGt5DHdfU+2PD+Jmo5nAUI0bKv+CxfO3BU=;
	b=cYPPBuR1IMLK+/YyRHdJWzY3RML6YXEq4b+dxcl3j/J1fcxrJL510xFKliyxniqELQLd
	 OpGJuvC050BxuNf3fwP88vKFnLYVUgLIoaj5RdDrhzm3ROU7LWstEr9I6Bnb4HMn8I9RI
	 3sJHc6XcjoASnSo9li3/zqOv4iYRTyPmWWsRYrvUE7p23OumscgGPIIwyqt6Amst8b3Xz
	 al1ocqNon+8bNhx3Y9VrEI6D2sece9xF+b/oMFeuO82hEdlD9EwZtUX31SaqUGtTvZPc8
	 44Jm+n5Ky42wNrADaWnGKysJD0dWAWY6oGl+B1ctvWkZEKaNpmBliqgBm70gS5qjzZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewXBq6gW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265EF606A31F;
	Tue, 29 Dec 2026 10:33:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewXBq6gW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999E31F000DA;
	Tue, 29 Dec 2026 10:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798540423;
	bh=KQfnaCJYXeGt5DHdfU+2PD+Jmo5nAUI0bKv+CxfO3BU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewXBq6gWKlcqG6pbluxAeRmZFWivypBpx/Zp4RzRntrGR/a2R2izRz7dCOp5CvKDX
	 oPdI6/DiPH5mqG25HrZSULJQhhHtLz63gCVr0U0D/vBoyE5IV6HVcIvPxVQI1NMseA
	 jnn1GFn4rlbLDxuxYBbcnHEURDw4J2uGkVF8be3Zm8WmsZFoN8UohOwmRgfG3+kXRA
	 b/shdOqvGuDXiDi6bBoHfPovDPAquJLilYVF8YIuw9aABB2FVU3v09Qyt2MRVjnOMG
	 5arMvvhjtX632laiRINjB4K3fVFMWJvmnlOBndZhQ8WAPXe6jt1GZI3yC+gNsxAZFr
	 C+UO6TVArSijw==
Message-ID: <sashiko-outbox-291357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: x1e80100-romulus: Fix backlight
 saturation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jizhou Tong" <fqwqf@fqwqf.xyz>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <010601a2c15570af-2ab6ef1d-fb2d-45ed-a14a-8b3a5837bf26-000000@ap-northeast-1.amazonses.com>
References: <010601a2c15570af-2ab6ef1d-fb2d-45ed-a14a-8b3a5837bf26-000000@ap-northeast-1.amazonses.com>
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
Date: Tue, 29 Dec 2026 10:33:43 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: encoding leds-qcom-lpg rounding artifact in
  romulus DT ABI
--

commit e8ee03a390c9528113e581b8cd7a79ce2ddefb7b
Author: Jizhou Tong <fqwqf@fqwqf.xyz>

arm64: dts: qcom: x1e80100-romulus: Fix backlight saturation

This commit changes the backlight PWM period in the Surface Laptop 7
devicetree from 5000000 ns to 4266537 ns so that it matches the period
selected by the PMK8550 LPG driver and avoids brightness saturation above
94%.

> diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi b/a=
rch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
> index ef5f3578a75ec..1fb8d7e21abe1 100644
> --- a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-romulus.dtsi
> @@ -51,7 +51,7 @@ wcd938x: audio-codec {
> =20
>  	backlight: backlight {
>  		compatible =3D "pwm-backlight";
> -		pwms =3D <&pmk8550_pwm 0 5000000>;
> +		pwms =3D <&pmk8550_pwm 0 4266537>;
>  		enable-gpios =3D <&pmc8380_3_gpios 4 GPIO_ACTIVE_HIGH>;
>  		/* TODO: power-supply? */

[Severity: Low]
Does encoding 4266537 ns here bake a Linux leds-qcom-lpg rounding artifact
into the devicetree ABI?

The value 4266537 ns is derived from the (1 << pwm_resolution_arr[i]) - 1
formula in lpg_calc_freq() from commit 2528eec7da0e ("leds: rgb:
leds-qcom-lpg: Fix calculation of best period Hi-Res PWMs"), rather than a
panel requirement or the 2^15-tick period (4266667 ns) of a 15-bit counter.

If this DTB is used with an OS or kernel that models the counter period as
2^15 ticks, 4266537 ns falls 130 ns short of the 76.8 MHz / pre_div=3D5 / m=
=3D1
configuration.  That drops the period to 3413334 ns (~293 Hz instead of
~234 Hz) and saturates roughly 20% of the brightness range.

The underlying saturation comes from pwm_backlight_update_status() scaling
duty cycles against the cached requested period from pwm_get_state() instead
of the rounded hardware period, which also affects other pmk8550_pwm boards
still using 5000000 ns.

Converting leds-qcom-lpg to the PWM waveform API and querying the rounded
hardware period in pwm-backlight via pwm_round_waveform_might_sleep() or
pwm_get_state_hw() would fix all affected boards in the driver layer without
tying the DT period to a driver formula.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/010601a2c15570af-2a=
b6ef1d-fb2d-45ed-a14a-8b3a5837bf26-000000@ap-northeast-1.amazonses.com?part=
=3D1
