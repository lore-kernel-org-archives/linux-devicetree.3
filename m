Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760777;
	b=pYzp5IcMyZWavO6UkUwcSQXQhtnWgB+wH3/ZuFquwXe3u/qGhQZDF18Y0p3CNiiCEJe6
	 scyQf5p/20KTYcD4Ror//kW21z9iRwCY0RY1FqkffiREKZHJEVEL7R+ELXBIl4CE4CtWK
	 hVfqdThw1GbXnJzoONhZYUwVdUSWb0DHYuYtjSge2RgZUiNWPPlxq4/fqyecCyVrOHlk1
	 YlyhxVzUqebQM0BZGphWw1ECLqYySZEKp4Zlvtmvir1JugQCylyNcI0J+ef+Z1mphyWXw
	 dwqeFr5tYg/xajAKLEg/87ySF8PVL1RSa/eH5VXNGkDVUnduCnGrxQUhwb/FHay17uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760777;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EdQ6T+rlDmSPsqxDfZYd0+WrxluH4z+JlHt+edqPjRA=;
	b=bx66Xc8yCCSwg98qMO9xs0Pq9/ACko9wgSnN4o5l6Lq36mZk5hYQZEz+7a2sOelCK+tJ
	 tkNV5KgwKvIRILR3e343MXKj/Bj1Fzex3y88vtP46B+KI4w2ZuAPQVKDowz2iPBnX1+Pa
	 3NOJcdbpsLUik5jb6XXDFV5E3fl+w5s3xAilE7EkfeV8gpMwBOI3/ZHncu27AJSHqaHbO
	 vQT/hCcQtoCpOYgVcw5I4GFy1w1UyRZUUemJCtRA/MqG2aLMfGxrojhpgArKfZn7vlwyH
	 ISfL3NxCPxyPWq5Xhses1pQB49HnwKvef5jXEkcJ4yhTqOPfH3R0qXBFk/dxYT/Ng8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpzM0AXR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDBB606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 09:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpzM0AXR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A519A1F000DD
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 09:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797760777;
	bh=EdQ6T+rlDmSPsqxDfZYd0+WrxluH4z+JlHt+edqPjRA=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=FpzM0AXR+3/a1QX0SvEuCsrcIpuzrVQ3+hfh8/xEpqM7s9ENq2GMN1hJhDx5uMACA
	 i0aS6UgBWudy3m+2WWabtih07fnMKsn7bdquCLUGl23BNrS/mt5rTq4L+lD6SoM3O/
	 WOjSqnzswWDeTNX6I80K2uAoYHCCYidlVRaTxlTwb+qFgR32oVPY8VaaKC89n8GqrP
	 wpXhjfPJhai+uiAzYsL46z3t96MBH+pMVjzPDzTADF1zymPbaNHzgWObXc3RWTkIA6
	 kl6qHCudD6owWUUg/2kqeK2MmAecYMri+j1qGFn0Mu1VAN6l/bIggi/r8gGhQHEA9p
	 g7UIrIMmrOuNw==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b008db1662so22858351fa.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 01:59:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFS7Z8sN+XPRG93hdQgcq0aV5OeoEvp6GPV0qU/5Jb8sgXwEkf5fqmy6ItCphMjQ168heUv0Kk2VEku@vger.kernel.org
X-Gm-Message-State: AB4q+uFppgPbfJ6pmG6s+FyqFi9ob7T4C9+FEZvrJi1vMjNhWOTZO2Oq
	kvvz5y8809RLIQxoNIMDAylQw2jDWz4Tpq0k43xVzmFGjgTnLq2eXEo7Y8UgRFnryDueWGGrrjJ
	47uZ/6j8z3vhJVRp27OgghqDChvPd6bU=
X-Received: by 2002:a2e:bcc3:0:b0:3b0:2d53:bf96 with SMTP id
 38308e7fff4ca-3be71d1eab4mr7837031fa.4.1797760776036; Sun, 20 Dec 2026
 01:59:36 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
 <20261217-a733-dma-spi-v1-3-6c4db198b44e@baylibre.com> <sashiko-outbox-276156@kernel.org>
In-Reply-To: <sashiko-outbox-276156@kernel.org>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Sun, 20 Dec 2026 17:59:23 +0800
X-Gmail-Original-Message-ID: <CAGb2v66PMhuQTu9_Ya+LKE1C_yMtD3GHxaPY0s7icHRmxRdnJg@mail.gmail.com>
X-Gm-Features: Aa3M54qfLl3Asi5liJoB4UOhEmDk6MjSfHp5rmophWo97UqCw3MVEW-Sk4ucmNw
Message-ID: <CAGb2v66PMhuQTu9_Ya+LKE1C_yMtD3GHxaPY0s7icHRmxRdnJg@mail.gmail.com>
Subject: Re: [PATCH 3/3] arm64: dts: allwinner: cubie a7a: add SPI-NOR support
To: sashiko-reviews@lists.linux.dev
Cc: Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 4:19=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: allwinner: deprecated #address-cells/#size-cells in
>   flash@0
> --
>
> commit 9bbc657612d5309e4e2f3c94047ddfa6122f4817
> Author: Jerome Brunet <jbrunet@baylibre.com>
>
> arm64: dts: allwinner: cubie a7a: add SPI-NOR support
>
> This commit enables spi0 and describes the connected SPI-NOR flash on the
> Radxa Cubie A7A board.
>
> > diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts b/=
arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> > index d3f2709d6de23..4584146f313ed 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> > +++ b/arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
> > @@ -372,6 +372,21 @@ &rtc {
> >       clock-names =3D "bus", "hosc", "ahb", "ext-osc32k";
> >  };
> >
> > +&spi0 {
> > +     pinctrl-names =3D "default";
> > +     pinctrl-0 =3D <&spi0_pins>, <&spi0_cs0_pins>;
> > +     status =3D "okay";
> > +
> > +     flash@0 {
> > +             #address-cells =3D <1>;
> > +             #size-cells =3D <1>;
> > +             compatible =3D "jedec,spi-nor";
> > +             reg =3D <0>;
> > +             spi-max-frequency =3D <40000000>;
> > +             vcc-supply =3D <&reg_cldo5>;
> > +     };
>
> [Severity: Low]
> Can #address-cells and #size-cells be dropped from flash@0?

I'll drop both when applying.

> Documentation/devicetree/bindings/mtd/mtd.yaml (referenced by
> jedec,spi-nor.yaml) marks both properties as deprecated on MTD flash
> nodes, and flash@0 defines no child nodes anyway.  Keeping them triggers
> warnings under dtc/dtbs_check.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-a733-dma=
-spi-v1-0-6c4db198b44e@baylibre.com?part=3D3
>
