Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690196;
	b=hJgh44g1Iaxb9oae69ElEh9tteWypcjZ9gsTm7jPEwOXlHIwEcx5lIMXfp4EF1PkYEZA
	 WAqSVpyqBHImmBlgQXFf7udLo71YFqUvc/yyY+NjyI2uRYT03LxQdfHkkRUl5iBr59veD
	 QXIhk64PGLHihAS3aclqm8ItNVV5TBBVGEG45/YnXIRKnftmfkN4ER0WP7be8gumwhxGJ
	 fgs4NlMBnn3AHRP3p1LHnzxWZElxbH1mY2YMNcjzMMzVusBQcBJ62R1wCXFtOoQ6sbVeC
	 cX3C/DZ91w5tge8Uhw37tIkitlRWzrec8ctmvoA7d9sJ0Wenadi1xDudcxqAJm8La6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690196;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
	b=dBkQWABSxAGWoTfk04eK2SS1BPDIw9p5yCmDGJJoIcFJgTThMNJq9+18z2j+ASSlFj4o
	 Z2aVRqsggjvuyVjHRhfodWZQrmwnbVD2au4lRzs4RW4xTEIDXYWsKugWebJ0FS2bKolK9
	 mR+hORMw63qMIHu+DFwXiydys21yjqUG6FWW4jqv0doX853fA/DZJFdtgHVFjFE9xF8F3
	 RWU2pslPJHlrCrACPAYLCOOPnJ1SZxA0xAhenJlShzma/QcsFxFFdamYXjF2dRLwo2uD2
	 KQyAZJwfP0ArPmTSUiCbxolkMsUdgmx+XJgE8TkyQugj6e3D7xQTNBJGSGW8qkrLeEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YCA4t+o4;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0DD606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 00:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0DD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YCA4t+o4
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1739321a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:36:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690195; x=1797294995;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=dkEg8h7aXk1yD+tpX1AuAaqxinWxrglIBn20rhaRAJsEM8aFsu5HaxAUVMl5leDYQZ
         IoBjjC8XB+lGBlUi/SLhdea/xEqqIoALMMDlxzx1KyrGBg9XEf3p32tGjkPUwQ0Dpqqy
         OWgfElRioEuT2Iu0nf6HTe9/+Y8bPkpkiwmbc5YCMiurnZ5XQ6oAHqyjrLGzv/dF7Rrk
         EwKW5icKda5Z5AA4QgNMTywCDjC8SIT8/AlTy2NM+1lTj1/6+ruiQF1WxBDN99dNik8g
         gbxfwBubSaZBYK4QKFDO4cfTYuXPdW5jvk8IlVic/KEK3v1vbAvkLzT6zfHQ7lpz8V0B
         ZmOg==
X-Forwarded-Encrypted: i=1; AL+hErHHKn6Tft5jXvMXxfqrAzo4WJzCCoWmGCVvmXiEhT9unJupMgoyt4oEGftMP6McCSkp/Bc5iyoldF1t@vger.kernel.org
X-Gm-Message-State: AB4q+uEA1W8NfSSZQKfu/q/cQg0Vbrd1xC5IkimdDOK/MEkom2jDdmJ4
	reTNanDq5Kf2rRBVgVA6bqLoKjf3S1YkiHq67CW9f1PS2FUkl9VbavPOdCqh2TblDtfWt+8X4RT
	nrU1B2dyiAd6xOm+Z7RJZ9WY35AIao+25s92TJpVw5W1Q79rGR9wnsLQScm5gscDtGcPBD7nldH
	KOdC7avK2Yz05uFD8w5Anbxqd26gyD0afKpgr/reKEHa6F28NtlB5qF6sK2Hf8fjl2q84r/l+Wq
	0ULSWTWeTwB2dgdxOl6yg==
