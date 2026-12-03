Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256137;
	b=qJOMOtr+7jZBdn0JPVEyydKiybxqU5WNOHsofxIXEN8N1rB7MXq9jHZJKqJkgdaw42nX
	 RKDxM2Mvjh2AoWsYKHp9mM9EPDzuoZq1Be42/aGUucpDRijGM/5pRvTLlZyNC8nk8/lCG
	 GJIoArXcFlBRoUCgGvv3orNzJptgQr1ps0GOxeZcAUa9naM8XwDywvrmqZ5ybRgYlTYwt
	 rM4fdyNqhVbN5CPCmFBf4jKj2Qc3rvl4YoQvexXFRw4iCSlLYGsgrGCe0dprx4TzV+93f
	 oc2DxCLaEFc12w3Drs2iCBwzSFWkqoIMHDQ20+p/fx24KdXI7rIRtTHfhY+ucQXOkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256137;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=uMMhGA4PKl+kvh6r5bxJqTtT559ztC2wbYBShFi/GUM=;
	b=cscVAbcTTRvt6twzk5bar0ooxF8wj28R5Vmb1Agoth9H3fAB/eW2pw7MxHI6ysYky/xQ
	 qfGtznOa2stkS8FoHKWte+E4uOTfchsZRUkV8HfQSsI8mU/A3YnVB0winqS3gA0cgPB4i
	 f9dlVX2KGng5FJMmUe/11zwiwhfr+Lan8+zQXA7mHgbsbjPbQgTxPNdn4YETf4P88B1H5
	 EAr6NMZKosQH5y+Ut/6rkqdsS0zr9q1LvJVhBHHSmy9qwe0g431loKSjRi7c4yN6xLlaR
	 kViYhfiGOtjeThOSeDVSqHoAxHTwMVNvRutvM5SIZaTUlyH5ScVY3jPqHH4+eQyHZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VTP9BU9S;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C719F606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 00:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C719F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=VTP9BU9S
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-cde7e8abf9cso5591069a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:02:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256136; x=1796860936;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uMMhGA4PKl+kvh6r5bxJqTtT559ztC2wbYBShFi/GUM=;
        b=tdBwiS1VvjgdtGHnX7lARYtsmq6xYrTt9WzyKUBK1/4GBm/ac+tQxWYTBWf4Wjoip9
         +Sz33urC9AuKNlhQ0CQDr0YMuFprPV8dUNsZ1xdJhda6JSlpkhYdf3kq5EGXomLzWXgC
         Ugmj2PlwAYZHgHYsAW61udN+xxx8+KSqMZtV2Qp80LLie763/7S9y9l5r4rh0CD/dAFe
         vGtZ2Hl4fdHU4NdeFOUDOx7loJ71TmcspaBtZp6cMFF3V4qQMTuGRpBBf/Wmj3ejtIH8
         ju5MlhWdIeXjuRbqET4FmAgnhYsVyn2ZCe94VsZsADCXs0bKIbDWt8XiToiNq4b+6ERm
         3OIg==
X-Forwarded-Encrypted: i=1; AL+hErF5ZYNdeVQJD707EQpzbajGhZVu5aiWP/hBfSzep304JOCLfgwNayh8g5gOrDo3Df3gnXbhqb08Wiih@vger.kernel.org
X-Gm-Message-State: APuU4Z+0UnvC0qJjpuVibGG+6tm5cOzlOQAJ2yeStigGZj3uw9WQHyc+
	5yrpW0eFHV3oCqoR47XHLcg2Dn66+gJFQ3Y5DI+GJOf1BXP4DDb5k6OMXF0i7R8Kmrkwgn9E7YQ
	LFb6WBsmm2gjLiABdv10fUAruCtg28d8XauVB92mVHgPO2r2nmo9ILC1AChNwSP2xIn1f05kBva
	aCnU2DxXDBg7T1dRnEkAGEG32YwH5sbs04bIJwTV71dxnFmU74G7HZasCuJ5Bh+6TNf2izkFehO
	KZ4vO7kEjj2pvuppZ/+dg==
X-Gm-Gg: AZFdTZc+31I5vEBRnlDkkt8S7BC+dxDGcy3t7MbAwXv5GCs3Xa5c2mbUe+HIvijOWk+
	XN/psGu7904LtWk27kmDTvGFVxCkFl3lgC0Kz13SG/9qE7T1akgD+pHHyV1B10StK2j/KlVRlVI
	aTuBmkJykVACaaQs+U0qasgAC+1QDnsWLGKmnrqaEjdx9q7ooaFN+3gAlNIpM6rvNQeK64LfzYV
	4EihxsilIx9bD3Q3ZyTtjnnwzRTZl2c2yfT/9eg07RPj3hhljGZ6TxxMQuPVFpUE4jRrxr/h209
	Vc8cgDs9D3dzZdL2YbJJQnIhGg2XLfaPJ82eyR8nC88iEC3gcbeFNmlmLt7jsjEJqHI3OpDrXw8
	WSjD94Ge/LyiClVw5vrDqcIatyCGfSYzKsfCWVsxFG+O/EaD6I30CtylCK+aZDRLtWwHLWgqz/Z
	BWGboClYVVgFRRCHpH8WLwpXs3dPkFk4Dh5IeKG1veC3w=
