Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269473;
	b=ch3ZpshtgJWITLRI8hzk9W5HKHhhNzqpnq58CXvgyPjCO27Tc2Z9NeS+WztTXcwv+fLt
	 UZeUGonGbAg2BCnIQ2n+BfyIoX763u19WEW/Ty+4spSuJIDplVg+CP94X3nTB0sMx18hN
	 avEOYDoFbWoM8SoZZfQWfDRPmMS4aZSOncYFbJCEtr9+y0ofDXiG8BPMSYiTtaFjoO9t6
	 ZsoO4BxiPR/QXzZnaKjyMCEt44sU7BMy4qWep6HW40p9n7QCoIyar/oEVBPRm7WXnC7Yd
	 LVjsjoMwcIMx+CDeupwHAhdR3i0CNPVl+60GYCRXyvdyoz+o3u3jzbN8Rd4IiG70ilQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
	b=tGKgmZW6bom1AD91PuQySalUc6aSnWUKapgQMeWOh6GDJHug+kgWUj9YWnYFgLybsl7c
	 QVAz+yEVh3sh9OJB38o9qQzisAtrG40y3qZyp3wPdCR5YDMVhiIsXxfNZdVThziuFygau
	 r6qWwTmjuudJ1PqMYW4dhfcJL4lI/xXPvuWATUhl07KPf6KyTjVyB2xi1eQTBysQYRK0z
	 QvbgP32GkQPjWiZHu5W2TgXUcSqZiUp6JBR/8gCGNAgu/pqySR285L8Vo72+dB4WrZWqT
	 lcr9I9QXQNGgQjJ19tr8MCOZNwIzZmBeum7Sw+C0SJsK8l8c2FxWTsFQG6yH33TzteA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqGEnj0t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2526F606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2526F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqGEnj0t
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b0d126f631so32214817b3.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 09:31:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269472; cv=none;
        d=google.com; s=arc-20260327;
        b=YGPpI076aOvmwFOdGIX3Rd1Q8d1E0G0rlxqLwC7W+voVfte2gInkLhAAxdtaWLELSM
         nf4bX5ucNjwimpFudGLCeBKrqQO+EtCh9fAdU4n9x+QGyWutZWhn+zrTOukYsNZsQs4i
         /MbxReoDKA92eTuzmfjBVkb+H/Eog0XBNGfgBy15p/TqD0Bz6beipdpO0Qg30bkvgZcp
         kcbVqahEKyq5MaQZCI5MKC2iijlh3JMfsYw/qVC6P9hMk8p9LIgpmeAsDOMVmm6a82XK
         KI068iPgdE/kj4kwGWnKNytHnjo2WO4o14jKNHWvz0bGB3otkILmE+rI6gZ9EYyMHkde
         A/+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        fh=g0ixI0+bgJz12rA9Gtj9/yZEe7QM1wHCge+5VuGAtwA=;
        b=LSbA3g6f3dGSSl5Cg54Czf49p+H2zzhJaMkiNIT908FFu9WGFUFdbguHaLf7suvRcS
         5Wodi5+SmvsCLY704R+D4ZxUJ45jzRbqptjEbs15EBb5PXoz1a5FbOE0c621XXFmuZqz
         0Whz6W+9IyUlYPkBNW298kxa5VKJooFomx/m7UOXBcZ7DgsO4ZfYUFHbFJ8IIpRM8y1X
         LP7wgjlGLgFEMwQXZyOW+6EWSgqQHhMSrSIwo4uDwstMvDWR+T5mBsWSwzkwkvkgHAsX
         e39Y2fQhXD4T+AXZWdOuLPhNBmxjWEL3oo+2pyVGiZ6JstAD2GFS2vG2Iwm99gOL8a9e
         Kq9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269472; x=1797874272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        b=aqGEnj0taZaEGv9Qfi/3uJK1tDZHKNhyso748EBgLCU9FfD84BUdsd/r8ds15q7+/+
         Kj5FlKna3OH6b+m6xHapGw6Kb5QzDD2huWloAvj/i/t1uyf1I5Qh3PTjmndqpTAWfY2K
         SZaEkbNd91GuD9h5paz4/S0EjL6LNAihMsGaamja24Q1GCdy5uESfdBogQb2jZ0TwZtL
         v7Pc9A7X75Hv0qmCcerkljvafgE5u6Fuxsi7j4C54ylwmjiEM67CcPuRrPoWR/uX3fnb
         WvS6QUtr78goyketFezk7BiuMUh5te+QDiQy/M7+RC3IxQz5fRXC/q90RXvIpGfhAYME
         wIYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269472; x=1797874272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJB7h4dnZNEoTxgkR699+kwdb7GqY1LCBVByY7KmtQs=;
        b=rr6KKj3P+XO5WDx8bVzqW/irqjanyIWv0BZdcTHYy7VOZcyesKuurTpTiJaff66n/U
         stOfmG0swU4HTbWbz9SDmxPpxwowa4aDHXAFg2R83EUnhTknoAEq5LoR4YXtrqiYlkXr
         sw3P/FOfUSPGyek7OA75MxLI3K5r8gKL55YQxFUQKwBYGl6ChLLrCLGk+FWwu+lWVy9b
         aTm8jJYiHN7yqV7VBg0S7+g9w7McCNETeL19U51RRK/I8FdH5NX6dWQu33A8GDlHwL12
         2AT5/HqeYCPJKuQ+Ijy23SFAImgS2kQVsSkcc4BHleZ9uyw4Wj5tVQSR4y6Mid/zD4Bj
         pOrQ==
X-Forwarded-Encrypted: i=1; AL+hErE1Tk8OjG2PpzqM/FF4WOvcgWgzh9wfT4uAUWeI5c6wuM+8lNgiFzC5tmXH2kWVx6ooWwniwwDMRjpX@vger.kernel.org
X-Gm-Message-State: AB4q+uFgPWlHTdhP5eiPN+8SjJVucnogVWUNOTcyZWuhcvGZZeXYrIDH
	f+ZOOLrwgRtFl3xOjIpKY5j6tPRjikk33s6MSrDp2IzShzLFfHdqNpWaOuSoyaU/4LhoMX/tDh1
	D6+4sAe6hpOP9+kvtqgR2lRaQku6KDiQ=
X-Gm-Gg: AZFdTZfqRThBw5+lUxHa8yEzYc3b+72ne0c1Sf9FoiLYRHfEgs6nevL7eaC8nOgbfNs
	r6BV0Z2wpLEyJydrTbutcoJIyL3kt4n1+02pV6XJCjnZKBzj57e5G7zBl0imi70XQWATBdENUqf
	EZeAkg4RA5Hy/bO7wkWs/c0RCfJU1DheTWDITT/RO7EMoDQDeIHhy4BiRxpc2YmRD9Nnf/hDdaJ
	bmLEVrqQplzOciulbZuDy1V073micJ0bCFDZWjsdUuqaAuTA+KLo9hAOb1lmj2tROIKf6vA0ViK
	oVPC89Q45yGOLwf2Qb0h/uePwQMk1uwt9yLj56vq0TUGGrIpvxidu+IA9lwGO1jg1ZQOCokxdgc
	gb7DY7QQ8cCYOVPZ5C+osoCbjK+JlJO+G6Il1Xik57e6Eb1IXSFa2SJ0SPimpLeiEMxKwWE5xO4
	SbKyELKY0oWzd62KPbT6HhGJ4kIY+U1g9iGkEcDZII80rpk3fU5m6iQ1EXOpfOg6W7HfvQWmbJ3
	uOvCsbOMwnNgqrbc+4Mz7riUFVTcBK3c7uq7/dBxLndOj0ZmAmoBWYlfbEWLg==
X-Received: by 2002:a05:690e:191d:b0:67c:2755:712c with SMTP id
 956f58d0204a3-68067e1bf61mr3403147d50.49.1797269472151; Mon, 14 Dec 2026
 09:31:12 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:30:35 +0200
X-Gm-Features: Aa3M54oIe1uZbGMF2N3ZZ0KQ3SPv0bE1IOvGjYrKA3uhxr36l8jHZxC_TOlnxLY
Message-ID: <CAHp75Vd7eSK2ArEThxbrPY-wSOfNZR7MKjCcxURoW_Xe-KH9UQ@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> pull-up / pull-down resistor selection (register 0x0d) and enable
> control (register 0x0b).
>
> Expose both registers in the regmap access tables and wire up the
> gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.

Ah, I don't think this is the right path to go. The proper one is to
consider this as a pin control + GPIO I believe. We already made a
mistake with gpio-pca953x to not converting it to pin control at a
time, and now the burden is much higher.

--=20
With Best Regards,
Andy Shevchenko
