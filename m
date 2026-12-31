Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798723246;
	b=CH0tvUrKkH3cAoic1RxjRkb9JtT8G4Q9hsXTNEx3vpXI8R95O6rVnUTnhfrTJoh3ROEt
	 JsN2Fxy8M4UBRniAVQZrGa5+Cg2/UcPjP3ueB0LkqF2OmwyK+6mYpuIixjWn/lrnkF/57
	 Pne9RKjNPYA46vXYKKfYTdRybrMXv3H1tzOYp914eWzzG5uIjvF5LgDFTJXQC9GvhiQrX
	 /MhM3b7e+QARMYInkToNtY13gC6f9/H79PySjYHbrtgYOMSBDUYZQjvbirrUvGb6UlMgP
	 KNB/sxq+3KobAnuZM6DRWORXPiZBhexmDN6JcvnbtAaSOlpNi5dt+t5hV11iu2THhIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
	b=LpcE3Y0JlptycrRaI4jZRI0Fbs8RF5VHSQ6KEuoO7WVsXGdiqQqWwaowucBWYRYvixdZ
	 TDNY1i22xpZZLoLQnXhVfuL9qpT9gWrPhQKy9bnEFTwqxjkpYx3oWzE0XKVC5dojwVDTU
	 uxcUJPPVloAHeyk8gT9U1nTiUJstAnSS69RTC9d/ZRAdd9Ka2wX9wSnVQ5HPs3B9cbuok
	 msOsPH/8yJ07R1+kWDxup1G+68PJph5zDYoQrgV+EW4bK/r3c3Hqjx+/asGnwU1tvR/wh
	 FlPpOzUqZHONGODOovM6O1arzmb3uuqr6TrRV9wltlGCY+2BEsHM6z/TEbQnrpX4AWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMGJeh08;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEF0606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 13:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zMGJeh08
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b0361b7cfso766591885a.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 05:20:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798723245; cv=none;
        d=google.com; s=arc-20260327;
        b=Frs4RRDihRYcnFK/LYFGaHE0IQAd4sU5J2SYsRygCL0TqqgRMdiidC0vPw2XeTs5IL
         pvSeGOiWxExMk0lW2Bh4ZeOZm1ZpygAkIU1o2WAf03wG8twWzA/5WEX8+/JUfmAbYXiM
         ZZhz7CF1IvNXA4M16T0EF5i674oc7grSWc+n4j5WSIYEt/CTtUm1qa9TEV7sTzrYK+XY
         2fd9Uhq66EK8u0+Yje4fknEiNDobjkubYkqUX/dD+pRB87IAZlcr3KbMF9iDvHu79CCo
         i21gbtV8M+sFAptZtTcc93NGnedeKMpIUtqVZo0zljE8qxPTllAKLnphD6dp0GUzrlwe
         Vzhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        fh=iSrx/LI/aX1cRJarEc1AUBJwWFUPJdoYwcd1uSjFj7Q=;
        b=Ld5/iR34GPUsyl3MSObnhh9XqlU+Mjhv9GcmTM8H0lK2NWMXGLpM6fYcJS54lmQeuc
         2RE/SFqEyqEuAVemsxRc89z9ZMrTAgLjlAMDYAtaBAvXcZuf+V7xIGQjFdwOmzXsBtTr
         p36HHTIRUlXUQOeLvhVJJ/UUZXsO9uZjDj6cNZnl0kqkSMVLqPjNt1ioQ8hM2q4cw1+b
         /RQ1R0J2KNNyMXfrElHCKou0c20nmhE1ltJVP2+tF1l5gvyY49CL8U/RDu/J1oB2TYcZ
         1X+LtrcMZD6pnqYO7HBNsZ4Q3GXbsKpXveBQzYRAViMMK+GZwvlpLra/DRQ4xl2E9qxw
         galA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723245; x=1799328045; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        b=zMGJeh08EpQRqcfkWbzNfS6UgspQGNkr8VT6BA9YzZJgHx7wnW7dvmIjGobucnrv/K
         1SViS9wsjQ2x0NxAUUrN0BzjnCOUa7WJgWnJp2HeExhdQLqMAKteBfljY9kR5oNis5XB
         i7De8VniZOyTkOwf8xZ5cQvXBvNvC95VYs6/q28ZPgKX2BEmOj56TE3AoyU4QN+vokno
         UV7Hmr0q+HDSuC5H4/PTniqQ3nqQu4TjGuLeCGyrYktqFuVzjufICbIBuOXVuEKhjdVs
         tM2xRuQ9NHyfNcACbv916QUvUA3qcXh6oSzMmrSO0UjmswTm7bUTIOsjHt9dgEK3R2GR
         LbRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723245; x=1799328045;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qpmR3H8i1c1Y1Lp6XFMTiWkp8qWHswvSifqf85TozD0=;
        b=tqMYQdYwJ3yXlyVaKqyQJbV7ypatT2TShK9cYF5fPkBHHEokBLjFjvOBGtDAF+5njB
         PzBcM1huI2GqSNqjsIPZ4L2EwrlJXpHN66jZI0elJ2ckZadsSjW+2P3bK4bLVOjnpVu6
         WUKx6Zl352wdRmIfhvcetxlDnmPhwJdrckpohesGpbl2A1LD1AozdmZhR90n+RiwE7wp
         y4sZjDUx773HTdQMn8q1GiK97msn7J9uKdZ7MJf7Y2KSuaDuYMcuj+EAfV9q9aJp50la
         B1Hr4Qb8TFgqY7+7QovXrSDwi6SeaK2YFpcdem7PCmoj5GYOduN7vIuUD+6EyMKhyJXt
         ikPA==
