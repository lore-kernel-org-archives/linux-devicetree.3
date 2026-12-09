Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834314;
	b=TQISRDwnf4aW+tKWZJThIxO3bmglaGbIDx9wqr8YXB6n27UfbMDTfE4QoyES6ktOE8mL
	 xm2qNKWxaBdQ/idISAHwnGNpU4BXRrbGCNfyK4fUnf0/U3ENiRGxlM5ZzC3Zs0bOUbYmb
	 XIBdkBMq7GzNaFTd9nSHpaR2JT/iDhnNCMplKi+a3GE2MW7Hf7wtWb9y26/nX4o8Zp6Pf
	 FSH/ZBHlxW9XS4IxNNwZENE5RpcyYcEn1XE+zxvBrsnb7dauWhJt16Ryg+lBd3X4wBGIu
	 IbIXP+F6DJLoqNH/UxrE3gPwjlDU1rwDMOHsRJ4oSl5EnRuVkwYg1dudFf7F7Y3jYQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
	b=MHqpBBdlwzbJPUZN9oxsUX9VhSDp/hjN9/aG8BrAXXC4Flh0rzBHjvJe6pZrqnIHdTL/
	 d7gLJZt3MencPtiHe8WGh5YxcTO0JYA3/CGLNdKWWixKxqBxkW9hgfqLqCHFgBRhZatL1
	 6J3Uq01mBYrF7l+vtoLMdU/bfWoYpPC3v/puYivaz+b6pciSEpHPhhNOUwbGLJ3nBToZA
	 N7c9mKRh4xeAIjBaNmT4IBhWoPEBo7kxv0X7o5eMuj9gyQMnTyuMA+/3aZkAn6KkmtihR
	 EH/qPOcYKR8Q2Vt39zJARu1xCBEB8ucX5dSMYfx2Iyy9rdSerVGrumUs96Uzf5YiC3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezjfCDaZ;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05ED0606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05ED0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ezjfCDaZ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492690dd5daso953165f8f.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796834312; x=1797439112; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
        b=ezjfCDaZGlMecOs6Z9pgwkNI/4H1KJ16rAFV0N4Or6J/aKICGaublUmASOOpA5Aj94
         FhQdoW8YzhFpN5N3iuZsBXdFjB9gpAVRHx1jUYJt/uhd7jGVvAUazB3rY04Z6abD3GSj
         CRnXFlWLNV6yyVTOM3jjn9A+GlQ4AHdRRVqZhKSgufyCuPMBogap/7LcoDoyuG/QsOwc
         QmUye9tAN0jVCAFnooCt9XRKQBOgQXh5IAbZCGyP8AGQTbJZiu1hidyYGa0jtFwCcqpx
         kBqpfs/9QlQ05wFJ6NlHJbqRoOzzRkQiNeXXx1mip5PYkEivrlrjslLyJU0kykG7M5tY
         IKbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834312; x=1797439112;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onRtCbDEvsfaUW8Xldp2sDmwIZP+jbITpE5lf3zyHw0=;
        b=aX064IFVMvfrEIwzchAUdHzQxW1RUE5Y3jp76609/fZ1F4LaYMP/4sy2GGHJqmXVps
         4a5cH+PNtIV2sGrsz219pxlGG1GONt7yf1x9e3IQc/9yKnLQKoyby/tIO718DN3sWtNb
         W4mc0X17hXDlx0GPyM8NMhEvW0DbAPF08Sfkc6W1OzoawHi704Y4HE/QTDGY1rerSgLB
         SPqtU3H1nNKRulB2dV2+Lr8Zc8qvmS6fNcUYVFXEiIL4GeGzJkZRdyUKPYE+8AiMMWHT
         wjy42SQcsaZOfKv8lpY4itWmI9yNHllWZJrJ/L5WcG8g1jvy7XEPK+NhwGZR82twiUfq
         UhKg==
X-Forwarded-Encrypted: i=1; AL+hErGCYsTuYj6uNHDjsTdsjnBQtKWp5fHB5nYLpn7qgGYqwA4Zsi6yIxoCNEcipG2fbXdbCSbbUX+1diNN@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ3yr2e7phdv9oDxxHV3Ax5UgYE+i0L0NMP9yEwuIgLLgYNypB
	1QDAiJWT6LleqajRZHZ2v7lnsXn5g6i2H5xjH+K/PYyt7+jlJ9CjImQO
