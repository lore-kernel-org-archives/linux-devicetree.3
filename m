Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976093;
	b=E4StVfy9Ygf4T2ym6SsNUnAZLNjGPVLbLTi67GkddKNsQ5MttRov/B3F9w6LWxY59AUW
	 ZyS+4DszEzlgXrfDfgQUG3Cz+fA5bwjwz09kUEV8mXEIiGYbMO5uAlxS6YTte7QGzFYnA
	 7As8kMrC6L0WluYdIUn5jv31Bu/InONKQiFkhD4S7JWITfkrYPW1X5H6sVbKRl5sv903X
	 Pep19QnSmXiWg2n8ztg9eim477U7bpBbSjg00AxSnNZXZpJSfxf4g3SnjaOHYnJ5t0Ol2
	 bTjVR5ga7SX3pYZV1r+bVv2alH11EfZZWt/0XY6lVleDpTcPBJaPNe+mMqScA61+Auw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976093;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3P+ntiVQNSad5IamcLbMMveSGi0zDtJCFonwZ/SdWQk=;
	b=Dq4toM9C2Kgvt5roDcNpxylltdWFrdYEysutw6t3FPVf9wP3JtBKVBbbGv7yfaBFWEaJ
	 kqa/Ij1Y1D1Ay3t9Nol9EFO+Y2yPADW+oEC25/TdPwQob7hMKYQsRuhOoNA/5wJdFk3EW
	 v+wXisWqzEPXAMFQbPQYpNq8ixVcFCwmjE5WtyadHEny2S++MKWbSkccAn3kOxMYTp3X3
	 +c2kGAbBEodnCunXD8483Hk+byAKHEyNoifWK/GVF3U4reAq6+fz8YMHzyBWew6UhgqlA
	 79elzIoEKGZ8hYhO/Gbzyw1RCdlGx5BZG8gTQm+OK314e3N68nfzsnZm56uSzUm9Irw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d37yZAUp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FC7606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d37yZAUp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A111F00A06;
	Fri, 11 Dec 2026 08:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976092;
	bh=3P+ntiVQNSad5IamcLbMMveSGi0zDtJCFonwZ/SdWQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d37yZAUpeF9N247tPUI8wjR0GLW834ujIZhAEQpJh01q/XX42YGuGMjZnj+3P5Gma
	 j+ely3xyL21lPbeW5kE7AK6ktQoyymqytAk1nGGVHqgEnugUol6Vm6VdM9LV40IeMk
	 SkoVJRUxElEnIc7A0iEn4VaSIVSb4Mh3HOHGpvxJAuHtlot3pxxsM5WD7qydx3/j/I
	 KcY5gGBHl76rL1r9XlYa75UODHuvx2tHB/tb43Sn6eMiIDY0ROQON2tfbAdPKiegzn
	 Yadj4bcKy2VpDWzn4x4Kl0TMVifgbsE/2/LXfWWROHObOxEd+pGkHLP2mjandQ8IFY
	 tY2Ubi2R72lhQ==
Message-ID: <sashiko-outbox-262834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] arm64: dts: amlogic: s7: use the real UART B
 pclk
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-4-3ec9796b557b@baylibre.com>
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
Date: Fri, 11 Dec 2026 08:01:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: amlogic: s7: split uart_b pclk update breaks
  bisectability
--

commit 3cfb46a062e33ea06ba24375b62bcbf0141fcbf4
Author: Carlo Caione <ccaione@baylibre.com>

arm64: dts: amlogic: s7: use the real UART B pclk

This commit updates the uart_b node in the Amlogic S7 devicetree to use
CLKID_SYS_UART_B from clkc_periphs as its pclk instead of the xtal
placeholder.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-s7.dtsi
> index d692b77acd325..80ab60c0eca11 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi

[ ... ]

> @@ -217,7 +218,7 @@ uart_b: serial@7a000 {
>  					     "amlogic,meson-s4-uart";
>  				reg =3D <0x0 0x7a000 0x0 0x18>;
>  				interrupts =3D <GIC_SPI 169 IRQ_TYPE_EDGE_RISING>;
> -				clocks =3D <&xtal>, <&xtal>, <&xtal>;
> +				clocks =3D <&xtal>, <&clkc_periphs CLKID_SYS_UART_B>, <&xtal>;
>  				clock-names =3D "xtal", "pclk", "baud";
>  				status =3D "disabled";
>  			};

[Severity: Medium]
Does splitting this update from commit "arm64: dts: amlogic: s7: add the
peripherals clock controller" break bisectability on S7 boards?

At that preceding commit, clkc_periphs probes while uart_b still lists xtal
for its pclk.  In drivers/clk/meson/s7-peripherals.c, s7_sys_uart_b has no
CLK_IGNORE_UNUSED or CLK_IS_CRITICAL flag, so clk_disable_unused() gates off
the bus clock at late boot.

On boards using uart_b as serial0 (such as BP201), this breaks the active
serial console and can hang subsequent UART register accesses.  Should this
change be squashed into commit "arm64: dts: amlogic: s7: add the peripherals
clock controller"?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-upstream-s=
7-clk-dt-v3-0-3ec9796b557b@baylibre.com?part=3D4
