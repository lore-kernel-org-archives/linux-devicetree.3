Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797860020;
	b=CSpkaIs3nJ8I89B0C3V4e43nvFaWyB1snjt1TXgSJNqZv7chaBXKBLBCguRbHvS4lJH8
	 B3AfoZ5IOJGKh66RW1XJaAnnnvi7H0tmKwJLaUN7EKh2t6M2/985/sPuBBb6tcnb5AYhq
	 253TMvcIBkPiqFy9m8OOZooT2OM9fxvZgWy60VAcKXGmORigcHK78837RbjCp+lBHP3I/
	 oMuv3RnZ2o7MASYGmXYa6Ymm7vh6bYcnGeRmTnFKI1t/BDrcMJ6TDJ7CglEaK6wUnaScX
	 9h613Xl0JZV7QtRfpm+5zA9jHfR1UwYzNlaq0uKfu99/Hpq5pyE2+2uycL3UcWxFrjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
	b=KNHkXBuU4rfvFw/+uD427WjT+kqmWh8KAiYRZ36dvXIfbIwTn7NhpBW2STCkQyj3xGLB
	 DRutTJNiaLaAy8wLOgBoFuIQEEahKbGKYZ6Y7omwTKm17w35n+d16wZU+TGwSdPM+qKJf
	 l0eWM5GwuNEuSQX4OEJwa5QYiM3pkD+KnpiN2Y0agHkrFzUINIVsrcyI1bnqkVJJIIo1v
	 k9ZJpWD0lTnIw2nMxz9RuvlL1myVIftSGE0JRVEd4dWAjiT3q6/4wNwzWxej2LiiWW0wb
	 4lXv4BEScH1bRoeQwKCi3/oAR1584V5rnP293ueC22QppC57IUlu8U13FJJN1QYKbwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92403606A33F
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92403606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pl3NzJww
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso14582275e9.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:33:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860019; cv=none;
        d=google.com; s=arc-20260327;
        b=Hhv7wL+lvQtVd0G2vLnRqZaDS4y7BAtGERhAQDuB6Ow6h/wO6hOZnqmfcP/fjk/wiu
         NCtncB0Vwl1UI+aWW8LRN+KYTg2SLeQ9Ze197dpes9HPOVGz4BSXeke/4hVs4KDQ3+Ow
         BnAQN/SxandSf+cNIXLjNrnmlS/jCnowNrX3CHnCerFGQd4po2z30ofOpff2B2asWZ1O
         D9bXKf+ErBERu+VWvzdId6LqtPRRoWBhkRnaVSSOL0c8Hk5XVPieOVv62TFr55xBGovY
         kCsTK5ddGZazUlgQLMtt6Tt9Y4NTPEvhW+MlaQXUbWllYNLXhz1pgnVElLllId+apqMe
         oPDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        fh=5LxTPwnE1jblYR8lqKblAz+1OMYsdjwI/4XLynJsCNM=;
        b=q/rCPhDpc592dJ4H6NhrTDdB7vGTCiUJqEFYpYKEoN2rcqgDXcnU9MARDvGb1epafR
         o2Oxrh7oAb9Pcb7ulTA4fh4Z6qnm9iNSuYYMXQqJEQDTORbJmXhz492JEzqpzO5m3h9v
         TI78k+3GaeyXCDwSJY/Ql6UtrEn+OxQfvRp+mbvqXA6P02c+twUtBGoNsorV8pn58vPJ
         /DnQyyPtZyr4gEPIudh8W1HK0K7UZS5T+RXNQ/cdCqpYTpnQ2fo79L/hkro7OqhgulWl
         yCgcr3KFLneb4P8UxgYf7akMqxlm09eoTdyBdCs13L0E6ssy1ofBcsRFDW4M66uEWa3G
         hZAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860019; x=1798464819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=pl3NzJwwKD6RuFPvqni8oVr3vSu6De67ws5HkkTqsnMQl+10bNEdfDitrGut8TG9Dk
         hjpSpquGNAmZZXexajFe7p0dIKwsrqtsOVNRR5cvTWGd4hrBO0nIkzZ7ZfrpIi/nIJVN
         RkcVutcFHQQdLcPcLn9M3Awwb4p66KmJwHH5n1hMRv7TQ2EzI5kWESmPAfQM0NpGvufo
         +Fs75sbABSlcBShEq5n/EDk9gNRpDHAp3lst5uRjFysQsyHEMNyTIADjtTlvfF+at/aA
         wY7GMgcsJQMmxdSl8DpiXq2VVrs/jG/CuMqZfErrtLDrZCaf+OjBLEyuEBHqGSG+J4ED
         NoLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860019; x=1798464819;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1Nm31syTuEht061HhhgmZHaHtx71X6GAokAgG+prMc=;
        b=1E7ox+m3U0KDCvIiD24lYkbhYWNi+El5BiI7M2HV/DjwhP1b+nsznFg97e3K8aYg7u
         UcUPKfR6RhrLcI8zA5xu9nvZ2C03EAgKJfdzKP7tjPg9iI/p+2R7sRzvt3ouRO1yeTb3
         SKeQD7FYQnvegOnuig/z02DQpsrmgpWv+6sjsJj2mSnce5aC3iDlPr8lL1YdR9AxhGM2
         kLZnyEkz4I/GwzewVXDIwqvxx0sV2XQxs38fkRAo9gJEzi4EJ5v37ZrQiyA+HYPuljpM
         3Op9BPzWy8QWzfXZnVfPwje/pyfCOahkzFgkFHe+dEkQ4nEHxnuzP7zzojJNMwYrAEGo
         Ux9w==
