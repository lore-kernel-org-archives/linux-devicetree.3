Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052516;
	b=SdvnhnXfci+Y1qzt9bXtI6VvLCmdD0ZwNdks66SoUyiZhma1CIJWGrNoucIdp+d8J8Wn
	 EMAXwm/QfqhQQXvTbq8/cCy5Xj7HxZ/9OKGi2lAjI0+Uu004ldGjdZGaWhOsEosXpRTgf
	 IUXTLibXa/SsfGXQWFHhagfhCUuR/oybvCyQUDMIgn3IHCNAxx802FAWGmDzKrtANL0wN
	 jUyy31fGzCIb+jnqocxYyW7NmveBwbDebjM1rNcGiJ21rKBT2RcYQO/ZDGRfLDfRFvAXs
	 +lw9+ryzo9/58E2UPfZEGZ5wyjCGSg0yDFQ5/oxNCOITcuBO/p3fmPAxdUpVLe4UPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052516;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=f4qGg4WyPASa6+eTS7IaZbnW0jvyycjW52EqPz8enyc=;
	b=grYo0f+Vf6v5kpGD8P37voz3jGkUyYY2kiuch5tsomM0IVKaZ6YVVkrmzY1s1E7Biw22
	 9i9nbAHBQ8ZtPnhKN7+XArzXA487AvtiqJVpZUHy2yeYHPAH91eCccWWBEG+143u6Aqi2
	 GnFl1TOSbIGFDXnSwkwlh07hEJ4buiZUO5DVFZ/m/Lfg8z/WkxGdyZAkbW5EM1wcyd+VN
	 5YO2B7xqT4gHEBZOGH34olsB7UhDOBQHmGEnrCNxnRxVK4WU6ONGSkz/2/TYD1rs/KW49
	 I42IM1jxXF4MkzeUM3DJjeKZQkRk3+EchE/y4iFontXy4EknGa+XZ8TXeH8qcDIKUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7960B606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7960B606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-949589c1495so964005285a.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:28:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052515; x=1796657315;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f4qGg4WyPASa6+eTS7IaZbnW0jvyycjW52EqPz8enyc=;
        b=kDLPvcQWsquMwr7/jkAi19i2srpDPW0m5hXcmh9FkeY+Q4qBHAxBAq7e8e0UDInmTJ
         uWZfdDSFDqFSrYzKWq/AoOkUw3Zh6cjYeES+78N9guDERIlocBpqi+/2QI4r/3oBUMVG
         MJvWTJ9VcHMpVP0o8GTLoL2GUrLWC1+RSw8AZV1M1UKnjkNYiqP08LaQ8RrW6GV/K9R0
         xP5fmbFABsRl2P9cfIEb+unDr0REYOVOLD1jKWCrxtYd31u+UB5znlojmIp7wj+GqJnX
         DGL9+7yM9EbGnZEQjDcri5wqJ3PU29IicHP3q+r3xGiCEM6HZz3sdQmHiMnLDJjTYY1M
         cGbQ==
X-Forwarded-Encrypted: i=1; AL+hErElI2qQx1/MfYT2xnrF4OBz2I5smmNAtNVJS7GFwqNZDJjwRpghLN8JWct5huWcss61fT3y1c5XqwzW@vger.kernel.org
X-Gm-Message-State: APuU4Z+f/xxg7Z4K6RyIuEOObmQoPGZyJitJ2txS/ewMkALUwwDyiMzU
	vuWYTeX5IZub0L1PnvRdFFMotb3mhLhJtFM+zQuo6d0/fRqQrR7KwcsyjrcClMAk
X-Gm-Gg: AZFdTZcMz1O0i7Di7T8jmT/HTp/quhqZGlKaI3R+A90U+HFXR2Iy8b5vj0GvDZlcDLd
	Zk/MZ8Ik692Te8rQRK5jTPTf9UOqskO2z+YokKhHpkb4P0VjdHowpObPuzjfQR7zw3fi0IPRSe7
	tepXUDaSZ4/Uttm4FIuDdfT/eWfvYcsNBvqJRcirwWQ1HaOjcX75jsfHNM/sl0KoPmnLGiDGRzx
	eGg4YwnzZuzw7ROgkfy1C+1369rBWADktb6WZuaIl4B4QaSZSmGlU9nGp2bRPTmOcBbZoqilm8b
	8FKaahSFapz2XYoILiTZqIt6o27KuF+/9zBRovWZoruu10rGYQ9wOz3zx6MAO7q5qmsPxdjLZXt
	2Jl3CxQ9NRifjOmYm9VaJnUpcSUJFQ7p1dHZ50MONrQKohKoEg9u22AV97e7xmQG+ctQKRrP34B
	s9TwJAx294qIxdo5R4R2oQZ0u14mK/KVYm0YOdux/SyDusFQCLYk5gG/hIg8Rk7TokKgAkywGp1
	eHUrmnsAXsk33MpiJtpBE2RkjIU7PLmoopYm6OMuDAv5+GAdNgWCkTnYiY8njp2+7AUROvrXiIw
	C0Ou+HHtkNBh/Mr1IeYFNEKmDljocchJuoDtXky9ttq39F/2yoqyaooGPajmf8JEBkQ=
X-Received: by 2002:a05:620a:2615:b0:947:9faa:af29 with SMTP id af79cd13be357-949bab1ceadmr5884201385a.54.1796052515298;
        Mon, 30 Nov 2026 07:28:35 -0800 (PST)
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com. [209.85.222.45])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb424fa6sm2535902185a.40.2026.11.30.07.28.34
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:28:34 -0800 (PST)
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so5080471241.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:28:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG0w8VUjkY31FmC1VGClWd+BBtQLaD2UpkAGqRC29cRq5YfSpDZAkK1256sk4JbgVG2IsWfRR0W+iCi@vger.kernel.org
X-Received: by 2002:a05:6122:616e:b0:5ec:4653:2431 with SMTP id
 71dfb90a1353d-5ee8af08643mr22633285e0c.15.1796052514218; Mon, 30 Nov 2026
 07:28:34 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-mali-c55-renesas-dts-v6-0-7dff41bf7107@kernel.org> <20261105-mali-c55-renesas-dts-v6-5-7dff41bf7107@kernel.org>
In-Reply-To: <20261105-mali-c55-renesas-dts-v6-5-7dff41bf7107@kernel.org>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 16:28:23 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVOojjQWtO0FaeqgNiqvVZm0nhem4AGhW8qhXDbV-NWTA@mail.gmail.com>
X-Gm-Features: Aa3M54oIen4QJEUplZAh7bdl5qLKxUeStf0w9KczcQuparA5SE8xuM1jnDWMfmQ
Message-ID: <CAMuHMdVOojjQWtO0FaeqgNiqvVZm0nhem4AGhW8qhXDbV-NWTA@mail.gmail.com>
Subject: Re: [PATCH v6 5/6] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Add
 ISP and IVC nodes
To: Linus Walleij <linusw@kernel.org>
Cc: Daniel Scally <dan.scally@ideasonboard.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 5 Nov 2026 at 13:53, Linus Walleij <linusw@kernel.org> wrote:
> From: Daniel Scally <dan.scally@ideasonboard.com>
>
> Add nodes to devicetree enabling the ISP and IVC that are found on
> the RZ/V2H(P) SoC.
>
> [Rebase onto v7.4-rc1 and sort the board overrides by label.
>  - Linus Walleij]
>
> Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Signed-off-by: Linus Walleij <linusw@kernel.org>

Thanks, will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
