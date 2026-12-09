Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848072;
	b=iu4eYBg7RE6PjNgISqr8k/ll0aFoGzLETHUg/RG3y/PL7ObCfhxaGAUAWi4FTU3e2+Bc
	 U5o/60gLHr8/33ePVei9/R9rPWOxGQEZW4Iu7rcwgyOVah2GaOjQoYQkQ74wuWI4toscf
	 gziSx/ns20IJhXhLqsjcZ137fMYFRvDhdJTUzOnkgt+IRG0WFJB5qayWM9aMDj486lqim
	 fI1DmZI1uDz9gaJ9UAHCkJBNdUFCWv8mMksVqwcQh3/23yiufSdaP6lxJMdlNMZpIzWi9
	 a4QYAICf5pU1MqX6PdM6K5oN5o9p+L8bAF6r3puojuOKvQW3FWOw33tfZ8cQ8q9nNdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848072;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=t/A3zvXtbfoIboTDjbQxJxOi2eCU2zk/IDxLXQgELU8=;
	b=FEZS4/DKxa9Vy73WbmWXv3Ib4yws3B1ztCgwZ1aGSrG/8UujcC6L8mUfFIB289AvbZqE
	 IJh0WblmDoy9I0fGDrFoQTanitLp0f15Le6r2LY1/q5hkL/gR7wTwSHFfqFhcHhfPdoW3
	 WZKD0Gm3oySLZEMyg47otr92DZoCKn4t29ecLG560BkCxdxpQ0fuMAgB8R2QNvgGlBVtk
	 wdZKgnqtHhTsGeRizBvUr7KEgDRWvj5jaRl8FU4Sll2CLljVGRVwerui/tn2VzZT/wN06
	 mhkbNQsW8DpBaAf+jcCYmlFVr+Phozmq/LlyjPA894PRCg4Ayy0MlVbeqZ0wrfdB1fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gHFLtuQT;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36355606A32E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 20:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36355606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gHFLtuQT
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso605588a91.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:27:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848070; x=1797452870;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=t/A3zvXtbfoIboTDjbQxJxOi2eCU2zk/IDxLXQgELU8=;
        b=oBoqsnDsIKJQd0ZYqS9Wd08yyPKE8pHFg0hVioQwlwfU575gRU8l9YVgtJ8uNZCYrZ
         WASFTMPXwHdEZs/nC/vCMQBEgzDayAJB/qdou3n9N7qBQ8de2w2KyDwLKCuzG95CSUwR
         H0li0sQ8d6AGQqxhg5sAT6Ba2ifj7+8RCusZ/scjZlGrBypKATtf6mlkG+CO14ydyikt
         qKnDXgf6AjMBIvoKv1gslX2SD2bt6hgBVoQNwn0xYN//lIjyOk4NyDJoyF/RF8TF919N
         7ls6iN2X1hru+vQa7hEb89uDprmtwHctRIZ2ltjlTjj0gI5xT5qgfnEbg0T5lLcxwRBL
         W/SQ==
X-Forwarded-Encrypted: i=1; AL+hErGKefrJy7PMCNJNV0uX+/4dADqD4/eBPgBmIdSNMbPqOhXue4tCStIMKuRDn6dyTeFpXPwUo2Ktovy9@vger.kernel.org
X-Gm-Message-State: AB4q+uGSrWJ6zyUg0Qdl4xnTqu0Pn272V3moyXFdAg7uThbwoGUn0/Yd
	PlzhYYP9ai6gfUB3rI71ixpEs/s1CMMKY16LF5G6i5+moB1GYPcAJ9r1n3i7EH+jcBgzbD+jOy8
	uxdzVD2G9SV/mv8XEyBV3QZZX88Y+40EoPQkjRG1IRffBJeKENHtgcRETKsROHqzHkfE7o4DRZK
	FrwbMeRImqa+448RO1OKuheMROE0QSQkeD6eHGhC1TT9EZxrXXefK8e1NNPqHdRrMg5YxkqMQ2B
	fb0obnGxOHipXUZecbZKg==
X-Gm-Gg: AZFdTZf3pgVkC9AXCqOmRyzJtJIMWvCiSKxuUH/S0SevarGKul8CqE4p/WPYloquiaL
	Zd1DJJwAUKfiTc9TLswplXeTKR0NNKrUjXr5Y7A0tjtHzdybjp4S8EA3baDiRpr/5skPksADSqA
	eyVsf4vUr5s4zx57Xcx8sQxhDSTPawNwHaIhu/65uHpe1LgupO1G7iL30Idfo1GbeUGUL/9/uvL
	B6QlyHw0/783M6ACAwbzhhJqPl0LfZkCCpY8KO7X4zztxWl91wZzWJiCg+Bs0Q0FqWi2WcA73IA
	AUF/+yfnP3nRoJG0qjjg3m2BmhBGVWj1CrGWr68DBCHhK0HhBNZ8w0e/iMkgjbSTfLL7ktUlPPd
	A7WOdkpmvD/T7ITeFmRzgQdJnMeZ9w48+XIWEdMYT7QjSRww233Aqu+sVlLfqhS8QyW6H+mZAmn
	bkt2MIlJitxuItONldSpFPJ7BBCwnK7U+KDoCPnq8B
