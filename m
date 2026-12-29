Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516186;
	b=xr4zsk/IyilZ/jWsVy9cOhwQxluvXI+6FWpkG+AcF0wt//srJTAHgvaHYrDbKpp4Na9b
	 gO0qDKbhdzW5a5De3xVApyF3I0MRoP2G1ym1FaQB0vpawrMKF9jcQEqCp+moy4uqoV2e8
	 syOYP9tSOD0hj/2n+8LslfrNPMwMjo/q3K5EOwkEIbCKcDmLXLC5lhRJFktnS0P07W6wR
	 cUdVoUiR/sjXAh59v/BR/87atNiMU4OiKmM0WONH46l9Ri7XilzhG3xE6GQksk18SoNuS
	 pizHTSyvjQptl37XUgh3xPJzHt12EFKBf3hJRZyb2OIjcmG/IAC8gRxnxOdr4wS2pUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516186;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
	b=VuQkHaxwuS/AcZ9xfwFhsn7njhWYwslLX5np9Lv4ps66PtDnCQpos9SuxlXyivE6+noY
	 xqA+DAYziGEdWrJ1cuqH0AvRCYXAViYdczb8tpCe7QmlhKb+JJGS+bRRwG68k/llmXV1G
	 ggpQ6yaknMyMmWt6wBY7LpXbZW70avN/2RxiskL85oPS6luuNfBw9+vJOxrYVmaoOLNFe
	 w9NmC8fk6w2aKJDzG6N08bGRiee8uXCr9XxH66DVgf7EDkF9QAm/O8FT8mSd25ItHK2He
	 SR78vAO9L3Rsf42uP+A7/0iVY9P+4dfkmRNzJl1avQl62a05lHtF+haB43nFWeKjNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TGxuooMh;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82694606A682
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82694606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TGxuooMh
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso3962518b3a.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:49:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516185; x=1799120985;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
        b=FrZsfwJ+pA46A5eq/d758c+45nHL5JOMGQs1MO9EXOH1/nzV3yiQKibjAxg/Suop2K
         TBCvo0rpZwnb1nwGepGNuJr/ZbxZwEeBW1TAw1f454cYPYTa85pZOXyXxbns1ALRh0hP
         /X6qPMqcSb7eq25fNtgYCZ+rkQi2kR7Hyeh7ITub4uusjAtCW6UUZMhW9AlwIcIwDbZo
         7VkiX+T/QsBqdOa/YyenfrnrWmKroTLwFobCFV25uqKt5TjrdmvJKM5sQ1ku5OfK72k/
         pVTJrgqhlNYjOFYB6dSImLQvYlndG7wlRCPVcDPVzDs4dtd/hGMyZdcT8BSoD7n8Pxh0
         ROeA==
X-Forwarded-Encrypted: i=1; AL+hErG64n58x7nYHjrp4COFREiNWXIu0x0rKAw++cQ51w2QH2abVus3heyQ/ufPm1oolS6jTzDXsmqlAMsh@vger.kernel.org
X-Gm-Message-State: AB4q+uFOVdtNsHc1/ViuBeUcQM7JQyMFjup+xZimy8sCUPAApkRo7NjL
	5Vtvwe9QfG8JlDCW386CW/pUMsq2NICuSvaiuTc0JBk/rDG0qB2z5zxA1vTJSfz5QNCtAgcb7CV
	5LzugYK9lf/x6uMHHnCckByqCKCrpzuwyu9GW6Epx87XkDOU6aKcjDyq3RXfx06Zg9LyIYS/fNd
	opXezJu7Tw6Evd5q1cyWKKDe97IRj0tbYl3aj/l0EX/at6oi3/yOc6CKPMagQBXNs4vPad7idPq
	WKEi8LDZgnmBprBCUh1lw==
X-Gm-Gg: AZFdTZfRsvp5+LbjcR100qo5HXTEcBXdyds6h1APhCdp2QMHAN+NMkCXv3lVgLzayZ5
	Y4MFu/tKD5zhCUYhJA32shNEtT2ZlrK9chA0p09YyHHnTlsFQZTlSOdxhhMqN13mePGn4apaKW9
	zm0sBWh7GL4QX3XPC7w6fR8kZc4iQCxZg7Dfo8i/yTi4puMo/pAKWeyMJOKLiqUOd2VKRha/ICD
	1bMgHWfGEqX/2JNJ7Hi08tCx/xBBC92vjdb45eoKN6B5gSCxp6QZZSUq7y1/B6N94yZkjZlCePd
	6cMpA5gUMAVAt+H8dornqIB7jx38RCydUw4mVq7HqrUgRZPTqAzyEE3YTU/lHIxYlhYL3YWrQyP
	JVzL5h8zVAcfJKAY5Tbx2d3tm2OzpN10XIS7us1qYoEbNEVT0p7qfSRO9e3w40QIeHCXHJNKMB/
	q+wTHtu2IcCMvLiym1gpWezX3iObDwcN0pa5Q4ZhLzXUxgmuWpBAk=