X-Forwarded-Encrypted: i=1; AL+hErH0RI/ClQyLQ7KKOeBYVfkALYmG5ekY6cc6Q2PK1Hu1LzSvXdJmzVKrglWOg4R7+e7NK1e4YibDYTWb@vger.kernel.org
X-Gm-Message-State: AB4q+uGFUJfnvIXvTg1/Y9iGZ17NiGDKouJ28dSqwquW3wjWYZF0uf06
	cJlpTYns5GkffTdERDR9r9dcLN5aBQ4cqVdAE6DG3KmR43RaKxjJy3bUSU9ef+fiAbJ8csm/QW1
	NIEZX/bNUAUn73XgVP8RD3f/70QM3c7Q=
X-Gm-Gg: AZFdTZdNKKHR3QcKEQjV6LfqW6BiDoepvbmjunENMUNiy3FuRhuCEU/aFkXxy3KvRdp
	IySzJp/55ZASXmdemGYk4fJL9vn3Kf41rkTvreKGk79Xuof00iCrLcbxd9fb/I2+li/VAy1pI/C
	aNeRxDMrt/PrzEOgQYJLysJdZmjtNwWrLcgZ5mMKFd7HJT1Ubkqzph4xEslmM3pqESZ7ELN+e4o
	RZJvCXn1RvcBlcx+Tp7MNh7jYxy+bBDcquVasBIaAAAr7VJ/JzVRFJuDjnzL2JeRdUoTB2axj+W
	JMySJJcGK8jODJi27O21OPdr5nQp6Evkfsuy/N9uJ0dSHCxHBA/UNgXi9KnbudufFLuC+1y1wMU
	fQ28VRoedltgpPh/ZxVJtAGpq8OYnIYu2dq3cMPgzTi6X9KR4BDuPXCy8j0HmYsfFxSGstZjnZe
	tkpeE7qzd/+EoCumDxUe++xNgBVZ3opzDq2eZlj7CwsD0tEd3BKV3FkYZxlfm09Fw7gR0UvSRj6
	qhM+QNeG19Hy+nRxXy2b5gEWCgJneVJIRuW8r9RuX7xfW/EP2RBW0RoN2LEWQ==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id
 5b1f17b1804b1-4bdc3543c3amr44811005e9.2.1797860018735; Mon, 21 Dec 2026
 05:33:38 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261111110700.3331225-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <CA+V-a8t1ikHenwg4WKdfpr2qFnAmFQzzgawz7BbzqeoYDqMY_w@mail.gmail.com> <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
In-Reply-To: <fd278aa7-ee1b-441f-b254-2581930e1f03@app.fastmail.com>
From: "Lad, Prabhakar" <prabhakar.csengg@gmail.com>
Date: Mon, 21 Dec 2026 13:33:10 +0000
X-Gm-Features: Aa3M54rLZokdUY4LlKYrdlieiTkspIei_wCetymKoXtSbxNx_UhQMXaXELQsplM
Message-ID: <CA+V-a8vFhpyhpGf=Y7TVSau5_9c580d-5D3TBshpmetscmWvOA@mail.gmail.com>
Subject: Re: [PATCH v9 0/4] watchdog: rzv2h_wdt: Access WDTDCR through
 CPG/MSSR syscon
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	Guenter Roeck <linux@roeck-us.net>, Magnus Damm <magnus.damm@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Wim Van Sebroeck <wim@linux-watchdog.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Geert,

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Prabhakar,
>
> On Wed, Nov 11, 2026 at 11:07=E2=80=AFAM Prabhakar <prabhakar.csengg@gmai=
l.com> wrote:
> > On RZ/T2H and RZ/N2H, the watchdog debug control registers (WDTDCR) are
> > located in the CPG/MSSR SYS block rather than the watchdog register spa=
ce.
> > This series exposes those registers through the CPG/MSSR syscon and upd=
ates
> > the watchdog driver and device trees to use that interface.
>
> That part LGTM.
>
> > Normal start and stop operations use the syscon regmap. Since the watch=
dog
> > restart handler runs in atomic context, the series also adds a lockless=
 CPG
> > helper for restarting the counter. Existing device trees using the sepa=
rate
> > WDTDCR register region remain supported.
>
> Probably it is unsurprising that I am not that thrilled about the
> helper.  Are you sure you need it? According to the comment at [1],
> you can set up your regmap for atomic use (flat or no cache and MMIO
> regmap)?
>
The SYSC regmap is already set up for atomic use (fast_io, no cache,
MMIO), so sleeping isn't the issue. The issue is panic restart:
smp_send_stop() can halt another CPU while it holds the regmap lock in
rzv2h_wdt_start()/rzv2h_wdt_stop(), and the restart handler would then
spin on that lock forever, whatever the lock type. The helper avoids
taking the lock for that single write; normal start and stop still go
through regmap.

A possible panic-restart deadlock looks like this:
1. CPU1 is starting or stopping the watchdog. rzv2h_wdt_start() or
rzv2h_wdt_stop() calls rzt2h_wdt_wdtdcr_count_start() or
_count_stop(). That calls regmap_clear_bits() or regmap_set_bits(),
which acquires the SYSC regmap lock for its read-modify-write.
2. CPU0 panics and begins restarting. On the arm64 machine_restart()
path, it disables interrupts and calls smp_send_stop().
3. CPU1 is stopped while holding the lock. Its execution halts before
it can release the regmap lock.
4. CPU0 runs the watchdog restart handler. If the handler accesses
WDTDCR through regmap, it tries to acquire that same lock and waits
forever. Changing the lock to a raw spinlock does not help: CPU1 still
cannot release it.

regmap_read_poll_timeout_atomic() has the same problem: it calls
regmap_read(), so it can hang on the first read before the polling
timeout is checked. The lockless CPG helper avoids the deadlock by
doing the WDTDCR read and write through direct MMIO callbacks, without
acquiring the regmap lock.

Please correct me if I am misunderstanding.

Cheers,
Prabhakar

> [1] https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/regmap=
.h#L157
>
> Gr{oetje,eeting}s,
>
>                                                 Geert
>
> --
> Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m6=
8k.org
>
> In personal conversations with technical people, I call myself a hacker. =
But
> when I'm talking to journalists I just say "programmer" or something like=
 that.
>                                                             -- Linus Torv=
alds
