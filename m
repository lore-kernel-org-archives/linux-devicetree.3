Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840728;
	b=ItuLiqZBc+sZeBjcnZDBrtsH124BfrZQ4Pw2LGj6Ga89haiQDMP2FIuXkh2H9r7Ifb1x
	 /tIQMoXvIISX8TeqpM54R9lGZsUpeHrO9eIAC8O8cZlRD4sbvd5qdS3BUQoj+CufBnCQY
	 AdMoEWEml+7kkqHw3AddIlBpyMa9PYWXpkAbPcEMeq7/5iSXRpdoa6aXsGOsHUBkEs3ma
	 VdpuY6R9AjIpmKMt4iOli9jsZGJdZ2jE2b9B2MIovHr+tiUbPLKHTojkvf1B2bWX4gxIA
	 YgVfKap6k2iaGbkIYehADQoDKd45n/EDQQ2ZJdSMV/wRTa6fY4Qz8iqNbYDFzupKZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840728;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=W3QH7EFqCiNnyYvHChwI3cr2TNvxWxpf0n8BTDtMgYY=;
	b=n4GiG7DemPPskBmBwC97Njn/2vGl8Tu6IkvZ+6GiMu3ysL3/9xzHU6kiWvmoXSCmt/Vs
	 HFK5V2QUDLEm96CI1KTSa8ZhKT1Bq0OBbPBrueTYea8hPB3WGyKIRj2cYFC93ko5rf3cZ
	 rPtFtk3ax0mgvGUH93Iznk8mhxT+3qXF8lYp2oEmyFglTlEcDgTncVe1PvcZ3/eoE/oiO
	 J0E+ffpewyz4IIqFcCjxM4jHLlnJd5Ye2UA4Ug4hI26phAEr0JYYMLPpA4e7T4sUzh8M/
	 BguqN1iSazRxI5DW1mEYKYHB3Np73/TRkOf82AX5LloGM8XPH4oEq6VIZz40GF0WXJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YupB7HxI;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1418606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 18:25:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1418606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YupB7HxI
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f0426a65e0so7770375ad.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:25:27 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840727; x=1797445527;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W3QH7EFqCiNnyYvHChwI3cr2TNvxWxpf0n8BTDtMgYY=;
        b=seGSKl00qwjvJ3btDPR/PX40LnPutLqnzO9IdwpoTRLFaJr/zPNJO6ZNoNHyIkWGxB
         1YqPcgEA/rB8gGQRWIx8Z9gb/RPpfbPCri/OqCMm5nOyYC0Gg5MUJakm4nGx05QGh752
         DY3IY60UkKq4BzFOiEQGtK8Nk/fYlB5UUoLocLS3/7HTcvI4u9tfRLr+AGjClVcRpKB4
         pvDKV7jTnJ/I5YMP8w9kVRpjTBKHyXcy9YwjiMp66ykbIRSNOyTGa6sp24DlwGhqOcj1
         6wI8HvqRAujB/KZneyKrTW1yNShAzeoqSuQIMpmre/gEP/h9zdXzn1Wj9ZaHvNW6GyqY
         hOAg==
X-Forwarded-Encrypted: i=1; AL+hErGeCrqxLDB8sIkovsGqNFLdjDoabfSLOT0LRV3cHj7/Qf/t1jXDagiY7OsE1KnqEbc208t1Lr6ghoKh@vger.kernel.org
X-Gm-Message-State: AB4q+uFBhENL5ueu/Mhsl7J4K0IGAMh+vGrkEczetcQub1d9cq0XrfEC
	nuFHYsTGV9dQ+vBOFsGJGI8knE256vMvkduF9QQN/AK4hdITHcxwoNNBrKNS4QmdqNprdC/GJ/F
	9n0Mx4CvdVDpGif3xIZSy2W6rl4bgO4uej3FA1aLTpcW8IYnEv60g/3xr3t7qXNArgdRpco8kMm
	wn6a1KxhalK7wA5BGzjeYFCezF357MLe5BEkVVzylWWD7MWwSOvZJvKGNZtiS6F5waY9occtFo1
	6dJKZy2RxiYNDSxKBdyAg==
