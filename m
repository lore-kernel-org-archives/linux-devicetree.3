Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959536;
	b=A2IljbCpGjzzVWZi5JFouZc2aW23go1tp7q5cVRK95GnLI1c+iSlVoRVF1afcw4GWrrd
	 z8GNX7d0gk0wnXsxcdYfJpKzHIG0HFfx7rJHnEGPjJiAWPztG8lz3hBgWrnJbtuwd+iqd
	 w4DlbLBwMBje2Yup0J5Z6aQDIKKTYHqDSPqvBVMTschIDQefeDdMi76tej/xVi1tedwmD
	 kkqMB077Bmcd9z2GGGhfvyhgHsc9NqQD27In9/gXo6NM9VRVEEt5+DmyO1ylkrWFrOFyp
	 0NXavpMh9HNyE/npH8pVh1s6i/gKba4lctIbiAKVfawVf0Buf9HNPwoJZ5zZIAKWtBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
	b=ltbgzYdBoF9BPNACyUbaTDp+D2s2OGfBpKqV4QdhAkpm9pU72eTUXhsWAidI2yTwbRlf
	 Rsy+c0BPg0sYLLG5tqsvmDGC7RMHqIBLdhCe9SMeAo6tNB7LkrGYFx+4ldsTXRa9bAmEv
	 jIrt22/Cr9o6pK9SV7Dg2b1xCgJofdy6cS2RxDzeiNYIEezX3nP1Tr+PKwAYwXxVZUOiS
	 2hKN4E48SA6wJ1doM9M1kgwpa3RpudK5uPtx3PGIVIhOtlEPbrlTioJWizLrA8J3VotAA
	 3OgCglntuU82pWrKtV6gE9RS5HlLOQMkCXV2ShOvreSOGYNbJe9zDuHAVyAY7LF2ebQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39C5606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CufCONjV
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so675767f8f.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797959534; x=1798564334; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=CufCONjVIblYr2SrUYrjT7Qvr4B03I2gB7sxlm8UfxaTbmXBuvK4m+FAw2+i/tyMmS
         bJR6efkE85TVJG2gDribkq5TyhkyPsM+66TdqU6LCkX9uE7NaQdVIRn2mVaxpf8CwQRH
         feJRTokqbZWe5uEnno5VT1lq1Ry56r2HT41dgEW9iW9igL8MmJfROz0A7xkSsJPraEdy
         o0cmmrh1v/UVG515lfjOm5UjK9CnfuRSAH3vNlgPckoL4INnjPZAf6DleA8n/6nAdarL
         tCfQSYW1FGdId3S8RiNJbKM8gkg3cB4stpbNJKabJVqr5vh5VYxEg5osOSvKXtnpnNQx
         K6Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959534; x=1798564334;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5wrDO+MXfFCJ+PvVr/Ph5bGDdCYQ5faUgU+6aVxy614=;
        b=T7RXAs6MLXX86TkfWhh14CAvcZ3qwOSt8cyt8yR7tTFNz/mDRHNcdas1tcNDXTU6Mp
         47V4IOZ7MPirnt5UmqwWLJ3ghEIhjOVaVixErP3rYHxf12ivwSO5cHM2sHA0RJQTf+zc
         23lT67hcoJgsp1m6gd51U7cygPr+uK8hBwvSwxjRabpbmyuKPu92EzoRMQ/5HqFX5yjI
         hgo3NQCruzomoJCTKpQS4LLAWsq12G4z1ejpK7R38XxNoMAtb6DcY3bajpJtci2IJ7Sg
         iJ78pQvayheeCRom2uwOOY4LojEvmpmDRK7Lws7Jo4liyd6xueY38K6hLBZgCj1e/IIK
         dHUg==
X-Forwarded-Encrypted: i=1; AL+hErHv/7uR9fjVjTDlOI86f7Dih0d5WOURi8XlwXvH7H73lLT92sP0NiJfS4bnTYR/zICY6eNMUuhrYpJ8@vger.kernel.org
X-Gm-Message-State: AB4q+uEZE/FXEHA9l86bFaymEaoksRFJM/iIOB2PGGxqXpjRNBfFdnm9
	9vY5PWyJHIKtggCPRzkEjacE2Ytm7WpuyROyg0W1dpZ9+JLCCEqyTmsoYCnXqf+b1n4=
