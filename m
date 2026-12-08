Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716527;
	b=Mk/wiA7O14FraxP6eoEoH45kpOZ45XKW9Zu6L6m08zHwpN8R9/aAjdkE5ladqSBPq74N
	 KG0IfRoOiU6hvMWc1gKEF7zUPRbGoVbPacOhPjkuPHfT9HIthsgwF/rBfGoo6Kch6pNA2
	 WmLYHpadmZcEAxPzx76vvcDN+4PYJ9rhWXlVDYd1Rf1eFE6mbLPFs2mlbgXN915wYHNp8
	 U8XFglHZpHuqcEcKhiXgBpIRkIfJfvLYJ5Jmt2XT9uQOeixyMUcw0bTGCiTDSKdV4SIbD
	 i9W5LQd7wDlFI7XCNyg90PGEOZ094EsKMnUd3IVOzmCA6QjT1jZ/DcwSvulqhwUk/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
	b=ZJ1NYGrpe0MwXTW5TiaIyF9IRCCD1fUDklrtxqYhqvzHsJd1+firs5y/U0OnvOCPptMf
	 uUaM9Ftvg663T+22cZBD1TpvRDRP+/FD0HNlBK1F6MYB5aMuGfZAnyb/OSK3NKstb1tHL
	 KAYDMRASNAkceNOgJo98bbV1FKXMWGQW5QUaRPnV4/BErvLon6ZxjHM6JEF6Y+HZ8/boI
	 2vQtGF100BEfxvhFQKPlPPDIEwtljVmnsYzDAKfS62G09LjUlwCxwtgGFPt6ebf/c/Mks
	 4+1EX4dZBrtoaT+fCpHXIKsH9YG4os6FWe96p1MqC0MVOUTMKSr881MC+Pu6PyMXt7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ned8tOOp;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FB9606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5FB9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ned8tOOp
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso37325455e9.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 23:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716525; x=1797321325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
        b=ned8tOOp2X4VGhdOQjE4M+628QnsN3FqqHQ6bgI8Sxvu8wW7V/f+Cqai31q/Us7cys
         zuFJmje08WCxjCrLqxFKfpmNGqkCzPOPE9tk88G2K+/Px5b60LhsKnWo0YQvz40S3ORp
         49ocFP1/21+FQIPSdAys3+zlV2gUxJPbMqCGW7iWB/leq0sK6ABxc8utv/gsNso2wZpD
         jFyB2cVxiYWaEOWnDNWw4T5Y5f1YAKrRjQj2yWfRu0moE7HmIH1w40b7g1TVZfDojTws
         EHXfwHviWwPPIGoUk4EEz2+g7ImBUA0fo9fG/YIDfO7mYNAOH/z+atYJ0917zpwA2I1f
         AAvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716525; x=1797321325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/Y/Pv0zrNRQiAcNhOMH7pXq0mznLL9u+bHSF/kjdWY=;
        b=HT57I3Eu5xr0MlYhpMFnXloJpGx2VolfwjNZr4K+Qd2jQQHxL1cFdleeFFZSHiKWu5
         O5kxoRo9bCepxzxIbYKLvEf3HZqsu8X+0m/oBkhlKLHLPGOBrPFZrfBi+2hDE4iZ4BP9
         Z1lSEhBUNm2K1F6ieWXVSUoookIp6KFaYvgkbSyx/C1JYjjCwibAU+b+3swNs+0aTjc2
         3nWjd2vLtvbK+WKXBMbkR4ClbqmzaW2Q2tYOVZwfqA8ufbG6VxCLoElXA0tZ0gZHNK+r
         vPzSx9o4+MjvPYUdguy3oVoNETVfqmskgj8nU3q0DkAe3Q/ASG1l8hfT1furBJxbsGqV
         pfpQ==
X-Forwarded-Encrypted: i=1; AL+hErEYzQivGYeTGhfx6GvtFZcvw7GBIq/G9L06CDqoY5htX+Rcy8tXZm5cC90+mEAh37obNMpDEszeCRzI@vger.kernel.org
X-Gm-Message-State: APuU4Z8JsAdah1faD5W36y9SwIAGG29F5z+YxVJiFPd/yS4rkhnOcFDS
	XadLAZWImvrSL0evX0UGeyEU7X2Xv55xiZ+EAClsEYW1DRAyuZp5RJOI