X-Received: by 2002:a05:6a00:2e15:b0:8f2:2cb8:2f92 with SMTP id d2e1a72fcca58-8f274dbb63amr18074626b3a.48.1798516184723;
        Mon, 28 Dec 2026 19:49:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f246274ab7sm832915b3a.9.2026.12.28.19.49.44
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:49:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso5514734eec.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 19:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798516183; x=1799120983; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baTmBR0RUB6oS6EqN1U5FPzwYpqULlXQ6jWukIwgdEw=;
        b=TGxuooMh13rT8I5p6ga0Q7i6z6tsBk85hXXpj2kbZBaAezdG8d2i3F8cnu89GwTjXm
         sCHtElH3DN/C9qY0hJz+bWpzicmURqk+LgCe6ELprRip5JrnT6+4YmUvQf0lUiYsWADK
         C9a/ndh7dYr1/n4ySFg/w3DGNFebmard0PRZE=
X-Forwarded-Encrypted: i=1; AL+hErGuC7aB0k6X0emE2Pz+KIuolYbG/bII42B/E6VC+gEo8t6n0/PhhBmrAsJRJRAsO20F14fzOcnBq5oZ@vger.kernel.org
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr32665223eec.1.1798516182804;
        Mon, 28 Dec 2026 19:49:42 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr32665192eec.1.1798516182102;
        Mon, 28 Dec 2026 19:49:42 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm52270264eec.11.2026.12.28.19.49.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 19:49:41 -0800 (PST)
Message-ID: <fa9f09e9-b989-415f-9e01-9e37de9ba0dd@broadcom.com>
Date: Mon, 28 Dec 2026 19:49:38 -0800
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
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback
 compatible for brcm,bcm2712
To: Stefan Wahren <wahrenst@gmx.net>, =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?=
 <ukleinek@debian.org>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>,
 Eric Anholt <eric@anholt.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Artem Martus <artemmartus2012@gmail.com>,
 Karl Mehltretter <kmehltretter@gmail.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Arnd Bergmann <arnd@arndb.de>, stable@vger.kernel.org,
 Peter Robinson <pbrobinson@gmail.com>
References: <20261227142537.2488276-2-ukleinek@debian.org>
 <80bc0827-cd04-4843-bebf-b04da2539b59@gmx.net>
Content-Language: en-US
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
In-Reply-To: <80bc0827-cd04-4843-bebf-b04da2539b59@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/28/2026 9:03 AM, Stefan Wahren wrote:
> [Add Peter]
> 
> Am 27.12.26 um 15:25 schrieb Uwe Kleine-König:
>> Without brcm,bcm2712 the bootrom loader on my rpi5 logs
>>
>>     ...
>>      88.65 Read bcm2712-d-rpi-5-b.dtb bytes    27088 hnd 0xafb
>>      88.86 dt-match: compatible: raspberrypi,5-model-b-d0 match: 
>> brcm,bcm2712
>>      88.87 dt-match: compatible: brcm,bcm2712-d0 match: brcm,bcm2712
>>      88.80 DT: bcm2712-d-rpi-5-b.dtb does not match compatible string 
>> brcm,bcm2712
>>      88.87
>>      88.88 The installed operating system (OS) does not indicate 
>> support for Raspberry Pi 5
>>      88.95 Update the OS or set os_check=0 in config.txt to skip this 
>> check.
>>
>> and then fails to boot. While some people report that os_check=0 makes
>> the machine boot, it doesn't for me. Instead of reverting the commit
>> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
>> fallback.
>>
>> Fixes: ef76568f5191 ("arm64: dts: broadcom: bcm2712-d-rpi-5-b: add 
>> compatible")
>> Closes: https://lore.kernel.org/all/ay5oircIf0RCLGqV@monoceros
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Uwe Kleine-König <ukleinek@debian.org>
>> ---
> Maybe the commit log needs a little update, after your EEPROM update.

That would be appreciated since this gives useful information for 
people. Uwe, do you mind resubmitting?

Thanks!
-- 
Florian

