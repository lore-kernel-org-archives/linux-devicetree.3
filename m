Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668381;
	b=4DTnBTzMouFNqwSMCM5N6MX9rIVnddFlGPMp6A3Qz7kcsOoXM0sufGd83ExXhPNWuPat
	 F2s0pX8gVClx+ZFo0hAkdD9FzBT1YsO2OBlNqLqW5PB+1nOpUGjO5ib3Pjm+vjVgOCllm
	 LKw/kzo4AGjuziQoSTsktJN1UOZdaqJvQpGwf2nQn/XRLacpaSr6iYC92n+7o5QOz7lQ8
	 +rKmZwv24bpUlVB6SOh/+E16kkndaiGxAj6wiZDrpqVWfCmXCnXL6FB32ZmTDs9s/eniW
	 JD9krl7rl1nTdlMCigZPaQwhu+pd2cg2FDE1g2c7JgFBzb3lZhoaoCMrXtqsAaJgIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668381;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
	b=Ogj/2Sr6/CoQ9kcitjcjc0QKi2wfvkClBm81xud5aHEgmL86whDyfOyPhPIksiOHqiCK
	 f2JZptxM3iRWahG77nzYAcFpCzg4t8VuabQbCit5QGLzFzjI1RHlJssw55bTKnL2HpE4v
	 cwxS3y+IvOh7DL9iif79u/W/Z8KAHbhSWOamZ6g27leK4CwBaRouqte5Frlj3XmrtnrU6
	 etZRhmwSXlCYr03LQbB9Wo/VwkmtxR+ZKUDNcO69cLvVtkXhumlsli99PmYJ9BHlyaLVA
	 jkoctiSsoHCkCLt8RrAELTxCjOdHbYcmUHuoJ+aG3ZdaYgaMXi+3N8DYJ+WbbbJvz7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PLYPM2NY;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC789606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC789606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=PLYPM2NY
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4518a91.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:33:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668380; x=1797273180;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
        b=pY1jLhdoF0lX68MSDNe1PF1PMhVuRP4k6twNL+Gu5k7MZKjub/6W1x0fU20CBUQqGB
         9F2SYcTb1tDP8Y497DnQbyDCMtB/IBEhtZ65k7xuDPe4RJjlup/w3irzEucNCNP8/6ps
         XHKzdY6oFripVETOVoJqD+arrUKTuAvGmk3PLPYCRIkp54W0D/vBZ52l7dMMKdGAA/WD
         tob5oa5LMaIUoDvTU5LCj7TU4dwdpWCeuPWlCJ6F5dcabP8zAWryZoNpF5jzCWpFt15G
         RaR1b8dExs9O/5l1ye9pU3BN+8d1+fSD4zePfKPS9n8pCQGChQptU9cuTt31fHmkPjsa
         sgaw==
X-Forwarded-Encrypted: i=1; AL+hErGHgSMFQxUeQN3gPPsBRgWa0A4GRnqBROKXQPgjTJP8eZq6wzXoHcMXFuN+5T4ntRRMPDrDK7zos8Nf@vger.kernel.org
X-Gm-Message-State: AB4q+uE7pKxsRnmimrzkppvHJdri/eBIkcB1cby6IIwfuBVoLsRGtLB9
	yBoKWl0p1PJaBnecWm8cKJ2Da4g4KZSb7JanELJMzIN67NtFw+cowP9Cd43ahedHuPKkBZDRejX
	l0X5r48t+kFmg032WJPJtG0DvPoYORas/cTjpLJT0E49uKNKA/Cr9BgsWFmrPZXzO7PZXFI3lQp
	KP3qIk/tRhc7n5BC4CEU87tMmyQEOhfhBpoOjNGXWTUe7bwTFZ5bsBezgyGblK3EWch5A+NakKe
	3sbGJFQAA7iFsSKlfZ04w==
