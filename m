Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565333;
	b=Y6bBeHZ4xMjOy3cAqrHukcFcZH3T5zWfbp1ujYyaJ4smQhS8SR+XZM4h3l4ZG5bjczgu
	 eysp5gwP10ntHGiJh7qfM4nBzwzk6Cwtd7Lalp/eI9g4XYoYTjOMrqua6u+twKT7C9Id2
	 CUH41iZl2LIuxZYy6HpERmUAJmdyUDO4zdTcOM1blmuvFFb0JgL6gwOcoXTLG0/CMMxmI
	 Jl6HYfvmlA/b0IthFqIC/AIwttFdkRMcVEy4JnlxvAHT54DBlojfKryJR1Wt4iWL9HaQK
	 ZR7PQnGFKfJlP8n+ep4opuWs+d8R0j/8bnRmavf2LcVU4e5XlTNeLnWPsG6Miiv6SRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565333;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
	b=n3BpoDeg1xvQofYnaTdDVVTt096ebWDKnVSAGOvpNKaxDORL3ZNghQYkxtgTObDvc+sg
	 S7FI0gGkq4U/bMjLch+12Ngu4fKGWLPcz4oiyavDPT6vQnZq2F9Jj/6Y+VZSsH/dsqyY7
	 sW1r+v4dgCB7ogy1NV7FDzCN51a5U4GvMAoW7p2bl/gV2gDE26IktuTXT4Z865LRw9zK1
	 KeKP9reWsVrJfXUUf4HGMdvFXfbSb4fY6KvjQsNNw5hY044zksCFOYFdOa4nGJdxw2Jv9
	 XjVHRdQhnPRNqi7ZyFoNNhmncNma5wkHk0FlyXG83oq41thXBOD6pLCUOWcODTWhBvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk;
	arc=none smtp.remote-ip=209.85.222.227
Received: from mail-qk1-f227.google.com (mail-qk1-f227.google.com [209.85.222.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E060606A687
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E060606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=A7JTLsXk
Received: by mail-qk1-f227.google.com with SMTP id af79cd13be357-930c0f9c1b1so877194485a.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:28:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565332; x=1799170132;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=qHPDBuXfHNzPXzWe+B7Q7X57Uo3f9cpzUbKVXM5Lf9zH9uESTrUNSg59dzhgpJUgeM
         JCs+2T42LyJXgfvUqaTzr5Jm7/z35jpOk2gpjmtOppdC0kDuiuIO0ekK2Eqo81UtyFEG
         5jz2Fkywcb52VT6QkCS4OVypQ+JvnSC6IE0UmJeJTz+Q026gNVsfmgDnfFdBuHzDADVA
         2/sV1tQb2MP3YloZXX12bpI7EHXG1Y42Q4/Z6sJ7FFZ/dKR2k+aCIXDTk08WTHmnUNON
         ZiB1/FptD5wNIhE4mw9ugNbCOCaYs7T9hN24p3ent3TmgRjPk5rq445epmQker/47EdG
         U1ug==
X-Forwarded-Encrypted: i=1; AL+hErFRzbp5RClE5ZwiiNpwB8cnBC9WX9TbyPAeFmxmLyB3GQgFoDz+5DXlCZSLBPJ9EbUIBymAwk1HU3A9@vger.kernel.org
X-Gm-Message-State: AB4q+uE9cu3atTygsJ019xjihwC2559icu49S3lAM8maHMqrgv3EJYkS
	qgHL3I4MDUtNwkY3mDdYWBd1ppDrI8QHjY/newjseaWfPFFmKAxjThZDcOqMMBu76bOma0bsNTS
	9daqVYnmWj7McbN7UYUwkVfdh5LSod/+JGAReXKoFwxgIGIQx+2zq43k7uPk2Ju9bPZ6G4UIZoj
	Bobb2XvOzfqkoe53YnYsHZMhtak7Kr7IyvphmG3ch54BjwrxzsMmxMtSegJhLbGRemF8bARve16
	VlZcik8raGX6BgLXF2mTg==
X-Gm-Gg: AZFdTZfJL9ae0FG1QX2z7o4tZWrLtFXAHTDqqUIxnpmXGaRuZLtNnNuaOiwI/7VFoeP
	x9pV04S8QDM7gSGZcWSPRYpdcy0zCZTOwgoox9ORYokdY1fKMoelpHIiNRdyhtqCg+ZuqgD62E/
	EaKu+qlppaizonHgGhCwrlP8MlI9EdsWQNgpxKlE/51rNDgXV9LRpUdc/JmTNxAJlvPTTNIFCG3
	FqKhc/o1Z4kjvojouKgjyiVIfwg9UReq3VnY1bYVRftYBviqNkvEulH2fnwwBjgRLHIxMCk9kb6
	9LCamHidxady9ahzIuwOnInEAWCiD49v5rqW9xC6DoOJZTEsGtdA1lIpIXVeh+ck4PnG8IRodrQ
	Dfoga3Yd0HfDBRM0u2kFzfjksvA1AYgtH1PJlnfmttjHh6UG5edAsKWiJcFntCNqYznM0X3IzMl
	1ruaQRiJyJI9EiDIyUgpph9N0xJ4FlaSEbvIZqgZONkIWM1N3u2DFoyw==
X-Received: by 2002:a05:620a:2a0c:b0:94b:1065:7478 with SMTP id af79cd13be357-9562ad8df8fmr4440718385a.38.1798565331871;
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 6a1803df08f44-924ae5408d9sm3650466d6.50.2026.12.29.09.28.50
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aac41160eso615251eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565330; x=1799170130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gQrqHa6hbReFf2W4Nj2eBNfpvmk/h6IQNMyTCV3+/PY=;
        b=A7JTLsXkCdxLQy/PPYnbQuEo9osGjjF/Gp0gsKtFPQriCTMB0DQUZAdkZAubzQ2ghW
         7lkVigBYmYhCFzCq2DCNn2XIYdfcmZ3RN90+3/th1JAKpXpqqiH6KorAenCozE1H0Eoi
         5iNGv4lee+Y3i8zX4Kg1S0iyGsj8D2abi0FzI=
X-Forwarded-Encrypted: i=1; AL+hErG26ixv9RvNFyVHv9JnwU0ULeL7/Lbq2rqykE41o8uH45EkzU31vLcIWd540kOgJt0SqbGE3awmnRCN@vger.kernel.org
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533784eec.10.1798565330041;
        Tue, 29 Dec 2026 09:28:50 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id 5a478bee46e88-38b18205e59mr36533717eec.10.1798565329192;
        Tue, 29 Dec 2026 09:28:49 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm79046831eec.15.2026.12.29.09.28.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:28:48 -0800 (PST)
Message-ID: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
Date: Tue, 29 Dec 2026 09:28:45 -0800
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
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-8-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-8-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 has a PMC3 complex with the Power Management Bus.
> 
> Add it with its own specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

OK, this one will have to go through the same tree as the binding, I 
could take patches #1 and #7, or provide a tag for this one, which ever 
way works best.

Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

