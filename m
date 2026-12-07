Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646556;
	b=ov7W2ybtlgZkv1yJ/3D8f9MoLA1HcrorQwSkoirMCe0WwQvWSvUgyEMfXE1sszPdbcHn
	 nfsWCxkQwki3oyG59Dp3p5y/ocIzNG1YMPswUp03y+0S2NOEavppbWeQ0kDqzxeJlfSWP
	 0LZZbXGuBp4/tSgggrTtmEH5L9ii5Is+KYzggTSj/VxAr4WN/MdmsPjExel0TNiI9rPrI
	 aPNvg7MRzUoXDz5mllXT5rNWeXDVoZmwnzkdD+q2C2k7161amtju2st3WbH8GGSLV1xGc
	 WHKXNB4hOg2U26J1v2uo2HonF/eUPgJWGYCWBS2eh1OC0dG5sklGIRIMNdp+Cu9husQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
	b=GWEywqikJpqhBpwbChJfpycXZfVGZlAgfpFtyp7IfzFL0KZIO2KUJycu+TBkDzauwRvc
	 Rf+SNKlsDPK5P1+7T6BGvciRjwJ3EYdYvVIXFFB0RjStfKyW54M52J70VTnDHH85MFU+0
	 dFGWAIJkqer5asDIVwJL875QeF7iNwenjMTEd6vsvC/u725wjlOpme1OvkhHVsONQ831r
	 obXNp8vDFbxlJOKpvJTrrwQ0Sw+wTQHLOf//lWBEV/wATCw2HVc4c6Zb+TczSot5Lwpbh
	 u08o1x4r1WAX2IG4NxrbNFeXhuKwfQVc4NNt6w/RV7Tvm+CCDailj4r+iMYHukIRG+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFTcvyFX;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44856606A33A
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44856606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lFTcvyFX
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so744133e87.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646554; x=1797251354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
        b=lFTcvyFXUJ2gYo4hA3JPyCDUFoCA+1JrOhQFFV4Cwz4cWlHNhX3k6gV4AJn5Ozv2EA
         Ty7BOD+QuS1tOsrcFOdWjYvRMxekqe67d+hJa6JPkW5cInfDDePHDFm1mamB4tLgF7zm
         JtOLKa0rI3u19q4r7396cKWgWlDC49p03bzheMpARWhwFmNWgEMoA/vIs3dFBkbgfwqR
         XfIOsMbzpRtafnCPDjdX+OZxlXUlhyzHWFXL1RIhZQa75XYS6DWS53PjpmUkqNJ8BaLu
         93jK1EbR1K9pk+N+c+Bu6jgbHylAVcWOz0k1bQbg8ASGzE23IQwga80BhfAV1ViD920m
         E7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646554; x=1797251354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8WFwRFkh/tqQvwJHHln1vePGop6SbMBAfgQW0UcCDc=;
        b=Owi1BPGebJCtuVzOrifbnWMwXH80ahyDuR1TKPQIFY9P0yWqfzitBNjntgTRdDFAhV
         kFXXYNuo0BlMMdXiINMsIq1mBlOqDSfqLMFSu00PGHjtNFcaT0TD9zpXurkpceD0UqTx
         shj+2fsI8AI+viYLGH01oJg56p2Il67WYIsKVCXZlckR+pRJGEb7P6yE1vfVRMem3BjI
         yNhjN7Zt0CdO6da6tSVjrJlyFkbQkhYPMyzWAQ3zxTDIfEuL7HWXvTFCtAYTIrpv/0fM
         aC6n8/uxVceFZAmrJi/3nchI/kX1BS89rHET6sH2cAkEYEmldZRstMnabP9AK2oyjH9/
         pE1Q==
X-Forwarded-Encrypted: i=1; AL+hErFFUq4vLTjr8Dh1ixP3tMLGPKQVHeVagwum7sDRoDoLAiKFQvunz2QOrTq8RF51J2vBiqrNDNlhchkC@vger.kernel.org
X-Gm-Message-State: AB4q+uEZXEwNYnQijnhHlYGHzoPf9OKthOr3GN6pyG198bSR3RZF23v8
	CipL0zstqxathVcVdsQCi8mNpEOEWzkKc8Na2yqQOJecYSAOf0vAEN5x
