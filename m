Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357225;
	b=UmFlFe6sU+P6qWUVDb64gMxjyD9ofYHPRGHpzJaADpYZrjqxM9jgy4i6XlWLlTyyKt2d
	 4NhAd+3JFnjC8LJ2HSlPFRLQPuiUY6c53BMn8Icgfst8cwjvLrtma8/fS4ACZ73r5IesK
	 rrXFbzB8sRfNi8xylM3RyydMDMRkSt0W3lKsCoY42BRAMsn2wO/rlFk/cZ/vqK+8aDPrn
	 X/0NwbDaBu+TVYSdXruH53ZUSqTqhFHDR54H4XA1uZjodTBmmWUnUwxOnylhREZME3c/7
	 BFg/ADL05rCuBcDvZMsSP1G5rBD1a1+yewQwOvOdwYY06weK3b7WkLY0rZXCu9K1LSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357225;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
	b=IkTSlT4mLPg/0W5yLLKv9wkU25jc3169BwOTCedte2wqZx8SvAn4d1z4Ku7osvTjFTYY
	 ULdkPrLYTxdLQ1bsmBlTUxPe54RmqpOmJf9Bt1TiLArHnJNW1Vk2I1wBhPdPyREq9kIjG
	 QZSVKRA5Tc4KeIiMMDc1QiZ/JygRan2L48go3YTdxm5uT+rGnrmOOkAmNGmGz0DQgEVdt
	 RzDCF1G4Szm7D2Sk+uNucw3r+yAPgJ9TBhBiWPNQ2iP8yj1X56LrWP5fIIFb9ZhcLSHcc
	 PH9fPHjPcSROmR22+Nu0tVfNRgSUlgQlwZybhqYaZArZ6/XdAavQKce6QnfPaZEQhtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D5D606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7D5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso547233241.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:53:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357224; x=1797962024;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
        b=fy2baYBBhUWUm3rm60XUkjq5KTnuC30cfu+TStO15BZWuyMD+ARRlfabdGiw0VnBEl
         Kh/D/y59cSwYOSZHBgIXmv1K/CRg8phxI9vDIyulMfnRWh/3jyG0fzkVR+DBzXKCZRnE
         0n7Pezh5Z8Jx+luKJNSYHiPFfvkYAhzOBwh/LeOOY+fD34Wulb1Xec/mwf0vITToDtsI
         KFKYoFRGA1dYrm4sOxYQFpHNwWYQ8XgCQ0xDULiC+Gh1CGtED3e2HA0RTumj7TeCEZ2A
         73ROg5ObHZn3K06SGrrKJK0FGsmD/u/j9F+epQZwE+FrI3dePGwe6v8jE8+TxS26g9Mh
         Teaw==
X-Forwarded-Encrypted: i=1; AL+hErGA/RNUi+MPCqMNoAjXifD8ZsFM4FnBgkNfy+x1sbxhGAUrBZXPApOfrueg6nRQNHIIvuwLfCIYWxtY@vger.kernel.org
X-Gm-Message-State: AB4q+uGdNBIH0pKz7N1ylnyBrriZMrrD2mn2x26wnJSPp9ll7iHn9Pzg
	Neibdu/qpEcYTSka98AmLphZ3XuPJfc34eUNWlWopfa0Nz6arIkYLrNwdgFJQrVu