X-Received: by 2002:a17:90b:39a7:b0:3b3:bb55:d9c with SMTP id 98e67ed59e1d1-3b41c7b5dfamr41416032a91.2.1796256135559;
        Wed, 02 Dec 2026 16:02:15 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b5c783dee9sm641188a91.6.2026.12.02.16.02.15
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:02:15 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so266278641cf.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:02:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796256134; x=1796860934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uMMhGA4PKl+kvh6r5bxJqTtT559ztC2wbYBShFi/GUM=;
        b=VTP9BU9SN08QCc38jQwtfsVAN9A/T93c2GZZuokX8HDmR3UC8rFVw93d7p5qBBJ9yG
         AXKlq0o3yp8dT09Qh+Q8K5GSkguDq7O1+6EQrPUW2y8zSKqpLaHrav0e0Z7k8YZe+yh0
         4nJiq3oLVsMgyLnBfnoPTQW4YDvlLPCo2pqmk=
X-Forwarded-Encrypted: i=1; AL+hErFslO/vxEFQpWn6cbvcNWYoVzPdtyTxh176kH/aDvgl35IfHvy776BCdSffGtnraEMqp5K9PtwiV7TR@vger.kernel.org
X-Received: by 2002:a05:622a:1a97:b0:54b:e2e4:247b with SMTP id d75a77b69052e-55d76ac6897mr814568301cf.59.1796256134248;
        Wed, 02 Dec 2026 16:02:14 -0800 (PST)
X-Received: by 2002:a05:622a:1a97:b0:54b:e2e4:247b with SMTP id d75a77b69052e-55d76ac6897mr814567861cf.59.1796256133803;
        Wed, 02 Dec 2026 16:02:13 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e040a5cd4sm55187931cf.10.2026.12.02.16.02.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:02:12 -0800 (PST)
Message-ID: <cb02123e-daff-44cb-95a8-46543c0de0a3@broadcom.com>
Date: Wed, 2 Dec 2026 16:02:09 -0800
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
Subject: Re: [PATCH v3 01/22] ARM: dts: BCM5301X: AC56U: specify switch
To: Rosen Penev <rosenp@gmail.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <zajec5@gmail.com>
Cc: Hauke Mehrtens <hauke@hauke-m.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <20261121002603.25254-2-rosenp@gmail.com>
 <35b78c18-a89b-4489-b69c-e1ffd8b96fdc@gmail.com>
 <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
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
In-Reply-To: <CAKxU2N8ai3fi5tsuf=uVebm8eTH-kM_s41PenJBJhLS72rm0YQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/2/26 15:45, Rosen Penev wrote:
> On Wed, Dec 2, 2026 at 1:15 AM Rafał Miłecki <zajec5@gmail.com> wrote:
>>
>> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
>>> Add labels to clarify which port is what.
>>>
>>> Also set WAN MAC from nvram, which is offset by 1. Set in dts to avoid
>>> having to handle this in userspace.
>>>
>>> The port mapping is taken from OpenWrt.
>>>
>>> Signed-off-by: Rosen Penev <rosenp@gmail.com>
>>> ---
>>>    .../dts/broadcom/bcm4708-asus-rt-ac56u.dts    | 37 +++++++++++++++++++
>>>    1 file changed, 37 insertions(+)
>>>
>>> diff --git a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
>>> index 708599f8c4be..574fc4f76e75 100644
>>> --- a/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
>>> +++ b/arch/arm/boot/dts/broadcom/bcm4708-asus-rt-ac56u.dts
>>> @@ -106,3 +106,40 @@ &gmac2 {
>>>        nvmem-cells = <&et0macaddr 0>;
>>>        nvmem-cell-names = "mac-address";
>>>    };
>>> +
>>> +&srab {
>>> +     status = "okay";
>>> +
>>> +     ports {
>>> +             port@0 {
>>> +                     label = "lan1";
>>> +             };
>>> +
>>> +             port@1 {
>>> +                     label = "lan2";
>>> +             };
>>> +
>>> +             port@2 {
>>> +                     label = "lan3";
>>> +             };
>>> +
>>> +             port@3 {
>>> +                     label = "lan4";
>>> +             };
>>> +
>>> +             port@4 {
>>> +                     label = "wan";
>>> +
>>> +                     nvmem-cells = <&et0macaddr 1>;
>>> +                     nvmem-cell-names = "mac-address";
>>> +             };
>>> +
>>> +             port@5 {
>>> +                     status = "disabled";
>>> +             };
>>> +
>>> +             port@7 {
>>> +                     status = "disabled";
>>> +             };
>>
>> I bet you did this to make Linux use port 8 (that's what we did for
>> other devices). It's incorrect though as port 5 and 7 are most likely
>> usable as well. You shouldn't disable those.
> 
> Yes. using port 8 adds functionality. using the others in addition does not.
> 
> Multiple ports are currently unsupported by b53 AFAIK as there is a
> difference in tagging.
> 
> See: https://github.com/openwrt/openwrt/blob/main/target/linux/bcm53xx/patches-6.18/702-net-dsa-tag_brcm-use-the-regular-tag-on-other-BCM58xx-CPU-ports.patch

The tagging format is you enable the flow accelerator, see this
patch set: 
https://lore.kernel.org/all/20261201182227.3990791-1-florian.fainelli@broadcom.com/

And in fact, we will need to use port 5 for traffic that cannot be 
offloaded so we can keep them enabled, just not in use if we prefer.
-- 
Florian
