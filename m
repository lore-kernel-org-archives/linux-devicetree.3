Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294371;
	b=O9LDoRApfEpIlS02jrNAXZ3kYHEHJ3gqK9EATzOiv6+4oJFIH7G8XDhKiK+mM45lP/8e
	 ohNzSOnxf2CF8XV0f0+kMQHFdWt3K+kRrBJRz8vV6nVIoRo1l5xwAiokysdiWIAkJV+nh
	 i9OyfHmY7TFXBAnhOsC2RW/KfFXVKzkdp5xszagech/b/l3gCjGOAnsihBDLHn36fFzNM
	 GzaKOMYTU4C2cPk7w1IFVGPHrZBtnCgTiWxA+MNw0S2X8ZkGRYrpKc538BPJVjqVIHllb
	 HyqgSo5OsnZtENeKbh01iCdcPzRrJcFQcQUn39fuZ40xMY2MdhZmJASi8VMnDuWL0Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294371;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=VMY+LLqyQ6PPXjxpkEyeG0vWXFfasZK7ljNeMqRq1t8=;
	b=0iviBFv293UX0DY4GUuo/0aCUhqiVpVmp8VmNJ7tqvheMd0Xij1tch7MwdpXc058r4nO
	 i6a2PmIGDfC5pIL05k8+UZZtuvRJPp4Pn9LFl9BeDLlrePiduJyz+Y2lr8L74f0LxTfRC
	 56EycSuhb/HAiwwnzGL4x3z4S0DCuhCa86f9y7ETZi5A2fmRz0ZyMKWoL2IbtxLplzudA
	 Uek5rXM/lTtZPQhskHRd6eWD2pB1tYjj6eP77JtPA9If6ddfVyKmJ3uUTa67hUf4CHpul
	 BCuwHAepwgoEpw9ock/CBBAQTo7IB02baRyXB6FdCIRXlpaAufMy32+u2+6fFExbvuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CDC606A336
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CDC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5eabf243d05so5265047e0c.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:39:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294370; x=1796899170;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VMY+LLqyQ6PPXjxpkEyeG0vWXFfasZK7ljNeMqRq1t8=;
        b=pmWFdIiYVZNuUybl7AO7jJuIXCySm+n7Pt+0xFDl97xY2cJonFpE8RvUqjZwDKo0pu
         Wa5peWMkq4g2gpaoytm/heTjCDOMbuN0M/MzcZUBhNmFoNPmHB++nugjW2ljLfihGZeO
         3JKNE0iEJlpIiMQ6PXgzSWot3/M0hBBkUXAUo7cOJEDqtjc710SHY3F8r24zldXlv12u
         aDPq1p5i5qXOEJqZlJ3hSDGuR+aMt3PRqGwsPqiSFqMziFFtRyJqX9bdhquXsqoU0xTz
         rdf9TttoGEZoMJHPrtYuxiV23hM2M29HweOtI3o44l5jQ47S/khkZrKsqyN6MySji6JH
         2Mag==
X-Forwarded-Encrypted: i=1; AL+hErHVSz4Y0vZdofwlgNzqLP99LTuPXKy8VK+3MufzsJ6RCA4cR81uUpAiD0GVAmcRZeFaTqXZjNdXiCkf@vger.kernel.org
X-Gm-Message-State: APuU4Z+gWubRpSGFjXjBd1lppi5M7seBnBYBDxHdrXyeTn5W8ojbPYov
	uOCaTQoRIOjB9zK3ZF/hL+MqU+l1PTm9lNIG33Z3ZwhtL4q0+pxJgg5nBGhqXVIV
