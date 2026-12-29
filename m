Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798533495;
	b=0jOK9jBtRUKcaogkElApLvitXQw6pkm6erDFC93PkAUlIgYHNpKfTJ5/7tJbt1inmhGQ
	 Gp6/iMH9jyK7E+KVJuZrwXWj4lDme1iSo9X5w83cKcJLOkER22bZ9WWNZdB6gwZI9l6Aj
	 9LcltWESqFYbMa3D1unOgprlsODnlZhw8e5PY4ERsbHiQS+IaxbvyUgtckOeu5eF6rpG0
	 N/QF54rN72JcpmfZ13KuIhd0Ur3kwKHZe8y5AhTYjSyRerEIJ7iEWGFgB/TFzExr8iya3
	 ma6yrSZJYH5vXUnDaq1yxK29MU4nOl+p/mqi+s7W8sgSm/k9gjJwBssecI1MA8qhySQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
	b=TTuC0+5G+FDdUtdUFubv9nRCzkuxSvDOuMe6sZpWmKd2tnd94m2ZFLlo02DII/d3PiHP
	 KCFjPBLGdli4FODOjFvb+HSuHzsSj2uTIaITKxGkIH2rdQ33UIgyThNV8r9CpWpDEkjMl
	 D5BImZrsNtBAb7WyD1P+N001TTyNGP5T392WURXvr+/bxqaCHuxSGm88089AID/sat+fq
	 w6OfmLtp9BCi3UhyU5ob7jraVpuZhJSyMnf7UZ2ots0ngWzQfJEp+H6ehUjNf+/q0/a8n
	 YRV4J99/HoLjtrE5mG1D1HsokVbxh4otWU+GWzJh4AJZsVwcHDqYznWo95qDhO6cxmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9uBn7DS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1747606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1747606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9uBn7DS
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59a1620ef2so986551666b.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 00:38:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798533493; cv=none;
        d=google.com; s=arc-20260327;
        b=F0kW4oTgMb0fvI4/sBjR92FR+QBDYcbjRFWErvkPUVSMDJTDNeXmzEx9OIyQcLkd2T
         OMVVjyb7XhU2bCFjevv9WTHiS5ho/rbpJC61T1CxDFXt7xlhnvL8wp62BVrIhhOwTiXa
         harV96geU8XFsZRdtOgd5nKiF1fWkLlJfppHjnNCQhgOJPDluLxHwMn80rJkmVwv7+jT
         a5LXUQCSaKBLKHV5SymCo7BAwwjSnXfI5zddWwd+1eDu4bXfLqgwCDVQB59UO/PGb4eq
         v1kOFm6LQHWw5FtFsIuTAuQh+3gw6cUiS4j8Tdy6V4VsBZNfTIUghRe3Xv7oGPSeLHg6
         UUIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        fh=2QPnLlqFed4x37k1cGGj9iwHXN3WIppZeJKhYKT/21U=;
        b=ABcaotVG33s4rymV7az58vSwwnv5BrTvHgI5j8YTcwvK5f7DuzPajjPSECLwoh0KxH
         uYewlXy5ggbSQUSsLwLnBfmJGlALoSvtshAQDzDvgSR7ZbGzDei6W/oPblsbVBiax8vM
         H1N+zWTt8TSEVJ0NRk4aCZbjhT2JsrAb4yv7kUwyWN73hNzFZzRrZraTdTWQxTVKXv+r
         +aSDLAPNKmofZRpqiWn5HYEIZlK6lYyNs03vWGzQqgiJF8UFqgqL3EuKoMkrEmu3MEC4
         WJZ6fePdPrQpNR6Sd3qE8cSZv1BLvQtfKixk0CSebs/XsdouwOm6ER2oGJ2k/0oTu431
         kCOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533493; x=1799138293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=L9uBn7DSBk7c5neEIDE+6D4LUsTkX2hQnRZJ7e9s9yE5qnXYXYxVPOL7sLwDa3kvJu
         7hklHIgupc1YsMrEqlzVjyd8v/0fjKmJ0CxDTxo4Q+fGKg0htWhUwKFmJySa4uGrT8v+
         WQTrAV1tKUH+9jM8JuCAphUtDr5JE6V4aap6rL3RjpUIuATSQ6izrm0pCHSwWYV1NdTA
         4mKCgd/rniiFciFv7upmi11hGCS4gcH+xISttlw2sR7D69wnQyeB9khfrxDjm1wIHx3r
         91GRGmarZMvtHW22Hvz64h86KdKyGr4Ff+b0YJNKJSPNiCt5vBgGYnjvZJ7orzSMJqkg
         5Zkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533493; x=1799138293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FBthENH3uo8fkxvN2DlpJ0PwJEhdx9dDQLpJTlEEgGs=;
        b=1cFTjM/JB+keY2BYhYIstouJA/T2dCajSGZLMfyP9RETP1DvQVt20lIY9ImaUCydVF
         8MGY4zXTsvk0ArsG2CSPhclIfcTllagA5Gcl+BkvuayftgFtnkKKNLGg8PsUZkCrARAf
         W+jUgrbpDtyqwqbj6GuUGUI8+5Hew2n9Q4jEMivSE47GXQ23DRhJ0KLb06yxRxeEaN3Q
         2uP0KUcglTbm6n64M2MQM3vJXX2ns12WUW5rRbA++TUOyLv5rhcnFaQzyTKrTqqoBrKQ
         njZG03OzzQdwUfep3ZhTlMEiFlyR9DUl92vG46KftswlwY+q5jqynObsZikJvGu7UbeL
         1WYw==
