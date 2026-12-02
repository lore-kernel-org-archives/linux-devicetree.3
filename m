Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228641;
	b=diT+dCiPMvM9cUvmg4dlCpSOzn2yX+DtxUq+HEdtjG/a6pBzPPUvQbRCiC6CalZXl/St
	 ryTciMHKNjQoVYVRl2eONshHxsxtbwrlewIU42m2z9dRl302PTNy1zJnckYQrsGN17yJ8
	 MeDqt/ai/wmhBgmVuwyPn6VGPUVbKostrq95okBqigHZxHaNJcxpUc4W3kr5Vl4ZGtaK/
	 0nqWLTEb5WoeI97tHMa0FpcvYTCNCBEjXUuyedmYH8wgJNI/h2djRNagnuyAAPS7+GWcm
	 gDePZizS0NUb9a+IIzPNntHkjQRpBX87OCgrGzO4KSSlCCDWBNbaCH9ndlT67MD+oww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228641;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=7gIWfH8hvPP7Iu5Rolb4KTUZQCi9VaJurtasPD8NyPM=;
	b=eBL55U5t07SUGEWqzbJgrYWqkQedqCtQbqrdllg64VBtwb1iW0Xs1KHmVNwNDEZ/vawM
	 dnnPuQQ9JQKODz0ju+p/mI7tZAzbfQsyG0oolbmYg/9lUmNe4x0hSWwRN2sOZeNPwtIAw
	 bWUif9tz4rHhwiPycdGxgkDxRg9smlfd9tg/Z4u2hseTt8MtN4TRNiJQ8igq4X8p2Lgy5
	 dQ99DtNmPkptmh8NisnVOLCSY7gHTYXOO2QgKUeiGWzxh6V2XEzJxKXTJkw161zHoWgN2
	 sfiyz0IRCMUAs7qggS9WJothlyUtHGa21gUaAU2YFYLHF0BnPA8wL3ggcoGWVoJw0Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.42
