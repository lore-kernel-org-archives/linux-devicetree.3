Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276256;
	b=kFvWv/yEznJbk6bDFNksYOK+rto1C4YOU0qqQe+LKlD5bzFYeARnm3KgftfJNgBzqTJK
	 7SIyOd9/20Vtc+1PpTg8XEDfsMfDIOFypLbYBua4MOLhmx2p3aXGee+kzbcF0RrpfmYAP
	 5XsCBDH11H7fp93MOA4ZpLbsEfj3f6kFG4dJnVpnYwcwzEjMULw9Tscs/kCJ2cGtE3eGf
	 hsDxYNjvnAcuxDMy9GTn/+CS1W3WzdhfX7+jL2fAZqO9aJvOxH3hZU3tzN2yD9y6jMNy6
	 eQb6uxsCkpZ8GMB9h5fE5kIPAAO+Lyg8FEnKCHTOWCiA1BLk4kpjHApSnE0ECGP6wbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
	b=qqBMNJd595IAmqisGQJt9tfy209ZP8zlbPoXrSnBerPLpaSJ2R5Y68D2g2ocV50+Ur2S
	 57Zq3NHE6ZPd4chmE7hX0bSE71cpaYZOhDAdOUasL1HD8OaGEqkzAWoqsyWKAGaMfAiSA
	 b5oNKGJMLaf7T/Do8nwYLyNYpzQQwnwTTP1ir2M5wyi7bZ6s0UF7X1SDMsjUUly4sDtkf
	 AZp8X6aqQaqL7fi+GkSVKVBivMG4RIuqMqFuVMOCDlN5jlHoiLyis/pr48QA3SgSeontJ
	 EkLDLk591dh/D0YPy7n4b7hLe0DupfGjb8P0mcY+3NznYWNAiXNJ/9J8Psu2OR8aVQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jq1tqnBH;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD61A606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 19:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD61A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jq1tqnBH
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5588e01920so70713766b.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276254; x=1797881054; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=Jq1tqnBHOoGEHiB3IC9fSM70p7S938CVoun2731/Eu3aggU8ZngBkQzXsSGUl26aJs
         WWHj7dCYP8altMm2+d4rzZDJFN9c79Rrs5hWnSAnZ5Cg9na9yoICszctvNHgpxmeTBJ8
         8zZhqVxvUEm5nlPzO2qm5LVjE3ToLYqVAALvU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276254; x=1797881054;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=xTNA4ABlCmGrxwZURAntoNLLozX578dgscivs+qZV8Z72S3C4rX6kogPHxGfgpy5IC
         nUfuhn+Pre0zhPewui+x5LsTnFXvq/boGr/h6c5aSP0DUqEA4TG/lYQbhWanUvpVGSh+
         peLn+N9Wbf/sv5uPRqH4rNRufxAGsa+5j2sr3TQGmPW6Pnj24O2/dIENlhPPh8rf0Ui0
         kVXl2ZsW+8QGdGpXPWkmE9SnBWNHlj99bSrW2FgNzFc9s0/0yqPUD+fWmMGKaEIbH8Pr
         qR+LuekBu9JyO7q/DwHvcieb6syjVdepo5iaBbnePystyhAG88h9tQ63x2AN+8aUNZuf
         ygdg==
X-Forwarded-Encrypted: i=1; AL+hErGVmuSACrwP6rJe7k69taEcYEhSTrVsxiw6DC1+cgZ4ejeFSge1qZ705XAMJgFdzUzmexC4ZBY4fCni@vger.kernel.org
X-Gm-Message-State: APuU4Z+kSK1AS63LZ9pRPU6ADRtAaKtCbFZ8M14uOP/EbsmW3wnHzNdy
	nc563uJFuLgb2sf+O7PG2INJ+HyCRGsq+MhEP4UqbHYDNZm6Y28i8oBwtzmjm8oZreSTsqADB82
	8nOYct/V0
