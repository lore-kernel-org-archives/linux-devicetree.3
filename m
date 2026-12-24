Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100037;
	b=uVzYBEaLh7jfgPhX8P0KeFU1K6jHwyYbE9I6bRvAIwGKOICF8qdHW85PvNFg0UfUzBgF
	 KNwdWrw1O6gQDFKmaafjjzDF5WMLd7yKzRu6cd0xMKIzqAwvj79cSgDZ1AqrNcA+kIDfx
	 zgpdyFWifrolqXaee1Pzm/ZCEPm+1ZV6otcySTkJRMLsG7nMjiBxeJVzF9UJat2Q6e2JW
	 68lutxYyJJ48UPRN2N7qpAX7s9tsHV8bIRAmj+UsIN3MTKsDQYWbjEOhF8x77XkTYg0jh
	 1ZRkSBl/raqa/5HSkwzMxTsJsNS3nXF5Ag7ohvYMrAHHevd7ct5U6CvMt2DBZLTDgEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tFJk4uBrsgK42VPoDmyCQ2soO4HKP60s0WcJisz+COQ=;
	b=g/xtKs5OZAY97yQsoJwIxU42QHUhGqjfwZVkZT3ppzfff5kkwaP7/MZL5ZFPhTzFjJbh
	 3FtYIMauohZ5wm1MJB1XsaXZP5WhLwBpJlwn9vxY+LYZ2mGsGpWf7LS/8YZ6je5dA4o0r
	 1Ni8YRQAIrY7QmJ/X1KlTdcRBh9L+FajBJ+bJOvQaaldrdrtUuu9ZVbDUJMXDEHKmUFCI
	 1TQhP35nw88jwbqEkXx65S6GrK/L8P/WJCU58wQMhNDaIHxbT6GZOP25VO5EfYaLlNLmC
	 +DtSZEuqlRO0UH0gD7MZftPx3VeS/Bznp7Fl2m5y8pwJRZEbtwS2UN8SO5ljHM7vR0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNKeTSA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DC8606A31A;
	Thu, 24 Dec 2026 08:13:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNKeTSA5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95D8D1F000D9;
	Thu, 24 Dec 2026 08:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100036;
	bh=tFJk4uBrsgK42VPoDmyCQ2soO4HKP60s0WcJisz+COQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KNKeTSA5iUVCfIbU8TPT69BJZ3FYS3z7cwJbzZotH5VtlCm1Gp3IqMH6sm39/YZ2Q
	 aSKytwwQlDCIqBLgHPCvZiDl17aT3JBZVJArnsmQR1s4XZJbz33gNFdMqBw4jYm4uw
	 i9di9PIfrnAdOl6IWzhvM8+9lfrSaNKn8jS2Iheq5gH6zmMqPzsEJT/pIdnwoTteMA
	 BdRqu8qKpgnM4MJXHF5NeXaY9huVrv/Fnho+cpM4B+IgqLGgz5Qfy5Dfz0FZ/qgGah
	 6jmJvClsEpndWctfSxFoc3uZ2TiMZHNU+5vzoCH1EXkYT/qR+iWO7fHm/8h1AKWGhY
	 Ync11yX+3gUVA==
Message-ID: <sashiko-outbox-287053@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: qcs8550-ayntec-common: Enable macro
 keys
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aaron Kling" <webgeek1234@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qcs8550-ayn-macro-keys-v1-1-675775c75940@gmail.com>
References: <20261224-qcs8550-ayn-macro-keys-v1-1-675775c75940@gmail.com>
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
Date: Thu, 24 Dec 2026 08:13:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: macro keys use KEY_F22/KEY_F23 instead of
  KEY_MACRO1/2
--

commit a9fcd9372c67780d4812a323a0ad7d1e214b813b
Author: Aaron Kling <webgeek1234@gmail.com>

arm64: dts: qcom: qcs8550-ayntec-common: Enable macro keys

This commit adds M1 and M2 macro keys to the common AYN QCS8550
devicetree and deletes them on the Odin 2 Mini and Thor variants.

> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi b/arch/a=
rm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
> index e84a7154c688c..b1978f84d9ead 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-common.dtsi
> @@ -40,9 +40,25 @@ qcom_tzlog: chosen {
>  	gpio_keys: gpio-keys {
>  		compatible =3D "gpio-keys";
> =20
> -		pinctrl-0 =3D <&volume_up_n>;
> +		pinctrl-0 =3D <&volume_up_n>, <&key_m1_n>, <&key_m2_n>;
>  		pinctrl-names =3D "default";
> =20
> +		key-m1 {
> +			label =3D "M1 Key";
> +			debounce-interval =3D <15>;
> +			gpios =3D <&tlmm 57 GPIO_ACTIVE_LOW>;
> +			linux,code =3D <KEY_F22>;
> +			linux,can-disable;
> +		};
> +
> +		key-m2 {
> +			label =3D "M2 Key";
> +			debounce-interval =3D <15>;
> +			gpios =3D <&tlmm 58 GPIO_ACTIVE_LOW>;
> +			linux,code =3D <KEY_F23>;
> +			linux,can-disable;
> +		};
> +

[Severity: Medium]
Should key-m1 and key-m2 use KEY_MACRO1 and KEY_MACRO2 instead of KEY_F22
and KEY_F23?

KEY_F22 and KEY_F23 have established Linux userspace meanings for Touchpad
On and Touchpad Off (as in ite_input_mapping() in drivers/hid/hid-ite.c).
include/uapi/linux/input-event-codes.h defines KEY_MACRO1 and KEY_MACRO2
for user-programmable macro keys without a fixed hardware meaning.

Using KEY_MACRO1 and KEY_MACRO2 avoids colliding with userspace touchpad
bindings and locking in a conflicting evdev ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qcs8550-ay=
n-macro-keys-v1-1-675775c75940@gmail.com?part=3D1
