Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644093;
	b=ERmVj7j44snho6m5wkPzW2MHXfW93QiEcDViCDcxyOYkq/t1T6EEnZLLNNgL920LG+Yx
	 keap96RkwTBhLy/LF60lu4witGzvDaafFefujqxfPFgwMt9K5bAvnHHiTQONtNoRuB+Wf
	 CLXAqvl5dQ3NPqi/mbMmBVTRQ2lV7DWXvIe6wMH41HPNugDYL3VA6IOau2ngCWHlmyVS7
	 4Zorq0Lw8vT9CEiTTYAs3VAntqiSsOLq3mBJQyvGz0WEysrjgrShhFub3y71fReHCUgI7
	 X1imfRt2wdevQubXYaORiCzRbeiMBHPGUHEQl3yW6mGTwnhXzVE4dquHOgZZSwpB03Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
	b=kxtRHNmv3oXbeKD5p+A/JOPcgUJD2Hc/qtHx7XT6Y1ZUXIazQhUQzerDyrFMvyxW/Ukd
	 dlbJmj1i72xOS5dNC4UMZp6RfcGkpyEqrMyLh1msuc94QqNjxACNQg9tlps1RUDTCwPmV
	 4DNP254Tpe5h2Y17CVKbEVNbjDY4F0Qf6PyiI5WYBD7UWyVuT9wJNk1yAF5no6SwuVF+2
	 6khCQFHz14F8gihVRVMczJ+gi/Vs5pBYi6W9PXtbXUXG6NzSlWbVyKPTBxnSqKI7HPDDM
	 BNbFTWHqfN/GhJlJaKXQH1OEz7jZibMGeDC1dzHsrZVr65ivrLFXCbsmjAIXm0zCcQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyzAK0YI;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49EB606A322
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 11:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VyzAK0YI
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b00573377eso18543291fa.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 03:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644091; x=1797248891; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
        b=VyzAK0YIoT1apt+toCAl2TBeJPlRGMXcVPIHhIMYZV9q26rbPv/kZCJOGslfLm0ihF
         +VwxN/QtCdJiBAfQ6n4f75gasgUS5425NiO98cPTwTcvUNojFtHZnuo3MjIctqTyiXLZ
         mHQopMM5mlW3ymvX/tnQoeH59ou5yz7f1kw96q+iqKsREfxtmqWrKHzAZDCSL/aBsuEx
         DRak8M8BIYGx1+SRh9sYA8Nv2r1aFGhsW08PWlK1mJm/L4sq41ZsCjKGH/RGnKBqRHza
         W6vav+Gh91ZwXDYkIorUCpmbdGH8uxOGq/g1svxWjNamp53IPLASABorMiSbo22lPJd3
         aU0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644091; x=1797248891;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+aTuU4gK/s1ZcaT/Rym1Lv2i9MnThe4StM0D3aDCfGU=;
        b=L4DJ0A1EDfFJb0ka/ZlEBG7oTnGwDf8AgezWdF0PXCSmQuiG50xDd8bt7JMZ2GMpLH
         Jg/fNzn5f21ffjyyZQcC0IrgObmBQpNZnLpvSbppLPhzCNQ0s9PYQNFHxzi1/1KoJc47
         Ue5i+8fIU47a5AV2Q91P1WPVNhZsQ60+PXCuR/McfqIcwE3OHVzlrKi9Kv1akCw0juGT
         i3r9jttL0UzZtDPC+KZUK437k4LPpgamH6X4Vd5gkO1co5LPiactcjGK7ZR+ssy6upml
         oXh1w10KQ7oZMOycRHbZz7WJJutlsQ3VOazllqieoHuRQk8Jk9MEJBJYhvuBCH72eg4k
         anEA==
X-Forwarded-Encrypted: i=1; AL+hErGbBYp87Jjmk0iChHUp30uBbWt0QWAswU6gp+HzapUpHnepJvMLF1c+YbVvoHv1znsvHpIR6XYP03HD@vger.kernel.org
X-Gm-Message-State: AB4q+uGNSw24wmiwlc5GP339pL1u6DCVd7nrL2nv0MCqimcq9ObH+u4d
	QjeSBsrUMN3m+P+GzygZtJSXCt6FAP2nUB5kgS5AgINpIQxBRNMXlEYm
