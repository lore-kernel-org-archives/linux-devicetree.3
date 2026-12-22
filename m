Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797939962;
	b=Rb423qjkERbSLtvKdsPckmsY3ZzuNLNvruIFSW+YDFwEqRLah2iFozMOC9rhKJq/4noK
	 Doh6pTw2mw9TAtop8AbZlfOnDoTJLkNgP4JNyT4u9sySjBQMGDCGbZH3Ke5nqz7Gd6Yvj
	 Gr6eZmIo3fy7HAfRHl1WwPEOUSkk0masRwrAY92wtLQD60KJrtvarnHnmV0RqjlBmsO5A
	 ZzvWpxBcEQCCukMNIzigjSmSW6NuKZsqN3+ony0V4lzSz73UOOrxdrmbZ0FdtjFktaCbB
	 RSd9ZL5NMOYnz759/1Gi/7dIJ7sCKB2++4TgEzDTl+zcBqFanP646s76CqEe03uXe/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
	b=Kvd4zN2F2Mn8udJJEF3dwDEsfUrzSDMix1NwHcj6TwyZHLKCDeFqCpBjK3w2OsTDZWDc
	 ktAdQdUc+ABDl3PorawgBUVbKWhfNUqJif9p3zLuiE2SqAa7a7xNd965mQ8lF1M/cQFag
	 cFXXKZNc0+VkHtBH4RaDUzekPEiQBtK58R8SlnMqCtY3DO9i8eXNQ744On3sGR7bezrTF
	 yYX7XkdMmaI27xZcz/WsDdIkYzDFnUI5oh6SYGbM0VWJ846WO4DQ3kyeYuxSt3LcZggtL
	 7iaNmdSQCBjckaGX/KTXYTAq+B7qEMR2T2IoZ9wc+qUXsGjnO2hMAxmH8f2iMy0eoSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX64fP8V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6D4606A68B
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C6D4606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JX64fP8V
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so233472241.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797939959; cv=none;
        d=google.com; s=arc-20260327;
        b=ZwNlikULKZGHc4H0/DLcj/unApbVTotIv9PcOkzyX4TYxQHm+QHH7nvyl71VvHh2oN
         +F25NMBgYcDXGUueG6jJUmOXF9ziUJ6vfEbzSl3xqpGJKOAH3y1h4L0Jeb4V2P8daLRq
         NpvK9bYFG7BdonvAk6mTQG/UjKoU2QZtxqpb/H6pfIb5o+m1dRja3w5Mmdz7S0FbVLvk
         pzmQkIqlHhrXLZCxonCLG4vwDACZWSHurHrllGuUBSVkWq4d6Kt0pcBEAePegg20uehg
         LUMjog59u8pYnDD6IXlzgauWvKm41JNJnThEFT8Ay4sHKBHcZm/H5RPEnxJb3d94xRKB
         xg9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        fh=h794dd+iQrRA2gbsYspUx0MiJKDZnvKNpwvDgZw/ktg=;
        b=QfuF/XSEgKGKGgl5n84HrMB1DtRXTHbzSHMSZiJnOZ93O1Czi7T0r3ZTPOnu5HqAU8
         J9HpuxLTDGfYP9aWqhI4dQvohdUSBis6IZWpL6JS+xHrvMdJZ43gEelKzKGiTN39KBVK
         NwfT3drhoSQbBH/VXz5K7+tV2t9ooaIrw/+/0WnUzk9i/vZ4E9z02PHJZ5s3RQhLdbBx
         PU5noqVEBulEWqX2yT+Zh4LTlX3qiFhlo5cAqHX/X7jAiVe1bAOCWFjWu/XKGNXs+s4s
         xIzEq1dio2oMmkjIXDN8sSm3bFpcYNBodgMCuI6/gfF00g/CgmqunYB4pNPoqH9nlrB4
         0vOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797939959; x=1798544759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        b=JX64fP8VNCe/MonZfWJ9v6877v8n5uH4o7tyP1zdoqo3PxF9taQsBjNepvcaPDL3P1
         Z6YFHgZzERBINmw7hl9SS8+qJaf4Wzn9XU9RQ5X/VETpVy8QEuf0e7JwdSrKUJUEh60J
         IZWdOhCWz8Rj+Tw1BxsxBA35Qyq8ereRly1F7Cl/jLAMYygaNzbQvldbOwE52JAfknfc
         QDBmzO02sCKtPSlPifde+5GvWdWlZ+vz2LD46byAX4q/FyyySNkp+UUB5DIB8ODT7f3G
         gWxZKVP1soViHGnS1u8agyijAtf6lasPu4FnhAyMngwufW7QWeluCzlkCoBSQ8e7G/i/
         PJtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939959; x=1798544759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAQa/ZbhHJ8i1goWoxzbSFib74jx10EwHTJhmkfyZvg=;
        b=n0rlqPgsFVbAVlHezvcvzvy4E7oXW0O2AstqTcJjumUiBvZDrxGYjzuJFsoP2ZBuVw
         2J0IPXFzPg4ANqZLHbzGcKRYbIy5JiSG5Hu1mauDa7ZeM4wwr47cY+UOUX2u4wM86zV3
         4sk7uMDVKUTLeeecFeMFcndbpB/rUJptEk01lzTOm+Jf+PjuLcIfHkymYFKNg0D46pP+
         t2zXkEYlN8onn2lmlqC+qu3eZ2YN79tOQ8X3Dk5/XpfmoqO3JdumZ2FjBrttwJGrDwUi
         pFSs1hJi6wiznWXrw6rbIDMmOmmyVbLyGOkQfUNPfHcRm935lVH4/+K140MespTZpvdR
         m7aQ==
