Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363917;
	b=E1ZUHxWiqXdyF1r1dDO3EnpjukX/1/gtLYlKxoEVZvT0EdowLtZqw+NbkDwXu2IB9DTt
	 CFhyPApDuT/U2rfzuSARTY0DcV0/L1edqs+PKCHmUAnYW0HYVHIXSNmeaMG1tjG1VfTC7
	 IJ04ojiXsJPdgHsgb3pdB4Q2RwQl2SqBW4rMzQcdKvTb3Fec98QKz4hysSmOubBA9S3jP
	 +SHXoAfKy+nR3yBiZAecNvuYJS8IrrjQ6pcP4K5hDiAd5e0+HncbqcsEGi6mfU4V081Tc
	 hM171b+8NKS0iVEvBUYtmMxJPUw/s0hye3WDY7jxNXjigCYPglKJjy4C2iULwOz587Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=60iDqJyfmcOvT2rglRRRI0RPjqtax3udNgCfrJGnBjs=;
	b=wyGPHGmrcciywGHwqdO3DuDJJ5vIY2tpUsMrNVxK8SLNusvoIgc7UmjVRmQTspxnm1H9
	 ZdOwZo78zpL6tS9VrERrFbxbPfHD2pfaOJa4G7mpH1Lq4rv6d0+2tedueWAeXY+dFh6Im
	 4a4JArfVf/Sre4PRJVWvNsZa3Par0jT4N44K9WrAcBAJdqmhirECF+OSHG4eh0ept2eFF
	 dieayfOphrVDMzwm4VIN0GnuwCEYTWqzKlU3RMrOJQYwexpa2aGhs9W2i7D4356blkBch
	 jraeORNSpXFEvIyabJ2HqLL03PbngfqgphARcxlTuvhoiJIuz18C0pQvw41/7avzhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+qdvGEw;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07C8606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 05:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+qdvGEw
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c335ff461aso185835e87.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 21:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363915; x=1796968715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60iDqJyfmcOvT2rglRRRI0RPjqtax3udNgCfrJGnBjs=;
        b=W+qdvGEwrZ9tU4SakqVGSB+McW/8rJM6J4CR0O84mawIaz0xzZI4XEs2mPrHAyu4UT
         YjL/00QTnOJ4ATKiaiJj+jj61jpAWDE3k9Vunx88RdASCxBdxuL5I5wNqLma5eUlmsI9
         8Bm/TjuLvMi0uyDi2ynOe8692JIg45QTNsxY/1SH3KigItFZO55QPTSnRohtZOiGV4NR
         b3KWfjGNM+qsmZLuBTpVSuej3U+A2wXabRLq7DeAFfoZEQjGGUmaxAnlPKLj7MYpsmb/
         tN0M1ZDrtAaUz2GuZnyDmcxY7uQN2N+m3TRqM9x9pnU7SYqJDR4krr5MF4jQWbW73Gb+
         W01g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363915; x=1796968715;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=60iDqJyfmcOvT2rglRRRI0RPjqtax3udNgCfrJGnBjs=;
        b=zv4T39TiRU32mFraIQtv0xVfG4HL6XC/68TmQTVmd89m0Wb2Ukk2TqrbmFy1rJYfbS
         lFkPnunx/kQBVWDhFQnuYaLf+XXbVxBM4SYHpF32KoP9WIVGl/UnIaqPQgV0DsTa+W4A
         yjLm1KW13VTMusIDTazTEKhy8az86WW8AfC96gBNHkdQKVHpNzgJDikqBMDewXyH8qD3
         cbk05g7vOCyaQbGawgoGgsQ+Szfx6O4OQ0LBJVtqlB2HUxDnhJVVV/THRDpdDvNHoSHo
         40gO4G4BVhCKHKmf9X6Xy9R99Ym+d2yOple4vw5EMkUprbzIJc1pMOYbuR5i0HswyxDu
         858w==
X-Forwarded-Encrypted: i=1; AL+hErFohh0LrI7outnzVIFykKuiJ2bBUGeo4EVWngWpBjkdFV2bdz4PiPGLdGWCdTIKGjjxchDl45I4J6Ud@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZR6nbJUH7Gw7v1ym7u6Y3DOf6Ywz+LfXd6UR/KtH7BUiSjBsF
	oM8aXpI0JUf71vN2xc/TZhdBrYufz46u5/DoSP3xQNfM0OiZTMlmo/K/
