Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310845;
	b=fX0fgasFK4HRS7st2GSX8yPfSZGuMkPTwy3xM0oliXBwl2QaZAkw/S7IrMeapaXo2MZk
	 GtE4n7V/FoXd3218Ck4544ZuY8TO16oBYaOlpM0/O+ogdrktLWXfszC/FKUQlCypL6f2B
	 RhqieptBhUiTgPCMLR9d7gMgU7T4MccA1ttLvVpZv3MBk3UQHlbo4EUyqFi3XZsZCaPGd
	 VerzkO0ZjM5bAoAQ0vScqwwwU1+A1y9bYp/DiBsc9resNBhnuRB0MIlPo3EmI27DBAkoq
	 SEOHds0hjpPANuaR8qHoK9KcdxS5KhSJcvneVrvfIQ1ULVHjvU5jhM/NNyhgh5EBBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310845;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=;
	b=2QCQqO+0tPYrkIqWdOsDOb9RzV1ieH4W8pinOgYpKfpDEVDsHDm+5C58WGGsnHx9FNJU
	 QOP25hDCfLV+oRe6BvL2S7CMRoj7nMpDMvr0S7B+8eA64U49Z/uRSC5ng/ORyeC5kHlk8
	 y5V+9gKE2SwpjuS5Xfy4Gzs+BwZio1im140BtxCtPxj6BH3FYlaSwESyHDrdFfur83YMX
	 270kDmKitX+RwTUYa0JHcssdI0La7JwErWhOOmtDP6WnnncE7gI8ACdOL0rF0HzFtvwon
	 FbBpdqa8LI7Pz3uEvfwFKa8576XEbA9umkNhoLrzabPFGAMIyVP2N2GNF7kI9uX0w6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuzNxooQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C5C606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuzNxooQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FCE1F00926
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310844;
	bh=XaWA2rlm2RJ5Ed0hp8ls+0jIr4YGHA/qPDPdicAqszE=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=iuzNxooQdMmGxriUM4sRUzrEdfQ+zixM7gx4ciHmyDw7lAsd1oQpyq0HeZkZ8xkOG
	 gCJtTGBSEeUZr77CHBuMyAlYiGqvL9B9uEbyesseQcCEThzw15SfjGSn4j0gW+ObBu
	 RblPkqBgpYt1DwSa2vlRFMmfAUnFAthSsWeJT9XLPQvBOkpKXzxpa4EAX6oZzzFy+Q
	 Io+kfYqDRsWF4iN5WEkWV9hLP3ENdjcl4PmiRFnNsObdQ8yIa414m+IK+08zQy1syj
	 v3IT0AEdZXNY4UEAu0ljHtEaaSmRDc8VikY9PCgm6/0d4OwVzybQWjM5obwaX511wp
	 dctdv8XG5Tj4w==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae6a0ffb55so142840161fa.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:14:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFWT6E3XlsaIP1MjeacqvkuAR84Hs0ekLEEpSPLDJXEdyApmhFvSFO6ocGUHSemxBYOnKH8OqajTf2v@vger.kernel.org
X-Gm-Message-State: APuU4Z9XTK3uHpHQNpuaH4eJHsKC4G6elav+RMUyM3qCohKMg5rk49Yj
	NNDX7cbMyEq5sO2KURDSdmUP52TWvN2bjTNyzZ0SWI3AFG5ZxVDpbnWNhCqJt/IhRB0btITiXqO
	oTEBOPXJDgIEbmMTS2qCisav+oYCIjaY=
X-Received: by 2002:a05:651c:2214:b0:3ac:4854:9701 with SMTP id
 38308e7fff4ca-3ae7f9da09dmr123673631fa.13.1796310843414; Thu, 03 Dec 2026
 07:14:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-4@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 4 Dec 2026 00:13:49 +0900
X-Gmail-Original-Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
X-Gm-Features: Aa3M54qet7BYshPoCHeXQPd0203JW05TY8e3c57X4jfHbztj1QRGp-ZJjgZPosk
Message-ID: <CAGb2v66W29xPZaktoiTCnRoMU1JA0B1L962Z+4zoqjUViY0yHw@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org, 
	Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>, 
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Alexander Sverdlin <alex@sverdlin.org>, 
	Jun Yan <jerrysteve1101@gmail.com>, Lukas Schmid <lukas.schmid@netcube.li>, 
	Cristian Filipescu <filipescu.cristian@gmail.com>, Norman Herms <dockseed@proton.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 5:36=E2=80=AFAM Enzo Adriano
<enzo.adriano.code@gmail.com> wrote:
>
> From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
>
> Add the device tree for the Radxa Cubie A7Z, an Allwinner A733
> board with LPDDR4, a microSD slot and a 40-pin header.
>
> Enable the UART0 console, AXP318W PMIC on R-I2C0, MMC0, RTC and
> green user LED, and describe the board regulators and pin bank supplies.
>
> The device tree is based on Enzo Adriano's Cubie A7S board description
> and has been tested on A7Z v1.11 hardware.
>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> [enzo: use regulator-ps-output to satisfy the DT schema unit-suffix check=
]
> Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
> ---
> Changes since the DT series v5:
> - Bring in the standalone Cubie A7Z v2 patch. Rename the PS supply
>   node to regulator-ps-output because the -ps suffix is matched as
>   a picosecond unit by the DT schema. The regulator properties and
>   connections are unchanged. The hardware report is in the cover.
>
> Link: https://lore.kernel.org/r/20261125131435.33190-1-vinicius.eduardo.p=
edrosa@gmail.com
>
>  arch/arm64/boot/dts/allwinner/Makefile        |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 349 ++++++++++++++++++
>  2 files changed, 350 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.d=
ts
>
> diff --git a/arch/arm64/boot/dts/allwinner/Makefile b/arch/arm64/boot/dts=
/allwinner/Makefile
> index 9d1e740ff19e..62fab1d727d0 100644
> --- a/arch/arm64/boot/dts/allwinner/Makefile
> +++ b/arch/arm64/boot/dts/allwinner/Makefile
> @@ -70,3 +70,4 @@ dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-h728-x96qpro+.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-avaota-a1.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun55i-t527-orangepi-4a.dtb
>  dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7s.dtb
> +dtb-$(CONFIG_ARCH_SUNXI) +=3D sun60i-a733-cubie-a7z.dtb
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts b/ar=
ch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> new file mode 100644
> index 000000000000..049e6b67c23a
> --- /dev/null
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
> @@ -0,0 +1,349 @@

A couple more.

> +&mmc0 {
> +       bus-width =3D <4>;
> +       cap-mmc-highspeed;
> +       cap-sd-highspeed;
> +       /* v1.11 has an external 10k pull-up on PF6, v1.10 does not. */
> +       cd-gpios =3D <&pio 5 6 (GPIO_ACTIVE_HIGH | GPIO_PULL_UP)>;

Add /* PF6 */ comment after this for easy reading.

> +       disable-wp;
> +       vmmc-supply =3D <&reg_swout2>;
> +       status =3D "okay";
> +};

[...]

> +                       reg_bldo4: bldo4 {
> +                               regulator-name =3D "vcc18-codec";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };

This is unused. vcc18-codec leads nowhere. Drop all the properties
andthe label and just keep an empty node here.
> +                       };
> +
> +                       reg_bldo5: bldo5 {
> +                               regulator-name =3D "vcc-pg";
> +                               regulator-min-microvolt =3D <1800000>;
> +                               regulator-max-microvolt =3D <1800000>;
> +                       };
> +
> +                       reg_cldo1: cldo1 {

If there is no reference to it, drop the label. Generally don't add
unused labels.


ChenYu
