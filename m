Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683212;
	b=tsZfOg+bOolD0Gi7pJ3PLZvdaNZ4byfXLU80sRLZHOg7IqK6RtqYscRdVcui8Ra4v9II
	 xYyyOYUOdWdmHqPNhy0Fyd4D4nTlodXHJ35rcSIeA49XDXpnHhgxwvgL+x3ltzkznvcEA
	 9068sXBbQ7FF/VxriKzzOIdI6d8Ah+fmgaZWqWDjk8p4Cv+Lbo1vpX7LI04mkE9y9cZXi
	 1FcBhNkAwkugSg+Bk+ow3s4G95XpDrEqp+YMURGWmuh/ZwXyAMmlzCsPVmrmMsfAC2lkB
	 GDzXZ3ralVAxGmcdjLE8dlfDYGF6J2xTSFFLuKV08oldD/phRsvCQ8AE0KhllYrameA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
	b=NXf481UzY2WWdsMmeR2txFAunkEfDJ0UlQQxTTxPJqgWcHrvShzMNUkt4fwvVgXDoLoA
	 xi/pE3k9EHNwnhyepwh2nASlcOKR7rVxsTL09JTp5L3KA+laANdLAa8OSRKXe7uTx4OOJ
	 OMHQN3iw9mOl1bjppvNcgLi9RqZqEqjAKJxZngYZCgR4miWzSG2xt3lkf2Dbto5x18njj
	 Hg0QkiyVoJVQZNHkSRP6YTxnjxZgNhG47DoOUue9qRVVFSiGRUhObMm81JLoa3FPBoGEg
	 gqWlARui+AXpIP7U4hI178hUfEMTqR6whujDNL0F+xJyksa6vr3/E1suZCTVoGvFz3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=A+EynF4z;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDCC606A339
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFDCC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=A+EynF4z
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso4313378a12.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1796683210; x=1797288010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=A+EynF4zTXEdCKUObkFHCpMcgYJxw32J3lU4uKyycYmJMgu3MgBTNVaY59WsL7JqPU
         F6HKjPvp5HNv6ISF0hiZXFq8GeTkHsNi/VQ/O/6IUDmv7mOMGAcqLp0XixWaANYz1vNw
         9K6XKr/4QXGU+lAive/D9jKx8CG+51KRmRKC8AJECrrKl1trYt+uFpYALg3j0VswT7Bg
         KlP9aD0H6hGrsbtyVOze4ZOubqyT/cbQq1WvsaHzy6beqyRjQNshs/mgCeofNqbuFW/T
         o/1QXKZn/KV2ksQRV7o/4Oxx2BG36RnpBug4UbXa2fK0XyOkHIzBIyqecO4YYtSJ18AU
         QH5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683210; x=1797288010;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0tz9UjTdGpf+/N5C4H9y+EOwEghRy6R4aMJCJYLRy0=;
        b=T2dyWyf/+MesLEJv3MMRtBcSRQNJV4qiS0K7+uOubjSrU6rQq1VEIvxz+cB9AGfznu
         BNjCtu7YZGVnnghC43nKTLDcwwwVSeM/CU+BokzEl/MxYoKGazwzruKNXivuim4KVbMM
         30XS62sX2i/a7IGL5syIuhBL5SikDMbQMEXbJgaWuBDzqIb+/pm92ekkPCw70u8m+aJr
         MJiiXa5vnDEq32ePXNgcFcL4WDXy1edl8xsxwepZNI3qbM4UnJmfnE+w9lQk4fg6byO1
         Pq/6TYbEOK6Uz5Nw8lB07OhTJ9M/YHWUc0SFUwU8TobEPIDc2+21QqJi8d1sAi8xemlN
         AwYg==
X-Gm-Message-State: AB4q+uGPefrqb5aikz9fXOVgvDhER4MuRDrpYaE87ofTsauaKm1ct9uG
	9vkgqifj7QprbcQrddOmE5wJ6ENBS2FGIOLYbVRdUl4zwpWj9lc7oYHuTak5x5h88g==
