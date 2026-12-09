Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831036;
	b=AHr09YoUE3jCVawZ1pbO6rQXR2/oCn9TRj9yqmVUsGqqoaatT+hfiFJMdcTqYWTizpgU
	 qWAy+wy+I2ixcI3SfFGm/u3ELcdA+DCi9nkwT8DNQViifrgWmtMAM+xV7nZlZ3JSoUfVF
	 DvlNSy/7e+l7O53SgQCITN8S0MPVwBHhOdxucJI/NuPC6x3K/1ywIr9Kv8kEp+UuaXCmg
	 qsFc7oL4eP/jyA1Fj+4AAlYNAnNTzlqdSioax1pmflADWzQvPQh9mE1PdLyoyc+nZs+9A
	 vXCr0UzChlwIZOhBGEx343c0+W1dnmkxvYZwh05AF1YYWZYbcjmAE06ld0WdHV18YSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yTEs9Nm+uRTSQrh8db9tanjb5cpGkY7jjT/AVfVZ2kU=;
	b=XCCqKkP2UQj1sqlDsN8x+ryiLTblg6UDjnS99WQlOWTH4k33dufHocys5UrDdgq9MtCR
	 qjkx6XEg8LCXJszTL3u7SbSncPwz9e7G6eW0dVFsUKxJl4iTv5UVTYhIEn8I4JmleBZ/y
	 ctFPWLFDqFP44hV4YkOb+FzblzFCGbyH/taX5ikNgM1Xiw+aO0YUV2YA0KlSf6H2j6HsZ
	 lw+/yvQvTHSCmy0mHR1qKLUTcxsKbJqZXmBsfWWLEtd/KJahPmks8AbzO2dMvkeCFGZIZ
	 NRho621deqcR3n09mTBkjdwOyttwuujBOzVGK3DDZngi9HaITCGuyDPwjVH/eQGUNsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsVptziK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CC7606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 15:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsVptziK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69D661F00936;
	Wed,  9 Dec 2026 15:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831036;
	bh=yTEs9Nm+uRTSQrh8db9tanjb5cpGkY7jjT/AVfVZ2kU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NsVptziKznpLB1weC19VqcbHGETpMFUxGVO7dFCb+Y9K7pd8VwvksxYQAyLuQfqY+
	 dRdX7Shh0+ajSbn/MmZwD6NQvK7WoHpiefSDeHNQ5r+Dox0Ku/BezDcu0PzXUPYmkm
	 TJJ/Nwk2VHKHW4lf8/nYKLo1raJcpMUCLqZpwz46YZ4yi79ggZ7DU9y4BCNabFuAwZ
	 kwVWii90z5WMMHRopvskjL6dQYRdKP8TPJhAtxOZXz/+LdyCnmmlIA9wJle5mYrN1G
	 veiu5lPG+6Q1mwjpm72p1Rl0Wd+QdgV21rS6or+L12283AfxSHUfIxbv3tfHdrQcQT
	 QJCGhqOUh1qtw==
Message-ID: <sashiko-outbox-259086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] arm64: dts: broadcom: Move RP1 instantiation to
 common dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Robinson" <pbrobinson@gmail.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209153639.727669-3-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
 <20261209153639.727669-3-pbrobinson@gmail.com>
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
Date: Wed, 09 Dec 2026 15:43:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: broadcom: undisclosed RP1 USB and vbus1 move to
  bcm2712-rpi.dtsi
--

commit bedc3ae48e751bb5a25c598b6c7903192893490e
Author: Peter Robinson <pbrobinson@gmail.com>

arm64: dts: broadcom: Move RP1 instantiation to common dtsi

This commit moves the RP1 PCIe2 instantiation and RP1 USB controller
configuration from the Raspberry Pi 5 Model B files into bcm2712-rpi.dtsi,
and moves the RP1 Ethernet MAC assigned clock rates into rp1-common.dtsi.

[ ... ]

> diff --git a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi b/arch/arm64/b=
oot/dts/broadcom/bcm2712-rpi.dtsi
> index c8eda8ebd3280..016c357eb1514 100644
> --- a/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi
> +++ b/arch/arm64/boot/dts/broadcom/bcm2712-rpi.dtsi

[ ... ]

> @@ -101,6 +126,23 @@ &pixelvalve1 {
>  	status =3D "okay";
>  };
> =20
> +&rp1_gpio {
> +	usb_vbus_default_state: usb-vbus-default-state {
> +		function =3D "vbus1";
> +		groups =3D "vbus1";
> +	};
> +};
> +
> +&rp1_usb0 {
> +	pinctrl-0 =3D <&usb_vbus_default_state>;
> +	pinctrl-names =3D "default";
> +	status =3D "okay";
> +};
> +
> +&rp1_usb1 {
> +	status =3D "okay";
> +};

[Severity: Low]
Should usb_vbus_default_state, rp1_usb0, and rp1_usb1 be moved into the
common bcm2712-rpi.dtsi?  The commit message only mentions moving the RP1
PCIe2 instantiation and Ethernet MAC clock rates.

In drivers/pinctrl/pinctrl-rp1.c, the vbus1 group claims multipurpose pins
GPIO42 and GPIO43, and RP1 has several vbus pin groups.  Unlike the SoC usb
node here and the other RP1 peripherals, this enables both controllers and
binds that board-level pinmux in the common file.

Any future BCM2712 board including bcm2712-rpi.dtsi (such as a Compute
Module 5 carrier board) will inherit that configuration unless it overrides
it.  Could these nodes stay in the board files, or be documented in the
commit message if every board sharing bcm2712-rpi.dtsi wires them the same?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209153639.7276=
69-1-pbrobinson@gmail.com?part=3D2
