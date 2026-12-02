Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180747;
	b=bgLV4MaCOg13B/KtD3edi10LHmt190ozdgeiuQSEsKyU5LakfS/oHgVAE+4rO7EzcYVB
	 sVh6mA5TgvNm2GEUpgq89ogBfcdKy1weaLf2sgkXR6jgjH6iJDShirddKEE3y3NCzAjiV
	 Z+MnzbigFXV2BJpwrBkE+Tg+r5r3mV5ljX9GfVXgMaBPaXuHDV/+KDuusGACe21iP3Fif
	 IhoziMCPxgRRxOThHTrbiyQq1PEtK7J4zQ+eSKOntsWrPghTdpDndnEFMb2bRZ09CQhkn
	 B9XXojZNI+o+vz1/Mbtd48yQXTiB0V1NTKmcKbGAAElG6LY3ey9wuqcnsuBsHzb711w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
	b=GZICGyRxxzWUBZPMOPEBm0Kx1t7KYsZJBxXS1cmlcsxrz5/rvX/IEryFNsDyJ5pDM4si
	 Z5mLklFpfO8bM+7D+VIg8NyWDxSETUm3im08Wmyi/Pu9xcVN20lcUc1lyDNpaUJuDWyx9
	 CY5PlIf8Vv9fSF2AcVRJbpDevUD6WjbWBO85z6wu+9dDpu5zHaIMzweOWWqGj8GJs2cOl
	 C9BSQOo+fZvLyuUsrAkgf/odLJQ8xBrXBG/RZpuRVc2qPZUz3o8272CR/0svCoK0a3phx
	 mWOYlf7eVJIykXUTOeBwHVD9ACfhGb3xAnbOXET35ZPXGmWaV77XrWb7W1HULldncYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwpQkqD;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57857606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 03:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57857606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwwpQkqD
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdb9f760337so6692810a12.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 19:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180746; x=1796785546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=DwwpQkqDU2sDoCC6EsL593U7UNnemiCJA6UsXge3loT7S+aWuVxu9TMxoL17q/vqZV
         80ePDBhtfP+60WGIB7mJuR1WSZmc7ioo49xvxuosE/DD4awetpetUBiaHx/3NRpCBuKt
         gyQNZeRHk+2j1wp7uqy87BHPaoZeOQQRFoA0nL4gdbCoQoFn6XvKc9SMUGXXC8xz0tfq
         d0cpZnHdquZqhU2tWkaGV1CvWYE20FUrXQj+aqHMRSpu4oO2Z50kxw9MihUIoz8WyGLv
         gj5BaPgPhxuc5AH+FVRJEkKJWZw2ohXKCFwQcuitXSTh0bcPEBU7ID8CSBENVPuDGWVf
         T5Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180746; x=1796785546;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reqEPGc9eeD5I/31zYKM3jdH+y0PTw0bjk0pxIfzsE0=;
        b=xK0wn+7hMRBSKmMEQl9HFwFV0Zx4gbPk4lkoCfohUYUjGS/lyywsXJ9poMEf48wvES
         J2VPYLZQ8p7ZQwcwtuudiNUxgIP6Zpu1COJVZnCZb80QOP6ijOVJCdtkQGRuGnpyfVNX
         vvoz+K29Ix+SeKjZfpeqdkBl/FVSvPAVC3L7SUl+uqpFxFJ5cDuI9b7yn7++qkQFw0pT
         hWkO+sXLJUuREPkDaGz5E8Yy0TLYrCTXVgbU9dKLJWlftBE1B6iATLjfGJz1p04m9dAH
         ZZgsorHf6+PMpbgDgbeH8QsB1cEvkO8mhy9phxqInDoO9DHFfyNr7CekPL9xVjFfbe+z
         vWPw==
X-Forwarded-Encrypted: i=1; AL+hErG4fsQBOV16qFFC1RMEySlRIpUUcP+lfdMw1egtC3e+zmpGDLo2f8CC1Yrk+IP+5J6QXQEJa5dQNMR8@vger.kernel.org
X-Gm-Message-State: APuU4Z/TlzBEDfJScGxSe5IsK3IJyYbg6X73RgDZYImCtWATQMbdXS2H
	ISMh5Wynww7oTwRNS5rE2A6yir1+BpZNkQyf1jwErRj8GFAmclzPh61O
