Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498251;
	b=EvPHDuyEfOdvOZjNSFOe3go5Bsl70ws5c0RARR1oMP3LWtJN9pPOUFjHmNm6Xt8QAEgb
	 UxkEbzN1Hm7DZNSydj22ZiaobUisUY6motZho1XGjhkXB2WiCWvKMrsjsy59h7Gn/iZHn
	 +GPPkrefTGNWtqZhVZA+dP0UERoNn61E1KyzJOrkdwPb3CKL5tRSdXjeEMQUzOdFMz3e0
	 swiCjW+F/M83/CV27hJ24oQYuFaZYfMCM+Yw6LU74O+wlHhXdCDR2HXARUOCk9ahU17Og
	 52EfsPCiK3sbFvLW3JxH1nLN4kFXhFM4lyUrRB3bHsAk8J+mpZbevUNcRirJRTMQVaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
	b=ieoBO/fc0A8eaJ7yYz7hVvfRt/zEUL/SkXBMHwVq18RNvLTzaV9bWV7JtInUmTAVvM8z
	 8EDv2iX4p+8r7Wi7zyX/VTD5q2YYr3M4ZCvP9TOgahSVPpsrSioSIb7q7e7rRME6eHPQ5
	 oRBvm4LgtxcgZAQI3WQA0np2x7KZ8rUJs89PtTQ1MSND9hokGhWRPIjJE9EAOf+V3Yi3l
	 v5WNPaLFArZ40/8NPu1m3pOCEIUp0LOECBU9KXR6FW6a9GXiPN2OJ8hzRvR3b9DFNVs7m
	 TAWJ8CoyVWM+yC4uSxRzX0ooQcJrpj060D3TyJwoZa51mHyql3BIt5Oe04Sm3zyuaLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzCiYMDH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5D4606A682
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D5D4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MzCiYMDH
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99e156fe905so686087241.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:04:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498249; cv=none;
        d=google.com; s=arc-20260327;
        b=LHIqL8idAGdaBVfz3IEtWljOMYbttIsFOrnSjT9kN8byG2yIxwOlIVFft3aPiNCsHM
         BcKcjUjRZssU4rcwXdC+VRlI3dEIZdw0YC9KRgbbo4GasHA/ODpp4c76ywcavqSI/1GL
         c75lEctD+h8lmhkH56LK8fUbmJ1WN6zcuTY4QZ2Twh7SW5X0wwkdXyI/AxgE2rnTdGJ2
         voT37lkP1iBnPftMUWQDxY64uDL15bDAAT+xKiZ8VWQrpNsm7Uqs5YXfZk9h2QO7If51
         och/ngSqTp4phEfMqJvE2IUbWNFLjOP8qIiUWzBTQDB7cK+E49pYfYKt/Xr0suCV3nQB
         qj6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        fh=83oiYUqPmPkswPRJKgEtMJA2PF6m/SaEn5yPmorls9E=;
        b=eTpdf4GAo9MD8IDYxKqA88sPgf0hIAMfFRdEsXDbCtMkpjNQzFbH1iNza4S5/X43f5
         PDOW+RhkbaeDEzoF+fZIPeQZJxkIQqwjcXaNvXWPgVl9YH3kaNTi/PTEjJ6VavZCGVrz
         QDIBCqzwSR4E6UOcZpti9oP9On+mAwXvV/5E13Uc9NnkWBawqHxEPaxqgcAWnbNarRXN
         V1FXjQxK0fBF2uNLxGXI9p/ut714Q5xJ723AZmjEKXupwbyJdw9Gq1qopq3eCWp2/Cfi
         BghwarjZEk2bHXCE6PuqiA8ITdoeWVzTkizrTuYFw+QPLsGB+KLEafICMWcWpyawdvBg
         TR/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498249; x=1798103049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=MzCiYMDHHAu98czSWGgnHkvsiDNL94fgQTOUNI/qI1U/qHjCu9OeOShJxjkFG8m5f0
         nhwb55JQVIEiy6v8C0y14ceZMzbS9Xn6WjgM1QCUZMajo60/tqRo0ZynndEh4hVxuwSx
         vwMMNL8n4MXFFlTg1qIXwY9hNjzn+ykekrVnODUskB8R2nVCu4woD4ESWJzgK9P2V4Y5
         m1pAP3/DiDzpVjpKxlm2rq+/piPLSwKgGY+BAkfWC0iZOmCjOWsDxQvK45LSkyaH1Xqk
         iQ/KJw1VCAgZFfn1xKCuIwHeC4RbWn9FlIhTaoRzg9qU0WZPye4/Ylx/VWoz17qKUhlH
         g6Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498249; x=1798103049;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BUvdvLLS25UCRnxpqQ6OO7CfWp1WstbIwG2opDydnjw=;
        b=oZICok1EJoi18Vm3qidF4ypqCG4FpIkmBrxF8i8QvzK5xXWsBn3CH9LHVO3UgucICW
         2QI90dRzJzFvUEi/EFs7ynLFulbEZ5ataMDLxdZpLxmOTDbFTUXCJzN2Si/cdfHyMg0H
         PT7/O4crFh6cMKOl2K5d5qRsQDENbWS+bYY8EUjuOYu81NHz7bbUAzC/9dzgpIyBt9xs
         9ClD/TX1OHgXjWU8lRFosw776Rw17yVWW9HITTtUzcnHkUxHtkVEzYeXMUngMbwwArgw
         s69qJk8oMnKy7N8D248vVACcfPA1Q4f20WwQrA21UrlIN5WZ8wbZYuN/4gEXjX7GDj43
         SzUQ==
