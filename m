Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293445;
	b=5YvRGfTAAajZ42Y6sGMQ2FNVNdnTowCjf85a75IHbFaAvWEJXP/taailq0KxlFn83n40
	 NC9Aq61GfYlXLJfyh6hI+p5wCxQ1qQaD0FQ2XSmXlv2MgxTJuCpjV3fWciAphUFxZj4ml
	 mTXWZmlzxuC4cYjCq0BbSqubqIfHrIagTXKcioN3iXPBB7FkBXc1Awo+4tGVXXYsy1vOQ
	 H26Zv0tVwjTt4C8gPJlbB2Vvz37ZXEoPs85TYkh+AA/7AbZ7/uEaSqmC69QEl16Ux9XVP
	 z+QkO1Ffy5mGEppAFoPo2f/0nK7EM3lQVNCSQtGM/FM9fzKOyXckDq2vs2E5HGZrpvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
	b=tTKxr+izZWL7IwrbT2tOiiGGqcDH0BjZzlCHJGuFwNx81USEJ4d5QIvmXlEpWK0f25PZ
	 kXOwiR9TjGdQb6nNaZFaP21hlEHI9+ztCSRowQHbLHjKp/cfmhYkiK3zDUWs0JD13CjUU
	 iIfzywn9y92TcX1woF0Hoy6wRgT5EjFX71efcKQ5sBI5ohG0x7qA9FZcT+0WnhIeWlRpX
	 s7ot2SzsUSrtYS1doDD9n15SBLZ7xj5sMMwveZ1ezw+EwYOofIvVHpvYF8QT31M90aETS
	 6Rh0AW7nwJRVtBjZAXn9iwnZoeAGwBCRRyRNnWZ6zrlZHvjIDWmxgOU4koHgB75xUNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8FB606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B8FB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d65662077cso6835956137.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:24:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293444; x=1796898244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i0RzC1FSrRMrfkOK9aKDwjkE8P6UY8I82M9tV4qlS0A=;
        b=VVG91CXhxash9ZiUBI9KGb/pcV0FwQUCBSgyEVA1fBeXl0mUvqEBFUweHlrkkeLDNL
         FJfjBTWxUh8J28aRiBs016ZIBFWkylbF5HzU0CokAc2kKFjf89bPSTS4Sr30jwolYNzd
         FSfMkkWnwGJnoHGj462uDbqntmSw5BUZSwC0Xb7ipp2COGxWl6EzS/QaVseXSLGtCjUg
         ftK5lgp2GG/mfIFhzS37AOcjNTpn28/zJeOXVSf5z3dmmZaIqJLwkA80fmNWfz+60gUi
         tFJg8aJf81bWP4adN23KwYhNo+DrQu+MgjijAQDDnRKMb8igXSYGvejvmgxWU5b6AbdT
         WMOw==
X-Forwarded-Encrypted: i=1; AL+hErHmvD2leaLeHg8+LdSAT1kzSi3vChtXTM/m5Bfu7LfMzwDsqVB5hWnFNLWHeGaKJt6joSWcNKbUyPZK@vger.kernel.org
X-Gm-Message-State: APuU4Z995k2ECVKWJid36J2hyAb9Q9l5FtaZcodjeJiYkldUN4VmYUTg
	bQ62Z1zcOYmshy2/BLcVPVsxalNB9bXJnnms6akS7U/0pe93bS8h3Uxsv7b3/Ahb
X-Gm-Gg: AZFdTZdXsRUmURYIr2jUiqPp/w+JJPMIcgcPVkrgDZKHLUNM7RGBeNokLwC4+4AxzD/
	lm9me/wb9hMWNyzcn27fvz9tckQBWYv8IQFTYEwcoSYdNsEk5H81Wk2bUjuTyaIqQPX2VG+R8Jn
	7NNrnsCwnrBsy5kJNHYmgOpC9SdKZyG3N/E/s2LwDSZaw2qNn3Uj8Kyax9khFuUHAtuk88VXdHz
	kXeb6sfzpms5FrkWJPIGcZYHkrdcAhbNBkYKst2LT3qvfp87bPcct6vMScrhWFOPVyapuoT/6yv
	rpHqtLiTGV98+d+FmXRsWSZpoeUv21TzO3bJcZdcCUl21tXjKyyj6Z5Zao9aHfjtDG1AtwjujhC
	AOrtUr6a3zSNjZqZUrxjqIIRE0MKCGaBWbnLjFI0F31CqMIYy8Tfw7Cv60M80ad1EzbzJ+YGN6e
	4olFiOLAfE/MeUhLfxVu4s55g+6uh/vKUMYmqPNn0LR4NtXZKuXU26xib1mrffCs48TLc8ZSgH9
	gQ69VDcLmC+C5CNEdo73hotsMa54mKY1jjXO4OLnNiLFtYvjhcQebWU6JChaRG0vPAFZNWNtyEj
	OLFqVOJ8HYt4k9nDiAmPNsiNzo3bcVRjaL6DQLgGXDgQIHRM28ICSAIFqEo0DcsjqA==
X-Received: by 2002:a05:6102:3f45:b0:7c3:2f13:d905 with SMTP id ada2fe7eead31-7d72b3731efmr31358004137.3.1796293444316;
        Thu, 03 Dec 2026 02:24:04 -0800 (PST)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com. [209.85.222.52])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm42632731241.11.2026.12.03.02.24.03
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 02:24:03 -0800 (PST)
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99e0b1ee864so4949471241.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:24:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEBYZw5+2Zt4Y2tWBI4LjjfK5kxyQwHQmX3IO6iMCveos2/gHmViq0UCDJMY/WAPUfTHPIvGCn0zIG/@vger.kernel.org
X-Received: by 2002:a05:6102:508f:b0:7cc:174b:f7c3 with SMTP id
 ada2fe7eead31-7d739674d2fmr28027763137.30.1796293443435; Thu, 03 Dec 2026
 02:24:03 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-0-2e76b87209bb@renesas.com> <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
In-Reply-To: <20261026-divo-ssgrlpcsrc-2966-i3c-v2-6-2e76b87209bb@renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Thu, 3 Dec 2026 11:23:52 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
X-Gm-Features: Aa3M54qT18zfl4eQLR7zy5Phf2tR0JCfsL5YIQMWsxliGAxVsUR5ej5HuY0rFkY
Message-ID: <CAMuHMdWGYuuaJREsN79te=qUMMxfgvCpw7DSCT27vEXMOq+3Wg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] pinctrl: renesas: rzg2l: Add RZ/G3L support for
 selecting I3C power source
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li <Frank.Li@nxp.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Linus Walleij <linusw@kernel.org>, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 26 Oct 2026 at 12:37, Diogo Ivo <diogo.ivo.sx@renesas.com> wrote:
> The Renesas RZ/G3L I3C pins can be powered at either 1.8V or 1.2V.  The
> pin controller provides a register to select between these two options.
> On RZ/G3L the I3C signals are multiplexed on the P2 port pins.  Update
> the Renesas RZ/G2L pin controller driver to allow selecting the I3C
> power source on RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