X-Gm-Gg: AZFdTZcNjPKQDmYysG3cD3i4viVMbPHRf2o97JqWXvNtYnQhHevFLO0klkNQVLidtVL
	w0m3MA6V3dCQoZkqAnJ/woLCipHCvndziJrrvvqb1t/VAvPoL+3Le3A1v6exAhxN3fPIJqULt1q
	xr/gX3y0nrvi+Fgmn+/Jr2DjIXDvqNBo+CFZ7a8k7QWHs+XLlkrWCxY7szx8FIJupAiuk1Aiixq
	wShC3lISmNUfKz3ZIua/WBdYY+jMm/fgCluoI7bo9Q+W9t5ZUGos1dfWT769vEhRmBzUZ8cOSvY
	bKJHEK91Bv1/L74/3Q9PAL/YVyydPHSat1umYUsxnn66wN/ZJ+h9/AnFsechPDfHOHERQQSd8Xw
	4pJPqEWjdNW4kibMcJbYPms2IUlTklrxjuoiv62A0n7cbyeyF6UJSe6wTbSjwtRAixHnRX6HM1w
	ac1PCwU7aXZ0cxr17z20Kd6fyRAuOJJW+/Faat4YkwI+a4Qnb8flpA7NmgcznmZg7gfuj9yNuZ1
	eZZJi8274IvMVpMlsP8U9zjBG1FLzHpQH41FZKoB22P4a/vC6ZRDd7n518CcdhIFVAx/eiEPzyf
	+brTwIGdhB8UVMq5zXl3VaLbO1Th15JHr9rvAJ74EEM1mBXObdoJrhI9gVe9jxqvKDVB1Xw3GXl
	I1hC4QoU/Z9uI
X-Received: by 2002:a05:6102:3751:b0:7d0:6cf3:d8f0 with SMTP id ada2fe7eead31-7dbd01e5a21mr167025137.18.1797357223617;
        Tue, 15 Dec 2026 09:53:43 -0800 (PST)
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com. [209.85.217.47])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a16ff5a32dsm1010248241.0.2026.12.15.09.53.42
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:53:42 -0800 (PST)
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso503187137.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:53:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsfThRwOWHWX2/GvQYR6dFu+p5L6eZzeDXfvTqZDliRioSjYAZZCUtGGkq4qa6Mt2eVAe1SBe9UIRW@vger.kernel.org
X-Received: by 2002:a05:6102:5490:b0:7d5:c1e0:2482 with SMTP id
 ada2fe7eead31-7dbd01a0f30mr175036137.11.1797357222525; Tue, 15 Dec 2026
 09:53:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209141839.1235590-1-elder@riscstar.com> <20261209141839.1235590-4-elder@riscstar.com>
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 15 Dec 2026 18:53:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
X-Gm-Features: Aa3M54rgRmWjPYZY3hWKtKtDQT5XzAKLzTMlNfGxx4g3av--TcujzoLl7yQ7P9c
Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
	daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
	alexandre.torgue@foss.st.com, marex@nabladev.com, 
	changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

On Wed, 9 Dec 2026 at 15:18, Alex Elder <elder@riscstar.com> wrote:
> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
>
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
>
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Definitions found in
> <linux/soc/qcom/tc9563.h> specify the interface between this driver
> and the reset auxiliary driver.
>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Thanks for your patch!

> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>         help
>           This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>
> +config COMMON_CLK_TC9564
> +       tristate "Toshiba TC9564 clock support"
> +       select AUXILIARY_BUS
> +       imply RESET_TC9564
> +       help
> +         This enables support for the clock controller embedded in the
> +         Toshiba TC9564 SoC.  It is also required to support the embedded
> +         reset device, which is represented as an auxiliary device created
> +         by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>         tristate "Clock Driver for TI TPS68470 PMIC"
>         depends on I2C

> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -574,6 +574,7 @@ config TC9564_PCI
>         tristate "Toshiba TC9564 PCI function support"
>         depends on PCI_DYNAMIC_OF_NODES
>         depends on PCI_QUIRKS
> +       imply COMMON_CLK_TC9564

This conflicts with commit 50116671ec4397e3 ("irqchip: Introduce
TC9564 SoC MSIGEN support") in irqchip/irq/drivers, which already added
"imply TC9564_MSIGEN".

>         default m
>         help
>           This enables support for two PCI functions implemented by the

Surely all these TC9564 Kconfig symbols (TC9564_MSIGEN, TC9564_PCI,
COMMON_CLK_TC9564, RESET_TC9564, ...) should depend on some common
gatekeeper symbol, so people who configure a kernel without TC9564
support aren't faced with a bunch of question about it?

Perhaps TC9564_PCI can be that gatekeeper?
As that symbol already implies the other symbols, perhaps the other
symbols can just be made visible depending on COMPILE_TEST?

Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
