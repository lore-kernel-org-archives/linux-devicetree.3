Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586569;
	b=LuW2t7793ivgNeHKITmbS0AdM15zBDw4Zez7GEspLOJw5N91ldhHnyIrQUWj7Sc9K5RH
	 7UNwBO1h2KJe1NBlo+bxHssHJ6z3pmQvrBqWbDEwBV7O9GOW5wsD4t2MqPTUc6QWjuwcp
	 SBZqvmb9GEq0YZhrAPJKbl5GGcjlGd4bQJIEr8+VCfqFgr3PiDFbdzxg6qPEcl2lnJsrH
	 VGkezWsvvbxa3V2uKWoBB1NA7+sHvAn9o6YlV+weNPQ/aBDa+Aw4iWTM2mi4d0rtLHkcz
	 1FCONUgo+/aiJe5d+c+mbCpXK//tZ7K3MH5JvdIundaU1wTo1Eq0dX8TPc//TtoujJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586569;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ESMckTuqrqc6P3O86MOLcJtcYBvuwqCW+p4I4CYCZlQ=;
	b=tk8QwTjp3RB93309x+mZQVAKjEEOvKtjbQZj0sQOFqKxeqO0hnKNbJ599ZyDF2ndl2kF
	 wA2D4qKqnvU7uiIkJvuYuu8mH0lAhLpio0kYiAIzmOPkcaAOvh20PZBlb0I2QlQx55BOS
	 AFTTYuOP6/6wI44ZdQDSGOhBnLEnLAhAXiShHIIDBTRiKb0Wn9JOoiUGbhK4JYw/saTdP
	 zVxUu1H9TZ30kHdlkjI8WovWIE9Fn/Zkz2axf9prXQuFN5bUYqClcHFxcH3abHb5z8S1l
	 /sF4MfRpISUHrrP5ASjX+xjRmbFya31IhJ77Ke6PuC/MIvCg02I3suLf17ugFAZtz4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7zHj51w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3548606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7zHj51w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CA201F0093B;
	Sun,  6 Dec 2026 19:49:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586569;
	bh=ESMckTuqrqc6P3O86MOLcJtcYBvuwqCW+p4I4CYCZlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K7zHj51wwU7112fwhRbyMj0ZExy/YIWXKgW+Efn7xJbIwHKALaNzO5aXuHrT1lnVQ
	 SASPEzOE488pJXMBngLqnd8HcCjB58SJALezCq4uREv0B0td/6Ksvdii9VEo4rpJoN
	 HFnMVDANJ451ZP3+3pWCSeDUw80G+rzArDVbwNPCV1oqMqGdxeQXIBjtNvIMoRdZ43
	 r1s5z6i/iU3WXf1byzR07/PA6Tl/OBJQi+hFwDRmqnemhXzNERBQnABqXKguAcRsm0
	 +PcvtUe3gwgLY2KaNSp8DoNrv23flQ5h0d2SANBOJlOnoYIrZFTcwovp62tVAbEXjQ
	 G+AmZuEG/sl0A==
Message-ID: <sashiko-outbox-252812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add OnePlus Pad 3
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenzo Golluscio" <gollusciolorenzo@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261206-arm64-dts-sm8750-oneplus-erhai-v1-2-52f223793285@gmail.com>
References: <20261206-arm64-dts-sm8750-oneplus-erhai-v1-0-52f223793285@gmail.com>
 <20261206-arm64-dts-sm8750-oneplus-erhai-v1-2-52f223793285@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:49:28 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: qcom: sm8750-oneplus-erhai: missing firmware-name
  on iris
- [Low] arm64: dts: qcom: Unused gpi_dma2 and qupv3_2 enabled on OnePlus
  Pad 3
- [Low] arm64: dts: qcom: Deprecated fixed-regulator node name
  vph-pwr-regulator
- [Low] arm64: dts: qcom: unused dt-bindings/input/gpio-keys.h include
--

commit 21913b53c824ccde7ec85aff35bcf2d8f09d548f
Author: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

arm64: dts: qcom: Add OnePlus Pad 3

This commit adds initial devicetree support for the OnePlus Pad 3 (erhai),
a Snapdragon 8 Elite (SM8750) tablet, enabling PMICs and regulators,
buttons, UFS, USB-C, Iris video codec, ADSP, and UART7.

> diff --git a/arch/arm64/boot/dts/qcom/sm8750-oneplus-erhai.dts b/arch/arm=
64/boot/dts/qcom/sm8750-oneplus-erhai.dts
> new file mode 100644
> index 0000000000000..2d322b6800534
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8750-oneplus-erhai.dts
> @@ -0,0 +1,602 @@

[ ... ]

> +/dts-v1/;
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/input/gpio-keys.h>
> +#include <dt-bindings/input/linux-event-codes.h>

[Severity: Low]
Can the dt-bindings/input/gpio-keys.h include be dropped?  None of its
EV_ACT_* macros are used in this devicetree.

[ ... ]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible =3D "regulator-fixed";
> +
> +		regulator-name =3D "vph_pwr";

[Severity: Low]
Should this node be named regulator-vph-pwr instead of vph-pwr-regulator?
Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
fixed-regulator node names that do not start with regulator as deprecated.

[ ... ]

> +&gpi_dma2 {
> +	status =3D "okay";
> +};

[Severity: Low]
Are gpi_dma2 and qupv3_2 (enabled below) needed here?  All serial engines
under qupv3_2 remain disabled in sm8750.dtsi, and the only enabled QUP
peripherals in this file are i2c3 and uart7 under qupv3_1 (with i2c3 using
gpi_dma1), so both drivers probe and allocate resources with no consumers.

[ ... ]

> +&iris {
> +	status =3D "okay";
> +};

[Severity: Medium]
Does iris need a board-specific firmware-name property here, or should it
stay disabled until one is configured?

sm8750.dtsi leaves iris disabled because the firmware is vendor-signed,
and remoteproc_adsp in this file uses OnePlus-specific firmware paths.

Without firmware-name, iris_load_firmware() falls back to the generic
qcom/vpu/vpu35_p4.mbn image before authentication, which will fail on a
vendor-signed device or collide with other boards sharing that path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-arm64-dts-=
sm8750-oneplus-erhai-v1-0-52f223793285@gmail.com?part=3D2
