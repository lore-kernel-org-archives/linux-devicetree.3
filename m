Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674342;
	b=49yJ8rm//BpJErjB5vbV0x4j/vgXY2o8UQM/AdPMbkgHF4fUmYE8DAhvs74U27N2XcxF
	 I+FDmNxrtRa3MB6hNJZ9c3SCE3jqOr9gQOS9t65/xbINKiUzNn/lwNIDkNrrqVv7B3IuN
	 HLiQL8qrvx25zoajzJnzO3dLdBYgEvSTn0+wvouXTxAcFVOowymUiPeoI1ejFNE3qO32p
	 Kx2oU1gcE3EWEDseoaf8mXjKO4NMpyd/kLu2h7tfzaK5x1NaeliOHePhk8T1TMZhjkzVq
	 iuc8rllkR30rhcbTKt2z91RlzqlIhNHiaEOv/2/Jj5+prbIpdZE/J9qINBtCsVqlMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
	b=y7EPzQROa33SADUzau+gTfShwtJ07tMCFT6j4UQVyFUnksmJaFynU50fdTcsrWFBV/Mt
	 r8YnLIW9yXvxfy6C4fVIo6N1mtIByw+5fEODSmkmdgHYC/i+9eCFsfLxUxkYcjGu2AvOw
	 FNz+VmAFAUOSKS4p/qmKujAv7geWjy9yT3Ab8w+I47Qw7R4i2Z6UwYs8CIWqVs8rwG0so
	 BDzkaYk3SjB59Z8CZmO69xhNsn357wxcy9u+vXdf410gBetuc6o/nBWgg7UrpAzEPpAux
	 md+PZSJYd14EIxzd7BCVmdVjHSRh7BANiFUB1Ad+VopTus2xxpHI8B7A/qsCHTfzpKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Z2o/aGJF";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C099B606A336
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C099B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Z2o/aGJF
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so34322765e9.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796674340; x=1797279140; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=Z2o/aGJFg+RDfnzn5eAZqvp0TVMdfGkHez9TSvBn4w/EByc/L9q/pI9PDeHX7sy1uI
         xiU1EucvCnA5vYkzCDB0PLM1VpfoCMdxeoduNdD96pGMsQz6vaQZq3a6QVVmjjXwqPDG
         mGXaveJscw8KRsdsvwmOVTEcLoiMoedL9yWH5/QY5l8Z0+YCDWu0+37JzkdRaTiv/89A
         tMV4k2K8X7kHcq2VqtWtKU961lJwTbRc9iIv8go+me0TQ2Q0t4bsJaCut03ZIqP+RQGr
         L7VKSwAafnS7n/3OiR+cD5g1IvOSmHb3PHzEyA4Ch3eFaRGEBVselBpmHhhtvG1/RrS5
         D6Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674340; x=1797279140;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1iQhX312UeLL2cAl2/7MUI280uWxraz1RLBUxCrqj8=;
        b=nIBeA7RGKXtAZsFNcvM8w8l8JCf8BePU+8sWEZ1Tpro9EszHMCQZ7oBP0DSXpXNRyF
         2oQ7h/1zhYoe2pX9ZU+QeMR/FiKAgYKeqbwUhKTAVjOSuyRPgciC1h/owBP31c0W5WTd
         +AoV+gO5zRUtErpCkas4LVxGhQMAJ4mV/YdkNqEHPDZR1zniC5ih4ulblLe5WI9cmNO8
         NtO/nDTG2l5+EuFw+ckSKYjfGD4On2KjjopnmzXoFV334uqFeB9Tv4D6JkZLJ94jWfgn
         SC/2PQd3xdyVc0LJPXg6nkXb/g40t6/HxbWmwIuLDOAOtjuPap6+emC9AYF/e+kiiWFX
         IF8g==
X-Forwarded-Encrypted: i=1; AL+hErGoQUiR9UwP/snse/bjWZuycOftO213J/fOAhoRL0xMZ4LVc+cXeeaQR5fhHXicj8aTirXX9uvqf/mF@vger.kernel.org
X-Gm-Message-State: APuU4Z9gGjagieJe2OWBtP6AcAARlcVn5b0emPpZnAOomJstM3VucPNC
	qTWr3OFqlatrRVrmGsesehDMcS/lIuGvb9Fd5z8PsLM+mEuRALvUOOfjWpf1ZLInjps=