X-Gm-Gg: AZFdTZd979s/XvnZ72l38mKVSg6JZJtNzqPM9pn7H5h/XwlFifdtVr0s3u6VJ5VwxMM
	Nm2p9aKO2bHiX1m4g3MqG59VMyvaBlwP98FXBTrnxlQkB7MozGpBFfk0RpTISsH8lsPwVLns+4P
	QspnEWPVLNO9g1g41h4g7/uZyISULJDsBiOlmXHDM9MFehM28XO/yrslHczI+2B8Qugm+9TQ2zZ
	WiZ/Tk4Jk8jci7V2nlKUZGRaraI33y3EgbBXbZYywgC0pP7ji7W6S7mJV4xY7BcQUKpjdU1yDFj
	OJIlpK8k6Dmj8XIn+1nN7V0W2Nyp40gzdRhJSw2btFRIf1qhasqjWFpwNocEQ1L+JjVezllq8qw
	zAGkQh75u06a3897mpZm/V2GJZtQXxbCrIz4ibP77ht+D6wJWQPNCYVXTv4kWbB8zIPlT7KCMfU
	pQ2CiFfyl17rxETSR0OuHyqkQjBJ/Ooe38CMoFMbQRU9DJ39ti9bbLS8dnCA7UCeFQXSmge7NZF
	8pH4aoSK23D58crYc/NJ4rUBbvPGUotNWQwTqSscxd4o33CFxsICSb2qO9GZndWQKCG3TLSTxSc
	vgwrZMSpQeXiGqf4GVSj85jrtJ26wjUtP4s8uiIAouzR++uffXhhlcdvk9/iKqIVSTTGWULYtwU
	aAM2t949c
X-Received: by 2002:a05:6512:224d:b0:5c1:5bf9:83fa with SMTP id 2adb3069b0e04-5c38616f224mr2566909e87.35.1796646554365;
        Mon, 07 Dec 2026 04:29:14 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a223e439sm450876e87.0.2026.12.07.04.29.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <e6077e77-1fce-4316-8704-06fb04a84071@gmail.com>
Date: Mon, 7 Dec 2026 14:29:12 +0200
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
 <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
 <axahl_Ad1Ren2Ytz@ashevche-desk.local>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <axahl_Ad1Ren2Ytz@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 14:07, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 01:48:08PM +0200, Matti Vaittinen wrote:
>> On 07/12/2026 13:14, Andy Shevchenko wrote:
>>> On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:
> 
> ...
> 
>>>>    config BD79703
>>>> -	tristate "ROHM Semiconductor BD79703 DAC driver"
>>>> +	tristate "ROHM Semiconductor BD797xx DAC driver"
>>>
>>> This...
>>>
>>>> - * BD79703 ROHM Digital to Analog converter
>>>> + * Driver for the ROHM BD79703 and similar Digital to Analog converters.
>>>
>>> ...this...
>>>
>>>> -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
>>>> +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
>>>
>>> ...and this have three (!) different texts. Please, unify to have
>>> the same or very similar one.
>>
>> I suppose I can do this, although my personal opinion is that this is again
>> a _very_ silly requirement. I am wondering what artificial problem this
>> solves...
> 
> It solves these:
> - whenever we change one text, we may see that there is another that most
> likely needs an update
> - grep on the tristate makes it easier to find the driver without parsing
> Makefile
> - the same information in the `modinfo` makes user easily to see if the
> module at the config is the same that is mentioned in the module description.

Thanks for the explanation. I don't think I agree with the first bullet 
though.

For the second one, I think it is valid to some extent. I am not at all 
worried that people seeing:

tristate "ROHM Semiconductor BD797xx DAC driver"

and

Driver for the ROHM BD79703 and similar Digital to Analog converters.

or

Driver for ROHM BD79703 DAC et al.

couldn't very easily see they are a match. I still think same part 
number should be usable for grep. For example doing:

grep -RIn tristate |grep <part-from-source-or-modinfo>

would ideally produce a match. So, while I don't agree with the "should 
be very similar" -requirement, I do agree that it'd be nice to have 
similar part number in all of these.

> I do not (obbiously) consider this "_very_ silly" requirement.
> I would refrain from using 'silly' too often, I think you implied
> 'insignificant' which I even *might* agree with (to some extent).

I really meant that _I_ consider this silly. I also explained why I 
think so below.

>> Furthermore and in general, the requirements for a first line of a header
>> comment is completely different from the requirements for a single line of
>> help-text, that is also baked into a binary. Also, requirements for the
>> first line of a config text is different from the above mentioned
>> requirements. Finally, even if the text serve same type of purpose, the
>> purpose is still different for each of them. Hence, it is just natural they
>> _can_ be different, and it would be better if we didn't invent yet another
>> "general rule of thumb", just for the sake of inventing it. That'll actually
>> degrade the outcome.

TLDR; I will do some rewording so that same part-number can be found 
from the KConfig tristate, file header and modinfo. I'll wait for a 
couple of days to see if others have anything to add before respinning. 
I'll add a dt-binding fix-up patch to next version as well (to reject 
the vfs-supply on parts not having the VFS-pin).

Oh, thanks for the review.

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
