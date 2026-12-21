Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845604;
	b=2ElNNZNZeaGVgzol6mhvFyzorweWr1spWPEABegvxxrGQVYfEhXW/hbU57qtG98IbXWH
	 gYIAGlvr60nSNIHFk7Y3jMPR9l3u11Xq2u1UqoQ+Bk7+3R7t5K+aMIvxCcBsXFHv2T/ec
	 V3oX96wpxIP25LQRpiPMxnlVYOhsJGvckkXQOpKCSux1Qq1T0/TPRF32xftav7sdl+IjJ
	 v1s4BokPEeutozdfI2ks/lbvfkScCXc7kYIts2YjCHWRC0vhGj438mTDj/0MSls84d3xk
	 4DetKj8nqNbgGFJ2LbdWHa9YGs3jwC3OGf+JU0zyCGKevyrr5gShXQ4L2fbfuGMV8ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
	b=oK0Xio0X6pxlosD5yw9FZhcw/PS75sZMpHt9wefnZeux/gDjOONHH5k5TdPXhaNgGUxU
	 TTHCbzZmLYhUp/XqACdi3e85dWKy+YQib1O0muzlZ3oIvGNwiM5/tAWHp4z3F7up812Zk
	 SjhfmTMYgPBc+9FbCipw0nRLCIfOYez+DxvgOgym7biP+tWc6lfATP91N7OffjXjKYR97
	 lrXNvjlxlOrre0C/TALNEoUFoGiei49LgU0lC7cIRohCFxDvVVt+o5wpLJ/Jl/n9Q14l8
	 1ryJUY9h+gyhYm6pddYpZheQDMZ7QHikRdvIGpPGjrVu4TU0mO+qB5pkrwB8vLL0cwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iLgNVbV/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1F0606A33D
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1F0606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLgNVbV/
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91c801b50bbso3044376d6.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:33:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845603; cv=none;
        d=google.com; s=arc-20260327;
        b=OjHBPV/HPiqf9twCs5YF3YfQKm4rQlWdvA98tyGrQ6FB6NEggJ/ug07jpQX41Too58
         N4zBRwmDCnEyeM+85s7cVnTO5PkRJEAGHne0fiF1nsowfYwLusZ6fEGwSXQrBPjWRNNp
         pNsQmuu+LFH2gBw8iolcsbcPNgVUchIzKEaPvcWWUasvPisqAAKQoh8ZARb0Sc1UEP4c
         aDnAWf37YEvITppHUigU9yX6cQfpjWHlhIvkTeJWdrIaiZwd0e1VcXElwfsQQJMCht/w
         95R8E+W8fZWKURYkocmzKLL43cXnsVk0UJrtKlVf+QLG4f0h4PzVLmhCH4OOdJ/spswQ
         gWrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        fh=waWCYElZG1DHxbM+8F07st/gRaVEHZhyVPZwmZuYu0I=;
        b=Pz8UP0XQSZRFj6R8/ywbrWPbsQCG5/qccHf/J7eFVck5dJzRlmllVNO4Brl+pd9dTT
         EjnFvxdNDAXOu/B6kN43UiWh8nskcINCngB4wuZ+M0Kk1xOFtQMSYQliR4BF0+etdkzJ
         ++zkNzsBICuGV5oKG+uRRayEMl+PnZ8bB4+Q14b41VOlSdbUF+Gmmuk4Lo7/nWZExEK0
         O78vPKijQ88QLGk9O45GCg+sBjJbYrr0KVgZXtF9q1NWTdkZt9rLZIjCMq+Xa6zmNYOI
         vvwoFwtx/VCaRfhKmr1fmOizejKGxFTNkw+wJoBAkTnz3uJ6FE1u+JkkdvrmBmyeX+Y2
         u7ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845603; x=1798450403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=iLgNVbV/8w80QxyJTd5EiKnDf+lcEhG1qhsdUoLwY5mD4TkfhaLoJ2mD9FBXGgIjIR
         F5vEnUqWEimn1zC4p4UQXtbYuPG2a5YW604P44hi4VjR5TA+APAJ52uArqQTSjCZN1mq
         eEIJVVi38cJ4V3DCWdaIgRvQOFdiZcQXBA06Hjf4O103nYmDRK+eLUm2du3c4R6e/mcA
         hoJJs5lEgTcz4k9WCZj3cDcxtM2Dh4FQLyxZRyM2qX7mpAK94uAXT2xO4EE0pBLfv865
         JmYjrXgO86jn4rdXNeEzxoROAs/FHhL2T910bQJFgGZjcjNemLfNdD8uevJLbfrbx9bj
         TXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845603; x=1798450403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=1xAobdHBQyoEJ3hYaS7lnSOvOCaj43Vd1d3fA/adWt9Y//XH+6m6T/dS4M/4zKsIWc
         cptyX2E0GZTnWmxEm6kinHLXZHyUkY/jwhwJZHG1DNK76wSbHKIwgnCwlTkRfCqGxcCa
         IJCKK+9MiQzVNh/qcEGN+a6o1/orD5tRHIRezO82sYyEXIrzTz/abmu9//1nOpAaLJ9m
         OHKs6IwobNDCV5H46HEH/HPuFzOwrhDRtDvKtvohyCnw1C37TmDpKZB/40Rki2deNI9I
         tbNgZvokZ4peDXXUg1ZOhnb9ONzSVkKaSw5AFPHOV3BZJcoO+6uVImHV7t7EU6SjcVkx
         aFUw==
X-Forwarded-Encrypted: i=1; AL+hErFZHtKIiEz2lZkXhO/68B9L4En/8/onBH8+IFvpukDn8sfvXUgrFkHWdZMMZGQyjaaesM7Kd+e4tI7C@vger.kernel.org
X-Gm-Message-State: AB4q+uFsSE3HPuGw6M/4IMRGCcPpUTCwFKpWXxH3cUC1lGOkraxC5v/9
	+j5wcQ3XUcHEUOaKb9jBGxWsluKOIa3CcK2/9FIpW7oQzxJ/HsO9JLKAVtRZBtwtw+7RsyNZHhq
	0Uk4tdBkApNzm43S7MDfoFcbF+hfYtEU=
X-Gm-Gg: AZFdTZcc2+n6lphCw93K08uYDmUdmdZE+Cj4s6W27ay401LofNda8mVt9FKNwLkq/qH
	p38HEiXBtLO1BFLmtgNAIvYCS4lKg5Wf9eGOdGAAuADzqCbCNfQl5A6QoBYjlbKchZ+OUIlce5Y
	Gikcg034r0xzTNEwhaAuTCfxgvvksYSRTJekEzfKjFnD9SrquiFJOHs9WT0aQjFFxDoMmvhmBH7
	8f52ekwEId7VTHsYyU0iuRsycFvUKPJgh9sMSvUPdUSukkCacqgar7AKnvjpFHe9KW+yyXmbdXO
	tpLPa2JsLwNep+bRP8Ib8KvC5Sc3k9Ep5xZSRDYT2GshuPw+uQir3XrDMyRDed0gF/vsJmdCtEB
	6wnjXlyBzkWMynajQdYy5n0LkCOMg0Jw0LXtAwf5NCwuY4mstFa3h++2bgQ==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr168967026d6.3.1797845602871; Mon, 21 Dec 2026
 01:33:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
In-Reply-To: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 15:03:11 +0530
X-Gm-Features: Aa3M54pQEfijeNaUlKu3dLP4VCwb_CktQPRfnufTFpvTrMftnKgQbWO7ODa2lKY
Message-ID: <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jerome,

> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.

Thanks for pointing this out. I overstated the hardware difference
in v1. Amlogic's 5.4 SC2 clock header [1] omits CLKCTRL_DEMOD_CLK_CTRL,
which the S4 header [2] defines at 0x200. That doesn't establish that
the register is absent in silicon.

My concern was that the S4 demodulator core and external ADC clocks
both access that offset. I tested SC2 with those clocks omitted, so
the boot test doesn't tell us whether the full S4 table is safe to use.

The PLL already uses the S4 data, so I can drop the extra driver match
and use an S4 fallback there. For the peripheral controller I'll wait
for Jian's input before posting a revision.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.h
[2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/s4.h#91

Thanks,
Mayank

On Sun, Dec 20, 2026 at 8:10=E2=80=AFPM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127=
.gmail.com@kernel.org> wrote:
>
> > The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> > Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> > (0x200). Both the demodulator core and the external ADC clock use
> > this register on S4.
> >
> > Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> > clock table omits both clock paths and the demodulator bus gate while
> > preserving the IDs of the remaining clocks.
> >
> > These two patches apply independently of the other SC2 series.
> >
> > Testing: Booted next-20261217 with the combined SC2 and thermal patches
> > on a Jio JMSC200A (S905X4) into Debian 13.
> > eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> > list contained neither demodulator nor ADC external clocks.
> >
> > Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> > builds, hardware tests and drafting these notes.
>
> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.
>
> Jian, could you comment on this please ?
>
> >
> > ---
> > Mayank Raut (2):
> >       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock co=
ntrollers
> >       clk: meson: s4: Add SC2 support
> >
> >  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
> >  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
> >  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++=
++++++++
> >  drivers/clk/meson/s4-pll.c                         |   4 +
> >  4 files changed, 253 insertions(+), 2 deletions(-)
> > ---
> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> > change-id: 20261219-sc2-clk-c3c16df667f7
> >
> > Best regards,
> > --
> > Mayank Raut <msingh2127@gmail.com>
> >
> >
> >
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic
>
> --
> Jerome
