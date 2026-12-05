Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796497646;
	b=Dh0rpLxosIn+U3ped8YyeNe/KHYbNNP6uownpydGos4hEUtm/YaVgI01LdluDOYBI1wp
	 NNddEXAqh1vi/8fesuE0yGZwAZsQOvHqosBZkJnFYXSrP7pJolOvaqN7L5BTtSHUdk2al
	 AGqHdMtfvdKj5pHbutHp4FHW3Im0o7lraKw1DBSE8zB5mUhNQnlfFDv5a4ZQzjBhKXdQh
	 E6tR4fiNb2PSFwstyeDJpDOt5FcwdLEKauVLaYe97rmUQ4HIobO6vQoHvlLrO49v6bwMf
	 AZpptO4hE7cO6ypB0te+c1U8AkWGr7GadfxTZ3CI/r4+i63uVWWGKrUEvJxgUNuHSyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mn6FGHIWpc+X3q8WUVXZ0RzOoLh31Dpsyev97gOgr3Q=;
	b=0zlqCyi04x64V1ErRy68FiFnCxfwH83qSTykPD247VjGZ3/CnVBbqOKj5emSfYG5Tdoc
	 BpY9tf7cxSyIv37TVhLUcg2QJeHUEp871gJybWZRW5Lo3Hb4I/k72r75tLfOPXvHdZNVs
	 aFoikJK4K3bTX59HehsweFieku8X9vkMasqdsQ4PaRUjmi+0oC6aRgNJ2QcGjB7wVI9Qp
	 UqvzrWhnmsyzdtMjRtLKfTCfqUhFtFKvgcP+B7Ed4xgAO9qYQ5mKYMUaLi+pwbXpwpgE/
	 svE1hKl3ilVmZAIy1wWBj9ibhqPDa5u7+xJ9E75gAv/oi9bYL8/NkSo7R7K7iwVCOMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqyUoiWi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975CF606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 19:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqyUoiWi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447E51F0092B;
	Sat,  5 Dec 2026 19:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796497646;
	bh=mn6FGHIWpc+X3q8WUVXZ0RzOoLh31Dpsyev97gOgr3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RqyUoiWiueocseGwLlA//8VjFXyDG6nftnpvMCzmxG25W3iBX/jtR4NaWYe2Okgol
	 Zi7F3D+ZS2m8RNdmY3m340y7k2jo0V8my/uuLpVKWHs1zu81W8KZxFkBuV4g4CJubI
	 jntENQyUN4Iog/jcb54LmIcV98sMVotLr11kP2VisJRqXCibPsHuWGUqUcgP9tIkM3
	 0OpnoKd22nxeKYbqNTOwECXMzxqUTmUKdExzLh8xsusgLuNWZPRw+JB1tswZezPgsX
	 Wedefoq2MwOiLvCzOZNv4HmE5NV2MrU9FuubrzinY5U3puTOoKVZwThyLCrrm2n8a7
	 vTynB7KYqr8Mw==
Message-ID: <sashiko-outbox-251848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: rockchip: Add Mekotronics R58X-Pro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ricardo Pardini" <ricardo@pardini.net>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-rk3588-mekotronics-r58x-pro-v3-3-1cef1cdf1e13@pardini.net>
References: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
 <20261205-rk3588-mekotronics-r58x-pro-v3-3-1cef1cdf1e13@pardini.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 19:07:25 +0000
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
- [Medium] arm64: dts: rockchip: volume dial GPIO_ACTIVE_HIGH conflicts
  with pull-up
--

commit 49d629b9695c09b31ae24febed5d6a65da5cdfb7
Author: Ricardo Pardini <ricardo@pardini.net>

arm64: dts: rockchip: Add Mekotronics R58X-Pro

This commit adds the devicetree for the Mekotronics R58X-Pro mini PC based =
on
the Rockchip RK3588 SoC and registers it in the Rockchip Makefile.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-mekotronics-r58x-pro.dts=
 b/arch/arm64/boot/dts/rockchip/rk3588-mekotronics-r58x-pro.dts
> new file mode 100644
> index 0000000000000..fa7366ba18dd5
> --- /dev/null
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-mekotronics-r58x-pro.dts
> @@ -0,0 +1,1286 @@

[ ... ]

> +	gpio-keys {
> +		compatible =3D "gpio-keys";
> +		pinctrl-names =3D "default";
> +		pinctrl-0 =3D <&dial_pins>;
> +
> +		key-volume-down {
> +			gpios =3D <&gpio3 RK_PC6 GPIO_ACTIVE_HIGH>;
> +			label =3D "Volume Down";
> +			linux,code =3D <KEY_VOLUMEDOWN>;
> +		};
> +
> +		key-volume-up {
> +			gpios =3D <&gpio3 RK_PD0 GPIO_ACTIVE_HIGH>;
> +			label =3D "Volume Up";
> +			linux,code =3D <KEY_VOLUMEUP>;
> +		};
> +	};

[Severity: Medium]
Do key-volume-down and key-volume-up have inverted polarity relative to
dial_pins?

dial_pins configures both gpio3 RK_PC6 and gpio3 RK_PD0 with &pcfg_pull_up,
holding the lines high at rest. With GPIO_ACTIVE_HIGH, gpio-keys will report
KEY_VOLUMEDOWN and KEY_VOLUMEUP as continuously pressed on idle open switch=
es
and emit inverted events on actuation.

If these are normally-open switches to ground, both GPIOs should use
GPIO_ACTIVE_LOW; if they are driven active-high, dial_pins should use
&pcfg_pull_down or &pcfg_pull_none instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-rk3588-mek=
otronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net?part=3D3
