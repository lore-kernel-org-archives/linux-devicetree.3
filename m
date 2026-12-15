Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330910;
	b=e5RI7IkuMW7gLeV6opfPDDNenn5vxHyml7v/oUPAdG3Pf3jFAnNE4NzuVrA57ecFrYFw
	 utavfofz1o8ObSzQjHEdM41YOjM5/kCTuKGZgnvk6PNcMiuL++hK0ns2owLlXB5C2ijOX
	 UimT1S9M7nXeCBjofax7gN5HEVVwX/t9R3TWyyFiPeKP7BRzz2B0JSiSCyW5iP0e56cRj
	 bbO30crP+WkQDbLTzj4LOUQ8oT/Wha6AlWgdpPOxvzBAL4N+noEIdjpK4WJ2l6QKZdSy4
	 BskEc8sVBUdUDXUMKlB4vxoCb17U8AGAW4Uw3NGigv9G90sRilCbttScotJz1tMnVaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
	b=ABaTD0KBlxtCNpb6z60pMBuG0ptrTQN3OIP/p6Si6ZQqdZL+4ne9g+YfZECpgh9xDmR3
	 m76ZwFoaCEiTDAzUgKrTGwdWGNf9gixx/9OHK7v5Empplvu/+RQ/3iAyUb8z5F4841hX0
	 dldx2zfwn4AYNWbWCi1fLC5yA1++t+vZVOF+mgzE/vmgqRHTvFq/HjdBRmlwq1J+qZmHm
	 my0zkRBfUTEDUDvR0FAcbaCcujOJ8tYyxk4gBwpv66vVKPNPtXSbyrmtQN4+/2DsSfQBy
	 uYAqqhxX1LfHrDAVcRzanMfl0TIrMMdLnHATNotm8rXgkZiImc01CHI5p6sPW14rY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAY7HFF;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFB7606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFB7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WIAY7HFF
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so4292395e9.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330908; x=1797935708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
        b=WIAY7HFFg6Wr5eKqJ0i1VbzBFWHom02RgndcZ4qbp5ziCl2GyX3+mXPC59CuSnYG6N
         rYUmUXyeUAE6lHGWh4XgtoWKgLe35Q413fFl+DjjoiIXMYbBmuirEgzgcD2L4jlKOv5Q
         ywzbJB/CM3W7f5hUxehIxWIFMDQ54i88d3hONkg1/t6xZjTbCqoKc380/7MvH+5Im7p+
         bKLoTow7lR/1a+mHtCLxizxACQrObbajD/0QLc++ORoWCD6A6E5Dh78P4TgPi5cDZ/g/
         y22Xl8Yph+WsxvgBXJPhlbZ74XfkQgZDWxTvjH0OQDJHa+bnxg7BW/wrVRNc7KYWca8L
         zZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330908; x=1797935708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQCVlgt/G34jJwgBskVbirhldNIs6m/vCD1Xn8qqGPA=;
        b=qkEnhp+KdT1vo7Tdv7KBRAd5STkyNRd0IvWt0GcCnKlplWrBa3VeZMC6ta3Appi/pA
         I9fVIlpiyFLz08B6KhmzaQ8zZfPW+HwVwcQsAKLVbW3ybTmLTRJUybmaAQgNxG91Kmae
         N1xUXIfGlq/Kxjn8xSLa85vJYV7pSAGoymQHCkBq61lNMbE2cCe6QxF2FZ0dy2eAslTt
         VLL6dP+5DqIFguZWjopOur5XamWXAtVsaJa+Is3NEniw9OwF3tHx5m3YNK+W1Im3kzy7
         uCNxt+71KxAC2ZvnQm1PvqENVcEh+M1vybye+IHYWQ9pL2T/k21OGXNFe/4hthn0/eKL
         RQbQ==
X-Forwarded-Encrypted: i=1; AL+hErGO6j4O4jj9+wM2ieDBmaLJnKxCkyBLbPnH8HFhusXwLsU9fnURBqJhZnTEFlRfIc/QWDXWG5aVeMCk@vger.kernel.org
X-Gm-Message-State: APuU4Z+TGKjA/lwjR5lQhp4QOK2xJqWKqmZVeSXieUQLOScJL+250K9G
	0JshH1XHYCgSxSrjUNEHd3Q6vUUvud/kmx4ESkbvw3g4qW5Ir/2SazWWPi7i0RI=
