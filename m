Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293701;
	b=V6olHiKCfy744RLvp8MdbVUL7309vwzJCkA+Qy6zDzF0I8e68k8Ut1TRz7JqC1qGwKmk
	 s0E4IN/l3DpSzEFax2E9YeTnC/N2arHEOqoqqReXmrYoFU9Qydxt2Kld7R6mxHXSQgwWJ
	 lt1eipqzePI9/P1UADVP1/yJ1MY0oo5mIOq2ysKsuagQdFseit0xjMaFWzqpQ68MHbntO
	 Qdm79fv5HWxDEo49vUWcIm8PHRBqkIQFN4SqgoW/a38gl27DWENzny71MSGpfjbKKAx5F
	 Gq1dxrdyVtiHDN1kEzRPGjXOM13oRfoUEycPSYgodc0L1zjc9xZbKJQ/QCxwLGXlzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
	b=Y1P6LR8M1rzfZU2WoVkO383XhIGrewSyIDnKL9DXnqAb6E2x1nOANqbaQ5r7Pgm5jNFF
	 C4XWzBxZY+loJt+aH/dYFhB/PiHD1XYIceOJAreufbkj66FDHo1mhThnKmkgIGN6i+iM2
	 I8Wayn9C3lp3GWzUYIXTXWKNG2sKfo7z7pQfBQPOZvgrrb5mUlIpBph/vkaIjOvrvFBzW
	 ECDOThA3N1M398WqKpYfnLZ35yFVsFIvsOUWceybpi2GOAKADmmBu7CN+aMV5AjAPuea2
	 AwWCqUK0xePQMi/pInG3dm8IYEVvkP3T1g+RHcC8IIpKnSLlB6RI2OBBDQxxYAsASuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VV56OlWJ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7622F606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7622F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VV56OlWJ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo532112f8f.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 02:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293700; x=1796898500; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=VV56OlWJpkTDetRL3dvPmM/CPQzEuV4Inh1pLSVJN7I0AvbZJPwYaFtLJd5+qtuP/o
         R3N0qt6IGjS6JN9JujIXyw0wcxMpLVf52wsVk357AjJMCPA2Dc6ZBGL+4bpUQ9snkIKo
         BYjSjRDV4xvGtTjQAmSD1qTwSXBafAWDGzjRicbiccGSIDVQemiALGau7fn3qmTNeVBz
         aiWw5cxE0rs55U/jM4ek6HvIzlc8EMr02YJHr94UP50EjWRslzKM6ullfjdHvjyFSoGj
         kMgiryB9ozG4wacNRpvnfN2eWJqz8LjbRtA4IHZthh3I+LVcKNtRdoQz0hl2xTYfFyVN
         TkqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293700; x=1796898500;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=Y4b+xMgzkz37yufABMkM6nOtN8aQ1FJwed+192sae1MPn4aakqs27dGmNxhffWPCjt
         ElT8GW8HWzArtP14ADWlcz/+otBilrQfddjmw9m/xyQC1t/REgTOEtvI6qTECYi4gknO
         Lt984u6aLEtRoZrOEygrhSNmJWaDfD0T3an8ImtD3pNx1i9d/vHQ/1utcsXjiuknEKEC
         Z5YUGAV3qUGUXniTwYraRKPSA65Dps3myQVw1iJ4hD0BmIXil8b//d2dGE/79CdBolVu
         ZdavQULSYr6FMmm6cZ6WE4jNfnUUjKw+ezCHBfBF91GE81azsKMWtjevjmyQujUGOuHq
         tnmw==
X-Forwarded-Encrypted: i=1; AL+hErEnQ9tzxMmtUGuyyHQLJnOUrqePB5CUHQmbebEGrOoWGv94GsnR93EKAen6slH6/rc802k3a1T9Ngk5@vger.kernel.org
X-Gm-Message-State: APuU4Z+vCoPgdG6JY5GW6yfyerfVka6CkIiBD8Qado5j6EhvAZB47wcu
	HOLkLBAbildeLAdWskxdkFxc6nF+FhSw2aCjOemh5GMULN+tSS2y91KIZort/o+uX+M=
X-Gm-Gg: AZFdTZc7/+CJmLUFqzhA5E+WzpHbUmEzeCGqzehGnLfbQJXwRRSt8Gz+o6UxXi9oKXQ
	s8jNa2L9kHXB0BdNNM3I9LjKCJhTeXQF409wnOLcDPIhLJNGQ69tZqbam7md+6TOkobtyyodsqp
	SVVqfc6KhyfLJoSFFYaxdHFRYQ3ZHbrS7oq2y7eZO0vElLkh87AZl/KEQSAAqcvMLB/kE7kzPnz
	iZGANOJZ+KG7KSDN67XnXyu1JHTTjsHPipNo4YmdEy6lC6mzE0g/bdkpO45jweMhUKKF12KWiVc
	Q/6IJpyUuc8/esB9cbBWaDKQgAiIqeP8yi6xgqLumo/mZVCnLRQItzoAOl5Ix+KsOXydCjv84tH
	mAR3+9C5h8IRGn3AcfLBKizfFRPBvJZGGiRC0mtErREqK/ldhAgIY727M1KSkfgGMzSMOLinmko
	eaVOSn78vRG71w0gsJXnne7o2/n6MeSNjSIpZSg2gYsbniru1U4KUf+6F4Ar7Tl/BjSe1kZfZGH
	8J+qRAkVsacfX9UdLktYUMT57lVavlmDSkzPmWDOg+RELJKSBpqk7LuHG/3fLbKFXdpIS4hSMXm
	s1aUAHx/Ib2MKFJTA29oDFba/8iGYSceYQ==
X-Received: by 2002:a5d:64c9:0:b0:4cf:f441:d72d with SMTP id ffacd0b85a97d-4cff441d8d3mr2272349f8f.9.1796293699937;
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm5237882f8f.59.2026.12.03.02.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Message-ID: <9b9d07921a05c8520fc53552f7c59ed6f7d8c2ac.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <lukas@timmermann.space>, Lukas Timmermann
	 <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Thu, 03 Dec 2026 10:28:38 +0000
In-Reply-To: <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
	 <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
	 <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

On Wed, 2026-12-02 at 19:15 +0100, Lukas Timmermann wrote:
> At first, I tried to do this patch with regmap as I thought it would be=
=20
> cleaner. But the touchscreen isn't really register based but works on=20
> single commands. As far as I understood it, regmap has features like=20
> caching, bitwise operations and handles IRQs in conjunction with=20
> registers.

REGCACHE_NONE is the default, and custom framed SPI protocols already use
devm_regmap_init() with custom  .read/.write callbacks, e.g.
drivers/input/touchscreen/goodix_berlin_spi.c paired with
devm_regmap_init_i2c() in drivers/input/touchscreen/goodix_berlin_i2c.c

> So on second thought I kept the transport code and just did=20
> the split.
>=20
> But I have to say I'm still learning when it comes to kernel=20
> development, so any advice is always welcome. :-)

Regmap is great, as you get tracing and locking and debugfs for free
and it's a nice abstraction and you should be able to get rid of the
manual I2C transfer code in this driver.

It looks doable - you could do something like regmap + a separate
cmd(dev, u8) callback (like drivers/input/touchscreen/tsc200[45].c) to
allow for the 0-byte payloads (SENSE_ON|OFF) and custom SPI .read/.write
for the framing (like drivers/input/touchscreen/goodix_berlin_spi.c)

That would reuse devm_regmap_init_i2c() and regmap locking/tracing for all
data transfers (except the 0-byte payload).



Cheers,
Andre'
