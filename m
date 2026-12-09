Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801689;
	b=qe4nK8Ry6Pas7/asbDS8TrHOA24QB/QQkm8pTOaxoxAWQsOZUKJ+NbVLpLhaRRIXfY1z
	 5hRP8BErB3ncCECcRqX75aVeB2h7JQjUE5nvLCz4V0MWeIPVR99a10SRblNppm28PUgg5
	 xentNJ4VxPdQb1nAzVkUrj5dCMlBb9x9GYjoNziHsj6CISSKXbAY4FYlmXyn8tg8AVvJn
	 YgSzusmPY00JU7ZBrkTy/RwevGDYh1JtgfPJtRhcyFqzB6O1KJagGF5RcdN9h/ZGjUrmp
	 1Xiq5xGoolHwW3gPfNGAK5frEIh4QwMHxkw1wCSGKEeCdISsOFEYju4mVHnSt8yY8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
	b=QXo/sIC1U8G7PAyvgCSAdCVnjwj25VGgvnmzgGKhGm8E02aI2lc9YJu1UJvK7gyJbGuX
	 K9hhcZ/JvPGSgsVSmA7o57TncgqTg0lszfkyeZFAdv8ZSDku0uY2aEp0pm4InngJSZknS
	 pdNDYUfH9LDvFmLWYEqPcQw8kCYsUxLUtHv4VMjIOw1rOJwWWafg2AQRYv+lP4Sdc2NdD
	 FsSb4y6/vKBeHk7zm8SsiqrnAkrMtC1F8UHpORk9op8fez1ilAOPWVlx94jGtGEMko2Jh
	 KJMcFxmR5ANNcjYA6cm9f+Ba6oV4EQtdWa7y31miRBvG5Q58rJ8Cu4kWdtchbvU4FBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clJwQqgd;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA0960A6F52
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 07:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA0960A6F52
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clJwQqgd
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e3b22e971so296065f8f.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 23:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801688; x=1797406488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
        b=clJwQqgdh6TibuNEqNxls2K5rf/07PzwNEHDzHJm/AbLJaXAADBJ67doRmdFFYkDjN
         Od6OEqbdFKej/ZpnrEBzV3wEx3L/T3x++5DT8K/OmhJo4q8GOJE+BQbMSQYpi7bnxEsJ
         HwJn88x3hUQvJEaQ1gJpfhFxiccYgo74aaB178TKR+UBvcZf4VD+5jkIHBM2Zvka48lJ
         W2P+oLVb0u1+x9pimpRNBqGCUiJ7JojFR8NMMNnfbcVHdmWlClQllPOvsHCbsyg8SnkD
         U8uTUF08Uzza+juwAQjW9Jp/Cnd22B3NyvX9U8oJEjrmKuECLH/+c4vfw2jT1b24ihpd
         hwhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801688; x=1797406488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7I/ekKJSaq+otUmE0+3Shil/fuTtVvVE8/utMv8pMC8=;
        b=ZqmjG4YxAokLj4bGFQd0YRwGmISylM58GmlJCA3/SV8BXj+He3yko0hrfqIKTZow5S
         bGjdkoDqqKla8h/V4FsOXqTj6VqCpvolJq00TpymUozKT7lolBUxE9Vn7wnmWCcYzNXn
         i6jprxjw5tBE4vg6/gcmOdsPyTEROr5qrZstXag39A+2WW//H23RHEXggJx0MqRz4Yll
         DkVR1Pwpc9lHiKXuKmBpxHBemp6+Pa22DaH5TghJrdJzw0BqcdYxCtCQFGS8bH7ehFdN
         T9YmUxKLgUBJUeBYvAcgSzBm8t9iqOJEKTkbbmIlPyLsIoDhgjZnOsBOlAdgCSiaYQFE
         YEIg==
X-Forwarded-Encrypted: i=1; AL+hErHYBzzfwNielZWTcZm/4ljy3LS6TZinjAx2f8h+dOgzIcS0qsUXwzfbR9Li4Irut9ehfSF97rmhrka4@vger.kernel.org
X-Gm-Message-State: AB4q+uFmNFltqP2/L+aL3cse/VH4PTa1EGlo/lLLncG3vn8HD/VhaXcj
	Czi/79g3Je6k7D9SH6McBDw4iWXFTUB/KUZBVmv5xLJeFig4phdK0edy