X-Gm-Gg: AZFdTZeDniFbNE4POFPtT5qM/FIcNi02JembkvF3MPsyBhFgc1U9E71Pwr5ud6AmLjh
	5kgiCbQ/mydC+pjiDwA/vd1rtaRfe3GbmNIPrQqU/9v7h8hsRPXDIDm1WlWfRFWFJ2dsSX6B6ci
	SAsrGOzT8/NvLHv8YKnCmZdzU3fIkRAqXVpoeG0DYX+JpNQR2zk4LqJ+EE0qbV/PQQvIPnq47On
	3cnGwdbvO4JEB8BjqkRr/9AQQITbzGLdsl4k/gX/ekwPEY7DqAdomsatP94vvilgruZLxbv4dR5
	P29X2+Esn6PgB+4cNWUG1zL5YABHNRLDHYwanGqODaud0SYbH0hN78iHp3KiWHx+2E0LzmS+fvY
	Vvk1C0xgmNSeikHqN4a/ghOHAB7m8bMpV4O34kpPR3GCTlp7mG8yZNvP479Bs2082S2p9G5WIgm
	mJQ+zAJt8d39jQ3s9XEcpjTObg0wbFZdZpuo6+SWyqwVXIjJvI2ZRA9ZGiPe1S0Y1vOWucxlPp4
	O1CErrjTHiEVHgg9vCjHmMsfX3/18+qVaIbvgHiG3abINiHfwS+IGgH1tvdJ0WQMrjoUY1qeLNZ
	n/xgPh6yDwz/f6brvHLD59xsajJqKMDe5BIQK2nF4rnFhNA12J6vJ0wZKiwYD0Q+vQeMOwLxG5e
	hUJVL
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr258305645e9.4.1796716524848;
        Mon, 07 Dec 2026 23:55:24 -0800 (PST)
Received: from ?IPV6:2a02:e98:40:8091:8d02:3c72:649a:b530? ([2a02:e98:40:8091:8d02:3c72:649a:b530])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bec7cesm52444535e9.10.2026.12.07.23.55.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:55:24 -0800 (PST)
Message-ID: <8433c9b8-2631-40e4-8184-8dd3cdaa48f1@gmail.com>
Date: Tue, 8 Dec 2026 08:55:23 +0100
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
Subject: Re: [PATCH 2/4] ARM: dts: broadcom: bcm2711: Add DMA to spi0
To: Stefan Wahren <wahrenst@gmx.net>,
 Andrea della Porta <andrea.porta@suse.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <ray.jui@broadcom.com>,
 Scott Branden <scott.branden@broadcom.com>,
 Kanak Shilledar <kanakshilledar111@protonmail.com>,
 Florian Fanelli <f.fainelli@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-spi@vger.kernel.org,
 devicetree@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Miroslav Ondra <ondra@faster.cz>,
 =?UTF-8?B?TWF0b3XFoSBIw71ibA==?= <hyblmatous@gmail.com>
References: <20261127-bcm2835-spi-dma-v1-0-8b134991ba2e@gmail.com>
 <20261127-bcm2835-spi-dma-v1-2-8b134991ba2e@gmail.com>
 <bb3deda6-372b-47d5-a43e-da3fc71bcdb4@gmx.net> <axbID6J0CGYS3urz@apocalypse>
 <30618e5c-4f6e-4f0e-a68a-46a4d786fad0@gmx.net>
