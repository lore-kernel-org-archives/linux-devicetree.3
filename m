Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123927;
	b=MHxG4jGthMVHzl1WcGuwDUvxyd4VZjg0PTs7Rr2gn6cozHBDcC3gXFruHzw+q6E8nMMX
	 A3GkM5ube6d2I/jgc0urG+TQ/NtolYXAbb+PiznxoRTJryVOxHroNc/EUHeHMng/uVMcM
	 C8Dq3j6sB6l79doJ/LBaKsUB3b6OcDLvNYh/xVKasKnhPBqtpKun2LB/A3otL74lJl9pg
	 4IR7XgI3WolgOnTPJLC5iTeC2v4uF7JJOFUXbQzjwlhRJiJMn23zifiwOP3awYRK2Gv9x
	 LKZvPx1G7BzdJ5MekptECX0gckLYFMMabPN7MD/SwNs30DHZVQ/RWMijdEZ6Hh+HnbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123927;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=NJ58oZKxsA4yrYFvlYVVxKMkntm5mU7iRYAH6TPwUKA=;
	b=ae9EWNEj7lomj1g0Pp2936MFHnPK7+m8Lqk9c3mOtZMmif3pUjAGuYASq3bV7Vm8VBLT
	 us8XeSeXODGKeFpa+4yCKHS0RIyvdOuwI3X0sRWOLIi8h/iI9Gn42c/ubHgCHpTNi9Fyw
	 EdlJvtMIZFVIw3ecoGYFPRVP/9UncaMIeT6gpZTQmLjPocw19dmkca/6mDuhXt7b0XD+M
	 LYRwSS28vx96BUX4XVbJ5lO0+7t6Vm1vx/BHJtDv2P+EQ0fhtog4sDsPhrXsC6wu6flkI
	 yOMhUBOFAh1Jrh6LlfU4zqKnpwaorPA3sQde3Lt/7vb0BgRtbSswq8oXdoN48al7rzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F2D606A33C
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F2D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso6882262137.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:18:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123926; x=1796728726;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NJ58oZKxsA4yrYFvlYVVxKMkntm5mU7iRYAH6TPwUKA=;
        b=tbq16Dk/U2+ObYz46Fo3hLJqDwz8ZjsYNkBClnP/279yU8upyl711c3KDoAPY2xaXW
         HKrn4fmG0vu6PexWWvWORRtAg+SP8x+lzGS8HdQ9Fi4+OB3uj/cu2IZzgiNaP7VjpBcD
         AHYB/E41P15Ff6VyPrdQ76v8RCdj1Npv13H8x3oJTha221gSrLhmFGtLpWIklEW3D1iq
         rzWpLlxocJB7CPxjAGeP6QT4xjwBlBcikKg2AFs7+AbsBzuQ73gyLGM32yKZ5VvYU/vv
         s9EwVlYP+9OQBRJdbz/LrLkyi3+j7gD9S0a0ncd7ODMIBvHEbmPq6cnjVUFM2bpCZ5fR
         1+YA==
X-Forwarded-Encrypted: i=1; AL+hErGUzklSs0S5WeUsEVsIEgOmG6wO7ofE8i+b/REdvek4BvXrhKDWks6taan3VbS9OkCE/+KdjnDzsqCt@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gg6u2muLNj/xdKtqHB8sESBEs1LTbwTe+1NZbUmnOcVaMKc8D
	51ABPQehS+7DISqaussKSZEaOyMOR1B9o+qKpfvcQ4/y6dtp45vuASpb+jkZkS6D
X-Gm-Gg: AZFdTZd8QOVS3YNIVv7GDdDVZfZy1l1lyHSf0yzeHNs73RSK6PP5Q4OgkNxCFrGmLi4
	NcmaEsGDVCRkBexsQrqPowoG217vsjEXH/DoG84GhTQBkv/RMlel6TBiArG0arsN5QbqjYuDFTu
	yrjeW597uH5V4p96/SOyKda1J0PjHOItBAWtiA+3cjlG5gvWno14CiVnbEvWlO3sC4cohoil+K/
	afSrjymb6hISPJzr9kLzIAStHo6WBtHVR8ALX0TH4SY7Oa/sXTAK+dIK387dZ8VCOhy6cIYm5uE
	mp7Ocnl4bUqUyZ9Qj2pMTcWt/JgGuEUno+Y12VSAMMtVRZaSqsy+HePNXX3omfU+yPgxg1KZW01
	51p8YvfoHpuH9xpayCJs3aRZCiNuzh/rzvtGuHrxDHif16YCoKbWLtpWfZcPV7/Sq3O+DTo2EcV
	NuE2u6/CibDCKBlGQx8yb+QHhYD0vNruwJT1tnP5q7NoCiZIDuxmdGjAIug7SoQHWv6fhGnqo+P
	07LPAdTol+Q3mN1N/CyxhLJ/KdXB+dyn+8LxfUs3us4JeRYBe9nHZC+KHWQiupsLe0moT32r3SB
	9nYlPoIISAjeOgpNVgt9oq2xi7wlXQfcF/i4BkiVuMr0utF2dMhlvCJmlRuxqTRiUA==
X-Received: by 2002:a05:6102:604b:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7d7395adfc6mr20418984137.22.1796123926187;
        Tue, 01 Dec 2026 03:18:46 -0800 (PST)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com. [209.85.222.52])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e8219b2esm37879941137.9.2026.12.01.03.18.44
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:18:45 -0800 (PST)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99071945aa7so6147939241.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:18:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGWG1w8ZQAIphFM3im6RdtU1Gv4Enzka9aClZQ0W5Q/4jwvQKL6d80fP/75UEJ9LJ8mbGLK1rsrBWoP@vger.kernel.org
X-Received: by 2002:a05:6102:290b:b0:7cc:828b:421b with SMTP id
 ada2fe7eead31-7d7393aff24mr24595410137.6.1796123924681; Tue, 01 Dec 2026
 03:18:44 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1792792325.git.marcelo.schmitt@analog.com> <129d38f50d44c804d657d067a9c77691ec4b9d74.1792792325.git.marcelo.schmitt@analog.com>
In-Reply-To: <129d38f50d44c804d657d067a9c77691ec4b9d74.1792792325.git.marcelo.schmitt@analog.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 1 Dec 2026 12:18:33 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>
X-Gm-Features: Aa3M54pJvAiG1HGIP34evPZCz96s3fgZlxfnDI3rdxmPPrJ8pgjTQmAnrPSDvFc
Message-ID: <CAMuHMdWhgcYhcjyqWDnFE8a-uFpLcoV+4_pNsWuBDyQWB0UXNQ@mail.gmail.com>
Subject: Re: [PATCH v6 15/16] iio: adc: ad4134: Support high-speed data capture
To: Marcelo Schmitt <marcelo.schmitt@analog.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux@analog.com, jic23@kernel.org, 
	nuno.sa@analog.com, dlechner@baylibre.com, andy@kernel.org, 
	Michael.Hennerich@analog.com, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
	marcelo.schmitt1@gmail.com
Content-Type: text/plain; charset="UTF-8"

Hi Marcelo,

On Sat, 24 Oct 2026 at 00:38, Marcelo Schmitt
<marcelo.schmitt@analog.com> wrote:
> Make use of SPI transfer offloading to speed up data capture, enabling data
> acquisition at faster sample rates (up to 1.496 MSPS). In this operation
> mode, a PWM connected to ADC ODR pin and single-shot reads can't be
> supported due to that.
>
> Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>

Thanks for your patch, which is now commit 12c531a201c92635 ("iio:
adc: ad4134: Support high-speed data capture") in iio/togreg.

> --- a/drivers/iio/adc/Kconfig
> +++ b/drivers/iio/adc/Kconfig
> @@ -123,9 +123,14 @@ config AD4130
>  config AD4134
>         tristate "Analog Devices AD4134 ADC Driver"
>         depends on SPI
> +       depends on PWM

Just wondering: as the PWM input is optional, would it make sense to
not let the driver itself depend on PWM, but only the code implementing
this feature?  That way users don't have to enable CONFIG_PWM to use
this driver without PWM input.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