X-Gm-Gg: AZFdTZf26bzZlEVzrSOIc4cshBTwM4+2E7+v+2LGd1gJeWB1NYY58wtgFMJIAw2Py+W
	F19DJtZ2maQrZLyuToKgnmn3j+pl5O3993iqZVv2LKMd7x7WAZ45IbxaQvgcnqOSHGI8PaZmi/t
	CM5pQdzvVQ33EwCLCstwNxFO9fiCDFoy8AwJEGDNSkotbdRiGVxidA/Lqi1APGVCb9dSK9VyLEF
	mI5j3RfbPF6vc3YR/WxJrK+ybTgi7gbI9MPPHtTIhHQ+nAJ3y4CJk+QlZnThiQeBdhGn/7tbdRO
	dRUVHwK25r7moPURoMREQY0HOmBheKI6rKbRWmgBsSnaWyzst9qG60N9sfY5bhKm46D17XWQC2l
	2ZV3xeJABtoxaQ1Vn31X/EWRUPJ/1N2rw+xQxOHvwrKfobc1bPi09ULECgHnUNJ6Vy2hKoEMuYV
	mQGkgMDJoMHIOMTLF35aCv0wY4HsxS12ZtGsKQdKIUSikjYZV6GkaAchpb8eG4OO5QMUsOGO5P1
	QTSvIYrSHaNhPrOtAcQl30V6qwCskRGixiBRdzSR4Ll69LIdgJ5Hb6DSN2O/yDZRPiF8Ul4p22N
	NCoWtMsyFlfOzIuIkX+nAfUc+TTGOwfTbiT9cOzsAnez6gAmiAS0zAE1vNaGeDwTOyVj7Cqq7PI
	=
X-Received: by 2002:a17:90b:390b:b0:3b1:d40:2c4e with SMTP id 98e67ed59e1d1-3b41c56f34amr27231967a91.0.1796180746425;
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb2076sm61139445a91.2.2026.12.01.19.05.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:05:46 -0800 (PST)
Message-ID: <543b7682-b18a-4fe3-be3a-53639c95e43e@gmail.com>
Date: Wed, 2 Dec 2026 11:05:42 +0800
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
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
To: Philipp Zabel <p.zabel@pengutronix.de>, Andi Shyti
 <andi.shyti@kernel.org>, linux-i2c@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <bfa45b377cccdff79c4d739319c756dcf4b41a31.camel@pengutronix.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Philipp Zabel 於 2026/12/1 下午 06:25 寫道:
> On Mo, 2026-11-30 at 11:23 +0800, Zi-Yu Chen wrote:
>> Add I2C support for Nuvoton MA35D1 SoC.
>> The controller supports standard, fast and fast-plus modes,
>> and provides controller/target functionality.
>>
>> Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
>> ---
>>  drivers/i2c/busses/Kconfig      |  13 +
>>  drivers/i2c/busses/Makefile     |   1 +
>>  drivers/i2c/busses/i2c-ma35d1.c | 800 ++++++++++++++++++++++++++++++++
>>  3 files changed, 814 insertions(+)
>>  create mode 100644 drivers/i2c/busses/i2c-ma35d1.c
>>
> [...]
>> diff --git a/drivers/i2c/busses/i2c-ma35d1.c b/drivers/i2c/busses/i2c-ma35d1.c
>> new file mode 100644
>> index 000000000000..29bed9eb28f6
>> --- /dev/null
>> +++ b/drivers/i2c/busses/i2c-ma35d1.c
>> @@ -0,0 +1,800 @@
> [...]
>> +static int ma35d1_i2c_probe(struct platform_device *pdev)
>> +{
> [...]
>> +	i2c->rst = devm_reset_control_get_exclusive(&pdev->dev, NULL);
>> +	if (IS_ERR(i2c->rst))
>> +		return dev_err_probe(dev, PTR_ERR(i2c->rst),
>> +				     "failed to get reset control\n");
>> +
>> +	ret = reset_control_deassert(i2c->rst);
>> +	if (ret)
>> +		return dev_err_probe(dev, ret, "failed to deassert reset line\n");
> 
> No reset_control_assert() probe errors after this, or in remove().
> Is this on purpose?
> 
Not really. I can switch to devm_reset_control_get_exclusive_deasserted().

Best regards,
Zi-Yu

> regards
> Philipp