Content-Language: cs
From: =?UTF-8?B?S3J5xaF0b2YgxIxlcm7DvQ==?= <cleverline1mc@gmail.com>
In-Reply-To: <30618e5c-4f6e-4f0e-a68a-46a4d786fad0@gmx.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Dne 07.12.2026 v 15:55 Stefan Wahren napsal(a):
> Am 07.12.26 um 15:51 schrieb Andrea della Porta:
>> Hi Kryštof, Stefan,
>>
>> On 20:43 Sun 29 Nov     , Stefan Wahren wrote:
>>> Am 27.11.26 um 16:21 schrieb Kryštof Černý via B4 Relay:
>>>> From: Kryštof Černý <cleverline1mc@gmail.com>
>>>>
>>>> On BCM2835/6/7, spi0 gets its DMA channels from bcm2835-common.dtsi,
>>>> where commit 3ce82be9ae3d ("ARM: dts: bcm283x: Move BCM2835/6/7 
>>>> specific
>>>> to bcm2835-common.dtsi") moved them together with the DMA controller.
>>>> Commit 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>>> then added the BCM2711 DMA controller without any of its users, so on
>>>> BCM2711 spi0 falls back to PIO and logs an error:
>>>>
>>>>     spi-bcm2835 fe204000.spi: error -ENODEV: no tx-dma configuration 
>>>> found - not using dma mode
>>>>
>>>> The BCM2711 has the same legacy DMA engine and DREQ numbers, and the
>>>> /soc dma-ranges already limit spi0 to the lower 1 GiB that the engine
>>>> can address. Add the same dmas as on BCM2835/6/7.
>>> Andrea della Porta is working on 40 bit DMA support [1], so I doubt this
>>> paragraph is correct from hardware perspective.
>> I think this is correct, we have two buses on BCM2711. SPI is on the 
>> legacy
>> bus (/soc) where you can only use legacy DMA. Other high speed 
>> peripherals
>> are on AXI4 bus (/scb) and can therefore uses DMA40.
>> Since this patch is only concerned with the SPI, everything is fine.
>>
>>>> On a Raspberry Pi 4 B, 64 KiB transfers at 31.25 MHz go from 26.8 
>>>> Mbit/s
>>>> with 11% of CPU0 left in PIO mode to 32.5 Mbit/s with CPU0 nearly idle.
>>>>
>>>> Fixes: 7dbe8c62ceeb ("ARM: dts: Add minimal Raspberry Pi 4 support")
>>> I don't think this is a bugfix.
>>>
>>> Full DMA support wasn't intended by this commit:
>>> "This adds minimal support for the new Raspberry Pi 4 without the fancy
>>> stuff like GENET, PCIe, xHCI, 40 bit DMA and V3D." [2]
>> Agreed, fixes tag shoudl be dropped, this patch is just addressing a 
>> performance
>> bottleneck, not a functional one.
>>
>>> In general I think this change okay, even there is no 40 bit DMA 
>>> support in
>>> Mainline yet.
>> Correct, this patch has nothing to do with DMA40, so:
>>
>> Acked-by: Andrea della Porta <andrea.porta@suse.com>
> Thanks for clarification, I agree with Andrea. Sorry I was confused by 
> "BCM2711 has the same legacy DMA engine and DREQ numbers ..."
> 
> Best regards

Thanks both of you for the feedback. Unfortunately, I did not manage to 
send a new version before Florian merged it into their tree.

Is there anything I can do now or just keep it as is?

>>
>> Thanks,
>> Andrea
>>
>>
>>> Thanks
>>>
>>> [1] - https://lore.kernel.org/linux-arm-kernel/20261127122236.4976-1- 
>>> andrea.porta@suse.com/
>>> [2] - https://lore.kernel.org/linux-arm-kernel/1570375708-26965-9- 
>>> git-send-email-wahrenst@gmx.net/
>>>
>>>> Signed-off-by: Kryštof Černý <cleverline1mc@gmail.com>
>>>> ---
>>>>    arch/arm/boot/dts/broadcom/bcm2711.dtsi | 2 ++
>>>>    1 file changed, 2 insertions(+)
>>>>
>>>> diff --git a/arch/arm/boot/dts/broadcom/bcm2711.dtsi b/arch/arm/ 
>>>> boot/dts/broadcom/bcm2711.dtsi
>>>> index 5e3b4bb39396..8ebf52b20c66 100644
>>>> --- a/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>>> +++ b/arch/arm/boot/dts/broadcom/bcm2711.dtsi
>>>> @@ -1154,6 +1154,8 @@ &sdhost {
>>>>    &spi {
>>>>        interrupts = <GIC_SPI 118 IRQ_TYPE_LEVEL_HIGH>;
>>>> +    dmas = <&dma 6>, <&dma 7>;
>>>> +    dma-names = "tx", "rx";
>>>>    };
>>>>    &spi1 {
>>>>
> 