X-Gm-Gg: AZFdTZc7uRmdW95wOJ87Zw0WS2abIvG74buAsF++TXCTrVX2fGRfXDniWHZnWa1DHcL
	mLEOJS+H147Etr4QmNcqE82ptLr8bwBT3LVkNyVPUcA+9Wkr579CzxZZ4ERjU5qy30iZdA03eWA
	WQ9DEXrKrFpr2PEG3LyIXfX6BYQAoYpca5x1O4tcfAuFdV1T+NR1zOKzoxZF30G5GmdYLR8A4YA
	vsnKexBAJ9VDAKD9tSFnELPxs9NpTP2S0QanEFOlOwa6uTC8fRwHSC3wao3ZYCe6O6k/7XGd8JN
	gItfwr5HaLSE788/vlcmsWSmyJAB8GB9VLdzhotXrNiBR6zj23cZuLHPkdwmmfTcn6RkCPFeJcV
	szZDp2MFoDUfFCYnlUedhoj21gMv8C7R+NK+yZ1I08ji2GijYBq+CONVVLE9N1DKRRZq1Yw+OFw
	m8fBSins9uOkRcImw44Ftz1iizS7Wf737w29bRIaeo5IrsrClYeoJXxin4ccDK/eNVKA+0qHvlV
	jucv3QpY648XrYfKJBRgN3xZqRGGa4wMRx2zDmQGJ/NLyTp4UGWT/MQghgNOnrAhLoDp/07j/Xj
	OkcHV0EQIHZrdzZkJLwnK9VSbLdVD/mcmZLMoD2A24yw84GtLoQb2HoRkXJQY4HrtXqZQb5WoBg
	Md9m/N6/P
X-Received: by 2002:a05:6512:ad5:b0:5bf:d653:ff04 with SMTP id 2adb3069b0e04-5c3861cc211mr2252563e87.60.1796644090636;
        Mon, 07 Dec 2026 03:48:10 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01e08ec4dsm16871131fa.26.2026.12.07.03.48.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:48:10 -0800 (PST)
Message-ID: <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
Date: Mon, 7 Dec 2026 13:48:08 +0200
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
Subject: Re: [PATCH v2 4/4] iio: dac: bd79703: Support ROHM BD7971x DACs
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
 Matti Vaittinen <matti.vaittinen@linux.dev>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kim Seer Paller <kimseer.paller@analog.com>,
 Ariana Lazar <ariana.lazar@microchip.com>,
 Rodrigo Alencar <rodrigo.alencar@analog.com>,
 Joshua Crofts <joshua.crofts1@gmail.com>,
 Janani Sunil <janani.sunil@analog.com>,
 Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
 <axaU_7h35oD_UNG_@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axaU_7h35oD_UNG_@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 13:14, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:
>>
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
> ...
> 
>>   config BD79703
>> -	tristate "ROHM Semiconductor BD79703 DAC driver"
>> +	tristate "ROHM Semiconductor BD797xx DAC driver"
> 
> This...
> 
>>   	depends on SPI
>>   	select REGMAP_SPI
>>   	help
>> -	  Say yes here to build support for ROHM Semiconductor BD79703 Digital
>> -	  to Analog Converter (DAC).
>> +	  Say yes here to build support for a few ROHM Semiconductor Digital to
>> +	  Analog Converters (DAC).
>> +
>> +	  | 8-bit   |  10-bit | channels | voltage ranges |
>> +	  | BD79700 | BD79710 |    2     |  1 (VCC)       |
>> +	  | BD79701 | BD79711 |    3     |  1 (VCC)       |
>> +	  | BD79702 | BD79712 |    4     |  2 (VFS, VCC)  |
>> +	  | BD79703 | BD79713 |    6     |  2 (VFS, VCC)  |
> 
> This is an interesting approach, does it look like a table in the help? What if

Yes. I see it as a table, (but I am biased). If you ask whether the help 
is actually rendered as a table in same way as markdown:

| col 1 | col2 |
----------------
| foo   | bar  |
| baz   | baf  |


might be rendered by a viewer - then no. It is displayed as monospace 
text. (Tested only with `make menuconf` from a terminal, which I tend to 
use anyways).

> the screen terminal is narrow, does it look okay? Also it's not how we have it's

It looks okay to me. I mean, rows aren't messed up. The rightmost side 
of the help is just not visible if it doesn't fit. And, since most of 
the other lines are longer than the table (which is less than 60 chars 
wide), the problem of end of the lines not being visible hits other 
parts of the text long before reaching this table. So, if one is 
interested in the help text, he needs anyways widen the terminal to read 
the help.

> done in the many other drivers that support number of chips. Not that I insist
> to follow the style, but just questioning the chosen approach.

I tried a few other approaches, but the table was finally the cleanest 
way to explain the differences while having the part-IDs properly visible.

> 
> ...
> 
>> - * BD79703 ROHM Digital to Analog converter
>> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.
> 
> ...this...
> 
> ...
> 
>> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
>> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
> 
> ...and this have three (!) different texts. Please, unify to have
> the same or very similar one.

I suppose I can do this, although my personal opinion is that this is 
again a _very_ silly requirement. I am wondering what artificial problem 
this solves...

Furthermore and in general, the requirements for a first line of a 
header comment is completely different from the requirements for a 
single line of help-text, that is also baked into a binary. Also, 
requirements for the first line of a config text is different from the 
above mentioned requirements. Finally, even if the text serve same type 
of purpose, the purpose is still different for each of them. Hence, it 
is just natural they _can_ be different, and it would be better if we 
didn't invent yet another "general rule of thumb", just for the sake of 
inventing it. That'll actually degrade the outcome.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
