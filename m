Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798129622;
	b=hdeJJuY7xfgHhf8e7R/yHYrA6e++3CxEYOZ+oe3JeTFGNHvNzn1SeJx9fpuHGLaAe1cU
	 8FX3MR2mV/A7hf4/WadzmY4kVellJTzd5SAl6WaUu24T269LMsb3DBbnuAzzsTk4ctPz/
	 fCowE8SkTj2eURslpxUX6ket5T1SfGooqbaDf9Qx9OSSl4kU2zdqIxzYO+Y71QclQ+w5W
	 jguMZ/F1QecIsn2ugDWz+YHWsxtJVX1LWgLVrccwtkjvVtT4Tl5TExqSeCMtr9B/HfSTE
	 t9JqXEftA6DpGJ8sxM5XXyMsdkK+svnmPF+Ofdxz9Hs31p4ZqynkAT8XuE4yb+f1yEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798129622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UQCO6eATfoYLKb9WsDG0aqqbhMdM01ItZ7p5E3Hh2uk=;
	b=WhhMvrdBL13zyYhDMYdojfSgEQ4eXuAb+kc9klfv6XCcpK8goajnBXw/xPaFwSUFyla9
	 EZ+N0HNi+Y2ds+W2vkt5j37g/pJccT10BD09f6Qxslb72Wwo6zjjk2Xd//29MrNhkZvlK
	 EMUmpXaqSCqX+aFKltm/TYtT89tjUtSdQsiJ7FXla8UPQTFcwK6YVzFO/7IE1voX3fbop
	 vK8thKqCdwxCaKR32rAS7G3d6SJAyaDVWGVJKDBPViScFJ2eK8AQcyJEJJevUW5uk9NEB
	 9MAi7WDnjKMcDmZPOvgeB41yhkZrwGMSpZlxB16aD3YARWPVLXGAi0oykojor1TU+kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0dsDq3X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794FE606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k0dsDq3X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0E3F1F000D9;
	Thu, 24 Dec 2026 16:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798129622;
	bh=UQCO6eATfoYLKb9WsDG0aqqbhMdM01ItZ7p5E3Hh2uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k0dsDq3XUlnXG+5SunXdSLqFkSuKK2AvmBpJhFlBENjOWt1nCUt99frHealqg2mt4
	 rL1nw9KUsYo4oLaAEFy5b1QnZxhtN5bQwdEakPeV/bSW6MxogVdDIaZa3E7xDRSx8p
	 FesuNyoGC5AlWCQi86ogHQvwQMR8R11N3RD03CA3irLT/ynjK4WHMOWdwDjMUr1WCp
	 q0ujTfVJBw3rX1JawAxIkdrp8F0MxYmxmrUKx3OQHiOxZ+6LIINX7SoS+Y8mHjxqP2
	 L2WWhlFEeONavGJySGEb2gi5181vZGcuVFiNwcdnMDTvTtGiGv9eCZEAw/JOGXehDC
	 H0Ap1BtnTq5SA==
Message-ID: <sashiko-outbox-287507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] arm64: dts: rockchip: Add speaker amp and HP
 detect on Cool Pi CM5 GenBook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruiqi Liu" <Pnut@vip.qq.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-b4-coolpi-genbook-dts-v2-3-ecb1fac4b5aa@vip.qq.com>
References: <20261225-b4-coolpi-genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com>
 <20261225-b4-coolpi-genbook-dts-v2-3-ecb1fac4b5aa@vip.qq.com>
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
Date: Thu, 24 Dec 2026 16:27:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: use generic node name instead of
  es8316-sound
--

commit 95a37283c39e067add2e3dc2b32a49f7c0bfdf75
Author: Ruiqi Liu <Pnut@vip.qq.com>

arm64: dts: rockchip: Add speaker amp and HP detect on Cool Pi CM5 GenBook

This commit replaces the inherited analog-sound node on the Cool Pi CM5
GenBook with a dedicated simple-audio-card node, adding a GPIO-controlled
speaker amplifier and headphone jack detection.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts b=
/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
> index 66e641d9907d3..dfb53b360cf6a 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3588-coolpi-cm5-genbook.dts
> @@ -16,6 +16,8 @@ / {
>  	model =3D "CoolPi CM5 GenBook";
>  	compatible =3D "coolpi,pi-cm5-genbook", "coolpi,pi-cm5", "rockchip,rk35=
88";
> =20
> +	/delete-node/ analog-sound;
> +
>  	backlight: backlight {
>  		compatible =3D "pwm-backlight";
>  		enable-gpios =3D <&gpio4 RK_PA3 GPIO_ACTIVE_HIGH>;
> @@ -38,6 +40,40 @@ charger: dc-charger {
>  		gpios =3D <&gpio1 RK_PC0 GPIO_ACTIVE_LOW>;
>  	};
> =20
> +	es8316-sound {
> +		compatible =3D "simple-audio-card";

[Severity: Low]
Should es8316-sound use a generic node name such as sound or analog-sound
instead?

Devicetree conventions prefer generic node names rather than embedding a
codec model like es8316, matching other RK3588 boards.  Keeping
/delete-node/ analog-sound while naming the new node analog-sound or
sound still prevents merging inherited audio-graph-card properties.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-b4-coolpi-=
genbook-dts-v2-0-ecb1fac4b5aa@vip.qq.com?part=3D3