X-Forwarded-Encrypted: i=1; AL+hErF/hE+z437FAI2tfBk1W9RhnTco+a/U3fxDPAyaFfQR/A1Ojz2rA+OWIJfWaEpU+Fa8M9vW7WMeVuWD@vger.kernel.org
X-Gm-Message-State: AB4q+uGhfxO4gnrB8b6iH6Vim2m4D8bVU55srSiTAHgjFciLKPf45zhu
	oTStIZZ11EpjK4Mk67qX9Ntf8uprAJSGopiIjkxR0zhAruAd28LoDsvSODKWkuFxF7mvFMS1pxJ
	hIKD5LnkbgdrKa5UTTjhRNcawGfqg4fg=
X-Gm-Gg: AZFdTZf3jphDkhIvJ1QGVyGAW6HSI0qmjFbYPyZ1fDxEWiCOaGjeTy4hSga8rToXsUz
	eMOrSnd13Ys28xlEDxt6X1UzTxnvcqSLUMBXzCMKeq0U9V5mNnuLvYIDPBl/OEkDPNyQ14GcDSs
	uImCwn63nLAL4ycR7vsrVgagIYB40iTB+iBnFKRB0EHB5rLjLZyMom2t6oGbyIVSraWNJJcu8dq
	QELojlzTFx3S4+cheF2Z1YrgOcN/hB/GNI9B+eRqRIcev6lkwO7+w9ndN8dPRAGacCz0Ncj0Cvq
	7X1FEU2auS/b8IHxrgFcndEo0qh5SsIJ7Hw1Lma+zH5UEdGi49t5oFdRu+s2ZqxRz9W52i2FK+s
	0tVPFrT/vvrCsKWs4d1m7Za+1Vi2k9cTSPpVivCjja/zMCfIlsRhsiceLiM9Fm5mqD2V08d7P9y
	zR1dW8byc=
X-Received: by 2002:a05:6102:3fa1:b0:7db:320c:8f3a with SMTP id
 ada2fe7eead31-7ddc003d907mr468544137.27.1797939959104; Tue, 22 Dec 2026
 03:45:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-overo-fixes-v1-0-7de627965441@gmail.com>
 <20261221-overo-fixes-v1-1-7de627965441@gmail.com> <20261222094753.57ece96e@kemnade.info>
