Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129713;
	b=Ham/mKX3BAJWJDSksgFKVaNY85wMCBuL1AlpCxmwAqGgvRTL1VTIvE2ZtlTFGoyK9sqN
	 f8lU7DAR9ZOUTMx9zR4S6Pu0eBTuDxjlntqg9iMOn7naEeqc7FuU2A/H3Aa+cK96sBWl5
	 uRwFz61oUbD1X1+tiUijjXW4bjNo6+LB7vwYQaIpGGDKI8z7sjXQblOy8YLz3uBi1kwzV
	 kyz7aKuvD9CyCUtuMZi6eXdhYnOiH90Zvb+d8g6FDD1F2UjOYcTbhAwgR3giv3g3Plvtq
	 xnnrM0qltT0vkJZ/hClMD+bOM0Z4xJ01OaWlcDmi7OTPpsKuZRiXw7N0hQPr1SVLHuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129713;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1CB7sL5VS/tdW352OPnd0h+XKjH6RBiF3qzqOCiIQyk=;
	b=FI2j7HW6td09vX90aHecq1BKGfBj33Oe1VforwoiM97kzIxn3iTp69bcpitMHLv9e5tI
	 UOkGPKAVomu//7QSsEKAV8aIQZG1Ui7s/0YBN9fXVXSOrvIRIldxLSv0t0dRLu21lmB77
	 X54j8EbKc//inNAULg1zxzHppT8jusQpLsSXdJxJBxmcc73Da5CGMztb9519ngVMKwIgt
	 4t/tjBxNJ0Qc4oiQIbsOL7zDKG3mSk7c5ZSEHBW6jBZL40rll0X5yIQrGJJ5qqg6BHD+L
	 0wk9kgzEiWBvd9DMWNoyjdu5/qbOrBG3WSOzgdva1yFhuKqxppDok/GQrx+rV+myMBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWVnuufA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A5E606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jWVnuufA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C7541F000D9;
	Thu, 24 Dec 2026 16:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129713;
	bh=1CB7sL5VS/tdW352OPnd0h+XKjH6RBiF3qzqOCiIQyk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jWVnuufARqwSEkQAkPt9ZDxZflSAmjHix1D0vUVwHqiwXtH6hsQk7soEzomQsuU8t
	 cYNGQSNXFZbRWszb+BarDciuQmBj4AUtYJIHEUYnDKL9Dev/g5joaZl6fMI9YKwGhm
	 +UVe+gStKQjnCoaa3cGX4AOTzbeRFs3LC61R9LS6Uw8urpvuToFytDz8BGl9XuHFjA
	 +XYrcKc689bnUC7/9Jt30xcXoqH7GkMMKPdzN3e28bAd8Uhs81u9Dbnntr/cZ8a+m2
	 /KUeV6q9/ASAA/t+ymJKrb1gS1Ynj5Qa+HI6KKU6eZGYAnORtgoTQmA/rQi47zhCS6
	 hWiOl8Zvg0GOQ==
Message-ID: <sashiko-outbox-287509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: rockchip: Enable USB-C sink role on
 Cool Pi CM5 GenBook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruiqi Liu" <Pnut@vip.qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-4-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
 <20261225-b4-coolpi-genbook-dts-v2-4-ecb1fac4b5aa@vip.qq.com>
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
Date: Thu, 24 Dec 2026 16:28:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: unreferenced usb_otg_pwren never
  applied to GPIO0_PA0
--

commit 93bc8253a5e74690101eff88fe87155e4d728b3b
Author: Ruiqi Liu <Pnut@vip.qq.com>

arm64: dts: rockchip: Enable USB-C sink role on Cool Pi CM5 GenBook

This commit adds the HUSB311 USB Type-C controller on i2c4 in sink-only
power mode with dual-role data, wires its OF graph to usb_host0_xhci and
usbdp_phy0, and changes the usb_otg_pwren pin bias to pull-down.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b=
/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
> index dfb53b360cf6a..ba0eadc93661a 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts

[ ... ]

> @@ -380,12 +422,16 @@ usb_pwren: usb-pwren {
>  		};
> =20
>  		usb_otg_pwren: usb-otg-pwren {
> -			rockchip,pins =3D <0 RK_PA0 RK_FUNC_GPIO &pcfg_pull_up>;
> +			rockchip,pins =3D <0 RK_PA0 RK_FUNC_GPIO &pcfg_pull_down>;
>  		};

[Severity: Medium]
Is usb_otg_pwren actually applied at runtime?

No device node or pinctrl hog in rk3588-coolpi-cm5-genbook.dts or
rk3588-coolpi-cm5.dtsi references usb_otg_pwren.  Because pinctrl only
applies states referenced by a bound consumer or hog, GPIO0_PA0 stays in
whatever state reset or firmware left it in.

If firmware left GPIO0_PA0 driven high while usbc0 runs in sink-only mode,
attaching a host or charger can cause VBUS contention.

Even if usb_otg_pwren were claimed as a pinctrl hog, a pull-down bias
cannot override an active output-high GPIO.  Driving GPIO0_PA0 output-low
via a gpio-hog or a fixed regulator node (as in rk3588-coolpi-cm5-evb.dts)
would ensure VBUS sourcing stays disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-b4-coolpi-=
genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com?part=3D4