X-Gm-Gg: AZFdTZd+ekDipBoJSD61bKsU/PRP4f/7Nb8Fb13RuFhMy+vpTYkXZCuSkl08PY6c38o
	WGesIM7GaQ6JChON06x0TogX0sEYZqTPHSuiGqPyugdqqOTu+uIdosw8xPKuUA///Dq134rdHfK
	Tsjc1RFaL74RjIZmyCgYv0oRCflK++V2/A1q4RRLD2V+8ZUbS7ug+XghAlLmJVDtaO6jN1Nk9wF
	oAvnRgDzienRPsQNHir7xRmsSSb10kyvsm2mtPMosNy88R+oGT0K5eo+4Kz0L375+N5FXOPrT+9
	5hI48Ch6/1Ivza973OqTOpaVYB7AxJrt/l1+NxV1+l+HPjNkz+oYRK+XhtCWoYEx8ULPS+Mx8NK
	FpRy8jCu+KBlVAUO28MPKGKUBweoox7uSYrGiTJ3Re7yruJiLdxyw9XAJ8P+O4jjEfjmE128OaS
	W6sSYiSldXcEcCXs0mZirpGCEZRteXg5HrIol//Cw8q9S7ATpJ4Ew+o3syYVoPB1HhWMr/iumSh
	CH6oJ8LLrgm0s7NMCFH3JWhNCQwQ0zkZRBsDpEMiAAn7nXXE2hhL8/y17cgQ5IS15UsXjkHnc17
	5+mblFmwpAJe/+kwJVxscaCFACuQ7y+o+wUjtDcrlDGJCL2hfhOU4tRqz6jgEZRq6g==
X-Received: by 2002:a05:6122:4307:b0:5e7:e3f9:1322 with SMTP id 71dfb90a1353d-5ee8aedd40dmr28695843e0c.9.1796294370215;
        Thu, 03 Dec 2026 02:39:30 -0800 (PST)
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com. [209.85.217.43])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b42f564sm42198075e0c.2.2026.12.03.02.39.29
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:39:29 -0800 (PST)
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7cc603a168fso5407472137.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:39:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH5XAwRs2csEgew7wobSU8lifCouuaAavtmubgW55dHVKgoY0qYPiwjpDB8ZedSOEu6YGNQYSKoUtPM@vger.kernel.org
X-Received: by 2002:a05:6102:3f13:b0:7c3:9b8d:5124 with SMTP id
 ada2fe7eead31-7d73957a19amr26778665137.18.1796294369130; Thu, 03 Dec 2026
 02:39:29 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261001094041.135697-1-biju.das.jz@bp.renesas.com> <20261001094041.135697-9-biju.das.jz@bp.renesas.com>
In-Reply-To: <20261001094041.135697-9-biju.das.jz@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:39:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXbUasAYj7PBNNsnuKU81_XfhJQ=fnDE5VNdqODt3CBiw@mail.gmail.com>
X-Gm-Features: Aa3M54px8narUjQimABh0s25og4Nhl4c0Qa3U7WcJ8Snomu3AI-zkC8VSc_MjNM
Message-ID: <CAMuHMdXbUasAYj7PBNNsnuKU81_XfhJQ=fnDE5VNdqODt3CBiw@mail.gmail.com>
Subject: Re: [PATCH v5 8/9] arm64: dts: renesas: Add DSI overlay for RZ/G3L
 SMARC EVK with ADV7535
To: Biju <biju.das.au@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Biju Das <biju.das.jz@bp.renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

Hi Biju,

On Thu, 1 Oct 2026 at 11:40, Biju <biju.das.au@gmail.com> wrote:
> From: Biju Das <biju.das.jz@bp.renesas.com>
>
> Add a Device Tree overlay (r9a08g046l48-smarc-dsi-adv7535.dtso) for the
> RZ/G3L (R9A08G046) SMARC EVK board to support DSI-to-HDMI output via the
> Analog Devices ADV7535 HDMI transmitter.
>
> The overlay enables the DSI controller with a 4-lane data path, the
> display unit (DU/LCDC), HDMI audio and configures the ADV7535 on I2C2.
>
> Update the Makefile to build the overlay as both a standalone .dtbo and
> a composite .dtb (base DTB + overlay).
>
> Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> ---
> v4->v5:
>  * No change.
> v3->v4:
>  * Updated commit description.
>  * Updated license header.
>  * Added HDMI audio support.

Thanks for the update!

> --- /dev/null
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046l48-smarc-dsi-adv7535.dtso
> @@ -0,0 +1,138 @@

> +&ssi2 {
> +       clocks = <&cpg CPG_MOD R9A08G046_SSI2_PCLK2>,
> +                <&cpg CPG_MOD R9A08G046_SSI2_PCLK_SFR>,
> +                <&versa3 2>, <&versa3 3>;
> +       pinctrl-0 = <&ssi2_pins>;

I think this also needs <&audio_clk_pins>?
However, with the default configuration (SW_SD2_EN == 0) these pins
are already configured by ssi0, so adding it here too would lead to
a conflict.  So I guess it's fine for now.

> +       pinctrl-names = "default";
> +
> +       status = "okay";

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
