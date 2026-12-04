Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421934;
	b=q7aq/pFiSfyVjeKIFO8OSLQuE5eFcJBOI4KLhCIg7xKyPdRT1Qm0H9PYuOXqNipa+SyD
	 UMxckKF88EvMDyrtdXnIP1fVjjM38FSfvoBm3cJdBG4guxjuKprmuaJzei92Gsee5QYZe
	 pk6ZAEsImSFdFpmO87jG3GfJ48/0KLqHCPh7W+fHwK6Uljuf/sppse3j0yqVGilk9i2t5
	 voIzUQImPCfEBsOnsvBnz0vR0vPSmctJf0LQM8/8b4K3/RYoWfLNqUWOMUz6GCIoF4+VQ
	 AfgRlbth92sSVmVaRO7ql4DujMVazlZ77A7xC5cZ3zI6YyGkKpsOv/MvBAI4vx5jngw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421934;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=KUls+xUAUMbPIIa9PdtYIYVcU3oPRMGv+yOgIRoSswY=;
	b=iGVhCkSKW6fUJsAsKRXxt4lq7kWrPVct3GINVxvmVXgyx56+RYXbV2ujiqiExmUkhzfY
	 36fI4uSjIe7V1w3ya97EZNwUfC49hirbK1wQE0Gu+zZxP2L/Sq05jbo9AurLh4CQ037FV
	 +ZlKsItBQjlyir8hqHJCfijHCi/Ovi9VsvSeHSCdI4FPwpn0Q3uiPjtgYB1dxGAdGR7de
	 +JJKnYYMRg/rSJ4oNan4z9geZv4oWeKYGyf1R3poRqqySmdzWpSl4jf1y7f1eW7jPR780
	 AIS0Sewvzlgv2I/CxlagUI0tPCAxob/2Ds2LdeDd2u2MvHhRH7uRThCXGUrLHqFV2fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="dagv0/2i";
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 278E0606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 22:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 278E0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dagv0/2i
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so978525b3a.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 14:05:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421933; x=1797026733;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KUls+xUAUMbPIIa9PdtYIYVcU3oPRMGv+yOgIRoSswY=;
        b=U/ghBs844vgdsXgZ1w+PGy90XQF7VoNg+QZRoKGZv8xRHmBUbu9XYl4qZVECYXPOLf
         grRqwFrTW873JEjkwrMovS0eHmHxaVrkPkLDk6bAYIwnmgVtoaiJ/XmJaMzdWGoZuiUD
         zeghG/mjyTJBQ6HOsJzOMDDe0VZYv3uLVY/GVGHWeo5EcLO37lBdCOrPMSnQAGkSQy4i
         ucPuuiPIKDOe2I7OQWMYobBqovibnibpRL7mvcDpNUMTLYeWUv5y102S6uFtoGjOsjVm
         eUKSqDCeSE+3TXpF9bq+zaG60yzE8keupK6FCE8TGSJQBs4l5IQ+nj0Vi7lnsQS2tjuL
         Es/g==
X-Forwarded-Encrypted: i=1; AL+hErE/dRi3V3SNcGG+5/a82ATACiV10rZVbo6wnJ9uBoroMBGmLwRd65aGhGu47bN5q30S2oksVvkXJxwk@vger.kernel.org
X-Gm-Message-State: AB4q+uFGM6bar6XASaGtqsAU0K0jcXcwgo11OLFKGkmyAcmprPujU+Sm
	8geTFdy9MXi8t2zDh2UDgOTIvzSLYND4e/HS72SBM5nn/WngCdxpKaOFZapIrBfIKjZMZW7Z92y
	2EDrqpxSbMUifyYGMv62fqIRJ5u3Nm97qIdBjnl98qzOMMwNFYT+iCNEQAu/WedJYGKcR/fSDtu
	QOeutmZeKPYCiHmq67ES9m3wgiOm2HpqW61B2H/VeJlLQ+kzvB9mWI51Q87Fl8T1oPlIPaTsVDz
	nLmdIsEepNz/JugOhRnTQ==
X-Gm-Gg: AZFdTZdVJh2erX2nn/fHF9BMCAyYmbst62WUqaP3TSaUMJB5C01ngmcRacw1n81M7rK
	TFQ+tKjcRyTVW51ruzc2tzSEfdRmtb5VlBNySBkzE7wZuBvSFjcW5AB2lgLwJgM4o3pFdbuoO5t
	/PfRLFXm2/lL37ZofcrShkaDPTILP0wA8y5RtHUWiPQBPIfgETIQ/e4GcepHGQPXfV6+hSq+ibQ
	syc71EyssvIcGE3P4XCp62J4DGB/Au3RxayVXLf/FthuHQWyKZJ7SD96HS5o9OuENR01b/3p9Y6
	QHGQPIrUqE20biTD9eS5gaZ9K6dkBG+k1c3sTMBTKGBc98IaBnFKAqf8oE0uZUvb0V4eCGVMrNN
	STWrhly8fE5pApg7zazZTEyryOe3qHIp4LDm5UUVm82QZXbUA2KlqxP0vZdBjA1SdgPe6A1ab5X
	hNHqFIDuda4B7VxKSvY8GQYa37vSgju8nvuOrgfbDoOeE=