X-Gm-Gg: AZFdTZeTmLmZI/3g043PVcZ8rYngkgzBCg/kaH8MZlmgaWiqkpH0crrsfa2Pn+hpgAq
	aOm5RxFAYeI5JXM+kKACKNugKwvWEDdFjijBDLg5noyMjaacPCaXcA1K1QSB7mUYnXP8yXj6/CB
	QXJQ98Fj/jaClXeZsyxlEU+phdokRILiUGadS5UT5RcY8nf7U4hCasrJdE1MBCBUXTC7Kgif8TF
	zrl3OiuR487rjh9e1onCjiEFhasJvgVGn+ksaKiXbvrnONKiYMak+Eb4dm2z2teBCSU95qQTecH
	hl+aE7AParmgFOeXlS5iYLWb0bj9ncQwjcU9jpHgHepHc0JPdsJoT17AFXGosWGNgdcDH/WAWae
	YsMQ+gnz4fCpgphZzNk+7jfNLJ48OaQJ/kxoZ1yMCtbbzXW84vIag62y5bw5+QMJ4QUcTJ2Qc1H
	i9rGy9VyWd5A34pk+JfqyNxP8q9V6G0gDjzgQYiGlcWoJcytnZb1QCWZdSgIBbqHjT96WY5NOYg
	ReRmlwfeJAcEM9Y3T61RD4ibw2eLE/dAGFZCwcNmQFKCkR/kJ7nmfTqh3FEO40LwLF83yA1RiGe
	vHWXpnIcuD+bVYXGxW/IVlMxQnS2sU7tK5JbF56ICSHCMwyhwwhaKl6LqrmeUCOFWoNRZKVim/H
	oPUxDPsYDZXViog==
X-Received: by 2002:a17:906:7f8f:b0:c55:4eec:57e4 with SMTP id a640c23a62f3a-c5639caf76amr83013766b.24.1797276253946;
        Mon, 14 Dec 2026 11:24:13 -0800 (PST)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com. [209.85.221.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181b47dsm213356966b.86.2026.12.14.11.24.12
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:24:12 -0800 (PST)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so271324f8f.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:24:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHEpqlwJ1MTppDf6d/LYOSuQNXtdw49qUAq6QHMQlWb17o+TRfDOOArgwkFQUnxmg88j5TXU8WYuEn/@vger.kernel.org
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bd8b919cc2mr716935e9.9.1797276251317; Mon, 14 Dec 2026
 11:24:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid> <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
In-Reply-To: <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:23:59 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
X-Gm-Features: Aa3M54rquXuGpA6UFrsaTLHonhCN7B7eBK7NYcqAGRx1UTqH3IjpFHIH7dhpNbk
Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox Array
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tudor,

On Fri, Dec 11, 2026 at 3:44 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> > +  Conventions will be supported with a small number of properties specified
> > +  for each mailbox.
>
> Nit: a short mapping from the conventions to the properties would help
> DT writers, e.g.:
>   1 (RX):            google,rx-payload-words = <N>
>   2 (TX):            no property
>   3 (half-duplex):   google,rx-payload-words = <N>
>   4 (queued RX):     google,rx-queue-payload-words = <N>
>   5 (queued TX):     google,tx-queue-payload-words = <N>

Sounds good, I added the mapping table to the description in v5 (with a
brief note on #1 that omitting the property gives doorbell-only RX).


> > +    properties:
> > +      reg:
> > +        items:
> > +          - items:
> > +              - multipleOf: 0x1000
> > +                description:
> > +                  0x1000-byte aligned offset of this mailbox's client register
> > +                  window within the region mapped by `ranges`, matching the
> > +                  mailbox's index in the array.
> > +              - description:
> > +                  Size of this mailbox's client register window.
>
> Nit: since the windows are 0x1000 apart, "maximum: 0x1000" here would
> catch an oversized window in the schema rather than at probe time.

Added `maximum: 0x1000` in v5 and verified with `dt-validate` that an
oversized window is rejected by the schema.


> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks for the review and tag!

-Doug
