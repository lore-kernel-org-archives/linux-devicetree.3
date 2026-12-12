Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797104169;
	b=UDkg3VaSYQWd4isojpRP/MTvZJwDrYSRSERRxM684FHXYddq8566/XpNtc0xOOU5/j5n
	 gj9HR/8lifr2OVD7lmTM5PVAMrWTzgI6jSN5hpQrzVAJ1Q3UlDSOLcNwD3pwUIDPK/BB3
	 CpP7ngahT7+jiSyKIE0IoBk5OT4Efispgaxs2DDfZ9aNFzSaqAVnPCgqTRYAq3p9GqL+L
	 i/pSTX5zREYISdVe89AplKp+TRKj2PE9HHCDKssBcK8vC6qlY7ZQ6vxQTposubyX0ZExS
	 rSEAJF3RoLxQWN/xiJ/13LaRXxTpeqJBR8h9Yz3gI26ooir//dhD/qhafHPtt1l6deA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
	b=JZ9czNzEdfQQ2+4Xy9+cw22atboK5DrOx0Jz9PMcI1kY1DI9lFlksSet/e2vvurjdiiB
	 YNhQEApSmBoewMX1G1XxApVmpVEeM2vCbRKAF+kV6uS/WUlUcbfhL4mYXTtN/gcr8STVT
	 zoRcFfbGFFWB26SWm7d1T41BDEO6Q4DSsIunLfACOBQbYnWd6rXhm/j3+O4MuADHwO0QB
	 xFUizSTv2HTw+shPR/f+t6JO1YjMoyOzKpoI13M/IpOcNNrTroy4EAAzQ0OXKQn4R2nel
	 93XtIXQ7PEbhWaJE9BUmeAVT4PDhyeA1CagTYtM2Q2vmshQx22GIxv4lhc8HXUBm00A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivHAR7YJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C677606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 19:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C677606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivHAR7YJ
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70b875f6f13so2427290eaf.0
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 11:36:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104168; cv=none;
        d=google.com; s=arc-20260327;
        b=GaAQgvpWtzv+y8NsvtckJg3JPP/gKb4p4tubmLIp5r0qpUbJ/gyY1vYv01PfNo5XL8
         1B6ewYsid9INyIVQqHMaYX/rRQp7kErTQUlWMXrp1B5WM9QAUmNqVEpvBBYJ46PcJpOf
         CfGAHxPAHX88mNZy2HYc9OOB6MY5rDeRm+xUOuUZvqW2aVphhNa+iZ7OyuFW6sFpOGKT
         /9oJOk24iW+Cep+LSC9grj/WFyF7yYjuSV/NsFHY6i6r1b+hzpLv6KSrg2RbuTTi3362
         AinOwSKDuOfHqLFy+a54/Kjm0CZiZDoGJJwnsI60tuXvnM9MIo9p8cyocgHHzWeOfSoI
         ngrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        fh=JW7e/AOAge/sAzNgd0/aXH3K7GQVg4Qx3zDvqv/fIY8=;
        b=SLe4idoxxuG+cq8D4PqC4CH5+iZrEEFfCX2CmnQm4/hUg6xz5gAT+sBeUNfAp0x6k0
         N9J0HaTDta8OdP28aHBtwreO822kAV1UT4/f/WaTzIE/LW0JUiKzmzjM3TADgAd49k/+
         KdL3Wju3r0ajL7LEqYUyLs3uxeMmq7gr9DLa/J8Nh9L1cHQbUX4jGU0snvtufU2tWJ7r
         bdbiXIFTOZ0mY5tE2QGybHqOiwthsPyb9lE0FGM8TvLuDWpamm2Swwr21aoMu0uB/2rc
         BunHnKXHgihIs38nolpYGef5B5ZAJD9bzRUt1px0nyNGmB+PFBMGaXgIIuEQdvEzEVps
         jzwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104168; x=1797708968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        b=ivHAR7YJ37zzb3t3yYR8oEkhLRsY7fAjfcTbzR/c/7QPKVdO6XFk9NH/8PVXx6Fn8G
         /rkzqF3x3WIjutolURxt3DzVn6aB7mPQye5I1AOuiPtaa66Nfz/MiGqrn6auB0iRTmov
         7PM8s6/FazViZsOwUUQ45T8rEg/Fz+DIj9WTo8nRdDG7Ss+7Cw/WCciaGfLMNTr18LQG
         IvfPgNNPXZk8DRpr+9yrUPcYTcux4BAif7Y9EkkEHEMhJ0e/d5CkxGPdL1IB2R84Lt1A
         b2cnO8KI+YRQ/Hjv5gJ30VUeFHASmmefupCvzZdWSCh1Y66IZrE0y7V64S2hbdbuVG7c
         1hhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104168; x=1797708968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZ6akVeAAM9N6wp1Leh0mfD/HkTIEKI37rjcSGap/LU=;
        b=10G80RSEMP5mOuGmUnf9Lq199wRBx0SqtyyCno2VJJ5s9Dhowo24Vd8j6sr8Mz6HpL
         Zdurh1quomCFVvCeLkjMZkELqjVo+PxUC306ZbCbRPLsBlBdI0SGbnCBTB/ptpKG46EF
         moZLV7aoYomvB7E0czsICrP3iNm5K4erZ6xFQnMh2ijUEVn6Xf7k9P6S9fSReog64g8b
         Q84WtHX1XTYUnIj6LrxLMgkBNrxYOahA9zCmgjPkVEOWoVscWjxGIdImxKwwdQWxZ7/a
         WjqqNZMKWOdUU9G+FPjlkkmIn/CMlVQaHEhTqIFeOOv/OFGGpmLD1MTCykO/ea/0URQb
         eQDA==