X-Gm-Gg: AZFdTZeTzQ+kl7Zf0vh+b1m2CDXcHGIscmrJ9DhPSjVy/4urRbrDbUbzgJ6LSAX0UcA
	8pYRUcjDtcxV/WLQh8qHUnoqEG1xf/MWE8CFFzHe/CeDl02OzZ6pTeKVz6VrNXkk3yEuWwV/ujK
	NxmDBy9kHBBPlAbhQYnf9aLIYj1UPawxPq7sLqWKmjj4AaXWNpf/XjMOP/GEcPm+X0dand8Wy6j
	5DFIGiSE/sLdo03WqZETaOYbn400Sd6XzxK9UCszAAVlJ5ztjB20pY7UIac8TkQFLWO99ubg0OO
	f/LdjeHbE/ptzir2lCcaadquHncmSvMJekcr+vrkbXiWnRtFTSaiTsC/0u10ZHvOUrHudnkZ7dP
	insn9wKcYn4Z/mnDw2TJc9vlg2OOp1k3XPtowkmh3ZK8Z0TyTc0UsCk9IgQSi/wW3Mimq3L+qI+
	UpwP5APRw9JCIg3CvVD2fBu0YmCv0FM0FUux4BSgxDpXhy21H1Uepmf0FLT2bBAfiRevFg2wmgt
	kM50VdDEdCkeL7VtBSpf/C30afeDt6eU09cwPdyAOAmSeEaRL2UehaALaRHD89GqdgDlx5ydijY
	WZQVfchBr15DHhgglO4e0hEPWFdqg7Yv2hePT4u+EeL+u1MDVTW1Eb/63DdVAOUaElOZ+BIieHV
	ezhNle8HZuuJakPKm5lSNVsiLqgi9kw1Fr/2ou6bxMmGb5ZjUOHtYLsJv8u6W5lnBmyXfUYVQen
	yRkb6pXlX5ogmH4pf74N1UuHSZr2wZXBJHa6UInUYjz/C8YkQ2pfPdZZ3BOdY/Am5Kx/DLkfEft
	Hpr4Ec9fsj2q02qanf8C6zDfnPrCiLsDCTm6+4ms/0JX4tayb/iFAZOPDQpujaXCA==
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e047fecc57mr4605922f8f.16.1796834312186;
        Wed, 09 Dec 2026 08:38:32 -0800 (PST)
Received: from jernej-laptop.localnet (213-161-4-90.dynamic.telemach.net. [213.161.4.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm7076950f8f.21.2026.12.09.08.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:38:31 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 =?UTF-8?B?T25kxZllag==?= Jirman <megi@xff.cz>,
 =?UTF-8?B?Q2zDqW1lbnQgUMOpcm9u?= <peron.clem@gmail.com>,
 Jagan Teki <jagan@edgeble.ai>
Subject:
 Re: [PATCH 9/9] arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi
 3 and 3 LTS
Date: Wed, 09 Dec 2026 17:38:30 +0100
Message-ID: <CTCXulZcTLutepWLHyLF5Q@gmail.com>
In-Reply-To: <20261204171319.745792-10-wens@kernel.org>
References:
 <20261204171319.745792-1-wens@kernel.org>
 <20261204171319.745792-10-wens@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne petek, 4. december 2026 ob 18:12:59 Srednjeevropski standardni =C4=8Das=
 je Chen-Yu Tsai napisal(a):
> On the Orange Pi One Plus and Lite 2 schematics, AXP805 ALDO3 is only
> connected to an unused DDR4 VCC25-DRAM net (both boards use LPDDR3).
> On the Orange Pi 3 and 3 LTS, ALDO3 is shorted directly to CLDO1 to
> share the 3.3 V I/O rail.
>=20
> Mark aldo3 as unused in sun50i-h6-orangepi.dtsi and define it (3.3 V,
> always-on, named "vcc-3v3-2") in sun50i-h6-orangepi-3.dts and
> sun50i-h6-orangepi-3-lts.dts.
>=20
> Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
> One Plus and Lite 2 drop the unused aldo3 regulator properties, and
> Orange Pi 3 and 3 LTS only change aldo3 regulator-name from vcc25-dram
> to vcc-3v3-2.
>=20
> This patch and commit message were drafted by Antigravity (AI coding
> assistant) based on the board schematics and user direction.
>=20
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

Reviewed-by: Jernej Skrabec <jernej.skrabec@gmail.com>

Best regards,
Jernej

> ---
>  .../boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts      | 9 ++++++++-
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts   | 8 ++++++++
>  arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi    | 7 ++-----
>  3 files changed, 18 insertions(+), 6 deletions(-)
>=20
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts b=
/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> index a571fb1adf89..67fe3adc47dc 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3-lts.dts
> @@ -46,8 +46,15 @@ wifi_pwrseq: wifi-pwrseq {
>  };
> =20
>  &axp805 {
> -	/* ALDO3 is shorted to CLDO1; both inherit regulator-always-on. */
>  	regulators {
> +		/* ALDO3 is shorted to CLDO1. */
> +		reg_aldo3: aldo3 {
> +			regulator-always-on;
> +			regulator-min-microvolt =3D <3300000>;
> +			regulator-max-microvolt =3D <3300000>;
> +			regulator-name =3D "vcc-3v3-2";
> +		};
> +
>  		/* DCDCB is polyphased with DCDCA. */
>  		dcdca {
>  			regulator-min-microvolt =3D <800000>;
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts b/arc=
h/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> index 27bba0455093..435460af174e 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi-3.dts
> @@ -42,6 +42,14 @@ wifi_pwrseq: wifi-pwrseq {
> =20
>  &axp805 {
>  	regulators {
> +		/* ALDO3 is shorted to CLDO1. */
> +		reg_aldo3: aldo3 {
> +			regulator-always-on;
> +			regulator-min-microvolt =3D <3300000>;
> +			regulator-max-microvolt =3D <3300000>;
> +			regulator-name =3D "vcc-3v3-2";
> +		};
> +
>  		/delete-node/ bldo3;
> =20
>  		bldo3 {
> diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch=
/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> index de8f570249d7..668fe0f4fd2c 100644
> --- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
> @@ -167,11 +167,8 @@ reg_aldo2: aldo2 {
>  				regulator-name =3D "vcc-ac200";
>  			};
> =20
> -			reg_aldo3: aldo3 {
> -				regulator-always-on;
> -				regulator-min-microvolt =3D <3300000>;
> -				regulator-max-microvolt =3D <3300000>;
> -				regulator-name =3D "vcc25-dram";
> +			aldo3 {
> +				/* unused */
>  			};
> =20
>  			reg_bldo1: bldo1 {
>=20




