Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088393;
	b=m/dcka0t2OVdU7gLq8a9p8dxr/I162ZhRCMP+QaJvSkMd/92emEFkux8TnuLMy9uhkV0
	 fvn6qTJNOdZHG1nl3TMPWDCfb17rMjc5Dvk/m0LXJHlH5N6FkeCGtRnR5cVlqrqUmJfyP
	 rfbMAAkqtMhlCd5ahZe0n/uJqjQUpDua+M7To5/Vmd1ulbgnlbda4EOCmNxpRExUAyvMx
	 VA12+GuWdDYmzTfWyNlGQoUMepJZu7EhAQc8Eq6kumJOgeZKxefK2ip0wCRyhWD5AEKbL
	 D+kIgWWGVV3UHk8K9z1plJp5+yyKmBwnCbxoup/wbjI7uIXu9lgUdGMoK3MBebNjkng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
	b=q+GakKclsYgvz6Ie3vdYMacpFsMVl0PdA4yRVTy0YRg5d7lDNwH6BP3FE+jrfe6XH2gl
	 JQwa1hRkOUE5AuYIt1ZibbzjnnwYjxbA5sfvqeqYc456DLqgjrT+YeZo9Xbs3Yz1uumWC
	 NSZmsuSRPw9Q6gcdC8hI0ZgbO89nZIpEgowddiDDDbsVKgpgsbRLS4yy9OvJ1oUXbBbfF
	 q/BTzDvx2rIcG9i6nrEtOlGEP4zLbeZZRli53+CXIkxw7Zv7d8h6s1c5GB9kF8tiilEu6
	 hf/2Juxf07ov0xb9W76FrAkALJ2qd3488DRwV7c+7VEK6TsBAeux56GtW43IiHJ7ddA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIg+pp+X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF53C606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 15:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF53C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIg+pp+X
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db89857abso2111616d50.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 07:13:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088392; cv=none;
        d=google.com; s=arc-20260327;
        b=rz7oKxVJdetC6cNHCU8p7mno1XaxJa8LngXJy4HLaPY8jBJcS23Zs5KvPP4+v9IlmV
         pvinP0ZxSQZUvIHbzYP+KKV68c1xkSgALmFr/+j9MAZy4QCajtUyDEedvWCBx+d979hY
         u1ag/JKuk0GFpPjXsjo/vTWLJMF91vCIeb+MDpf5Hw+ASiSrVBQ3FahShFSrwV5TbPyB
         Gbj8onCbyjxFBMaRTq4nxWIwI31jaO/Rmg8nJf22FQyRNVgUw+go8NHqh7WABgNXV5Pu
         OG6r7kOEIjnvVop7YTK9RzharLP4fYnX3IN2igq4zHtRppXPijGusTO8fLnmkQ3sf9pB
         N2KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        fh=DMBIdvkmI2fMoK2XzDa86cekmz5A/TB6vV7fBzRBfKU=;
        b=DoKHhqKjxZGkXpPyoA4emqtfae+BbbVGnqrEGb2uvbYfhNBY8eD+4J+ZiyMOifg0NJ
         e59pskMpoEhtn/tjOzWoIaAOk8JfNWMOvzPx24CMWq2AxgSMH1JYNAaBHfekIIfies7K
         KNQgMo7O/f256YQihyUSl6FWc2R3pyglp1cGh8gLmWfZdoMcytoL91mF6VIVz9w4BXzJ
         PFHW2VQYRYURSfCtdKoThbu6g16xTYWvg66aerSiBJJEed/i+v2BGCf2xwFOp3F3nZJt
         7IveqZLW+ZvNtPS0b+EtOMEIHniAY7C8gcTu1twg5zT2573xaYe09SAOEnz+RSumFUpP
         xADA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088392; x=1797693192; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        b=MIg+pp+XibNYXrIVxCYRm/Zkof3q3rjIQx+oB0pJGe7ojyKqkJSHT2qP2XAkNftFT5
         hqlfR/vDFYA4Rf6iJCe6lxW+1MUbjC15HRQkTMdv8kGxZM2SQz9/Z80K/2nx01gni8XJ
         nvQgCi+z9YBtB+Lt9i04cS4NJs1asJpXkdw/W/eJfmyRrY6QvGEADCHEFwxE6PwgKuWK
         00H3Iww8SUCA7FXHIDsurozFDMrBVwUiAQIGpPWtz6Wr1RWzgGFxCAyeLovmpwRkO4OB
         /lr5xeYzdnbDG6YXn3vombK3DnegPcQYArl3FSmBJbEitSqw0MQhuLFLW6AtHPPJ3G00
         3upg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088392; x=1797693192;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8aKNY0q7n2PAtvYHE5idHeNmnHMQkltrhTBkw4h/LrU=;
        b=RddZjnDtcx8dLNltaoFi88VGGTTMbDFShwwmaou5xMhq89A9iAQbZ/v/UYEbnKX90P
         7QWO67mrtgsaGd/7mcjKMKa8PcHEJ69MW7SWOoUCtNH2k1/DKS5AZQ/VDE/l6npLtKA9
         K5RoC35rI3pn/CZivRk6hGuRyn86y+fQEK5KCY6/rrjyOhVqyZ/joe/4pFBI6+SbyCry
         etDmoxAzqXLARcow/5odqFBERgL2N/lIMHBPQ3UP1vkz5hQCdOYdBA88vfwwkmZSyH1E
         himey4pGeGku3wPtr13uYNykImIhEP1SH9ILaW9BhoBol12/d9cRu4OQz8TVUyArA//J
         DuWw==
