Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620789;
	b=J0jBqBns0q5q0pyRrvtbZmMr4V9sn7ujC2H+kon2a8zLST+eBgL6L5SDlBqXbTF0zGkp
	 i8X5xDmCndeS+gu9jFQUNBFcxLfKf71dWDQBvytKlRRkljPlCzkp7tMZmpUgP3a9XUR5g
	 1v/zS6AtWX4D0oUyFfIaDB5n1rkbJO60+X6UGEm9INSAtHutsNmJQxwwNegn8+eRRihCj
	 RsijrZGcfNMuYk9KrqEMkOJweaqCHaNtBYcpjYopq4i/NoQretE1hRibUULGhdQCw+jJ1
	 eQvqDPGy/0odHwVP/h+jb/319mRcf56TSlni23XyzGNVJtlcVJPwKv7hapqq36+OHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
	b=pGsmRkl9TO4cEtmNT7KhEHVhZcFpF22M11+XNzVcL4/H1Ai2w8ZDd1X8DnkwHqDOslyU
	 pX1w9yPFJ1Vw4FD8bSDikP920o8C4QL0pJ67vxFIhd31SOZfuURlUXK8itOD5vCOi1Ui2
	 pFET2UbeFuEhrXyOc1CWNyZGeVynuDYshFGDAyRyjeHeHiLTj0Wv95glYsnpNlvTvGrUd
	 bAbhfzp5AoJzBNubE5WcKFp5YU2/Ondzx1hq1JuYArfB3000XDyTF8hYdY/IBuW5uC7fo
	 Dpdgp9blwutpbf30pvIlhoSs0TgnEySg/kUBL7DcMAr7SL7QShSEBzGV6HDCn1T5hmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDngSLi;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC2C5606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC2C5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFDngSLi
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so628026f8f.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 11:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620787; x=1798225587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
        b=OFDngSLiE75Fok/dBd77RnA/mamu04+CLfuIcEcXc/LSP3rrfCrwisU+E8N82ttxaC
         TNSIXT8gRGbF5k7kFGWhn8PJRvdFoaC42EZ6LvCLJhVW7g0GZ2h6WAto6XWWGUFIhDta
         Q8o4faUecozTkNVDKQWLu0A/K6vu275+afAqcUcmGhucY4IcTLWP5n0xJCcCBNVB5MrE
         YZ5+8Kf+jkv4882NDgivO/70Y+jcoOQkff9zFVF7uP3zEK7tRtyal77EW6ch1Dz8x8A3
         zxdm8cHszVjWvnZZbdfRM0schE5TSGtncxuWBZEnCeVDUj1Z34qyHFv2QWMo5/IsRxHq
         4Bqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620787; x=1798225587;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+gLv4IvtxOprIHcRCm+5cdhDXwccdJuA4VfnVmK2PA=;
        b=ZPs3z2DtmXAzGl85LlHG0qamLpdztxt+hWXX3pf6I5EXZdTvQf/oB58W2lwV0h6zpy
         5KAI65zl+i01Z/UBA+mduCV01LLA/JX2WtM5M7K2ZVHlARW+UZyAH//ez+ocrynOxTFV
         JdNwC4cQt2Wiq4gRM40Tj3UKo2pzk0DO6dvLZQP7WKzUbJqg+1kbgx18CVPqJ6C4c5q+
         TCcqN6ElxbgVJzwcAHjm0sEgjkz4qRo6ts39kRW6BBHqwWIneK+fxTrB0dIIONXlFFUc
         xaafn//IT0kYrLtHW42Wq0WLwH078+cVSRPfRKSROVOq1zc+4DwQL5Q+RoVq2nUEWoH+
         B4IQ==
X-Forwarded-Encrypted: i=1; AL+hErF7xwQP5wi6/GkHeVEAsR3sS8uWaPIv6KRUfW6b8tbbk1RU3UmwchczE8QKL7A2YXh11E5UYN6zMpkn@vger.kernel.org
X-Gm-Message-State: AB4q+uFEBrly1V5+i3FMj3B7yuKVuF6kSvgOROrP5vorgG55vHSZG9CB
	gcG9fNh+PUdAUsO/7IMja94id9tBYriW6LLXZsJT9sO/sdWG9t5TBpE=