X-Gm-Gg: AZFdTZczGNanvUvGkv3xMlOMnb9heykrTKlOo0CxLyUe7PpJ7+cnGVKlsOrmvdf2aMd
	tKY+nvdeFcwMTnkOjv92Rp9fqz17TnnZgffFMesfXlEKYGNmAhOSS49L9UdJ03hv0zKsZfjWHVk
	/CNOYfQkomRua+BThNVxmZcoZTiBKjQOdImROfSfqZIM+G57sk+MTazF1wUv8ZRbFdrxAdWo9o3
	h+buF6i1gdC5f2KAOLjR1TdDwqx6IZw0MP8rg320rKHWRtTnUrADojDggz7U4TEX31LOslnn28q
	JDppQizzcOQ0XKdVfG1yCjBDUhdq0uzeVEM12+sZnmTNDhf1rK6QL1svWGqgiuwPtaXzDvDESkJ
	/An7F1s9jUJ35B3I/pMNhzJg/6od2CUijGEreuzrO/iePHMwvoPT2E1IJSxylOccGy+sxQxqOle
	sGWsKXz5bpCvq3IXsujQaNfkT0msIniwGpAgS/Zn0P8uXwW+WxpwCleyW3C3QPBytBl6oF5YLFv
	zLf59tYsdzBcexuJhVOftuMtQ+uWi3JFudg9l80IpDlu9uTKG9z72wU2iZsx0WHccJGFZxHstht
	Y5bdvpX+4ywFJNUdcyKLXtmxQs2faRhySpvb4gbZ6r6aY9sZIySoYnIFW26aScvcJp5pc+oMhDj
	nMJuC5CNJv18EG9tMufi4kcWT/r7NFuozXnjg5p9UWjAyJ2t/xGeuuBcCsdFQ6SZpfpKYl/hK5v
	as