X-Gm-Gg: AZFdTZe3VGNbSDspWjMhnEEilv3BVf13MNouu9wzNCpHZjDTu7ad2/+O5l77OfFS35v
	4fWopeRvGsyJe7+IW4UYq4zKvx0exCu2b/xE2dj9NRDQVnuwS1pSFpT7RrZVkcRXgOPMKY1qWlS
	xxj4lRivdMEV/FGgqY5xnlqFki2CImOECL8rbmNqT6w8WeeJOSq5z0DjxZxdHTakifGn88fZocz
	VachYFXLWkqfSXEobbFboQXMEi7Z5sCxYdfz37+iG8Mf8cs/NkQdKphDrPQdnzQwb/w/eAulipY
	K/0s5Q01TPiaP7KPCMie9t2GZCarUseLJG8IRxj48H/iiYCKsxjlmWr+4ZrPqqMMv9WNsycCfeX
	SsfycTsyKhj16xwp59KWRTNc625Csehu5hR/sqyOQL4wKlIl0rmTuX5PAxaVXGJzm9ibNySycp4
	wwK4YlfZ9/c000Sc3zuL8H4Exw0zBlOqmlz62OTZtH
X-Received: by 2002:a17:90b:5483:b0:3b3:c2bf:de33 with SMTP id 98e67ed59e1d1-3b5e06bb84amr9941366a91.40.1796668379811;
        Mon, 07 Dec 2026 10:32:59 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bdc11e2sm154646a91.6.2026.12.07.10.32.59
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:59 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9212335e257so74537906d6.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796668378; x=1797273178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O7TL6lqLvo/ekApYO6N4c2Ak5FMtVUfZ8uAKt/dXkCw=;
        b=PLYPM2NYXHG9YAXdu97z9iHbEjwERLofhrnJ6kHc9AP21RDTrIxE5/3WobGwP8mC0h
         nsl0IiLYf0kZDatFlrwCbzL26OXmYHZvSyN3QIAi36AygUeuCh/ThaYbMUe7iwenIjhr
         ri/0ZDPrWtHXdv9RBqByc44jn+C+sVw1e9wWE=
X-Forwarded-Encrypted: i=1; AL+hErGN/LjHyWTlFtLqjJkjNCH+rPiOLrmYlMddrPOtnbEry3fHge1XZNt5214IehezaPy/T548X61473oW@vger.kernel.org
X-Received: by 2002:a05:6214:4119:b0:90c:4422:84d1 with SMTP id 6a1803df08f44-921e245dfd9mr164529546d6.30.1796668378677;
        Mon, 07 Dec 2026 10:32:58 -0800 (PST)
X-Received: by 2002:a05:6214:4119:b0:90c:4422:84d1 with SMTP id 6a1803df08f44-921e245dfd9mr164529236d6.30.1796668378177;
        Mon, 07 Dec 2026 10:32:58 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05971f6sm97302316d6.31.2026.12.07.10.32.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:32:57 -0800 (PST)
Message-ID: <e70ef248-5919-41da-9b90-a04de968212d@broadcom.com>
Date: Mon, 7 Dec 2026 10:32:55 -0800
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
Subject: Re: [PATCH v2 1/3] dt-bindings: interrupt-controller:
 brcm,bcm2712-msix: Allow multiple ranges
To: Nicolai Buchwitz <nb@tipi-net.de>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>,
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
 <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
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
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 12/4/26 13:18, Nicolai Buchwitz wrote:
> The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
> single msi-ranges entry cannot describe all of them. Define how several
> entries map to the outputs. Allow the legacy brcm,msi-offset only with
> a single entry, which is the only case the driver has handled.

Actually this is a bit more complicated than this, MSI-X[0..63] are 
contiguous into the GIC space and will output to SPI 128..191.

MSI-X[64] -> 196
MSI-X[65] -> 197
MSI-X[66] -> 200
MSI-X[67] -> 201
MSI-X[68] -> 206
MSI-X[69] -> 207
MSI-X[70] -> 240
MSI-X[71] -> 246
MSI-X[72..79] -> 255..262
MSI-X[82] -> 263
MSI-X[80] -> 275
MSI-X[81] -> 282
MSI-X[83] -> 283

I have no idea why this was done this way, but there is clearly a lot of 
interrupt line re-use between 2712 and 7712, so I guess they tried to 
fit within the same number of input lines into the GIC..

> 
> Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian
