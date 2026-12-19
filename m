Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687910;
	b=wN0eEWUoSOjg5b7HLsOjaiYadvvxMEEVcyiDZDRllT1tjwoX7c+bgJF9v5t1gGb2oISH
	 YALf9cC7ZQQg8NIZaLq3EG4d+MWVJKMpI0OAKrtwcK//rmeG75SD5pQBpAsI+q2DiLqip
	 pFS4B9ouGfVSOgz5VJRLDwRImPzGgZZUrI4xj9AEdVYQsaYpnqmxpioVdif9LO6fXTA/4
	 iz7Cd2686RqHoqNKqouvjsdNLTvdkZIqd8xim9Kj97BPZBXZiZu3aI+yQ2uF27XzsJGxg
	 20Wd1Og/EOIPXjca65wDfGVkscPOiOL7mWMwIZXBfMydRLHNu7Y65gLyaHNFs2aNd9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
	b=ciq4dKJMqbSEjmbglU7+FFqhlj5sNnH8KWvfdkSJFlakkwqyj1+v7XtImA1zfD6v+cDX
	 Xypaaxl/AMtvDilJB80YBDfruDZgM2te7R0Oi8RjMOSeymNNYnQs4Xer7D//Y8yujuN8H
	 kG0oR0IAEYo8CjGh7YX5VONiYJJQL6FaIT+3zF6EnEf2Qo+3y+D5uTQ9wVj0ZqCEFO94T
	 hVtimOO7MXZbzrK9Pu15fXhbLJLkA7lhV5yemCpo8vtNGabng65PeVx9XC/KS0bdkpSo6
	 CU8eDMPut9Dx8ka9taTf1133Ve8Nq7EDEFKP2dyeVvWbTmqzBK8gPC6pFZXjr7x9REA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=fnNvdUgC;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3D6606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 13:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D3D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=fnNvdUgC
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd999df950so20627345e9.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797687908; x=1798292708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
        b=fnNvdUgCxp/gJAirUEpoA3shlPv+HIjofFg4HK2XiDvUAENLaUjyvwgBhkTQZ1D/Wx
         fgozTh+7tZqdoJzvb1VxL387qD6FuH5wbzF21DkSh4ogneKiBgCZ2Fl2+JieDnEAPoyY
         PMPTkL0deFPgB1pdvwKpgobh43dhUf3SnnkWCg6hwpltY7QW7kjkYTvHFvvd0MJj5Rh2
         SFVLcrA7EY99c74F01rEka+YvxUUZK/z6XEkmWEmhmUDCuj2hjIRxaPtbpuqw5BcYKf4
         zq16a29mifJHXwLjUEc5V7KHhsn1gj+qyh0AKcIeLln7yuL64sZYKJZZpkCf/ItC88mY
         RRhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687908; x=1798292708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a+lXkdfgjADzjI6bGaCR3tzVjsLQ2r7qtRqctfEUfTM=;
        b=ZWaZTAp1mz3uVLqnNGA+6QGmao01cqgrYInm8xSa30VPsu39MCRjS037712YcrefgX
         9aiCTAP5Et66C4vsNMeWgwiqkpKoziNczd4FwbWJMieb+ZegobzvRd1bLxKk6sZ86z70
         LnyLh/4wPs4SXAgb+sYLyVwfkDS7XQnAh4UlosJijINXWuKXsVxSAZg3V7GoZRttkGt5
         Sza3xxJaSGD7PIgCcXOazREfJU+WLZmtM63nWBQ4g8fsfS1MBy3Nh++4VZXLtS5TTxZl
         g8MCzYIrbpxkuVU8LHrDNlwmuU7fLJVvfjPJwMlgN9qJqdVcj++NUNimiM6i9K94VlEe
         eLMg==
X-Forwarded-Encrypted: i=1; AL+hErFKzE9rmk/kZ0QjU2REi9cduV1nQuX9V4qFlEBWy40v10QV/xYs/AE3deBQwih7ItbO+m3thgNVnr16@vger.kernel.org
X-Gm-Message-State: AB4q+uEupWQ+z3dGOXmmYR6RFFGNzPqpSGOIBBrw4K3t00Q9FDkcrvX0
	BUflpiiLc5g4PosGqwWD8BGqAv9wDEztF44bn62zn5A5nyNFWQnwsE+PIGa0ptFJ1TE=