X-Gm-Message-State: AB4q+uGVcqX7ta4z9PhAanQog3E14eSR04s4dqqfW0RTZQvfaB1m+yUd
	2rZ9TTohKfO0F3PhqGSWks15w8kJaC3CwQHfixnM2wnCK7/FL9fgifplm79kpOW5Zh5gktw+dmc
	Xr6Zvt6CdzIBDOkYznzMv+R9+lNMztd0=
X-Gm-Gg: AZFdTZcYAQOuSm5oKGb6KNJ2ocT8JN1Pf14Fxw8Iby2nspkiWzbk4Kt6ArjKXvkNuP3
	6/ryyjXPgot+MWLOrk4fUG8F47GmW9DEDIlXOLy+1ktEH5lZwj+EeiLoWTqRRHVI+bILugIRdFk
	VTgVV6MjzpZrmT+mMfRBCZLhNZyeVE9kQGc5YbDx7eNov95FhUADG0WE1ev30xhgvma8NmqHu3t
	GzkP7bQlBD8DS6mWeaIQZgTtfSKDiZ7vogz14Q8SEOW2oXnocU+zkyHa6YzHuhreXSB1tThopJ7
	L/3AfBawMR0gDWQk8btUfuoaXvEHehDnaK9ymYTD409w487Azb0MB9mI4d1zYEkDb60eruI62z5
	DMW/BOLHiIwfiElFbtLJrBBT/GfgnG4ew5PO+Gtzys07aWTScfqvfa3DZ6GWJYuv56dTmPkBzS5
	CafeUqpwMtZZi59w==
X-Received: by 2002:a05:690e:144c:b0:67d:be72:877b with SMTP id
 956f58d0204a3-680644d761amr511531d50.109.1797088391762; Sat, 12 Dec 2026
 07:13:11 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <sashiko-outbox-259217@kernel.org>
In-Reply-To: <sashiko-outbox-259217@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:13:00 +0100
X-Gm-Features: Aa3M54pLmclzr0JD830jbxTfXYaMRitdGY9dmjjkFl3ER-QsuNPAjL3gAHK7eyA
Message-ID: <CALcvxfEjxGX=oO_3jW5G9H9K5P7WHvwsH3aJyWowCFfe2-rF3Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, Mark Brown <broonie@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 6:01 PM <sashiko-bot@kernel.org> wrote:
> - [Medium] regulator: max17135: max17135_vcom_enable() returns -EINVAL
>   core sentinel

See below, and my reply to Mark Brown on this patch.

> - [Medium] regulator: max17135: race setting vcom_registered in
>   max17135_probe()
> - [Medium] regulator: max17135: constraint clamp overwrites DVR in
>   max17135_probe()
> - [Low] regulator: max17135_vcom_of_parse() treats 0 uV constraints as
>   programmed

All three come from the calibration check. I have proposed to Mark
Brown to remove it in v3: vcom_registered, vcom_programmed and
vcom_calibrated would go away, and the driver would only warn at probe
when DVR holds a default value.

> - [Medium] regulator: max17135: missing power-down wait in
>   max17135_probe()

v3 will no longer clear EN and CEN in probe and request the EN and CEN
GPIOs with GPIOD_ASIS, as Mark Brown asked.

> - [Medium] regulator: max17135: unsynchronized POK IRQ races with
>   reinit_completion()

v3 will call synchronize_irq() before reinit_completion() and wait again
for the remaining time while POK is low.

> - [Low] regulator: max17135_probe() ignores active-low polarity on POK
>   IRQ

v3 will pick the edge with gpiod_is_active_low().

> - [Low] regulator: max17135: max17135_probe() never clears
>   MAX17135_CONFIG_SHUTDOWN

v3 will clear it in probe.

Warm regards,

Michiel