X-Received: by 2002:a17:90b:3bcb:b0:3b3:ab74:74f7 with SMTP id 98e67ed59e1d1-3b5e0680035mr2943270a91.39.1796421933353;
        Fri, 04 Dec 2026 14:05:33 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b6168d840csm201482a91.3.2026.12.04.14.05.32
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:05:33 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55cc3c32e15so16864301cf.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 14:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796421932; x=1797026732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KUls+xUAUMbPIIa9PdtYIYVcU3oPRMGv+yOgIRoSswY=;
        b=dagv0/2ip+aKx6hy6PVLYxQiqe4d3azAAQxEbZhaEe3a00lp+TOkNmKzsEb4oiTjtg
         wchJzZCiOVjZW+7HlAtxbi51fPSeA3VguXfve5F6yDhHGdkpUHtuV1b1cqa2E5g8r27o
         /afD0RNdNhhuIyEjRTv9aXE0HGMuz5aak7+ew=
X-Forwarded-Encrypted: i=1; AL+hErHwU6qoOEhRZuIVVz5INv562mMtzVKTtROnvHKlDativeoYKhlnq69hBzxcLBzAQ1E36ZC0/Pr8izCf@vger.kernel.org
X-Received: by 2002:a05:622a:a14:b0:533:2ef6:d981 with SMTP id d75a77b69052e-55e38c62ef3mr53105721cf.31.1796421932150;
        Fri, 04 Dec 2026 14:05:32 -0800 (PST)
X-Received: by 2002:a05:622a:a14:b0:533:2ef6:d981 with SMTP id d75a77b69052e-55e38c62ef3mr53105041cf.31.1796421931521;
        Fri, 04 Dec 2026 14:05:31 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a495bsm32394766d6.34.2026.12.04.14.05.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 14:05:30 -0800 (PST)
Message-ID: <d27f1822-ca7c-4d33-bcbc-807281f686ed@broadcom.com>
Date: Fri, 4 Dec 2026 14:05:28 -0800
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
Subject: Re: [PATCH 1/2] dt-bindings: gpu: v3d: Require resets for BCM2711 and
 BCM2712
To: Rob Herring <robh@kernel.org>, =?UTF-8?Q?Ma=C3=ADra_Canal?=
 <mcanal@igalia.com>
Cc: Iago Toral <itoral@igalia.com>, Melissa Wen <mwen@igalia.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Nicolas Saenz Julienne <nsaenz@kernel.org>,
 kernel-dev@igalia.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
References: <20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com>
 <20261122-v3d-remove-33-41-v1-1-52152b454ad8@igalia.com>
 <20261204204446.GA1192239-robh@kernel.org>
 <461549ea-5b5b-4333-81e3-e12da8142805@igalia.com>
 <20261204220413.GB1323955-robh@kernel.org>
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
In-Reply-To: <20261204220413.GB1323955-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 14:04, Rob Herring wrote:
> On Fri, Dec 04, 2026 at 06:30:45PM -0300, Maíra Canal wrote:
>> Hi Rob,
>>
>> On 04/12/26 17:44, Rob Herring wrote:
>>> On Sun, Nov 22, 2026 at 12:47:23PM -0300, Maíra Canal wrote:
>>>> BCM2711 and BCM2712 reset V3D through the reset controller and have no
>>>> bridge registers to fall back on. Make "resets" required for them.
>>>>
>>>> BCM7268 and BCM7278 have a register set for bridge resets, so "resets"
>>>> remains optional for them.
>>>
>>> What does making resets required have to do with removing these 2
>>> chips? No need for that to be in this series. Why don't you just remove
>>> these 2 chips?
>>>
>>
>> This is something I also asked about in the cover letter: is it allowed
>> to remove compatibles from bindings? I wasn't sure about this due to
>> backward compatibility concerns, so your input would be really valuable.
> 
> That's really a question for someone that knows about the state of
> these platforms. If no one is interested in these platforms (not just
> with Linux), then yes.
> 
> Also, they can always be added back if someone complains.

There's no effort to utilize v3d on those platforms these were test 
platforms by Emma at the time but nobody embraced the upstream v3d 
driver on those.
-- 
Florian