X-Gm-Gg: AZFdTZdgH1i1C1KzsmN/+59Pbz27UDz+ly+nU16ypeoV4KlU+Xsa3mXXF0Hn/WLrXXQ
	UKHkyI9qsSJlx55Rit7GXV9+plMWoNUNXSP98WdOX13eU3vRNRRhQ/C2kGlTvKASugWCHzczm98
	1k0aMNfeV8JZjJtB+Se873AeqXJA0fIkAzvq32Hgzw0R6qn2ZImWWmxxuJRVc1rikrMrAeU6say
	o6nxeV0p5c84xJc1gkfRBhra7KSxlD9iaB1tXB/HMn70W3iEiDmw4Z6qw2Y4zDyb22yEhPz3kl1
	4GpCHgS7Jfhk8+ncAAJP3Ks2ucWklw/wdiT7OPWfjW29O9fw2Inr7bwTnCkeErmySnCGOBO/v2/
	MNxENKPNGmnl5zjeAhnqWppRnbMZOwz3R8dYU+KrhvHlW0aqp7uP+eaRmumzP/viboh33m+Dh80
	8XtCroDQoTKg+bhSVvIlqEN3ig+zXZGqVgOdPpvXncO+jCo/LKNma3z4vCBDVYgfT+zPXIedimP
	q0lGlGRGZZJcDKEiiy4yZIVRLJu2UOWg1hoL2VGQ2x3HlZeK4MnGKFALpQnA4CvTUtsMFmtM/qI
	XQuMOyLKBVmPVMg3DKD6BCA5IkLbxQikuJ0U/6rD+G60f70kW6P2TiTaQA1iLENnEN5HqZWs46A
	MciCvYs+vJ3KbaGuQssN6M04USHRYz45dyc8PVWg9
X-Received: by 2002:a05:600c:1d1e:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bd8c4ee649mr28520235e9.26.1797330908353;
        Tue, 15 Dec 2026 02:35:08 -0800 (PST)
Received: from gm-5411 (host-94-89-17-99.business.telecomitalia.it. [94.89.17.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edca3b5sm2726550f8f.44.2026.12.15.02.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:35:07 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: francesco@dolcini.it
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mwalle@kernel.org,
	robh@kernel.org
Subject: Re: [PATCH v2 1/5] gpio: fxl6408: Fix reserved register access and disable burst transfers
Date: Tue, 15 Dec 2026 11:35:03 +0100
Message-ID: <20261215103503.10580-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261215060043.GA6383@francesco-nb>
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-2-gianfranco.mariotti94@gmail.com> <CAHp75VffHUre=AeXp3f5Xb9mVTH7=sKBW5+fuv+WWY-w+dviyA@mail.gmail.com> <20261214203913.140479-1-gianfranco.mariotti94@gmail.com> <20261215060043.GA6383@francesco-nb>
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

Hi Francesco,

On Tue, Dec 15, 2026 at 07:00:43AM +0100, Francesco Dolcini wrote:
> On Mon, Dec 14, 2026 at 09:39:13PM +0100, Gianfranco Mariotti wrote:
> > Yes, multi-byte writes actually fail on the hardware with -EIO because
> > the chip NACKs after the first data byte:
> > 
> >   # i2ctransfer -f -y 6 w4@0x43 0x03 0x08 0x00 0x08
> >   Error: Sending messages failed: Input/output error
> >   # i2cget -f -y 6 0x43 0x03
> >   0x08
> >   # i2cget -f -y 6 0x43 0x05
> >   0x00
> > 
> > So when regcache_sync() tries to sync 0x03..0x05 as a block on resume,
> > only 0x03 is written and regcache_sync() aborts with -EIO before
> > restoring 0x05.
> > 
> > I will include this in the commit message for v3 so the actual failure
> > is clear.
> 
> For what is worth the original FXL6408 chip this driver was written for
> just works. It seems something specific of the new (not-so)-compatible
> chip you are working on.

I tried the same command on another board we have with an actual FXL6408
at 1-0044 and got the exact same result:

  # i2cget -f -y 1 0x44 0x03
  0x1b
  # i2cget -f -y 1 0x44 0x05
  0x1a
  # i2ctransfer -f -y 1 w4@0x44 0x03 0x08 0x00 0x08
  Error: Sending messages failed: No such device or address
  # i2cget -f -y 1 0x44 0x03
  0x08
  # i2cget -f -y 1 0x44 0x05
  0x1a

The FXL6408 datasheet also says under "Register Write / Read" that the
chip does not support burst read or write modes.

With the driver as it is today you do not hit this because normal GPIO
accesses are single-byte, and on resume regcache_mark_dirty() skips
0x04 since its value still matches the initial num_reg_defaults_raw
read, which splits 0x03 and 0x05 into two single-byte writes. Once we
drop num_reg_defaults_raw so pre-configured pins are not mistaken for
reset defaults and skipped on resume, regcache_sync() tries to write
0x03..0x05 in one transfer and fails on both chips.

Best regards,
Gianfranco