X-Forwarded-Encrypted: i=1; AL+hErFmoXKJiIvFmQVKIiS74gKqWEP3pTGwpN4wCkhBYvRJNsx4Odt/GPTenQf0TztYVEA2Jz/eLJACj+Co@vger.kernel.org
X-Gm-Message-State: AB4q+uE329ngaTqhIy/5Us62ZHWOKYgVScirqK9AbDor6XOBWiLgZGnd
	7oT5mSVuQ8KhKrr9re4exgQZbpLya3EU3pn6MhwoQkNuHrK88HaB51jnIuICdR/m3mJQQqc2W4Z
	w1DaE5wb99d5TDFPIl7bvgjgYbaDiQ3g=
X-Gm-Gg: AZFdTZfXmzeKzIG5hcqXPG5AUBLYaNdY8NiuEeh1P560Qakn/HTJ/Zb13ox7Y2vlzpq
	/1KLMCgLlwskGA8XiWEyxy1SCgIopb0erBAu0tYUjDzhx+A/28jwhTgkfH4qBO2J4N3kjfBrbby
	q0MB26JG+IarGDilnyQanueJmVK6YIGwacFnuER8qCNZJqzC1d3QFAyPKMV/2cMotqFcufoWAP0
	INUo8v8+fK6smgvk3X42clrQfIrLy+ObR4RHum7hW6A4YvAdU35ClqHD7G54HFstwWhg3WOm642
	T17YiisgNK6FTDtkZFTScuFkLS9ePkdJqmbU33nvwMIlS33PPK095jo47yLySGvD0PnkXXF/7t7
	jdf8GfOD6j8FUF5VEXKjVKU2pqLoToxxyHriosObLk1ZbQ/VuMRSDj9ze9fpMXLc+vdKhmunMH1
	cDyxg2sPcB4qrBqoaqzrdQXWym0z3uou+pzV539d22QWVqIxkk43bV7Xz3okbmQnj1NLmJ+qLx
X-Received: by 2002:ac8:5f4d:0:b0:560:21ec:18f4 with SMTP id
 d75a77b69052e-5608f524bddmr463835181cf.57.1798723245201; Thu, 31 Dec 2026
 05:20:45 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231031457.56-1-carsonwhite060@gmail.com> <20261231122428.697126dd@jic23-hlaptop>
In-Reply-To: <20261231122428.697126dd@jic23-hlaptop>
From: Carson White <carsonwhite060@gmail.com>
Date: Thu, 31 Dec 2026 22:20:33 +0900
X-Gm-Features: Aa3M54pPzoQfOoca5Wwo3Mv_jNCxdsX2vBtcu-CY15397P6RsXe65x0ANOo2T_g
Message-ID: <CAMrKeeGofNgistm-QXtPBEhigW2LwZ-RKMo9G4r9zK4rHb4UfQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for the
 Galaxy Tab 2 ALS
To: Jonathan Cameron <jic23@kernel.org>
Cc: andreas@kemnade.info, khilman@baylibre.com, aaro.koskinen@iki.fi, 
	andy@kernel.org, bavishimithil@gmail.com, conor+dt@kernel.org, 
	devicetree@vger.kernel.org, dlechner@baylibre.com, krzk+dt@kernel.org, 
	linux-iio@vger.kernel.org, linux-omap@vger.kernel.org, nuno.sa@analog.com, 
	robh@kernel.org, rogerq@kernel.org, tony@atomide.com
