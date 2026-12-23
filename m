Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021777;
	b=zDADaL6Fa3AI3OvmTIahuOh5Se5y2KmT0Dmu7beAxDQ1Kn6kvhuTRmyQWRycEF1YxWmk
	 nyxpd2hQAE7pyc+oVaFdiryrJMg3JaOiKeoORC/3DYdT7VybS9YTSdXGJFWVQOD9/0Z32
	 sc4N1dJ7d9kM6hTGa4vkh415qrJuQ6mWnQD/1p+uby+rYUTvS8hU9fAwUNusLXSnWjzMk
	 d9Ic/MtljBQz1aN4/h8C7k2Zz0Oa78NJtbzHjZCV0Y0R12NF50OxqaSJY7x6Qjb8VlRst
	 Rdmy5EgWvUFA+e/HxL5/WM4tgEFR40HfJhCHUUxPbrUT8H001gbM2+mqeUpr+8EMlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DsDNHmOIbfOUhAjja7UcTCcfvQSSKBOMXinvGcqGkSc=;
	b=rp8WrCAGT0BgZ1tGs2qkGDh2/IiRLvQboaWNEq0SObMiAWHp0fL6/sDCm0Edb05x1grd
	 5YKxAqM2fVvySDCwqRMx2CQoAWgHP5AyWm40DH93cHOnR6plWW1ZxTROpI87v5RIKFkZP
	 DuWDWp0uFSZ8Wv7nQhHbYP3TIIutL1jYOs2csYUSO2YPhVJlITiKSdny3y7CeQH1MXQTz
	 M+w04/M91YmhjCFUUJh9lgX1vAdZ1RwLOYxEAvA54SFXVK44KVu6ry3ZW3vOx6hlu5/Tc
	 D7/ZoujL9JpgG88deHgTlgb/UNHf2zmY6cUO9fxWw3yhBi/MZBbA83DfSj3RMUKJyAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0kukp0j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CEB606A31A;
	Wed, 23 Dec 2026 10:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0kukp0j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C541F000D9;
	Wed, 23 Dec 2026 10:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021776;
	bh=DsDNHmOIbfOUhAjja7UcTCcfvQSSKBOMXinvGcqGkSc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L0kukp0jqNqp2MUqN7HWN1TR0COl8w2ToWnvNwfdydx8pu/DnI/IIq8b10u3ZEG3w
	 JDlgFQwSSJpNMzPl/Es1sKLeNUkhS16iE8gefPPPEaHJtLyMyfhFQ7Aq871WMtILqa
	 ib0QEoT40q4mlFtyCsyyojBFpmKvXBmYqG5FNTp4dFOR3TLIE+Bqt/uDY+XhLL1uFR
	 289o4eb7fZerHyseFDgxLskK/Nn3P53fp8VqZLx1W8l5Swy0B/QamjiZa5vK8Y/iaN
	 eAv8xAyCWstF3b7tVOiM+nvT7c82LdYvWE+QQDgr3YwHLshIn07y/0CbYuNRyjr9Li
	 lP3sIIZBEeSvA==
Message-ID: <sashiko-outbox-285923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm450: Add initial support for
 Samsung Galaxy A20s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223-a20s-v1-2-95a8f829d0ca@mainlining.org>
References: <20261223-a20s-v1-0-95a8f829d0ca@mainlining.org>
 <20261223-a20s-v1-2-95a8f829d0ca@mainlining.org>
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
Date: Wed, 23 Dec 2026 10:29:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: duplicate gpio_key_default pinctrl node in
  tlmm
- [Low] arm64: dts: qcom: missing pinctrl bias config for sdhc_2 cd
  gpio133
--

commit e9e3801258c186573b86a29f6c630798a4c865ee
Author: Barnab=C3=A1s Cz=C3=A9m=C3=A1n <barnabas.czeman@mainlining.org>

arm64: dts: qcom: sdm450: Add initial support for Samsung Galaxy A20s

This commit adds an initial device tree for the SDM450-based Samsung
Galaxy A20s and adds it to the Qualcomm arm64 dts Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts b/arch/arm6=
4/boot/dts/qcom/sdm450-samsung-a20s.dts
> new file mode 100644
> index 0000000000000..5be32a215327d
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts

[ ... ]

> +&sdhc_2 {
> +	vmmc-supply =3D <&pm8953_l11>;
> +	vqmmc-supply =3D <&pm8953_l12>;
> +
> +	cd-gpios =3D <&tlmm 133 GPIO_ACTIVE_HIGH>;
> +
> +	status =3D "okay";
> +};

[Severity: Low]
Should &sdhc_2 also override pinctrl-0 and pinctrl-1 to configure pull
bias for gpio133?

msm8953.dtsi omits the card-detect pin from &sdhc_2's pinctrl states so
each board can select &sdc2_cd_on or &sdc2_cd_off, and
msm_gpio_direction_input() leaves TLMM pull bias untouched.

Without an explicit pinctrl state, gpio133 relies on bootloader or reset
state and can float or misdetect card insertion if the board lacks an
external pull resistor.

> +
> +&tlmm {
> +	gpio-reserved-ranges =3D <0 4>, <135 4>;
> +
> +	gpio_key_default: gpio-key-default-state {
> +		pins =3D "gpio85";
> +		function =3D "gpio";
> +		drive-strength =3D <2>;
> +		bias-pull-up;
> +	};
> +};

[Severity: Low]
Can gpio_key_default be dropped here?  msm8953.dtsi (included via
sdm450.dtsi) already defines an identical gpio_key_default node under
tlmm, so gpio-keys can reuse &gpio_key_default directly without
duplicating it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-a20s-v1-0-=
95a8f829d0ca@mainlining.org?part=3D2
