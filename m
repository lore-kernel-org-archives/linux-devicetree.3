Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233063;
	b=CsB6D6q+f9YFAq2DFHJ9GH2SJUNnv3fYalZeEyBHwKPru+jJhpax1i1VHM0saGiG0gkK
	 Dze0TVarMqbtKA34XhF87aID9Cg+plaqN/2b+ucqec/VJrhbg/c6j3pvGCtABJT8Xmu/t
	 0PGUaS0CIdLyI1pszq3jsDEVb5Nah5K1eIWthiHh9jw4cw/scQC10oKb2PXH+x41Se9ZR
	 gZoAOsXBNK8p2EYRrhoywVZUNpJuOGHTYF15C4XcoOvvV7gPrP8lFG0P6/mJqip+umBb3
	 77H1q4AR9Z5m5DgONVDNUZJfxG9Z2JZTxPUN68b2t37ycXNYG/rbgSjiuc9IEAhhcVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233063;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Tnh3xuHWv04GYWHYI0sbFjblaf5rrboe/Y6gLOWDkk0=;
	b=f4ayCdjmPk11HMgdDe/psXvpBqe8ZJRtQkOVcnP4yps5qKCPEg7SAlPpOK40wTpMJbry
	 WFSq+HhKElNcJGZyl0B6eMPZ/o/KNIK9d9bi5/mH/BTnx8HI4Xov+/u+QFBeZ5VJZ9Zhi
	 kW5ACMyQGJzlivV57TXu52QdID8rtmf7kUYL0/ZYPrnC/fkkc/oJDUYQ1ZF23mw3uIUmn
	 /Y0FAeVGExzyUv/9HfQ6j5IRiHZ0ByObZxzjs5H4TqK8jC1lZH2Fhn4nW+Gt6PmwfSvKO
	 eKhS0KwkotTBDuQkP06sCZp3Yl2KCYFbfxsZIK4UPVNP/LIz9pz/1nuBmSMdvw2M8ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J5Nq83to;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665C1606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 17:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 665C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=J5Nq83to
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so5400365a91.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:37:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233062; x=1796837862;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Tnh3xuHWv04GYWHYI0sbFjblaf5rrboe/Y6gLOWDkk0=;
        b=P4VcFtAsXON7/mTLuPw1Z8TcNbP3aLFffHSsBaHe8hB6BGUGDn/egsf403b0imHDwI
         aJS2agTt5W3x//dVwML3dvnYS1Dpkz/PDMcuAXbs4ZXIiX+L7iRo6BvhoUSKiqWfnVKK
         wYQo6Mc/psLilSz/oDfrooP22yIqw0hC+w31L2yuoc2nWS8xm3FoTXN+/HLS5BCjXnn4
         z8MRNBdWN65iSPpBNswBW5yXJ9dIFhs6rdo+fugawXsi7RuN7utUIO700EXWDZAGNGWe
         ZvDbTwFdoPseLMi0bgY67ozvGL2jVjI5UVXUO4fLOr2W3WCCxoy6VyfXJy4f6DQR0zK4
         YDAA==
X-Forwarded-Encrypted: i=1; AL+hErGN4mWIVLO/uEk3SIt3LQd381CnqzSVmpCnwgy81THzNMzl9kz7vH1PkO2rNnrtTHzSNVND90T2P2kU@vger.kernel.org
X-Gm-Message-State: APuU4Z/yz9tY0vP4R8XWCVCfuJBcw0HiS0dfhwAcLAtQjVwAa18si2Pd
	Lw0R3Z3tk4sc8yy4S2XfLpKEhPkFvmAi4ALQV4IfSUQts7SJAUT0qxJOwb8CtMHV9qeELfNL6pT
	T/mE/ve09mf71+a6MGyNXH6r0p8+uxV0GfBVxg1VM1gxa1ntHsKuiJEV54nE5u62Rt+1x++z6Si
	Zs0oYSPbIqGtnDQlsKaNgGyFnVZeyuRisd+JwMaHmHhLY90MkZXQ9pqMZonFWSODeS7j0mCz7Iq
	cCSc2YPSfUqiw8OZZ1pJg==