X-Forwarded-Encrypted: i=1; AL+hErE8+cupRyhSZjfD8r/aIGrBrZ2L1nW9VUddslg8pKmVf4Bcrh9JM4PdbM09Y6TC11Y+/b37fi7sMOd0@vger.kernel.org
X-Gm-Message-State: AB4q+uHqhTuI7F088Q9sFRLE+qw+G2RZtkbZAfw0K7ElUH4JwLuW/Hp2
	GGhrY+QSIpAaP3rGSn3m8B8VG7AzJN7eWUfF6qZPPAJxLim/s+5tUhUSqhMLp65zupwRlFVWrDM
	yXMF8CUc1VuBeZw2g2rXwBE4zMDgmm1s=
X-Gm-Gg: AZFdTZdMVW+Mf+2KJZsHRYIRaXusiv44z6cR1S5JxwErJ0twa93wOqhAe1ev4IrXbxJ
	p/Ntfo/D5bA0KYj+5htf7snVVmjbZDdG4/a3wNFCG8zAxC9BRW+G/KNMMvUA47SDQM7jyCmHG5r
	0hqIfev9b0FkK7/pXBEDC/ANpkr07bSNC/T0s8FoftdjMclAZVKl/MZOiOZKvYYnZmiaepruP6u
	ZNwNNRTRMIdR7wDmCpeXRVMqaOSEVYciEv01bBqJrgPMZIpZ91ODAfvzsejCB+Qcw4NQZZuB5/E
	tMf78O4vTh8yAFu8yOWqO2fE63Jqs0Lhy1+vsLToLJ1S0XAqcc0ZEE9HW5B+7+qBqwhThJiz0GC
	+XGZ2Kt5H/5MPf3YH7fpFJTYg5OT+N/3fpDeuOVJ72W0dXLyhjeFIHluw1DA=
X-Received: by 2002:a17:907:d27:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c59ea82955bmr1336592466b.46.1798533492907; Tue, 29 Dec 2026
 00:38:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113084852.32727-1-fyhsueh4linux@gmail.com>
 <20261113090229.32838-1-fyhsueh4linux@gmail.com> <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
In-Reply-To: <c35befc6eb7c89ce2491cadf7e043eb1@gmail.com>
From: Feng Yi Hsueh <fyhsueh4linux@gmail.com>
Date: Tue, 29 Dec 2026 16:38:00 +0800
X-Gm-Features: Aa3M54r3ZUJXjId74PiqMcj93MuGlUjEInU7mBngS0ZDRGYxDy3oDs5GcE32ggQ
Message-ID: <CA++nQiJ4rbA=-rrVk1iXFsqb8zKWHE3rGdCN_Pf2QfjPF=V-5A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] Input: keyboard: Add Nuvoton MA35D1 keypad driver
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, devicetree@vger.kernel.org, ychuang3@nuvoton.com, 
	schung@nuvoton.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, u.kleine-koenig@baylibre.com
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Thank you for the review, and sorry for the late reply.

On Tue, Dec 1, 2026 at 4:39 AM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:
>
> On Fri, Nov 13, 2026 at 05:02:29PM +0800, Feng-Yi Hsueh wrote:
> > +obj-$(CONFIG_KEYBOARD_MA35D1)                += ma35d1_keypad.o
>
> Stray space before the tabs.

Will fix.

> > +     bool running;   /* protected by input->mutex */
>
> Why do we need "running"? Input core pairs open() and close() under
> input->mutex on input_device_enabled() transitions, and suspend() and
> resume() both check input_device_enabled() while userspace is frozen.
> The only case where it makes a difference is if clk_prepare_enable()
> fails on resume and a later close() or suspend() calls
> ma35d1_keypad_disable() again. If that is what you are guarding against,
> please add a brief comment; otherwise please drop it.

The running flag is needed only if clk_prepare_enable() fails
during resume, as you described. Without it, a subsequent close()
or suspend() would access registers with the clock disabled and
call disable_irq() and clk_disable_unprepare() a second time.
The extra disable_irq() would also leave the IRQ disabled after
the next open().

I will keep the flag and add a comment explaining this case.
I will also remove the unnecessary running check from
ma35d1_keypad_enable().

> > +static void ma35d1_keypad_release_keys(struct ma35d1_keypad *keypad)
>
> Input core already releases pressed keys on suspend, freeze, inhibit,
> and disconnect. Only plain close() does not, and scanning keycodes[]
> against input->key here will emit a bogus MSC_SCAN if two matrix
> positions map to the same keycode (it also checks input->key and
> keycodes[] outside input->event_lock). If you want to release keys on
> close, dropping the synthetic MSC_SCAN would be cleaner, or you can
> just drop this helper and let input core handle it.

I will drop the helper and rely on the input core to handle key
releases.

> > +             while (events) {
> > +                     bit = __ffs(events);
> > +                     events &= ~BIT(bit);
>
> Making "events" an unsigned long and using
> for_each_set_bit(bit, &events, 32) would be cleaner than iterating with
> __ffs() manually.

Will do.

> > +     keypad = devm_kzalloc(dev, sizeof(*keypad), GFP_KERNEL);
>
> Please use devm_kzalloc_obj(dev, *keypad).

Will do.

> Patch 1/2 adds an optional "resets" property to the binding, but the
> driver does not handle it at all. Should probe acquire and deassert it
> with devm_reset_control_get_optional_exclusive_deasserted(), or is there
> a reason to leave reset handling out?

There is no reason to leave it out. I overlooked it.
I will add optional reset handling using
devm_reset_control_get_optional_exclusive_deasserted() in v3.

Thanks,
Feng-Yi