Received: from mail-ua1-f42.google.com (mail-ua1-f42.google.com [209.85.222.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531CD606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 531CD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f42.google.com with SMTP id a1e0cc1a2514c-9908c849564so3864618241.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:24:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228640; x=1796833440;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7gIWfH8hvPP7Iu5Rolb4KTUZQCi9VaJurtasPD8NyPM=;
        b=Jw+pvAR6kv4yOSJUBsf2GsbnfteMFwdAe/wQk9KJoiB6C5zfogD/xr5xH1Y7+JpdEp
         9jyI4fsRPRuT1GD1A+/7gvxSoZyIqNoyJk2F+Rk4ISlWb/IlgIGaUQCKvtNNBTI5KdFi
         Hy9fD7vsgoGYVk/CmtJahspOFmTezfld6ieU9/iZlk9N/sClAMwLeGV8si1k112iluhd
         1lfKDlxJew/yDccH15+eOWuUfKuYaAvdYQHcp4rRROGaipE1SHG6Lo2cMNIVu4Bw10Fo
         YWT2vAGVl5nuvr6lXK9t015omJceqIUxien+BjWZWk7fjw7uPdnylS6yllsy6OA6j7sy
         DfdA==
X-Forwarded-Encrypted: i=1; AL+hErFsp8GWEdnQ+F1QjoFYOG69yMs6TZcI6XmeeEBXIHkYWbduG0RKaT9g5qChIOQhvGAWMdQVMpXzHxWZ@vger.kernel.org
X-Gm-Message-State: APuU4Z9P9o9nT02nY51KwDQ+6FjVR3eJAYuuJIaMACduSkevqVAtsaza
	lTmdtp1a4EN7keTkpmMIDNfPWYcBYGmElNJUcaWoxflA4xQmqhNpvdJWmub1SOCR
X-Gm-Gg: AZFdTZc7M7BrbJukQqOEd9G5ORPy/X8qaiOJpEsiMbq4eDgHacZlmS+LuEEvoad7BI0
	024oikrbxxpmBET08D20KQnTawcoy41AnNmkwfGXYffJrwSeHAMSKUfOqB84XUurS1RMeeWh8KP
	ye05RLdrX9tBaKH44IaWPLLydRbiZOYB5AUPXhi7LRirAf1e5ZJaQJXREH6fyx9fDA/ebcvvDJx
	Ab08zgQI3ZdA5ij0KqjSkbMI9pZYJlXa0SbJ5NQBYaAu1+X3UgU5lvTxJnaYC5OSC5Odvne96D8
	7KAPwmHDmML3UpEBONSjh+XR06e1zBP+5VXAqycSnwphRGrWGi0WvJL6JgPE1oRfumt9z9r7xz6
	I3jLRRFwc0lF/53e2117Muf+hT3bTjJn5TdbeASBnbXl6wGzxhlGEjY91ePePqq+cElm76E/M7d
	3fqgQ/8ZjzlWJBrTUaZF5upUovw73WFQN70V3xN8wPn5ArNwDj80KUWku1yJjcGA+0cwQ8mdVzV
	OrGn7VCpfWC5wwQuQm4uqmoRJL6KXrzKzEr5pAtweqALQz+WH+dJ/OVsgddQy0PeS6FzZKNaTm6
	InONTKFKHvpljxYoqb4PV1bAoEgyARSYL+qTzjOCIDu2WgVNsPevqo+si/11oOwKuQ==
X-Received: by 2002:a05:6122:3b8c:b0:5ea:f220:fd6e with SMTP id 71dfb90a1353d-5ee8aeefceamr26480543e0c.11.1796228640234;
        Wed, 02 Dec 2026 08:24:00 -0800 (PST)
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com. [209.85.222.54])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e05ac5asm42408619241.9.2026.12.02.08.23.59
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:23:59 -0800 (PST)
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-98301b325c4so4007596241.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:23:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH25Su0BP2TFtdkF6wikgD+Syd/Z6r9pwYi4eRHUry7EbN89Oh45acy+NEznoQgI5zd2FenugaTuazv@vger.kernel.org
X-Received: by 2002:a05:6122:546:b0:5ea:e196:272b with SMTP id
 71dfb90a1353d-5ee8af58aacmr27461533e0c.19.1796228639056; Wed, 02 Dec 2026
 08:23:59 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:23:48 +0100
X-Gmail-Original-Message-ID: <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
X-Gm-Features: Aa3M54pghTErl44MDbl5_4PcQka_GjKHxrf99C-3QPYwU0jt60U2X6sHTuCNehw
Message-ID: <CAMuHMdUCfhgLT19hyARVdQMkpv-=5ULPpaG4=631NXDoYxCz6w@mail.gmail.com>
Subject: Re: [PATCH 2/4] arm64: dts: renesas: r9a09g056: Add ADC nodes
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

Hi Prabhakar,

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Add the three ADC device nodes to the RZ/V2N SoC DTSI.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Thanks for your patch!

> --- a/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a09g056.dtsi
> @@ -626,6 +626,150 @@ wdt1: watchdog@14400000 {
>                         status = "disabled";
>                 };
>
> +               adc0: adc@11c00000 {

Please preserve sort order.

> +               adc1: adc@11c02800 {
> +                       compatible = "renesas,r9a09g056-adc", "renesas,r9a09g057-adc";

> +                       dmas = <&dmac0 0x25b5>, <&dmac1 0x25b5>, <&dmac2 0x25b5>,
> +                              <&dmac3 0x25b5>, <&dmac4 0x25b5>;


> +               adc2: adc@11c02c00 {

> +                       dmas = <&dmac0 0x25ba>, <&dmac1 0x25ba>, <&dmac2 0x25ba>,
> +                              <&dmac3 0x25ba>, <&dmac4 0x25ba>;

I can't find the MID/RID values for the second and third instance.
Largest DkRQ_SELn value documented in Table 4.7-22 ("DMA Transfer
Request Detection Operation Setting Table") is 0x1b4?

The rest LGTM to me.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