X-Gm-Gg: AZFdTZe27FgA8QLPNoCbH4wHKqJ8qLihTXkIHDllLI78qsiw4hoUKlLZj8m8WrXZ3LN
	0LEy5fXyvQYMNxcBChYS6qt11yNGBjx5P+yQYmY8ud2CvgQCZFoYaDOzxgSueHMX70+QwZhyMZq
	PWWuJvweJa/P5J+YLw1tIp3ZJavsyRDuKzCkkr/NtMS/GMFVf15TchF6KOdUkQJJ5wq0o5fdHC0
	dSFsGUhrP64sW08Dcjf3e3xKAkU5MFQuwcV8osft3TuibFtZ6cS9nnUehiz8zQd4suiD211PFB4
	QRV4zoqXWHWouaBe4Ssnb+BTj3pIPmz4xnN6KhhYtFZNsIia2IR5ixM6vfmdfg++egOqi6dji8v
	eC/2NjhpJerIi9rBnSW+nUXma8gMBzCtfMOyM8pl6NIfh+qvWu53p/Dk2Zpr4umAHeahfu991vl
	G9WQzdErsDkH/D31vtVZuiDwKBvhgJ32lazviJ1At+4VjkDPT4nYv6cOD/ueDBh4MkpFu+pXSHg
	2pBjN0g+rJLZDxfKQllq7RaXmyL/4TdvTChfjc5meHJTRDJXAh2BIbu27etAQucYBHVvcTs8OZA
	kQMG5NWLw9F6f9w5dqjAJlVJkRr0s5Fr1DHJPjVY+FHbvwWt5z2FhEwK0tVaVJQKnVevUogDSd+
	F3i87gVTkKt0FJOx8BrqBzqsh0Tt985IGOspr
X-Received: by 2002:a05:6000:1843:b0:4eb:65e7:b4c6 with SMTP id ffacd0b85a97d-4ec1edca97emr13163128f8f.25.1797620787113;
        Fri, 18 Dec 2026 11:06:27 -0800 (PST)
Received: from gm-5411 ([93.145.31.94])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm15022117f8f.49.2026.12.18.11.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:06:26 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: andy.shevchenko@gmail.com
Cc: brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	francesco@dolcini.it,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and reset GPIO
Date: Fri, 18 Dec 2026 20:06:22 +0100
Message-ID: <20261218190622.46273-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com> <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com> <20261214204345.140939-1-gianfranco.mariotti94@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Andy,

On Mon, Dec 14, 2026 at 09:43:45PM +0100, Gianfranco Mariotti wrote:
> On Mon, Dec 14, 2026 at 07:28:37PM +0200, Andy Shevchenko wrote:
> > Since there was no support for it, just use reset APIs and reset-gpio
> > driver instead.
>
> Good point, I had not considered the reset-gpio fallback in the reset
> core. That also helps on our board where the reset line is shared with
> an audio codec. I will switch to the reset control API in v3.

I tried switching to reset_control for v3, but hit a couple of issues
with reset-gpio. reset_gpio_probe() requests the pin with
GPIOD_OUT_HIGH, which resets the chip on probe and wipes out the
bootloader IO_DIR and OUTPUT settings that fxl6408_probe() reads and
preserves. Also, when CONFIG_RESET_GPIO is not enabled,
devm_reset_control_get_optional_shared() just returns NULL and leaves
reset-gpios unhandled unless we keep a gpiod fallback anyway.

So for v3 I went with devm_gpiod_get_optional(dev, "reset",
GPIOD_OUT_LOW) and fsleep(1), like gpio-pca953x.c. With
CONFIG_GPIO_SHARED now in gpiolib, shared reset GPIOs work with gpiod
too.

Thanks,
Gianfranco