X-Gm-Gg: AZFdTZeiMCMwJ84hwbxq8v205aDvwd8i+1pzTX0gi/iQJAHoxurXFL/o+H5bgqpEXDb
	wWv6f3BFv9FiRwiueocVTfv1nVZRapE7H7AT1VC1qaiGnUklKjpUMioTaJmfp+JulzBMhEnais4
	3VjYHvC88HE8p0ZWPJdh3y1lgN0nRIrr4jKIjWgFLbUL/snl3mHaSlvCGtczShYrIMeVxAVzXS4
	MPfTHgmvu3jxjzqL9WpDyQrZhHrJpDehCKd2xCsQ9tqM45ZiQjDxRNfQUxBFYbjXS4ssw80TaCt
	RWmjqekYF1jfnsr3307Of+cDGIM/7IcAoA6u7KjOuQV8luLjuUd1G+3h1cV25AmOlNW/Iwm+SIF
	DHEf7YArQXpxUtKVmzqvWpD3sfSkovZ1maROerdl2ySxi+n6Is2UAZPj+NZkDrNTpIAw6172Ph9
	xOJpGQ+QegOthgp7O2yNm4HLUUFBfyFZEsUjStsvdAKd4=
X-Received: by 2002:a17:90b:5407:b0:3b3:c998:6d6e with SMTP id 98e67ed59e1d1-3b41c961528mr38974344a91.37.1796233062470;
        Wed, 02 Dec 2026 09:37:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41d23cb9dsm11607657a91.1.2026.12.02.09.37.41
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:37:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040c6e0ceso123660845ad.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 09:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796233060; x=1796837860; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tnh3xuHWv04GYWHYI0sbFjblaf5rrboe/Y6gLOWDkk0=;
        b=J5Nq83tovgxTsj8JWmGlxCYC0XvXxj6CdFZ0HrphFl0c55NsklXxtsWiBuDStBXMz3
         F9yK8OB3GpUhHxEGBkoY/wkloNZIycrJx+/PV2bJlmwxrI98z4R/JLS+z1axZ0uueYab
         YlgBcFrrrMXBEfoZ2/6nJ/va3a7YbzKGjrmlc=
X-Forwarded-Encrypted: i=1; AL+hErFo/YkStJjm7jcegIurJhNPBZ6FqI4oQ3BDw9oLBa+aHOzf5iKC4NGEtdX7PAdg09wHjtgs6brX3DuV@vger.kernel.org
X-Received: by 2002:a17:902:dacc:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f03ef59bf0mr422247195ad.10.1796233060526;
        Wed, 02 Dec 2026 09:37:40 -0800 (PST)
X-Received: by 2002:a17:902:dacc:b0:2ea:19bc:2fe2 with SMTP id d9443c01a7336-2f03ef59bf0mr422247055ad.10.1796233060080;
        Wed, 02 Dec 2026 09:37:40 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f15beedb08sm39487385ad.51.2026.12.02.09.37.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 09:37:39 -0800 (PST)
Message-ID: <3bdefda1-2e22-4daf-ab61-502f5325fc31@broadcom.com>
Date: Wed, 2 Dec 2026 09:37:38 -0800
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
Subject: Re: [PATCH v3 00/22] ARM: dts: BCM5301X: describe switches and use
 gmac2 as the CPU port
To: =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Rosen Penev <rosenp@gmail.com>, Hauke Mehrtens <hauke@hauke-m.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
References: <20261121002603.25254-1-rosenp@gmail.com>
 <2138a3e2-51dd-4c16-a6ff-a8f5a58a9ce9@gmail.com>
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
In-Reply-To: <2138a3e2-51dd-4c16-a6ff-a8f5a58a9ce9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/2/26 01:30, Rafał Miłecki wrote:
> W dniu 21.11.2026 o 01:25, Rosen Penev pisze:
>> This series describes the switch on fourteen more BCM5301X boards, makes
>> switch port 8 / gmac2 the CPU port on the single-CPU-port boards whose
>> MAC address can be assigned to gmac2, and disables the GMACs that a
>> board does not use.
> 
> I'm sorry for joining so late for review process.

Thanks for the feedback.

> 
> I sent replies to few patches but those incorrect things I pointed out
> are present in almost every patch. I see Florian picked those already
> but I'd really vote for working on V4 if possible. If not, at least
> dropping 21/22 and 22/22 for now as those interact a lot with all
> those messy DTS parts.

Rosen, would you be able to send fixup commits applying to 
devicetree/next so I can take those?

Thanks!
-- 
Florian