X-Forwarded-Encrypted: i=1; AL+hErFROrXsadBMRa1PcqAzU7JkVzTRd57G4ooRTVXl0M7rBOTLCFKIoCb5mQ8AJy/PH2glR+inoo/7C0pP@vger.kernel.org
X-Gm-Message-State: AB4q+uFS6dg4oenO9Oc71sFcUMI1Ltaljg0PWB85VBO+ZBRTSBer0nXj
	r3FiAwmUdo+ZRavzuZZl4DUD62eQvFD6Cx+mnkNBmAuKefmL48Y/UaRu+i9owa2kgdgLfEhBEvk
	tVBGYeQ5hKNN4l3FpBofEnksioJ/YXdE=
X-Gm-Gg: AZFdTZcdTFMi66KjJi1B6TYC+GrbSxs3sX7qNUi8LOOODQRF6LgDlzPcmGN8Nk7ib2K
	MNtkdVWI00V6SXsjKuOOjch9KMFBveO4pgDOYqjZX2w/KmrzigiL+Xw2lLQf8RZIVZ5n83NrjNn
	S2bis8AmweqnNoZ+Iim1/OxljC2AA44NSPvFkmli6UWKYHwmd0hizLHlAyEFyJ7+ZUTyjMMm+qy
	IBybIs70+eW7FqsamBxrFspEiWT2z0rpu18vDC1nBJwdoBdz/FpoGlz0W2ldChS71caubb9g3kR
	jdjAfUxTBVCSA3pp6o6VfPQndadiabk4EhAoegLCWGjj6x0OUt1GDky/rSDDBFnB4etBUCnhd7e
	MHxzpeK9fB6ydx2a2J93k0h4CW/7P5p6OlPjpVVvQVgugNIA2onN/ECi+7p8elMZGAyq2tfIsb1
	FkI+IAibHU6huQlGtmRY9fMpBN66gu30J2NyV51rSF5/UegMjWBg+Ah3nl8uGjGOsCrVWN6Ib4I
	WYmixZqB2d6b0h3t5Wl856zOpUruQQnlLqFB41DXtAJT4uRIKHt
X-Received: by 2002:a05:6102:3747:b0:7ba:b5ea:c4b8 with SMTP id
 ada2fe7eead31-7dd6bed8a48mr194683137.1.1797498249219; Thu, 17 Dec 2026
 01:04:09 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
In-Reply-To: <20261217084023.1714215-4-angelo.compagnucci@gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:03:58 -0700
X-Gm-Features: Aa3M54q_tB1UXvTN-tb4cMDQM2OvQG8qEL_VAF00MnD6NYJxOx3YPnvT7mgE5no
Message-ID: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:43=E2=80=AFAM Angelo Compagnucci
<angelo.compagnucci@gmail.com> wrote:
>
> The UARTs of the D1, D1s, T113 and R528 do not implement the CPR
> register, so the FIFO size and the features can't be read from the
> hardware. Add the "allwinner,sun20i-d1-uart" compatible to the six
> UARTs, so 8250_dw can use fixed values. Keep "snps,dw-apb-uart" as the
> fallback.

This seems like it might overlap with what this series of mine does?:
https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b2=
15cfdb@gmail.com/T/

>
> The ARM T113 boards use this dtsi too, through sun8i-t113s.dtsi.
>
> With 8250_dw, these UARTs become 16550A ports with a 64 byte FIFO,
> auto flow control and DMA.
>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
>  arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>
> diff --git a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi b/arch/ris=
cv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> index 13b1e57166040..ab023fd1b26f8 100644
> --- a/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> +++ b/arch/riscv/boot/dts/allwinner/sunxi-d1s-t113.dtsi
> @@ -321,7 +321,7 @@ wdt: watchdog@20500a0 {
>                 };
>
>                 uart0: serial@2500000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -334,7 +334,7 @@ uart0: serial@2500000 {
>                 };
>
>                 uart1: serial@2500400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -347,7 +347,7 @@ uart1: serial@2500400 {
>                 };
>
>                 uart2: serial@2500800 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500800 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -360,7 +360,7 @@ uart2: serial@2500800 {
>                 };
>
>                 uart3: serial@2500c00 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2500c00 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -373,7 +373,7 @@ uart3: serial@2500c00 {
>                 };
>
>                 uart4: serial@2501000 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501000 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> @@ -386,7 +386,7 @@ uart4: serial@2501000 {
>                 };
>
>                 uart5: serial@2501400 {
> -                       compatible =3D "snps,dw-apb-uart";
> +                       compatible =3D "allwinner,sun20i-d1-uart", "snps,=
dw-apb-uart";
>                         reg =3D <0x2501400 0x400>;
>                         reg-io-width =3D <4>;
>                         reg-shift =3D <2>;
> --
> 2.53.0
>
>
