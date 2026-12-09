Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796858361;
	b=NtV9dtrMXPsVC4bGX6ZNxqQIxW7qM232bLq7V33Az3HItujNPTcSnis/nhrrpM1C4TMQ
	 R5J4yCqUGE4ruBgauwXWHUlI+cA2vRWtnl9a/z0r6dRFgPC5Ab/p7TAMWrbB6N4yEqKT3
	 MhS70VPbBVYZgiOz2DbXII4a4WAtdbmpH4qlicKiEiIff0KBpKqVeX0GmVN7Eai6D82+9
	 NP5eNKcJYvx0OCv+gT67QiqoUtc9nYFy8yHRMzwNh8SEfSPeYl+UkzwqnespllJkm60ki
	 g1AqcjNrazzAPXi5pxwcWW5K8YIfxDv4YSPIs9wzNXTq+PRHsZQpqMTmXkwTEUMVspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796858361;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
	b=MI1v2bHTXrGa5mrNWKJNtJCHIWOQN3bf4kWrORlYpnFwsOQKS0B004UbCY8wVvXP1+B3
	 scZyhPbYIOsl7HPd9yShHt6UJnNOAdgtlbXyUxH5f9CnvOnrDNHdKQOxPgC2y7lIChq0W
	 AzC8uj27wxbUTsBrWbaKfFOq40M8Hmb74xo+hmmIEczXEUsm5KcyXRW6MhDrhibP+mksV
	 Qc58Z0SaeWlopPA6ISnq9CS5nrwW2NfJ3tGupgfUhwAUmsDjbl4/KYdc8leZy3hl2xMVh
	 Qz/waAElhoGwNKI/lOOKcfGuXK8Pa7TTqykjH6NJe8sQc3MJw2/ScwKdNMS+EoLZ77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IJdar+ql;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06077606A682
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 23:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06077606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=IJdar+ql
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f05b465cd1so10662395ad.3
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 15:19:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796858360; x=1797463160;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
        b=QXjv6bd7KBhDUnAQoCJtyxYDSaUdkG+1AcG+dbBaAnywtvq1qNxduuCNlCGf3xc7FT
         mLlMzy3ld8zCCzaDH3zhMnLXjM7KnAq3bAxBcp7DDmMiy+L8gXwUBEaEwfVyWXA4vkOg
         gDxvFWAYP2N+Ds26PozHTNqO3Jk7sfWiKZw0c+JuCPj3w18/Kz2W8SOpcSmPODr24NNp
         IjYzmWAVbD8NihzEvuylOd+fezJUa9Q2/lPpAsAHUQtj/j6O1sDFZkzDuMJw7Ky/FYEz
         rBVC86IWqlkdf5C4TYST+UzbAChLoWLUHCT281N1pD8/96KjmGDhSFlkIPfac80GxLoO
         j86w==
X-Forwarded-Encrypted: i=1; AL+hErEeon5BFdOvFFy1YuO+bHEU9BRlyLEU8MDtnYu7NoE3FnbiVhyhM2PxuPEDP5QyWjLiHeCi05dMGfVc@vger.kernel.org
X-Gm-Message-State: AB4q+uEa3QDwTvERexCA/VhYVSS1FYbUwMyL+MRY79EfLSMZElcmHZl1
	NTSD/UrX3n0FQxYX5NwbUB4CQSj4EzpsVkRoyBX7gExpyHN4TpXQPaW2LZTOHcHO+vAekWZvlH0
	ikg4PeGnYtVLF8ukDfi7VMFECJUyNpFNZ4anpFSJmIhHlu5BeWE1HfsIxXoUm1SNSfE5wTKBkrn
	B6tT749FB0wSsTJ9/dMkJ8QHPohjRxxpMgi1UqjOUdlqpz9cXEB12zSyaRJMFlcxylir2+r9OBv
	AuL8Hs/PNu7PKWa3o5N7g==