X-Forwarded-Encrypted: i=1; AL+hErH3xrnHBoqR8LLH83yvzHwPLW3w/lVjybL+faD187e/os2RSmO9Hdai9nQe4Vgjfg6QW6G9VPiy4S4Z@vger.kernel.org
X-Gm-Message-State: APuU4Z8YR0vmMefN6Hv/6diDYF5TFJrnlGt5uJV+RqR7u57HJ3wp5Rjp
	1XZ/8YX87ivNDqm7jLD6qzfnCzr5hvyB9E9R7EzWCFBYlxQKFG9/AHwPJ23E8dvIoG+tW8EHufK
	dQldK81p2ivdKXdFar+Y5CCrvAaA1DV9nXePC
X-Gm-Gg: AZFdTZfTVzl4QTrMQ9uO7S+EdP7ZDEjYVoVvzgfgnMla1a4+u9zIvG5LV14vFYU8Ynv
	j9DAbPq9SmZUBywQXBFSNFc+A5oWvDI5e+dHw4tyvuN8aGXeNFdoPGDFd/TtUUkVHGROz5V2OKH
	eLnPSdKyrAohMKOiEDVEaaejCgbtsEm34p/mjE5Gk2npvxCBkf/yLVdA+pvHlhvNNu+Yus91QdG
	+9Tmayfc72BP/Pke6dyugYMV6gnwRcCY9n6ZuZbZeNi6xOKC4xOJlylGs0GsnxJAkzL+z4n4Lr2
	3mJmWnksAk3Gmnqof5Eg4r69FsvbxnFR9aSlRHm+Hy3WjeOjsagZiP6LCW1Vb02ht+kiZ/rJQjY
	VNxfhWo0wYha20clyC/5+DbtetXh1By97kqENnIdGCkJ6KI58jDgMO5UFh4QaJb7WSRol5TGe0g
	gH1SA+JD+c78E=
X-Received: by 2002:a05:6808:c138:b0:572:5cdf:78d4 with SMTP id
 5614622812f47-57fea235867mr3074284b6e.66.1797104168173; Sat, 12 Dec 2026
 11:36:08 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211223853.1543818-1-mmyangfl@gmail.com> <20261211223853.1543818-3-mmyangfl@gmail.com>
 <sashiko-outbox-264713@kernel.org> <3173f4e1-73b1-4c4f-b061-45bcb29534db@roeck-us.net>
In-Reply-To: <3173f4e1-73b1-4c4f-b061-45bcb29534db@roeck-us.net>
From: David Yang <mmyangfl@gmail.com>
Date: Sun, 13 Dec 2026 03:35:32 +0800
X-Gm-Features: Aa3M54qMb8TYL3cyoHST3eS7mTEgVVu2lMWmGPqapRorDSUiU3G2fpW8uZq7-58
Message-ID: <CAAXyoMOgxv8=kVjs8v0KFT-nDiF3aTWYyjKnR=H1rbzm4Y91fw@mail.gmail.com>
Subject: Re: [PATCH v3 2/4] watchdog: histb: Add HiSilicon STB watchdog driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-watchdog@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 2:33=E2=80=AFAM Guenter Roeck <linux@roeck-us.net> =
wrote:
>
> On 12/11/26 15:00, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 5 potential
> > issues to consider:
> > - [Medium] watchdog: histb: rollover race in histb_wdt_get_timeleft()
> > - [Medium] watchdog: histb: clk_enable() in atomic histb_wdt_restart()
> >    risks deadlock
> > - [Medium] watchdog: histb: clk_unprepare() on enabled clock during
> >    nowayout unbind
> > - [Medium] watchdog: histb: double clk_disable() in histb_wdt_stop()
> >    during reboot
> > - [Medium] watchdog: histb: TOCTOU race re-arms watchdog in
> >    histb_wdt_set_timeout()
> > --
> >
>
> Too many issues reported by Sashiko for me to even look at details.
> Please evaluate and fix, or explain as comments in the code why the
> problems don't apply.
>
> Also, please consider using a less generic name for the series.
> "STB" is way too generic, and the devicetree patches suggest that this
> applies to a specific Hisilicon chip, not to all Set-Top-Boxes (assuming
> that is what "STB" is supposed to mean).
>
> Thanks,
> Guenter
>

It actually applies to all Set-Top-Boxes, only the devicetree is
trimmed to one chip per request.