X-Received: by 2002:a05:6402:1941:b0:6ba:7b46:78a7 with SMTP id 4fb4d7f45d1cf-6bcc1d21a26mr6654294a12.35.1796683210100;
        Mon, 07 Dec 2026 14:40:10 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:414c:d22b:ed46:6cc1? (2a02-a466-4d7a-0-414c-d22b-ed46-6cc1.fixed6.kpn.net. [2a02:a466:4d7a:0:414c:d22b:ed46:6cc1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe3e78sm3192963a12.19.2026.12.07.14.40.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:40:09 -0800 (PST)
Message-ID: <7879086d-64e4-4369-b41d-b7666151cc4c@pardini.net>
Date: Mon, 7 Dec 2026 23:40:08 +0100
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
Subject: Re: [PATCH 3/4] arm64: dts: rockchip: Add Mixtile Blade 3
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Shawn Lin <shawn.lin@rock-chips.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Kevin Zhuang <kevin.zhuang@focalcrest.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>
References: <20261206-rk3588-mixtile-blade3-v1-0-49e5e73f3968@pardini.net>
 <0543a8a1-b303-4268-8545-5fb0494b7f12@pardini.net>
 <8IeTV-QQQyyjx-y6fVOHOA@sntech.de> <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <vaj6LVKdS1KOGcoThJeXKw@sntech.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07/12/2026 17:24, Heiko Stübner wrote:
> Am Montag, 7. Dezember 2026, 17:01:11 Mitteleuropäische Normalzeit schrieb Heiko Stübner:
>> Hi Ricardo,
>>
>> Am Montag, 7. Dezember 2026, 16:42:19 Mitteleuropäische Normalzeit schrieb Ricardo Pardini:
>>> Hi Shawn, thanks for the review.
>>>
>>> On 07/12/2026 10:41, Shawn Lin wrote:
>>>> 在 2026/12/07 星期一 1:38, Ricardo Pardini via B4 Relay 写道:
>>>>> From: Ricardo Pardini <ricardo@pardini.net>
>>>> ...
>>>>> +
>>>>> +&sdhci {
>>>>> +    bus-width = <8>;
>>>>> +    no-sd;
>>>>> +    no-sdio;
>>>>> +    non-removable;
>>>>> +    mmc-hs200-1_8v;
>>>>
>>>> This is redundant, as the sdhci driver already reads the supported bus
>>>> speeds from the capability register, except for HS400.
>>>
>>> Indeed; this was meant as a "HS400 doesn't work" marker from a while ago. 
>>> I forgot about it until your review.
>>> The vendor kernel (6.1-rkr7.2) works with HS400.
>>>
>>> So I investigated a bit; in the vendor kernel, Yifeng Zhao (in ed08d01ec6a94) 
>>> changed the RK3588 HS400 TX DLL tap from 0xA to 0x9. 
>>> That was only a few months before the mainline port, which has 0xA to this day.
>>>
>>> I've just tested, and on Blade 3, HS400 works fine with 0x9 in mainline.
>>> Unfortunately, the driver ignores rockchip,txclk-tapnum DT property for HS400.
>>>
>>> Do you think I should submit a separate mmc series for those (0x9 by default,
>>> allow for DT override)? I suspect it might help with other boards too, eg,
>>> Armbian has downgrade-to-HS200 patches for Rock 5B and ITX, and I think
>>> Sebastian/Collabora has the same (added him to Cc: here).
>>
>> The difficult part is, to not bleed controller internals into the DT.
>> Similar to the gmac's tx_delay+rx_delay values, the "tap" value seems to
>> denote "delay element number"s of some unspecified unit.
>> (and the gmac delays get flak for that exact reason)
>>
>> So for the DT you'd need a value with some sort of unit that you then
>> could convert into that register value. Just having "random" settings
>> of "0xa" or "0x9" in the DT won't fly.
> 
> should've read the code before sending ;-) .
> 
> So 0xa is DLL_TXCLK_TAPNUM_90_DEGREES, so I guess the unit is rotation
> degrees ... though finding the degree -> register value might get
> interesting - i.e. what number of degrees is each value-step.

Yeah, I had a bad feeling when I saw that 90_DEGREES, as it reminded me
of a clock phase issue [1] we had with Amlogic many years ago,
unresolved to this day; we carry Vyacheslav's series in Armbian to get
many boards actually working.

Either way I dug in, assisted by Claude Opus 5.5, which I prodded this
way and that until it convinced me. Here's what we found; take with a
grain of salt, as I'm not qualified on my own. Hopefully Shawn and folks
at Rockchip can confirm.

Going by the TRM (RK3588 TRM V1.0 Part 2, pages 696-700, mostly 697),
EMMC_DLL_TXCLK.TX_TAP_NUM says "Every clock is divided into 32 taps
equably. The selected tap number is TX_TAP_NUM+1". So each tap is
360/32 = 11.25 degrees, and 0xa selects tap 11, which I first read as
11 * 11.25 = 123.75 degrees.

But by reading back EMMC_DLL_STATUS1 (the delay element count actually
in use) on my Blade 3 in HS400, I can see that tap k sits at (k-1)/32
of a cycle: tap 1 is the undelayed clock, tap 32 is at 31/32. So the
register value N simply means N/32 of a cycle. The DLL locks at 43
elements per half cycle, so 86 per cycle, and:

  TXCLK  0x9 -> 24 elements (86 * 9/32 = 24.2; (N+1)/32 would be 27)
  CMDOUT 0x8 -> 22 elements (86 * 8/32 = 21.5; (N+1)/32 would be 24)
  STRBIN 0x4 -> 11 elements (86 * 4/32 = 10.75; (N+1)/32 would be 13)

That also matches the TRM's own formula on page 700 ("delay element
number equals to tap value * tap number", with the tap number taken
straight from XX_TAP_NUM), once the /32 it leaves out is added.

If I'm correct, DLL_TXCLK_TAPNUM_90_DEGREES (0xa) really means 112.5
degrees, and (I guess!) only has that name due to a confusion with
DLL_CMDOUT_TAPNUM_90_DEGREES (0x8), where that really is 90 degrees.

On Blade 3, TX taps 0x0..0x9 (0..101.25 degrees) write fine in HS400,
0xa..0xc (112.5..135 degrees) all fail on writes. Mainline U-Boot
already uses 0x9 for RK3588 (a3cab289f6f, Jonas, 2023), as does the
vendor kernel since 2022.

Either way, if a DT knob is needed at all (e.g. if we want to keep 0xa
for the known-to-work boards, while allowing 0x9 for the affected
boards), the mmc core already has a generic one in degrees:
clk-phase-mmc-hs400 = <in out> (mmc-controller-common.yaml), which
sdhci-of-arasan converts the same way (degrees * taps / 360). Here that
would be N = degrees * 32 / 360.

Regards,
Ricardo

[1] https://lore.kernel.org/all/20221110150035.2824580-1-adeep@lexina.in/