X-Gm-Gg: AZFdTZcFvIUaZ4KCzPX83sO3eAPiiSxHVGbC06/imLzG5eZattG+OqNUNg6I6gkfvqC
	wab6rbqf6qTCWfvqAjMfCdO9gRzf6FVy7H0I+f0p8wfpznC1GsLcU+AV3X4MFLUkVuIW9/b9ZT9
	lPpVPabcEk9gpArQimNsfHjTERg0lNM+IbsfO9nHKVwA5e+nzJXf9smDt6tQR3gydKGdBba3HzK
	IpAp9Ve/oJ1GaGh6wXCGVIXh/ZOnolGfTMrHzArDMAc8qoAiL6HmV/ICg/HLjp/vVooyvMLA0ZC
	F6s7WngA5Att1jr5Qtiry5fMmDya70ZA3aXi07A5BJepXokKv8whUuMEES7doMPUVceRpxXf/8m
	fVXnWA58pRRJ3+SbQ/3mUnOaNiPwxM3Q0L1zVrSULqXRRsQu9zvFr3qY4Y4xDHJtbpj32efWLzq
	YfyzdHUpmyLseQ540IZDRg8+pBaKcLmT1N8txY01vPqa37+jeiepBt6A3/X5d0MboBhL4WXhonH
	YhmqBwAPbIy8Q4/NcsUsuwWjqfsWvtUUkolHKbC0xutIQR/PCl4s3POr0UwhrEDi7gJM10On9QX
	BF/PumzUgz+k0yxwzVM4fqv+PMdL2Du/WiqhTJYlFI2xR50rlJg/qDSbEw==
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdb2567e7dmr29208075e9.31.1797687907875;
        Sat, 19 Dec 2026 05:45:07 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419a33sm3672266f8f.28.2026.12.19.05.45.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 05:45:07 -0800 (PST)
Message-ID: <e5a96f44-a016-4139-9902-ee4107ccf5a2@tuxon.dev>
Date: Sat, 19 Dec 2026 15:45:06 +0200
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
Subject: Re: [PATCH v5 03/16] dt-bindings: clock: at91: Allow referencing main
 rc oscillator in DT
To: sashiko-reviews@lists.linux.dev,
 "open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, robh@kernel.org, conor+dt@kernel.org
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-4-ada@thorsis.com> <sashiko-outbox-254054@kernel.org>
 <20261218-penny-tweed-2dbf1b4990e7@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261218-penny-tweed-2dbf1b4990e7@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Alexander,

On 12/18/26 11:49, Alexander Dahl wrote:
> Hello Claudiu,
> 
> Am Mon, Dec 07, 2026 at 12:51:25PM +0000 schrieb sashiko-bot@kernel.org:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Medium] dt-bindings: clock: at91: SAMA7G5_PMC_MAIN_RC reuses PMC_CPU
>>    clock ID 12
>> --
>>
>> commit 5446a5867e8ff2cc95472bbe66ba5a36dfef8b3d
>> Author: Alexander Dahl <ada@thorsis.com>
>>
>> dt-bindings: clock: at91: Allow referencing main rc oscillator in DT
>>
>> This commit adds DT binding clock IDs for the main RC oscillator on
>> SAM9X60, SAM9X7, SAMA7D65, and SAMA7G5.
>>
>> Link: https://lore.kernel.org/linux-devicetree/20250207-jailbird-circus-bcc04ee90e05@thorsis.com/T/#u
>>
>> [ ... ]
>>
>>> diff --git a/include/dt-bindings/clock/microchip,sama7g5-pmc.h b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> index 27668634b0a2b..d0cf7d521bf0a 100644
>>> --- a/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> +++ b/include/dt-bindings/clock/microchip,sama7g5-pmc.h
>>> @@ -18,6 +18,7 @@
>>>   #define SAMA7G5_PMC_AUDIOPMCPLL	9
>>>   #define SAMA7G5_PMC_AUDIOIOPLL	10
>>>   #define SAMA7G5_PMC_ETHPLL	11
>>> +#define SAMA7G5_PMC_MAIN_RC	12
>>>   #define SAMA7G5_PMC_MCK1	13
>>>   
>>>   #endif
>>
>> [Severity: Medium]
>> Does assigning ID 12 to SAMA7G5_PMC_MAIN_RC break DT ABI by reusing the
>> retired PMC_CPU clock ID?
>>
>> The commit message states PMC_CPU was never used in code, but commit
>> 91f3bf0d5315 ("clk: at91: sama7g5: register cpu clock") defined it as 12
>> and exported sama7g5_pmc->chws[PMC_CPU] (cpuck) in sama7g5.c until commit
>> facb87ad7560 ("clk: at91: sama7g5: remove prescaler part of master clock").
>>
>> Booting a new SAMA7G5 DTB referencing SAMA7G5_PMC_MAIN_RC on a v5.11-v5.15
>> kernel resolves index 12 to cpuck instead of failing, and an older DTB
>> referencing PMC_CPU on a new kernel resolves it to the 12 MHz main_rc_osc.
>>
>> Using an unused index such as 14 (and passing SAMA7G5_PMC_MAIN_RC + 1 to
>> pmc_data_allocate() in sama7g5_pmc_setup()) avoids reusing the retired ID.
> 
> Despite discussed otherwise on v4 of the series [1], apparently that
> value PMC_CPU = 12 was actually used in code, at least between v5.11
> and v5.15 of the kernel. 

Yes, I failed to remember that, sorry about it.

> If we re-use it now, we would break dt-ABI,
> but given we break it anyway with the new clock requirement later in
> the series, what should we do here now?  Use a save value here and
> document why 12 should be skipped, or re-use 12 because patch series
> breaks dt-ABI for sama7 anyways?
> 
> I'm not sure how much sama7g5 based devices using old kernels are out
> there at all?  According to [2] the chip series was released to the
> general public in May 2022, while kernel v5.16 not containing PMC_CPU
> anymore was already released in January 2022.

I'm OK with this break as long as the the DT maintainers have nothing against.

Thank you,
Claudiu