Content-Type: text/plain; charset="UTF-8"

Hi Jonathan and Andreas,

> I'm curious to how the old route gave anything at all. Would have
> expected an error return.

You're right. I read the ADC directly with iio_read_channel_raw()
before setting up the shunt. With a simulated ADC code of 2048 and
zero trim, that read returned 2048. rescale_configure_channel() then
returned -EINVAL as expected. The old path never produced a lux
reading. Sorry for the ambiguity in the cover letter.

> Is there any temperature specific
> circuitry or is the assumption that it is wired to an external temperature
> sensor?

By "dual use" I meant the external wiring. The TWL6032 calibration
table describes input 4 as external temperature / general purpose.
It uses the same trim as input 5 and the driver does no conversion
to degrees. TI's public block diagram [1] shows GPADC_IN4, but I
don't have the full data sheet (SWCS057) to check for a bias circuit.

The only in-tree TWL6032 input 4 consumer I found was the ALS shunt
in omap4-samsung-espresso-common.dtsi. I agree that a board using an
external thermistor should describe that separately in DT.

I tried changing just the TWL6032 channel 4 entry to IIO_VOLTAGE
with IIO_CHAN_INFO_PROCESSED. Changing the type alone would still
leave the shunt without a scale, offset or processed value. With
selector 4 unchanged, the shunt configured successfully in QEMU on
x86_64 and the same code gave 624 mV, 26 mA and 398 lux. I haven't
tested this on a tablet.

I'd drop selector 15 and the binding and DTS changes. My remaining
concern is that this would replace in_temp4_raw with
in_voltage4_input. Does anyone know of userspace relying on the old
attribute?

[1] https://www.ti.com/lit/ds/symlink/twl6032.pdf#page=3

Thanks,
Carson White


On Thu, 31 Dec 2026 12:24:28 +0000, Jonathan Cameron <jic23@kernel.org> wrote:
> On Thu, 31 Dec 2026 12:14:53 +0900
> Carson White <carsonwhite060@gmail.com> wrote:
>
> > The Galaxy Tab 2 7.0 and 10.1 connect GP2AP002 ALSOUT to TWL6032
> > input 4 through a 24 ohm shunt. The channel selected by the current
> > DT exposes only raw temperature codes. The shunt needs either a
> > processed value or a raw value with scale or offset information.
> > rescale_configure_channel() therefore returns -EINVAL.
> >
> > I would appreciate feedback on how to represent the dual use of
> > input 4. This RFC appends logical selector 15 for calibrated voltage
> > while keeping selector 4 and in_temp4_raw intact. Both select the
> > same physical input. Is this preferable to describing the pin mode
> > in the firmware?
>
> In what senses is is dual use? Is there any temperature specific
> circuitry or is the assumption that it is wired to an external temperature
> sensor?
>
> If it's an external temperature sensor that should be defined for
> other dt and the channel should always be voltage.
>
> So my immediate assumption would be this is a simple bug and we should
> just change the channel type, but perhaps I'm missing something.
>
>
>
>
>
> >
> > Patch 1 documents the selector, patch 2 adds it to the ADC driver
> > and patch 3 switches the two tablets. Please take the driver before
> > the DTS change. Old firmware retains the original raw-only route.
> > An old driver cannot resolve the new selector.
> >
> > I have no tablet for hardware testing. I traced the firmware and
> > driver paths with Coevon. In a separate QEMU test on x86_64 and
> > i386 I used the actual ADC conversion, rescale and lux routines,
> > with simulated register reads, trim data and completion. The new
> > route converted code 2048 to 624 mV, 26 mA and 398 lux. The old
> > raw reading remained 2048. These are software test values.
> I'm curious to how the old route gave anything at all. Would have
> expected an error return.
>
> Ah well, mysterious.
>
> Jonathan
>
> >
> > Both board trees compiled. The binding passed dt-doc-validate and
> > the two DTBs passed the targeted dt-validate check. Codex assisted
> > with the changes, harness, test runs and patch descriptions.
> >
> > Carson White (3):
> >   dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
> >   iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
> >   ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
> >
> > base-commit: a999f037d999464714494a93d3c784a0b8014c43
> >