X-Gm-Gg: AZFdTZdlTMbNlB8BmVrYJrqwduKWN1CVXo+9BGlrmfpluXjNwuAHpLFJh5irBKQeQ9U
	tSlypjl1t8SbkI/CHpHr9r38s0vwyOGRTDcGRsUdYcAMpdWxn/XDdx5KoIICsRSS5JzuO0Dqj6U
	L82s+kEEKoP9i+1OA1gigOk5cv9jQkXw8Iq+fVGB0Fln7JaqAv8qvzGEgn6LL2C4OanmytyGmCE
	LO4l97qsZQr6l7XtLl+y6pB11j9DYp8yIRHydmPMwosIBqBWoDruT8Ex3QEisXgGeYEJ9lxwX0Z
	cchcE+OdJxV4gx0hJ0GhbYEFg1/FidH1kVLPc3RVAE7e+ya2gRP18V9L1aFy1f2NKyOLnWTvaQE
	Za15jfMstnslMNfShvtKNcP8pvNrb7lMa2DSvoQtfFnZPsvn4he842nuBo7pNOxlUNc72dpCLMz
	Jowo8IxlHDf0W4SY0OGFBP8LWKLQUAPJCjIVz3G2u8/gGROQu48rKvuk2kyAhwvGzT8mDz4ZiGf
	hRG4y49auACdkqwPO/qIxT2sz3j7ebg4vVpyInYEqGAXvq8KQA88EpUBrp8z02amDcq9cQn4xp1
	vLOv2GixcQOiGMqmJ7yUuZfQuwsSbNvBfllifSflSFy5eT7wTTJSzBKqLoz303tOzBRmy5xkOz0
	o8Z219SxS
X-Received: by 2002:a05:6512:1044:b0:5c0:b5c:4052 with SMTP id 2adb3069b0e04-5c385f420b3mr182906e87.2.1796363914612;
        Thu, 03 Dec 2026 21:58:34 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037d8608sm3921801fa.30.2026.12.03.21.58.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 21:58:32 -0800 (PST)
Message-ID: <5a147154-c37e-4438-86b6-2e4639781f4e@gmail.com>
Date: Fri, 4 Dec 2026 07:58:30 +0200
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
Subject: Re: [PATCH 4/4] bd79703: Support ROHM BD7971x DACs
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <cover.1796049052.git.mazziesaccount@gmail.com>
 <dad8730304665b9a8bed56c3b7b5eaf3d58c78fb.1796049052.git.mazziesaccount@gmail.com>
 <axGiSc4pD_tm0lv-@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axGiSc4pD_tm0lv-@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 19:09, Andy Shevchenko wrote:
> On Wed, Dec 02, 2026 at 03:39:21PM +0200, Matti Vaittinen wrote:
> 
>> The BD7971x are logically similar to BD7970x. Main difference is the
>> amount of bits in DAC-word. The BD7970x had 8-bit DAC whereas the
>> BD7971x use 10-bit DAC word.
>>
>> The SPI data format differs. The BD7971x requires two least significant
>> bits to be zeroes, and carries the DAC word in following 10 bits. The
>> channel number is in highest 4 bits.
>>
>> Add support for the BD7971x family of DACs.
> 
> Subject went wrong (w/o required prefix).
> 
> ...
> 
>> +/* The BD7971X uses 16-bit data transfers. Four high bits define the channel
>> + * and following 10 bits define the DAC word. Two last bits must be zero.
>> + *
>> + * Let's try having the 4 channel-bits as an address and following bits as data
>> + */
> 
> /*
>   * The multi-line comment style should follow this
>   * example. It's even inconsistent to the one used
>   * in the driver.
>   */
> 
> ...
> 
>>   	struct bd79703_data *data = iio_priv(idev);
>> +	unsigned int tmp = val;
> 
> This signed->unsigned trick begs for a comment. It's quite easy to miss and
> someone might introduce some issues due to that.

I was a bit unsure whether to do this or not. With the data-sizes these 
DACs use, this assignment shouldn't really be needed. Still, leaving 
shifting to be done with signed int felt a bit error prone, in case 
things change. If you agree the assignment to unsigned makes sense, then 
I suppose adding a comment is good idea.


Very valid points. Thanks Andy!

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
