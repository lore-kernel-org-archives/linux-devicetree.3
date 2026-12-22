Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922155;
	b=aFdZ76YghZA5VPEDoMbZDWYEItwPSAiuNp81+2kBCgm5f5HPjMzHpwgazBk4EiobJNw+
	 fryH7nC8lhzyIbMZU1RaKcMTudQcFIHUwY/RAfzWTqddc7vYrdtKtLCXGG+nq5Jee+pBD
	 5RF4kIVsCGF01JGsdW6VKBupHj4CpW/DCKclu2ohul0dZP72OvWHQ11PtZ/Ub+LeL9X6l
	 UJnwUbUGgJ/bPV+jxnJjF45fZg6qkdG4B8AHvfl74NVA8Q3RC2LDJz/3LVwe1DEDVGAG4
	 vQ+0VdnySwfriCkKAcTYURqnlzpO8l7ihxG8nCDSh1jgrZ0SSkRa1dbDgQkhbMg53dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922155;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iUAI+qeMStiAlegE+w5FTrHTdFJWEbDP1APmK4+pKCg=;
	b=rceOILYFMkZa4nCeJe1QgDCgc5xfVeIle/uQc5nfTdZlGkF0kP8jA0uCsxE1lL7kadaY
	 hngxB0n4iS/v0T7mf1u3cni2gymvH5lb3q+qvzKqutxZ7wHSp7h/vfyUiwWBj058szMy0
	 U7wgPi/sAsX06X51rlt60Y+BI+xJXzr8ABo3XlbiPhEdrDEyY4Qm49pmwubhGU1JTlSAY
	 aW2IM8LDwHpIUIlgqxIo3PsyJ08h+TgX+Tt52rTZ0BLFGa/7yPVyE2H183ASsHTLIhq3V
	 GzsurV2+36ocR02/pe53G4rKcJ+Vs3zgV6IZkFmMMDJVbFz0NNYSQ/N61133nCg4Vgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnT5F6KW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6950606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnT5F6KW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 805901F000E7
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 06:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922155;
	bh=iUAI+qeMStiAlegE+w5FTrHTdFJWEbDP1APmK4+pKCg=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=PnT5F6KWzm0A8evNdznZqxvjYltAMEhVNbuXoB1yhRMowTJKViMsSYxM0fxkNCBM+
	 qD6hpcKQMA7iO9ho+Qw4pEcJLvR7YTy1Ygyzrd1mZgDjT/Pj0/ueUQxJPLhuYT+IwH
	 /DtGS7u2Z6RmVzM04Qkgn/6dmVTj0calNzfmGGG+a18O5EXBtdHtCMwyA68+tOAecW
	 OZdLRQrYiSxmwBSyuEIIffc0fhHmEmsF88vYMNn9SvM22970FYnPw+Y21W6U1DHfj4
	 MGCIlrMEMUUUL3SEvlaD80Na2zXJtXgErAgZKjJ3DfvV1BSSWhrQoMNVABSgnK6Ipi
	 CzmqEwiS40/6A==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so4520731fa.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:49:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFdF6GziFCbEwpa1HnhhfGWDMzu4CMnOHANjMejG+Pkz3C+LZT4IgxlhLnyT2LQGyF/L1BNbY6CgouG@vger.kernel.org
X-Gm-Message-State: AB4q+uHeR6gfRySMiytl8WsqPi3fhLNrirVEsot6F2tL4kV+we/6ALP+
	kB/Eysa1Ey5Sjj5Uuk2O2g9f2ivDMqHasAQp4JvIH7E31ba5Ynb4Ws49v5fhzquS5GSON/ug7v+
	rh+jypqG1pypzna3KTryUIxzjZZ0UYPU=
X-Received: by 2002:a05:6512:4017:b0:5c5:6d79:7a6 with SMTP id
 2adb3069b0e04-5c5a3cfdcf3mr242218e87.35.1797922153852; Mon, 21 Dec 2026
 22:49:13 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-4-alastair@d-silva.org> <ayjgGTXc-0aznhDa@monoceros>
In-Reply-To: <ayjgGTXc-0aznhDa@monoceros>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 22 Dec 2026 14:49:00 +0800
X-Gmail-Original-Message-ID: <CAGb2v64pxzWX9Rt1HY=9=g35c1H6z8q3o1YD+L3SHcrWoGpYGQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhHT4x862QejXeAOXXX3-cDDz21B2N8ZuwN6DQ1sRSWUmdC4tI6NiOSc0
Message-ID: <CAGb2v64pxzWX9Rt1HY=9=g35c1H6z8q3o1YD+L3SHcrWoGpYGQ@mail.gmail.com>
Subject: Re: [PATCH 3/4] pmdomain: sunxi: Add Allwinner A733 MSI-Lite power
 domain driver
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: "Alastair D'Silva" <alastair@d-silva.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Junhui Liu <junhui.liu@pigmoral.tech>, 
	Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, 
	linux-clk@vger.kernel.org, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 4:20=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
>
> Hello,
>
> On Mon, Dec 21, 2026 at 09:29:36AM +1100, Alastair D'Silva wrote:
> > +#include <linux/mod_devicetable.h>
> > +[...]
> > +#include <linux/platform_device.h>
>
> Please don't include <linux/mod_devicetable.h> as that introduces many
> definitions (and thus build dependencies) that you don't need in this
> driver. <linux/platform_device.h> already provides of_device_id, so you
> can just drop <linux/mod_devicetable.h>.
>
> > [...]
> > +static const struct of_device_id sun60i_msi_lite_of_match[] =3D {
> > +     { .compatible =3D "allwinner,sun60i-a733-msi-lite" },
> > +     {}
>
> Most of these structs use { } instead of {}.
>
> > +};
> > +
> > +static struct platform_driver sun60i_msi_lite_driver =3D {
> > +     .probe =3D sun60i_msi_lite_probe,
> > +     .driver =3D {
> > +             .name =3D "sun60i-msi-lite",
> > +             .of_match_table =3D sun60i_msi_lite_of_match,
> > +             /* Power domains cannot be removed if in use. */
>
> Is that something that the subsystem should enforce without every driver
> having to set this flag? Is this a good enough excuse not to have a
> .remove() callback?

I imagine many of the critical subsystems could have this set by default.
clk, pinctrl, reset, pmdomain, regulators, anything that hands out a
reference to a critical resource.


ChenYu

> > +             .suppress_bind_attrs =3D true,
> > +     },
> > +};
> > +builtin_platform_driver(sun60i_msi_lite_driver);
