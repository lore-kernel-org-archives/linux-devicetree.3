Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195793;
	b=qMy3X4ieV8Bgz7io5kMDJvLBieS52OZhusifOeyFeCeEa69z0nDkV6c+P3lB+KidhW6u
	 vDgRQRUu0BZ32DtWgW/70cP96hsMPLjDyLT5RCVwQXrhkQGx3St3yxlTqzdPjmg+oswlF
	 Qwbmbd+qwKYtk0NT/jgFZGm98hgZitNtYGozzkqgt/kT/dye1QJimtmdkiPGbyhTUU0Aj
	 sFT8RLzfxlYbk/mxmnVnQRw/ribOww+P9YnmqQXlhczODO7P2QiAGrjEhHVNx5nNeWDph
	 K5cpVTDRPgdMkMJJ+2qp/uRWAOpvpDD0eMNRiatLQaxXoYnu4u7/fm91im+eAPN8GQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UVsm2WEtOuNpi1/S4cvnb5D7lB213ynicm+X5K6OvMQ=;
	b=UcKbN80Jp9zVyOwjKHiL5mv8jRWSIyEikNjjZtRTOwX8UL/RSuG3CzGQoNf559hWXnMU
	 uhtHg9sau0keYhhWm01TYJJvIqeE6U0TZeYj3TfK5x+JX/KeaYVvydpXkaWW5TJeNpETM
	 7VHOy/4YTFeGbW+rxahur30mK3IDQYyzoS3cPWGUj33DKBz+iW/TDAkbNuPmVKh7k++QG
	 8Y0PQ6kwrgIEFY6cg5H6Q0omDdbfIa6cdh+7nzZgkjhha3S7szL1lpzaIUw9jp9DbHhQ4
	 EQ/LOx0aNp36sVvea/PNVY7aXag5+Ukf4iVhwWbKLdg59nIYjVsOgf6xdgiAZ8uAkHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ooxpp/RH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B631606A6A6
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 07:16:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ooxpp/RH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7F71F00897;
	Wed,  2 Dec 2026 07:16:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796195793;
	bh=UVsm2WEtOuNpi1/S4cvnb5D7lB213ynicm+X5K6OvMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ooxpp/RHHV6BMIcUbxsaTU4jT0Rmi62LKFJbdRJgNp4y5Jjd4sLLQWreol/hKml77
	 PajfHuEuRGkVFRGu69xCEHnGFq99P14+ZEo3sJD9s86UL/n7CESqqQQvsGNz0duhet
	 lrmwE9TdpAvo8s/kmIWa8EkWTErnsf9Yzh7azUUbk8yYUxtpjPDIPtN9a1PvLXFtEY
	 TEcZcM9OqLnR+KQ+eemNUVinVeOxkQgZAkF8ZrIne8wwSS9cPwuT8KJKQdC+XzaEzp
	 ETm/g7Dy/RuxGEUl04jmuM/HO7VNHgNUdJDNmLMuNlRMe4L26Q3FI9HVdD1aUIUUfw
	 lKflY/NukXBkw==
Message-ID: <sashiko-outbox-245044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/18] ARM: dts: microchip: sama7d65: Add ADC node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Varshini Rajendran" <varshini.rajendran@microchip.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261202070458.87970-14-varshini.rajendran@microchip.com>
References: <20261202070458.87970-1-varshini.rajendran@microchip.com>
 <20261202070458.87970-14-varshini.rajendran@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 07:16:32 +0000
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
- [Low] ARM: dts: microchip: sama7d65: deprecated
  fixed-regulator-vddout25 node name
--

commit 6b30d13d338b63661794c7a6b5febb0f40d16520
Author: Varshini Rajendran <varshini.rajendran@microchip.com>

ARM: dts: microchip: sama7d65: Add ADC node

This commit adds the ADC controller node and the vddout25 2.5V reference
voltage fixed regulator node for the SAMA7D65 SoC.

> diff --git a/arch/arm/boot/dts/microchip/sama7d65.dtsi b/arch/arm/boot/dt=
s/microchip/sama7d65.dtsi
> index dfac17e34e651..c35f27615bc49 100644
> --- a/arch/arm/boot/dts/microchip/sama7d65.dtsi
> +++ b/arch/arm/boot/dts/microchip/sama7d65.dtsi
[ ... ]
> @@ -95,6 +96,15 @@ slow_xtal: clock-slowxtal {
>  		};
>  	};
> =20
> +	vddout25: fixed-regulator-vddout25 {
> +		compatible =3D "regulator-fixed";
> +		regulator-name =3D "VDDOUT25";
> +		regulator-min-microvolt =3D <2500000>;
> +		regulator-max-microvolt =3D <2500000>;
> +		regulator-boot-on;
> +		status =3D "disabled";
> +	};

[Severity: Low]
Should vddout25 use a generic regulator node name such as regulator-2v5 or
regulator-vddout25 instead of fixed-regulator-vddout25?
Documentation/devicetree/bindings/regulator/fixed-regulator.yaml expects
node names matching ^regulator(-[0-9]+v[0-9]+|-[0-9a-z-]+)?$ and marks
other node names as deprecated.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202070458.8797=
0-1-varshini.rajendran@microchip.com?part=3D13