X-Gm-Gg: AZFdTZejGhZcgegnlTEI9w7ZBiXEONnEe6v4wQ1Smk1qiJQuKJWRceqvK8Xhxv+u9Ag
	Up3X8KimYozeE/rNzMzMlJ4497cjWYG41wMojUUzbPvgv806HtnNXNkYwPHMrBfVFbzRscK0YWV
	pUSEw2YRyvTPbbEmAwat4i+7uMANG2ngjOJVogzxjdqGGj7PALOac/tD/1bS+i8RRF3c43sps7z
	nphRdbrY8BgoGxAM6gw+/ZAcRd8eoGTncaPRX86WaTLREIWVDbh+efdkRmX17zW5KoE40+C5CxW
	WHKH/5913X6FPfGPJhcAuDM/jERgOPuT2ZblBdYsmu5rSz+/Ph6HrXb3ujFcuXJiy/llCz+G7Lt
	Vq3aMug28ZSVWinGl1olvhyU7RLWOmzin2uxblwkloK9cjNa7LVsWYJ6jyKbaKm2LgdHBVHKJPd
	SPDuNWPhDryaXH9gSJMHaLyiy9jluCpWraYukC7dVZ
X-Received: by 2002:a17:903:1a4e:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f42c54eba5mr33936925ad.40.1796840727297;
        Wed, 09 Dec 2026 10:25:27 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-13.dlp.protect.broadcom.com. [144.49.247.13])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c3e0c65sm1025055ad.34.2026.12.09.10.25.26
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 10:25:27 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so247007685a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 10:25:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796840726; x=1797445526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W3QH7EFqCiNnyYvHChwI3cr2TNvxWxpf0n8BTDtMgYY=;
        b=YupB7HxIDsmuu3Kfl+AV6KC+MD5UOV/XQ9pyBHJVw/mDQ/pw+5mRmse6yuSf4g94FO
         yarbkOflZAh2KW1ujXfIEWYYtG0TbeXA2hUX7gMcsx+9L1P0l3yaypYVaOhygvOVydcL
         pZd9nOl9oQewS1SaZfICyLvwXth8svPOiWu4U=
X-Forwarded-Encrypted: i=1; AL+hErHN7iBfzRdYVsT3xEDTzCv3/0qzh5n4fL3k4kZBgbQAZT//UfpbEAj21o6QEvR5aBN/gayCaz5e2Hyc@vger.kernel.org
X-Received: by 2002:a05:620a:4510:b0:949:569a:a3ed with SMTP id af79cd13be357-94ac2ebf635mr639852285a.1.1796840725758;
        Wed, 09 Dec 2026 10:25:25 -0800 (PST)
X-Received: by 2002:a05:620a:4510:b0:949:569a:a3ed with SMTP id af79cd13be357-94ac2ebf635mr639847085a.1.1796840725272;
        Wed, 09 Dec 2026 10:25:25 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4468542sm240166285a.37.2026.12.09.10.25.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 10:25:24 -0800 (PST)
Message-ID: <be141b5c-cd67-4811-82ed-db16b90b1c41@broadcom.com>
Date: Wed, 9 Dec 2026 10:25:21 -0800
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
Subject: Re: [PATCH net-next 2/4] net: dsa: b53: Get reset GPIO from device
 tree
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Jonas Gorski <jonas.gorski@gmail.com>,
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207221352.64396-1-wafgo01@gmail.com>
 <20261207221352.64396-3-wafgo01@gmail.com>
 <2e1563ab-3833-4fa9-9ae6-341829d9516f@broadcom.com>
 <20261209081407.26294-1-wafgo01@gmail.com>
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
In-Reply-To: <20261209081407.26294-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 00:14, Wadim Mueller wrote:
> On 12/7/26 14:31, Florian Fainelli wrote:
>> This is a pre-existing thing, but the GPIO could presumably be on a
>> sleepable bus so we might need to convert this to
>> gpiod_set_value_cansleep().
> 
> Yes. The reset runs from b53_setup(), so sleeping is fine there. I will
> use gpiod_set_value_cansleep() and msleep() in v2.

Thanks!

> 
>> I was concerned this could introduce a regression on BCM47xx systems but
>> those set GPIOF_OUT_INIT_HIGH and using gpiod_toggle_active_low() does
>> what we would want.
> 
> Thanks for checking this.
> 
>> Since this switch is likely on a MDIO bus, the MDIO core can already
>> claim a "reset-gpios" GPIO, can this conflict with your code here?
> 
> I think no. mdiobus_register_device() only gets the reset GPIO when
> MDIO_DEVICE_FLAG_PHY is set. The switch is a plain mdio_device, so the
> core does not touch it. mv88e6xxx also gets its "reset" GPIO in its own
> probe. On my board /sys/kernel/debug/gpio shows only the b53 user.

Ah indeed, thanks for the reminder.
-- 
Florian