X-Received: by 2002:a17:90a:8b:b0:3b5:532a:eef0 with SMTP id 98e67ed59e1d1-3b86f387393mr2806608a91.59.1796848070320;
        Wed, 09 Dec 2026 12:27:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b89f5f1e9asm59929a91.0.2026.12.09.12.27.49
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:27:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so984361b3a.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 12:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796848068; x=1797452868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t/A3zvXtbfoIboTDjbQxJxOi2eCU2zk/IDxLXQgELU8=;
        b=gHFLtuQTZQQxSGlux9RYU8Jxn3kZCOWx6jg9LHpfXHzX8i88MYK+oTqGLrP5Z6MNZ6
         Uzua8wR/K7uflaN7i8JnB3ccu3ycmBfNPJnDPkkUorOFgk5jL519kKXAIfjZpBe84M3u
         WCOmmlNQVXNDs+W8fp/sl++H0Yp9q7cpASqN4=
X-Forwarded-Encrypted: i=1; AL+hErFIpWFVKfHP9OU689PRjsJODDVdtp5jHG21nKGQYwA1tUmGeqnrRaplU+k7M1F4QqpPwRFcovsba3AV@vger.kernel.org
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr4294328a91.31.1796848068535;
        Wed, 09 Dec 2026 12:27:48 -0800 (PST)
X-Received: by 2002:a17:90b:4ad1:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b86f32deaemr4294304a91.31.1796848068039;
        Wed, 09 Dec 2026 12:27:48 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm682242a91.4.2026.12.09.12.27.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 12:27:47 -0800 (PST)
Message-ID: <adf30b73-2065-443f-b0ee-805ef0c3b966@broadcom.com>
Date: Wed, 9 Dec 2026 12:27:44 -0800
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
To: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>,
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
 <43d3bc57-3588-41bd-ab96-ce0740269f95@gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <43d3bc57-3588-41bd-ab96-ce0740269f95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/8/26 23:34, Kryštof Černý wrote:
> Hello Florian,
> 
> Dne 07.12.2026 v 19:17 Florian Fainelli napsal(a):
>> From: Florian Fainelli <f.fainelli@gmail.com>
>>
>> On Fri, 27 Nov 2026 16:21:09 +0100, Kryštof Černý via B4 Relay 
>> <devnull+cleverline1mc.gmail.com@kernel.org> wrote:
>>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>>
>>> On BCM2835/6/7, sdhost gets its DMA channel from bcm2835-common.dtsi.
>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> added the BCM2711 DMA controller but gave sdhost no channel, so a
>>> BCM2711 board that enables sdhost runs it in PIO mode:
>>>
>>>    sdhost-bcm2835 fe202000.mmc: unable to initialise DMA channel. 
>>> Falling back to PIO
>>>
>>> Add the same dmas as on BCM2835/6/7; the BCM2711 legacy DMA engine uses
>>> the same DREQ number.
>>>
>>> Tested on a Raspberry Pi 4 B: the driver gets its channel and reports
>>> "DMA enabled". Nothing on that board is wired to the sdhost pins, so
>>> transfers are untested.
>>>
>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>>> ---
>>
>> Applied to https://github.com/Broadcom/stblinux/commits/devicetree/ 
>> next, thanks!
>> -- 
>> Florian
> 
> The SPI commit message looks okay without the fix. If still possible,
> please remove the fixes tag also from this sdhost patch (same reason as 
> on spi). You might also update the test paragraph, but that is not as 
> important:
> 
> Tested on a Raspberry Pi 4 B (on v6.12) with a microSD card on GPIO
> 22-24, 1-bit bus at 50 MHz. Reads run at the bus limit of about
> 6.1 MB/s in both modes, but in PIO mode sdhost raises 12,000 interrupts
> per second and takes all of CPU0, while with DMA CPU0 stays about 97%
> idle. Writes fail on this jumper-wired setup with and without DMA, so
> they remain untested.
> 
> This is everything for this series. Thanks a lot!

Dropped the Fixes: tag and updated the paragraph about testing with what 
you provided above, thanks!
-- 
Florian