X-Gm-Gg: AZFdTZfWPkW/Gg2Gb4iRLqTuatRrU0AiKc5XYjLl3BMgcNM2xeRtNFctt7pdpRyo5NG
	3tXQPlPi/wf6+Uf89H+boOQaeoMpkQU659V27hdbMI40oQpTKXj7yHjVt82ZEewWz/rDTK8ur/9
	3ZytzXybDrwTHOHUbafSKXUawj6aVaRnnwByL1xlYK1o4i712OgWb3kc2iHatBxnqYJWTRI53T4
	Pn7F37yQGlLhpZtV8Ov+oSZ8ebke33ek7/dYhvjR3HBNXwX3XstRp6HCK5iCn6KPtSYeG6nbyJW
	aynglmcNGMyKXSJRowUsjrgB5DhbZZGRmYI9f5Y7M5x7ttGXuslzan9yMn3Tkx35e+z9JrBVHK+
	SXY08e7VBOFycx5nXhKUjpwUNWPeN3GU/qrquYqmv3v4YCdPpjxTOxBwmUu7DKTti1HduisbFXN
	TKsYsMSbhoYC7QgnQh5mYlBvvg5Ie8vnbGtb9KESDGdrs/uCOWC3ukVEmNDCQ72o2goT+gux3zO
	SUTKzj0RkJM79enPLSqanYx7mfuMe6pQLblLihS+fAZ9IOrDK+piImC4gazkJeU2sNVntN9Bmmw
	kgPktAwrvEpNyNM0H9GzOUpEsLPw77yFXcoWt7GnLO2dXs0lUh+GQWs=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr17239525e9.27.1797959534315;
        Tue, 22 Dec 2026 09:12:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm21039249f8f.38.2026.12.22.09.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:12:13 -0800 (PST)
Message-ID: <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Tue, 22 Dec 2026 17:12:59 +0000
In-Reply-To: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
		 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
	 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
	 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jiang,

On Tue, 2026-12-22 at 08:09 -0800, Jiang Tianyou wrote:
> The chip does have an interrupt. The Samsung driver maps one source,
> IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
> event. The binding describes the interrupt line, but the only child
> I register in this series is the regulator.
>
> I'd leave the line unrequested until there's a consumer for the LED
> event. In particular, the parent shouldn't disable the line during
> suspend when it hasn't registered an IRQ chip.
>
> In my held local v5 draft INT1 (0x01) is marked precious in
> s2mpb02_regmap_config so incidental reads don't clear pending status.
> I haven't written INT1M (0x02) yet because its reset default and
> interaction with the flash LED block haven't been tested on hardware;
> would you prefer masking INT1M at probe until an LED child is added?

I'd prefer adding a regmap_irq_chip for S2MPB02 in sec-irq.c to match
the other Samsung PMICs rather than special-casing it together with
S2DOS05 (which has no interrupt support at all).

Both S2MPU02 (regulator child only) and S2MPG11 (no child consuming a
PMIC IRQ) already register their regmap_irq_chip in sec-irq.c even
without an active consumer. That way:

- With 'interrupts' in DT: regmap_add_irq_chip() masks the
  interrupts in INT1M at probe and avoids potential spurious
  interrupts.
  For the remaining undocumented bits in INT1/INT1M, you can add an
  _UNUSED entry covering the rest of the register (similar to
  S2MPG10_COMMON_IRQ_UNUSED / S2MPG11_COMMON_IRQ_UNUSED) so all 8
  bits get masked.
- Without 'interrupts' in DT: sec_irq_init() already returns NULL
  without requesting an IRQ (and with your patch 1, suspend/resume
  won't touch it).
- Future child drivers (like the flash LED) get the IRQ domain
  without needing another MFD change.

Marking INT1 (0x01) as precious in s2mpb02_regmap_config (and INT1M
as non-volatile if cached) does make sense.

Cheers,
A.