X-Gm-Gg: AZFdTZcIuoUVbsWgjwvvRLjP1zkzCawXvlb0SQomOc2D86dg0jvH4t3j6Fdk5L+EU79
	Hlg+FsWr/QcVJTAQiSUP1BhJhzJ8LP4sOTzlYFGFrfcJdfUJxxH9sts/nNEiCN2WS6HdjZiwN7s
	HStKh55fpx6diTWDtAyUtqn8pHHbGzsS9nF5yQtTWg9qitK3FvojwgjeRD8S1pIdemVTW4waw7P
	YEpo2gItCLtKhop1B2Vx1AGeii6OFIAXjMoqDJp0Db7wyHufhAYbdHH9sRGgLw+Fq73y+QEds4i
	A7djb013OZps+t2nCcfCfva1CprctNoVLvzmX0s0WizReIchF9Xte5ZwD6DJ+tyjBiRpNeKN4Ra
	34FMlczzNNKeoiVzWACG6af+oAJdPvEyLtO+SOMgofXKYjLO4n94uZmiflv2dLLVU0evmXnFxgT
	eyzUPQ4tp4Ys7pWzs2d7P8QXs0xZLBXMCJ4ZLz6d3q
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id 98e67ed59e1d1-3b5e064d6c6mr10350664a91.50.1796690195186;
        Mon, 07 Dec 2026 16:36:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84f15ad4fsm231707a91.0.2026.12.07.16.36.34
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1201184b3a.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 16:36:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796690193; x=1797294993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:references:cc:to:from:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v/rA0rUvQT6LODE393y8ukI2BTNWkfjBX3oFGmi2M1c=;
        b=YCA4t+o4JnLCUms1skXNW37V53zlQ/b5g97X0/e6hZMkg3pu9PSY4Sqpwuj532vKwj
         A39X97WiFrFf7b8hXbyYQvwNOUgElJepkPupXMIWDyJ+G5w1tuqFKVAk1gpysL5v1R8Z
         54l9nq/OL3FwFh5G1n2mu/RXW4ukjAwFAtplk=
X-Forwarded-Encrypted: i=1; AL+hErGW8m/3cWUM5LFT90/rqso9hr7vgA2rm5lDYBfAn0qmnW6IbwcIPux/tYm62HJsOGg5JyQH6cp1KeRi@vger.kernel.org
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688272b3a.35.1796690193205;
        Mon, 07 Dec 2026 16:36:33 -0800 (PST)
X-Received: by 2002:a05:6a00:8c6:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e0860644d6mr5688249b3a.35.1796690192701;
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee41sm6859087b3a.12.2026.12.07.16.36.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 16:36:32 -0800 (PST)
Message-ID: <763e3242-9d6e-4df0-bf72-6148b071531a@broadcom.com>
Date: Mon, 7 Dec 2026 16:36:29 -0800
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
Subject: Re: [PATCH v2 0/3] Support for BCM5301X AXI trace PMUs
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: Will Deacon <will@kernel.org>
Cc: linux-kernel@vger.kernel.org, Hauke Mehrtens <hauke@hauke-m.de>,
 =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Besar Wicaksono <bwicaksono@nvidia.com>,
 Ilkka Koskinen <ilkka@os.amperecomputing.com>,
 "moderated list:BROADCOM BCM5301X ARM ARCHITECTURE"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 "open list:ARM PMU PROFILING AND DEBUGGING"
 <linux-perf-users@vger.kernel.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>
References: <20261027175124.3518239-1-florian.fainelli@broadcom.com>
 <auSHoj46Os6gSEUH@willie-the-truck>
 <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
Content-Language: en-US, fr-FR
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
In-Reply-To: <d1436c92-b7a9-4220-a69a-1ec72eb9f5bf@broadcom.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On 10/30/26 10:11, Florian Fainelli wrote:
> Hi Will,
> 
> On 10/30/26 05:03, Will Deacon wrote:
>> Hi Florian,
>>
>> On Tue, Oct 27, 2026 at 10:51:21AM -0700, Florian Fainelli wrote:
>>> This patch series adds support for the BCM5301x PMUs which are AXI trace
>>> engines present in the chip.
>>
>> Do these replace/interact/support the series from Ian at:
>>
>> https://lore.kernel.org/r/20261002175738.3242646-1-irogers@google.com
>>
>> ?
> 
> This is a different piece of hardware, I was initially hoping we could 
> cover it using Ian's PMU driver for 2835/2711/2712 but it's really much 
> simpler and different on the BCM5301X SoCs. Thanks for checking though.

Will, anything I should be doing to get this moving forward? Thanks!
-- 
Florian