X-Gm-Gg: AZFdTZexUUmNNp+r+JYArrrV0EugOTSVbb8JI7aiymy6DaZ5vVNj3yHEQya3eCTi8tp
	/sB1r0cIdul/5ZxZgQEm65JUNX41EnSI5BK474Z/aemfv05kpLU/sm9kdgbRs7PFuyC+g8PlF1u
	5b1VKDm5Oe/xY77pDlMGZB+r9I/mD3APEdyBH+PHGMnaTl48RXk2XRw7pIJOy4Bv2kdD50v14kq
	OmvPZr9XLlNmDnOi0q/pjY4piBTXaBiWUyPPtzUyfHjieTgPO4/avsdtXtamS8A8nPyJG3Zy8LN
	dsguRsn2NzZV9TMTjXDuXrE2lRtV5S73hBFBAi0I8nB+4F2kU7cUL4EGHes6QXkXbOeFkuu6QpF
	0nG7IJ5l6wFopF+vVvfFfge2ud8HiJ+g0o+VbGgmNDiNjVeHIl6tCMonx9VPHi2P4pDwINjETIl
	i/Q4stB0eFhew+qkZpqzkjrOP5rWaJaGJYuD5iXiaA31mQ1eMiiH1IYRRdzpAokCpmPMphiLmYn
	fPMr3VmCQrCW2ine4iT8YmIcJw9HeFd4R/XiVByVhcMlhqhxKWvfr8FD4WiJh6OZ98CBrikYVUA
	7Smify5rB9Oe03GpwKo3/2lKR0qsNn/ffsTfS4mbngEWRnI8r5ht8SYieJRkhorzQ3HsbbBHafm
	y7h3I
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e079db2366mr2928762f8f.37.1796801687636;
        Tue, 08 Dec 2026 23:34:47 -0800 (PST)
Received: from ?IPV6:2a02:e98:40:8091:9582:fff1:9147:f8f5? ([2a02:e98:40:8091:9582:fff1:9147:f8f5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm4623887f8f.37.2026.12.08.23.34.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:34:47 -0800 (PST)
Message-ID: <43d3bc57-3588-41bd-ab96-ce0740269f95@gmail.com>
Date: Wed, 9 Dec 2026 08:34:46 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] ARM: dts: broadcom: bcm2711: Add DMA to sdhost
To: Florian Fainelli <florian.fainelli@broadcom.com>,
 bcm-kernel-feedback-list@broadcom.com,
 =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvSB2aWEgQjQgUmVsYXk=?=
 <devnull+cleverline1mc.gmail.com@kernel.org>, Mark Brown
 <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Stefan Wahren <wahrenst@gmx.net>, Eric Anholt <eric@anholt.net>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-4-8b134991ba2e@gmail.com>
 <20261207181729.768983-1-florian.fainelli@broadcom.com>
Content-Language: cs, en-US
From: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
In-Reply-To: <20261207181729.768983-1-florian.fainelli@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello Florian,

Dne 07.12.2026 v 19:17 Florian Fainelli napsal(a):
> From: Florian Fainelli <f.fainelli@gmail.com>
> 
> On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>
>> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> added the BCM2711 DMA controller but gave sdhost no channel, so a
>> BCM2711 board that enables sdhost runs it in PIO mode:
>>
>>    sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. Falling back to PIO
>>
>> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
>> the same DREQ number.
>>
>> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
>> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
>> transfers are untested.
>>
>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>> ---
> 
> Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
> --
> Florian

The SPI commit message looks okay without the fix. If still possible,
please remove the fixes tag also from this sdhost patch (same reason as 
on spi). You might also update the test paragraph, but that is not as 
important:

Tested on a Raspberry Pi 4 B (on v6.12) with a microSD card on GPIO
22-24, 1-bit bus at 50 MHz. Reads run at the bus limit of about
6.1 MB/s in both modes, but in PIO mode sdhost raises 12,000 interrupts
per second and takes all of CPU0, while with DMA CPU0 stays about 97%
idle. Writes fail on this jumper-wired setup with and without DMA, so
they remain untested.

This is everything for this series. Thanks a lot!
