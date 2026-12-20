Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762372;
	b=LRe18u+nLjDk2uPQSbTF34hZ7chVKt4sZ56QppHyESjxTEBNzkrdFVejBjk4G3OvxtEH
	 5sg1T2s+rpMKnDcnINkcKZymTR0qoGjhvXmfPgbTPKCtY9zofJqTmDfPc/mI9Ruf+ba4s
	 W06HiURZjnNrd8uaLat61l7L+T6w5ylVvweUeRQlgjghSVYUz9pqqSrIdtDzqoSAmUsCv
	 gH6sVqaCNpe1e48qS70DJp9KrEtdS5U+Jm9FOvu5e5Omv8FgezVLUp8bpX/3KKDothNwl
	 sL1abIBpfcPQBuddysH9p/G1Xna0b+rt0DGH3/f6Bom0BUzSjXvmzXGfHunGGquSU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762372;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XfgN6mc7ilY5bFaswQAj91X2iINvClCNQnGlVAkQ1ss=;
	b=uxJGHC1bcsCamcHgQL8oWGLmf4wVzcvVV/rhFXk1eHLqezfDJjTYiTruL3Gf92g0Ryms
	 15oh899tq4Zwc3xwhH059dLI1l1nk+Ea4hgLfgeDIgOme38E1wMRV5jEgE7q+HNhMZp0W
	 W8k2AXNp6DUbhWgzZMxwcPPVVvZINOEZj9NaEehkElmRsio8BR08FkOrqx+0TUw8wxF2r
	 Lvt0newA2hCM70b/PVrVu1rUcna4VFOnmu/rTlBwyfRSt6PrPvGnPHv443XhVw2IIceG4
	 /fwjM1dDcq4LQ8kHtUwfjubD/rQnUQ9jWwo2zkvMJVMrMaBWdjWV5aBS32eSj0BmesQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBmPlrP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305CB606A32F
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBmPlrP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01411F000E8
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762371;
	bh=XfgN6mc7ilY5bFaswQAj91X2iINvClCNQnGlVAkQ1ss=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=HBmPlrP2zWYWFYr1VrLFscOuuahGlwYVkBDSfOiQU5RjTMi6gbfqycy0cz/Bh9DAW
	 EbPV8ncVSiJ26v5GRw++wtVe1Y+d0m+g6WaedRu06Mv+aNEuOv7hEnu3mu0x37HQx3
	 kmNwOQXL38YUIS8Sp9Jq5KIxB/eNqvugB7x3y630hpRbTiuXF2T8p2tlA4Dp1LA/OD
	 Xn0uhG1KA2TSdufF37ZcxYn42GkpCLUgpRFlLdAOM39wsEQH/pMnxqzITjxhXCZs8+
	 ybHbM4W5OWnxHMg50kvJiupcQ/0Ycvk4xpVsW+doiLtdY9A34hM72aSChiXUNbbGF4
	 +vdlTgpulys6A==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so28447781fa.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 02:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEPb7+d2zLvQAd2Pj7LTUUcj5yjzzvdeRkhjiM8XyirI9LryWlYEVkVaQ/pCI7+pQKGytoJLY+QOqeN@vger.kernel.org
X-Gm-Message-State: AB4q+uESaI12Vl2kmhf7IFC+VTvtiNYIg3E2vdx7wJYF/CndXKHkE3uc
	iDnV3HqZn3TRMBO8VIlYrYRah93yR3JkwRezf7zpYF6tdLgbqA1fC7OoHgo17K+jNagFXe8jgyx
	SqRGMw3aHBLAO7BnaHBNTYkyGgsJKG/A=
X-Received: by 2002:a2e:bc05:0:b0:3b0:2508:20bc with SMTP id
 38308e7fff4ca-3be7261bea4mr7860751fa.15.1797762370141; Sun, 20 Dec 2026
 02:26:10 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130020253.3574516-1-alastair@d-silva.org> <20261130020253.3574516-4-alastair@d-silva.org>
In-Reply-To: <20261130020253.3574516-4-alastair@d-silva.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 18:25:56 +0800
X-Gmail-Original-Message-ID: <CAGb2v67kPe2R6vHJ=-308-o9eWrdLbg4B2zdumVTaySs_6wUkw@mail.gmail.com>
X-Gm-Features: Aa3M54pqbsL5SR5vkWs-pDZiaDuaypjonpuHYhwGuKVumUDyaGIo6Saq0M-KKPE
Message-ID: <CAGb2v67kPe2R6vHJ=-308-o9eWrdLbg4B2zdumVTaySs_6wUkw@mail.gmail.com>
Subject: Re: [PATCH v2 3/4] arm64: dts: allwinner: sun60i-a733: Add Crypto
 Engine node
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	Olivia Mackall <olivia@selenic.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-crypto@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:03=E2=80=AFAM Alastair D'Silva <alastair@d-silva=
.org> wrote:
>
> Add the Crypto Engine v5 node to the Allwinner A733 SoC dtsi.
>
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/=
boot/dts/allwinner/sun60i-a733.dtsi
> index e062b08006da..bb0556ddee76 100644
> --- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> @@ -546,6 +546,18 @@ mmc2: mmc@4022000 {
>                         status =3D "disabled";
>                 };
>
> +               ce: crypto@4603000 {
> +                       compatible =3D "allwinner,sun60i-a733-crypto",
> +                                    "allwinner,sun55i-a523-crypto";
> +                       reg =3D <0x04603000 0x1000>;
> +                       interrupts =3D <GIC_SPI 168 IRQ_TYPE_LEVEL_HIGH 0=
>;
> +                       clocks =3D <&ccu CLK_BUS_CE>, <&ccu CLK_CE>,
> +                                <&ccu CLK_MBUS_CE>, <&hosc>;
> +                       clock-names =3D "bus", "mod", "ram", "trng";
> +                       resets =3D <&ccu RST_BUS_CE>;
> +                       status =3D "disabled";

The crypto engine is internal without any external connections. There is
no reason to have it disabled by default and then enable it per board.

> +               };
> +
>                 r_ccu: clock-controller@7010000 {
>                         compatible =3D "allwinner,sun60i-a733-r-ccu";
>                         reg =3D <0x07010000 0x250>;
> --
> 2.53.0
>
>
