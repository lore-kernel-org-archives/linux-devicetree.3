Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915977;
	b=bQxmjy5iAJ+9nLxGI1c9aWB+FQxB8w6xlCKX91AwPxezMOiPWwq2Mc2uyXNm+9Hb/sz/
	 YyEVQFQHgpTJkswPWSQd2ZuToSropvd1XjnzfLDwkf/wz16iJpXCZ3hXBZx6A3EzMsfUP
	 B9aZHvtW/S1atARmDKTiHD8EfLlEXozQetIg1c/WUTndX0YRrwmOBf20dgDHbWqcs6Rpy
	 jMZBRjmKgcZCOoRjXytoJ4gfM1ff9IO+I0zFIuRx8MqtmMp4/jzm7taPAyooGvgleGW06
	 JjKDiCOVUYxOFYgakzllYkTvpLnKuPvwCckItTcZXFtt03XPS4YHXxlaizBqFwetapw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5A8YGWNYaphFfLd7Oj1O/8G6Y1pMbUEJbSuoQk2FkwM=;
	b=bxre8zHUOvL/rsxTrVWYCvBCl78egWtRa5+hITpp37wd0anXfLQSib2pZJpFaY6BZg8c
	 czjQy633oeGgba6wXyp1pxzFLfeMc6wQrsrOoDZYmS847zjAak8Ijm0H1XR8CcaLulEyY
	 Lo150/NQbLZZBMZHbaOOlShC+O8hKTVANF9RY9qY5deOA10dVPCqCR32AbfysNa2jbkoF
	 yZhRgt2jXRPgKp/VYsWH9OiNc44m0m8WF/+uSGpiffPq1QXDw1OEOUMNuVLsm8iAMc94x
	 +5jj7GfCvM1qh0RuTY2XktEFho3JFswlPZysZpyRK0N+9ZJK41bbbiCvWT4tGcvQftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLLEqKtw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92B2C606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLLEqKtw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5F21F0092B;
	Thu, 10 Dec 2026 15:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915977;
	bh=5A8YGWNYaphFfLd7Oj1O/8G6Y1pMbUEJbSuoQk2FkwM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gLLEqKtw798ByJ6cXFXOuSQiLdDarQzYi5xEl5i0KTTGTv61qlkrKiLGvOoI4zRFQ
	 P9v/Lz6RXUhxVQxsfnpQsHWu/uUZnBKyuoOi2kWyq+tlcR6c2mn127s9qDMsH6UMGS
	 9q+r/DU7Dtp/w46ek+4aNBN8slJPLVjprfuzXtMixlJ+l1rZXsMEpW+g6VPKdsR+yc
	 hoiCn1PEMhC7QEsIqARrYltP0oPg59V2yBWyJOeud6NoRRlGrmnhFYheNezZXfriG2
	 y4Y3tZ2nzAxguNqh17mB1O73OdQzFjIuyrLYYZ1DL4ja/E3Eq8gEABvj6rSgsHs4XM
	 b/ocYKDKaX0og==
Message-ID: <sashiko-outbox-261426@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] arm64: dts: amlogic: s7: add the peripherals
 clock controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-3-1b6840d5905d@baylibre.com>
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
Date: Thu, 10 Dec 2026 15:19:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: amlogic: s7: clkc_periphs gates unclaimed uart_b
  bus clock
--

commit 7a49e807da0adc18ee301e0dfd84b2fb08464be2
Author: Carlo Caione <ccaione@baylibre.com>

arm64: dts: amlogic: s7: add the peripherals clock controller

This commit adds the clkc_periphs peripherals clock controller node to
amlogic-s7.dtsi for the Amlogic S7 SoC family.

> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boo=
t/dts/amlogic/amlogic-s7.dtsi
> index 79bfa03ced9d8..d692b77acd325 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> @@ -162,6 +162,40 @@ apb: bus@fe000000 {
>  			#size-cells =3D <2>;
>  			ranges =3D <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
> =20
> +			clkc_periphs: clock-controller@0 {
> +				compatible =3D "amlogic,s7-peripherals-clkc";
> +				reg =3D <0x0 0x0 0x0 0x49c>;
> +				#clock-cells =3D <1>;

[Severity: High]
Can adding clkc_periphs without updating uart_b's pclk cause
clk_disable_unused() to gate off the active console UART and hang S7 boards
at late boot?

In amlogic-s7.dtsi, uart_b still points its pclk to xtal instead of
<&clkc_periphs CLKID_SYS_UART_B>, so meson_uart_probe_clocks() never claims
s7_sys_uart_b.

In drivers/clk/meson/s7-peripherals.c, s7_sys_uart_b has neither
CLK_IGNORE_UNUSED nor CLK_IS_CRITICAL, so clk_disable_unused() disables it
at late_initcall_sync on boards like amlogic-s7-s805x3-bp201.dts where
uart_b is serial0.

Should this commit also include
dt-bindings/clock/amlogic,s7-peripherals-clkc.h and switch uart_b's pclk to
<&clkc_periphs CLKID_SYS_UART_B>, similar to 882de800bf58 ("arm64: dts:
amlogic: t7: use the real UART pclk")?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-upstream-s=
7-clk-dt-v2-0-1b6840d5905d@baylibre.com?part=3D3