X-Gm-Gg: AZFdTZdogreRvNf2j0VDyhvPx/JXIVLxvECM1B+mg4JqdGu2V/0iq78caapWpMxP768
	nKawrgGRW2BM/h4y6YSxmfFv4dHlSSczxG6/Qj8qZwb7tY4svfKvjJfDXRyakHPYXnGAmhrmvcu
	rKnXCObnEXW7mCbz3Vsy05zAScoHGPtsuyBm8llc16ogRV7HRcobhnuvTPU76Tnuhp3ZGwNDLfO
	a1OobKxFOMm0H16qIjNU9//sc3QeDreYSHKuce+e+38w2P/daULlgBEBKXbm94Jz4j6gm3r7wLK
	gaIsj/57H6MuAZyjcRQvL/m+QlDqfM0cHO6pvqJdVCzO4cMqgoJnqHBmPPM60PQ4fcK15TxWcKw
	tA/znPApAfys3/KWM+9i8I9HQwXEaM08/ZvGBiL3dFuS3w1Fukw2d/GNq9LmLCU4v9gt9BdIfXn
	OPly7rKQs+fVX/d4ggotfU3EWrVCOj9IavT2aKAY0L
X-Received: by 2002:a17:902:f542:b0:2ef:da34:7575 with SMTP id d9443c01a7336-2f42c55cc78mr44463745ad.69.1796858360294;
        Wed, 09 Dec 2026 15:19:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c3e4dd0sm1411945ad.42.2026.12.09.15.19.18
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 09 Dec 2026 15:19:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dafa1ce6so36170666d6.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796858358; x=1797463158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D+JF3p/Q0VP0kHOtIa+l0hXIFykzOyAscUyUYspJ7EI=;
        b=IJdar+qlyXSQFBxSNNDsOd/MGkN2EK5qRC4CdEmcxfsCQKPs1q8r/YGw+WF8J+UgPf
         lanMTdBeC7mOQoJjXB5OcMQuTiXbB68iw7VcyaY6C3SGpRap1pOKPs1d0jV9iUIpECPV
         SRIsyqz+QAQfkZUoKffkE60i5o0DhB9vwawDc=
X-Forwarded-Encrypted: i=1; AL+hErHC51WW6xCsDChtmpW4XdK5ZbY9ZNLsA4DPYJ+33m9pZvRP+f0maaXvUuTebEXEX14Mq3S2hF8anspk@vger.kernel.org
X-Received: by 2002:a05:620a:2987:b0:949:849d:e3c7 with SMTP id af79cd13be357-94ac2e81192mr767949785a.33.1796858357730;
        Wed, 09 Dec 2026 15:19:17 -0800 (PST)
X-Received: by 2002:a05:620a:2987:b0:949:849d:e3c7 with SMTP id af79cd13be357-94ac2e81192mr767946285a.33.1796858357285;
        Wed, 09 Dec 2026 15:19:17 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289e3sm296407985a.24.2026.12.09.15.19.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:19:16 -0800 (PST)
Message-ID: <119b908a-b29e-446f-8398-4e54cd2d096c@broadcom.com>
Date: Wed, 9 Dec 2026 15:19:13 -0800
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
Subject: Re: [PATCH net-next v2 1/4] dt-bindings: net: dsa: brcm,b53: Add
 reset-gpios
To: Wadim Mueller <wafgo01@gmail.com>, netdev@vger.kernel.org,
 Jonas Gorski <jonas.gorski@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261209213540.409737-1-wafgo01@gmail.com>
 <20261209213540.409737-2-wafgo01@gmail.com>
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
In-Reply-To: <20261209213540.409737-2-wafgo01@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/9/26 13:35, Wadim Mueller wrote:
> Some boards wire the switch reset to a SoC GPIO, for example the
> BCM53134 on ASUS RT-AX56U. Allow to describe it.
> 
> Signed-off-by: Wadim Mueller <wafgo01@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