In-Reply-To: <20261222094753.57ece96e@kemnade.info>
From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
Date: Tue, 22 Dec 2026 04:45:47 -0700
X-Gm-Features: Aa3M54quMg0BWcBmNqPYyr_gGiWrAzWVEpvi8D5sJBX5yFyRGP8sYHoqrfzluy8
Message-ID: <CAKs2nDffpopJnFXzw8-CGsbc7xvNR35rjOV6iTx2gfaaN0Oe3w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ARM: dts: ti: omap: overo: fix polarity of the WiFi
 nReset regulator
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kernel.org>, 
	Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, 
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-omap@vger.kernel.org, 
	devicetree@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 1:49=E2=80=AFAM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
>
> On Mon, 21 Dec 2026 15:41:33 -0700
> Andrey Vyetchnost via B4 Relay <devnull+andrey.vyetchnost.gmail.com@kerne=
l.org> wrote:
>
> > From: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> >
> > The W3CBW003C WiFi module's nReset line (gpio_16) is dscribed as a
> > fixed regulator, used as the vqmmc-supply of mmc2, but without the
> > enable-active-high property. A fixed regulator without it is active
> > low, so when the MMC core enables vqmmc to power up the card, it drives
> > nReset low and holds the module in reset during initialisation:
> >
> >   mmc1: Failed to initialize a non-removable card
> >
> > Enabling the regulator has to release the module from reset, so the
> > line must be driven high. Add enable-active-high, which also matches
> > the GPIO_ACTIVE_HIGH flag already in the gpio property. With it, the
> > SDIO card is detected, libertas_sdio loads its firmware and wlan0
> > comes up.
> >
> > Tested on a Gumstix Overo FE (OMAP3530 ES3.1) on a Tobi with
> > Linux 6.18.67.
> >
> > Fixes: 94647a30124e ("ARM: dts: omap3-overo: Enable WiFi/BT combo")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Andrey Vyetchnost <andrey.vyetchnost@gmail.com>
> > ---
> >  arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi b/arch/arm=
/boot/dts/ti/omap/omap3-overo-base.dtsi
> > index 2793821b2..dde53b9eb 100644
> > --- a/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > +++ b/arch/arm/boot/dts/ti/omap/omap3-overo-base.dtsi
> > @@ -70,6 +70,7 @@ w3cbw003c_wifi_nreset: regulator-w3cbw003c-wifi-nrese=
t {
>
> so why it is a regulator in the first place? If you want to fix anything =
about the reset line,
> you should use mmc-pwrseq-simple.
>
Good point. It has been a regulator since the WiFi/BT support was added
in 2014. v2 replaces it with an mmc-pwrseq-simple node (reset-gpios =3D
<&gpio1 16 GPIO_ACTIVE_LOW>, post-power-on-delay-ms =3D <10>) and drops
the vqmmc-supply of mmc2.
>
> And while you are on it, you might check whether whether you want a
> wakeup irq (some extended-interrupts with &omap3_pmx_core)
>
I tried that: interrupts-extended =3D <&intc 86 &omap3_pmx_core 0x12e>
(sdmmc2_dat1). The wake IRQ is registered, but with the 4-bit bus it
never fires: the SD8686 predates SDIO 3.0 and signals its interrupt on
DAT1 only while the clock runs, so after runtime suspend the controller
misses it and libertas times out ("command 0x0006 timed out"). With
bus-width =3D <1> it does wake and works, but iperf3 drops from about 8.5
to 5.5-6.5 Mbit/s, so I left it out of this series. Locally I keep mmc2
out of runtime suspend instead. Happy to send the 1-bit variant as a
separate patch if you think it is the better default.

Thanks for the review,
Andrey
