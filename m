Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565200;
	b=v5dybCweH1wYNTD5S+VCuAUdd3f1fonYvIfCv5nvC4AoArVfZATNs/jytc149MWq4+NE
	 lqjPV76i+gjmBUvS5wUW95q7Qui5fXjMcixQ6mjNBrOBbzE9D5/kQzXZ3yp+HYdrX9lu1
	 uDpYThG4kTLjFwZd/SEX1PUuFENUX7/Cxa5JUl3z2MWN83sTe8o9ID6jbeJ+GIUWgwH9s
	 CKTTu9y22zmoWr4fGDCs+15Ge80c0HfNZBor0uh/V55M/JYAOmpvGg/idJ4nF4KAoC3u2
	 lpEb9pmGGVp4tP+y+avBKMNcZd33EvfWq0lm3f6whAiTUCH78gIsnMKndjOAIYdviSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565200;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
	b=eRm5KiyKRZn+1SfmUWUdu1aHVoD57EzuSJ8zb37Jcf3BBHcRVdXQ2XxoINgZEuvFRu66
	 Cg4TZ1mZI70h20/axfZbA8eeo0u6203YWgslmnii8bqqgavrFD9QW/GAC38Ng+te7RsQu
	 9vvTWKyn0PHkDtVxUIHhDRwNwuIs1yQx+s2Y7rfNASoxcJc10MH/VUreXcSFpZZY06YuT
	 vMLSagcMmjPRGvx/MchIAlreNKrr0n/Plo3m/mpNeeUaX/WZEZi1ftNDTX+BwbwFQ770x
	 XJdVGEKoTf1E74ylcqqyZkOOKWLQweBSpOyupXJsOMyUpnnr5GGISTso89Zv9QG8ljw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im;
	arc=none smtp.remote-ip=209.85.214.226
Received: from mail-pl1-f226.google.com (mail-pl1-f226.google.com [209.85.214.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3292606A6A7
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3292606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ECR9N0Im
Received: by mail-pl1-f226.google.com with SMTP id d9443c01a7336-2f59c999af7so44595145ad.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565199; x=1799169999;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=wCJ+5b5T8Q5Buq+uzpl0TSpcK63Sm/Ryz8jl4S1JlMpeulgbEAmQgQ1tOuhOsO2bxi
         rJOmYmfe4sYj1bSOjw+5353v3c7TcttRyCkkmBXqjNfzanci5Oo6vsW/jj2YAPhodhY1
         NEYUEloBYDo9bHI4hdp4EYaYrYT4TxYaqrG5hm86se9g0J33NTeAcjHVcJrjNkcPYj88
         4IWJ7+ad3kWtaA9m9+Gxy+adgdpxMH14iHSm60+YW7i5nb6v4h200ENsam3g+R/Wo2Ff
         6IFQqXrH8a4uWz/4w97ZSHEMfjjMSDVIzVLxKQDiX763u+mywWCF9aDfCzlmTvP9BPEg
         qJ/A==
X-Forwarded-Encrypted: i=1; AL+hErHNfKRWMlRIuUIKfTcmca9UKVRkOmDrr/YyyxDkR2+PSjuna002enKVk+5wMJm52EIGKbA00ErZX83S@vger.kernel.org
X-Gm-Message-State: AB4q+uHaIqiR9KRUXoRq2bXK5DXPAHZKV9T4HcGbeieeT4J+xmKQMJBJ
	UDe4BiINhoPQTRxj7kGQvfGDA+VKem2l6NMCu/5xL3YUH1uq+WW2Hnsq9z9h+iodorXZauXO3X6
	pFJFb4RcrdC6WQ23KzX1EZf07Qa4UnroV/uMcKy8fzqIBN/qA2ZUzIQpR1xL3O53WlCHmL77oni
	ffzxZnP9lpX0HbbbZyHQF3O8jjXekPlvlpFHW8PHVitg9LWO+hPxewL1cVwEVDSbcTY2G2Vj149
	qQCWJwFaPziwL7mXQJQ/w==
X-Gm-Gg: AZFdTZegfvsiA5MnT18tzrvBKvY9ICFNc95U6K+kQZj5Dhfco9K552ttAELfiim/is1
	mrd4wCup2OK7DVgNoTt3OrUUxrfbHNwKYAN9ppjSHJx3ug8J5NOIXFBn903N5wElN7q0SkXVKc4
	Ono+/DL87OeMQJdkREu+qAIl/XmhoATPItvrEUZr7+ahGHOd98cTBUa3mQmSmRF9zo9N0n05s2z
	CZRoN932Q0yWSlTiJXS0dCA79XspJzmLv8yHJVEin13/D7jdxsMS/X7gbntGClChTzNZJU8u/pz
	BHolV0481MCt/5hTblr0SiLZgFBjy34Ez+FCsVooA57RL7KhS+yUI60sppj13Dy5WdxE6zIsDOF
	oouNP8FtCx7osTSXgO+GXnrELVBIAsPsfWmsPW9JK6QJOMdaYfyMV3xqK5SzVtXSzkcDLr6N9OX
	/Gv1wEN/FpE+b7iuLdw82010+RuUOh9OQ6No6wnAOfGluYbJfCg8M=
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr9304156a91.17.1798565199257;
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc91864d4asm2754343a91.4.2026.12.29.09.26.38
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370607eec.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565197; x=1799169997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8nl/2CGmbbddfFrchJuw9TE5kvkIl6l+LLejJMzKAQ=;
        b=ECR9N0ImyDvO0b/NJchnm1dv0cYwVx8DId5ecOdZsDQclD5JF79cDrbgOF8nKA6qZi
         h5CdLEFGGrCl9Iwk+xt6pKPW4StOc8TXHA+GN8EB05K/32ORaMtmS9CgTkpzlENeLbAl
         5M8KC9MHVucXENRyp9KGx2Tw8bp9HD3fWlue0=
X-Forwarded-Encrypted: i=1; AL+hErEWK39r4A+fcGrZTNVOPpPHAE7282CPcVsVAvA/J96q9eTxTgwL80ZWqOkppoc864YWdKXerNKvAmWI@vger.kernel.org
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378785eec.0.1798565197327;
        Tue, 29 Dec 2026 09:26:37 -0800 (PST)
X-Received: by 2002:a05:693c:8848:b0:38d:1d8d:7c81 with SMTP id 5a478bee46e88-38d1d8d9352mr16378731eec.0.1798565196511;
        Tue, 29 Dec 2026 09:26:36 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm58952470eec.8.2026.12.29.09.26.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:35 -0800 (PST)
Message-ID: <26bfa7db-c7f1-4f26-8209-c7c2f2c02d69@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:30 -0800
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
Subject: Re: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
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
 <20261224073316.285601-5-hjf3108@gmail.com>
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
In-Reply-To: <20261224073316.285601-5-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> Add the PVTMON acquisition reset of the BCM47622.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