X-Gm-Gg: AZFdTZenJpfR94mmYZVz/JuxW3uo6iqGnDwQHs04TL7JxUaShN5stWCFRcjSdFC2Hlg
	Qm4lOulAR+AXA1d3H98VoENsrLCDGCaGkaLh2CuWNEtKp2KNV9HGy6CkbJUTetgZhBOzrlUK4Lq
	2ctNar46ZxhcO8V0v/dAy8nDT7lh+OX1Z31EJWPzboPUjTm/KIt01IGyeAgjRWttrugxmpdyPT+
	zz1IBbNagn2At2T2wX3pE495nzObb7zcT/Ajd4a5QHbU70Q3wrcj9yy7brzQqvWDtrhALH59j6t
	dfI5L1iOuaMur8XOvcyRFqVM5hPsJLhrWlc0aEZnONwZYnyGr8EfqLgyrN0X03C281srAK/n0nx
	8vdqsHbMWxV3h1SASDxEsOe15jYk0N53k1ML8vNsU/f3Vw5DLYYIWMx9EgHav/yc3jsXRDr0tvm
	P1zWGqGuzeyJlxPRL0ru/7iGsgH5+UrqlP/i5GE1/5S7FZWMlHU+V6xVZN5ej8/8d9CGa3/G1tG
	iuxdBXMd8/4vCCc6cjs1kWxaXeXjSHP51kEiC8Mxm1/JNN04GF8K4l+o7dRzV551f3gBQgAMYYA
	/rdq2ePXkPYWi07acSagMskEdlG3GQoMZWhptg==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr241499875e9.20.1796674340264;
        Mon, 07 Dec 2026 12:12:20 -0800 (PST)
Received: from [10.107.160.30] ([80.233.70.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c12652sm13030275e9.5.2026.12.07.12.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:12:19 -0800 (PST)
Message-ID: <b3fa802af9c1a18280f8855b92b236c71ea5b620.camel@linaro.org>
Subject: Re: [PATCH v2 6/7] arm64: dts: exynos: gs101-raven: add S6SY791
 touchscreen
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>, Dmitry Torokhov	
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi
 Shyti	 <andi.shyti@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar
 <alim.akhtar@samsung.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 07 Dec 2026 20:12:19 +0000
In-Reply-To: <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-6-1be5c1029087@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10+b1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

Thank you for your patch!

On Sat, 2026-11-28 at 14:51 +0100, Lukas Timmermann wrote:
> Configure USI11 as SPI controller and add the S6SY791 touchscreen with
> its supplies, reset and interrupt lines.
>=20
> The touch SPI bus can be muxed between the AP and the AOC coprocessor
> via TS_SPI_SEL (gpp26-1). Hog it low so the AP owns the bus.
>=20
> Signed-off-by: Lukas Timmermann <foss@timmermann.space>
> ---
> =C2=A0arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 50 ++++++++++++=
+++++++++++
> =C2=A01 file changed, 50 insertions(+)
>=20
> diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm=
64/boot/dts/exynos/google/gs101-raven.dts
> index 7c4273796a22..02b19e39055a 100644
> --- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> +++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
> @@ -47,3 +47,53 @@ &framebuffer0 {
> =C2=A0
> =C2=A0	status =3D "okay";
> =C2=A0};
> +
> +&gpp26 {
> +	/* TS_SPI_SEL: low =3D AP owns the touch SPI bus, high =3D AOC */
> +	ts-spi-sel-hog {
> +		gpio-hog;
> +		gpios =3D <1 GPIO_ACTIVE_HIGH>;
> +		output-low;
> +		line-name =3D "ts-spi-sel";
> +	};
> +};
> +
> +&pinctrl_gpio_alive {
> +	ts_irq: ts-irq-pins {
> +		samsung,pins =3D "gpa9-0";
> +		samsung,pin-function =3D <GS101_PIN_FUNC_EINT>;
> +		samsung,pin-pud =3D <GS101_PIN_PULL_NONE>;
> +		samsung,pin-drv =3D <GS101_PIN_DRV_2_5_MA>;
> +	};
> +};
> +
> +&spi_11 {
> +	cs-gpios =3D <&gpp23 3 GPIO_ACTIVE_LOW>;
> +	num-cs =3D <1>;
> +	pinctrl-0 =3D <&spi11_bus &spi11_cs>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +
> +	touchscreen@0 {
> +		compatible =3D "samsung,s6sy791";
> +		reg =3D <0>;
> +		spi-max-frequency =3D <10000000>;
> +		spi-cpol;
> +		spi-cpha;
> +
> +		interrupt-parent =3D <&gpa9>;
> +		interrupts =3D <0 IRQ_TYPE_LEVEL_LOW>;

I haven't looked at this in-depth, but noticed this one:
All pixel DTS files use interrupts-extended. Could you please
keep that style.

Cheers,
Andre'

=20
> +		pinctrl-0 =3D <&ts_irq>;
> +		pinctrl-names =3D "default";
> +
> +		reset-gpios =3D <&gpp26 0 GPIO_ACTIVE_LOW>;
> +
> +		vdd-supply =3D <&s2mpg10_ldo25m>;
> +		avdd-supply =3D <&s2mpg10_ldo26m>;
> +	};
> +};
> +
> +&usi11 {
> +	samsung,mode =3D <USI_MODE_SPI>;
> +	status =3D "okay";
> +};
