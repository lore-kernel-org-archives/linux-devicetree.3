Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228690;
	b=u1TocckdX1zSZOTRagQ5tnADj9w8rf8hP71DfS2mTgfIs+jum3zW9dt5ii7Sv3TlZVJY
	 r8qiuUlUAP9syQ5UsI47/vDZYbZewQ0aYqKj/U3AUJkSjhN8/RUiR3HozuFEAQIpPHveF
	 kFzPgh5PvHBaJ2SUkT68oE3SUVVtJYPStAZuGxi6zWqY/CPUggTpMx0pLN9V0Bhb3dAnG
	 XrGu89Fa3XA3OwoLMeGEleKCXAgXseK6/xSU5c7o5DNz+hC834YAAO1244FHmiHb+eT+/
	 COe6JNYZ6+mRZTOb176yNMEvDpoyWZtZpe0tk9aEgA6WdJSWg2okFLSVJg1ns3qMTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228690;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Cm8vzCA5qUfz7JPebVCJO+k42zylt5w2Vpuf4PUMniI=;
	b=Sm7+A+IxghY21IrwIyFiJ7fhqIAnd3ZtKlLfrHwkd2YGqUrlnf0FrUwmGZQyWvxCBnrt
	 rUJ9RadSRtDZCYz9WI+UERAtisNlEtLU2AnoOa7G56DqtT1/g3tnb6NmwJjNxRNzBhgnz
	 2zTVpKaUU0H+WSsvO7z72DISHcyagSA3sK/uHQS4ezJtRf3wKdySpE+w0NH/AOOzBnz5u
	 fzjZIo2eQ6d0ixIROnBA5gFvoaGeTtMWnglF1fF+iojNpigb7s2wtfxbESqoOlYDnKN74
	 XX+IMr+eQq1XnShIFArZx0VaF7geqX1u/mS6WQjZsHIzEzc8qK8QWdQGN5WcCurKfqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E6E606A327
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E6E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5ed2f163a2fso4263475e0c.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:24:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228689; x=1796833489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Cm8vzCA5qUfz7JPebVCJO+k42zylt5w2Vpuf4PUMniI=;
        b=enD7jydYXnJsWpkQr9x/iANRpNZ25cNBVvTExT4T0QaiuOAfLBZHweyqzXQi5Sa+12
         +bqDEUeO5NExydGn7DtXbmDq2OyoCC1x9rvhAsc9blncEXx1pc4dos+JI/pmOxVzfy0L
         FhqZvApAcCNf3JJUCskBX3JKrrNCqRqN6DkPYT238aEeWXz9EkqqnyiL/gg/m+cAcOjj
         R52DxSu/irVnF5gX3mKMLvf+HKacNMvJ57vHCSSrdFYGo5RmhOzQmhdKGoq+dotzVnhp
         6Vqsgt/sHhXKvnSrBv6pTQc//QKeQVNxxwmdU+3FbHOFge3jofoY3+YB4gZCcNVLemas
         jmQQ==
X-Forwarded-Encrypted: i=1; AL+hErFOvvIsMtJe6hBLlW0ys+E8kxGkxGiudCZBOOFcmHYMnDUVzbVyRxeDCyuOjibqvQ3cpplSFx4ehE/L@vger.kernel.org
X-Gm-Message-State: APuU4Z/UVD4JRqMgPSU4lUXCv0/GTpouXL5rtwrw/TSBHOoyy4gAxY6T
	Cs33Z+NQc9SXN/SvDNsvOFnlrtgX5SGmCVUYlFOOEI4pIjyX+jkxcXwh1QgZAcHq
X-Gm-Gg: AZFdTZcGIci6QIdj55qrpDgGqVlCTKxAmky30goEpFJ4paoU+pYBZxp62espGMbZU3F
	baKnKJ85Zsfqdzp/6hjWUS0hsANIz5LSOGLSq4aosLb2zamn8NCOUsUdZWHIWqJyWheOTfLomKv
	/YF+HoT1kx+8Z+rwxwKwn/uXM8r7FxC5h0oflsE00ttiprZTJjpwgA035vOp/9hIL5U8jg+ZFZ4
	7+nnAZk9wsH1UntXb6MP5obTtQ48K4RWmz2Y6EsGMq1YpIFEAXxo3V0vaypRBxPIC74JsSDdknA
	RGqJsjW89QF87VlV9Fz9Z2MWpg1yKAI0MQN6tVyJ9R7Fc3ZWhHBQwoYmc2teb3nYDlZk67ufxf9
	W2bcj/xAeoexBSWRyuBStTCB3Eg+bnfnyuHIxgHW5nbaN942f6rSv35RY499eujNRy+TVAEpQmK
	DUQ2uAwVby62yH6pCBKudu6JDRajjODI2dkdA0ye2cf9BlHjCrUgDdwEeyOdN2r2alZ7jXaelri
	VrSMA7Ej++FIFQiuAUp0DN15CBQOwzfm8OklHKK2Quy8rPaeVqUO95h+OmkTmNtNVec+ldbLnBf
	tu6cmr+cqDuj9hj3AWet1dresHYPQZ6zU6DtR1LXc/D6/EQfXkygDLZ6TsGBdHH+DKSEPrzcxQ6
	r/o5JKO6OzB0=
X-Received: by 2002:a05:6122:1d4a:b0:5ea:f1eb:b9e2 with SMTP id 71dfb90a1353d-5ee8af546a5mr26562691e0c.19.1796228688608;
        Wed, 02 Dec 2026 08:24:48 -0800 (PST)
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com. [209.85.222.54])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b555147sm39534666e0c.6.2026.12.02.08.24.48
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:24:48 -0800 (PST)
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99e1b352df9so3805763241.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:24:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE3GzGCaF99j1Lx8+MEqW+LZjVNu8vWfsabi1ImkEnMansf9vdbvqXUgswCAYvEAAL6d5DwUtQAMLOm@vger.kernel.org
X-Received: by 2002:a05:6122:62b1:b0:5ea:b04a:cefd with SMTP id
 71dfb90a1353d-5ee8aea71dcmr26079776e0c.7.1796228687923; Wed, 02 Dec 2026
 08:24:47 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:24:34 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXoH8mEc6O=qCUqo5MYkCj=ThKg8zBF-R3AiQX93BUVjA@mail.gmail.com>
X-Gm-Features: Aa3M54oGFLEHXFbLGDSjOti5IQlNXa__6gBlWAZYYBf9XRCH5Bxcor2coNf1PrM
Message-ID: <CAMuHMdXoH8mEc6O=qCUqo5MYkCj=ThKg8zBF-R3AiQX93BUVjA@mail.gmail.com>
Subject: Re: [PATCH 3/4] arm64: dts: renesas: r9a09g057h44-rzv2h-evk: Enable ADC
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Enable the ADC on the RZ/V2H EVK.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
