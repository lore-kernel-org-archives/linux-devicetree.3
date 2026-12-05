Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476582;
	b=lDftqZRSUYaf3JGi/1dVymAPVpGV8i54mKQkcFlwouQeMoItE5cE3uQhHiaNnKAck2RJ
	 VKgZrPeVxdiTzWQinq7gJcNXvyCCXgRFIH+rImRVabEuvJ1N8AeVUjfpgtdG5YREsqORq
	 Xfjqfc/L+bmgvAQtueTYPIy9xibzO4b6zJD6y8ParUgREX5xpFyftiyNcSC6m+NGqyo3U
	 jHj8KM6z8yMcOxgbLhlYeRhp2CW9GbI43wXI0XZ/UQQFCp72Xt+Bfn9LNTRMqdudEB5Cy
	 aKdqY4V16JsjGU/mtplrbks2UeKKXleciwSaj1LoGHGqUQy1aU2s1RkBZCtNRUSTYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RpsjWk5vCfrhHq+Mb64vtbev+ksYUW3HhqNFDl0lRlQ=;
	b=Cw0hvqszyXjIy+7Lb03Au6IfQ3ntdBGvDbDv2ZD8XFWz5Xl+tg4c1dRkg936OURKKwfF
	 YmVpMKkFWp0VKsJgAmOiYbuJU5+0DSUNlD5qNhYOxol/Mm6WYIT6jhU6HeYsjCnqu0UGD
	 61FXhiLTrqrHJpKetG7w40SPbYT/7yqIupx5ne0MW/9dcnEa5bwV1pTYOCQ89PrNYoEOx
	 bqcBpuKPfJhmcngaYCDD1HukgIeVlQ51DUtqQfZJtuPCK9Clb0gLrrcfIjv/eIWd92Uy+
	 pJzd5z+WrlAUc2nDOr1csQxwOoDq+ofVL+DGBbdIxC/7VVOk2pcp5z++TUKa0n15Rmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdJTeUUT;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED86D606A32F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 13:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED86D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rdJTeUUT
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so18271855e9.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 05:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476580; x=1797081380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RpsjWk5vCfrhHq+Mb64vtbev+ksYUW3HhqNFDl0lRlQ=;
        b=rdJTeUUTFlT7mYpF7EGw7u9jaSFXInhrG3TlIskQOB7kRBD6OA29Ov4EqOMLPOglim
         pClk1+jnG5g4VR8niSY3komJXW4KIM7EhN4rwE6llz7WB9nsQv5jOm2U+elRuSCsPU8O
         B6z6NdhdIidlO6oZvs32Cj7RM27PqOctcl36LkL3Pic3LhMpK6HYaTnWPnp0O0/FLW2Y
         yFFqqJR2iasNmi+E7pElau2BGE+r39zc6NiWYbvN35giW4BqO2JFjJAfXNjfMqtD6km3
         06WSGASlQf1f3T2XgfI335NW6KX3GgGtDSZ9/B0LGvJOmNJkliJCqLBJH2o6/SqmzveI
         jz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476580; x=1797081380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpsjWk5vCfrhHq+Mb64vtbev+ksYUW3HhqNFDl0lRlQ=;
        b=Cb/Y4pugoaGUVUnDD8XMmd3Mlx/r3gWciG/24wDZD9o0H/RMx9yGzcr6rPQxrUi/gv
         r+8WPMu9ITWdjQIcJ28zTbKwuj2nnAC0YzbYj4aK59mCJqEzxDW8yeqHp2mBTh9Er9fp
         eAxE9JkoSLrToS9HOL2oPDDJipld+85uOdpTj50tNKez3tYaSJIPN6XqT8HIJIwQrXrh
         kOGz9VDaTpw1sOTQsksOF6m9hQKe6nxwsIVGQc4+h5p8nv88kA4MGlY2wZ+gDRLqvasI
         eFLww+YUX+qp6Po/3GGb06TtS/Pvlreye47MYOiY5nFBKtWgzblv3iRuawM4IIcVS4gF
         Oxwg==
X-Forwarded-Encrypted: i=1; AL+hErEA28+OIGQxEYmNLC3GiYSaGQw+n8DfYLTvovS1OBdqatThj1nGpwo5rvi+qKvkSUKK+8K/MgobVXA8@vger.kernel.org
X-Gm-Message-State: APuU4Z/GVnVViODc6rbzwLPrL8yO5QD1m77NN9U7L32N4Z/ExC1LU53j
	osgpxVRsEDLg9oy1y/1whgBiSsntI3gXCWt8wXbqQa5hxmGgDd7hYDeP
X-Gm-Gg: AZFdTZccVL02jwhpPcqJdedApBKkAYf+Mq7Y0VSD7/WVnlxzQZv3Nw6M/DzvAxzDjAR
	79URyYLmNDnL+zEIPGmxXMprYLBvVjTinQzNxSajocKtTk2UEkI9m1+/oUoLTHWKr+kHi9oPFtS
	TlzxaedLoxkmfbiDTqIb1ENFl7ln3dSjf9lNCJzisb7pkoQh8MgKp4iyqm2lBQ9kD1JYGHTYEM1
	T1JeVOIS0V6GzQnF6P1mh+NIcmRD343xZz6lctI2x/0saeSj0Ln84BufDs9ixQsLmiHYPadpNhX
	TnxDzNnQ8lPBdVhROGNdOwxkVyeEEf5yd66W5q65ab6rHUvBY+V2TXRYt55U7vUAQWDmzJlYSkk
	qplm518HK99iRe7J9vUwC3McQpqLZXb757Uo0+UqFapZBQrk2oftJYEUuEb43tk/YbSMZfYHS1K
	sDIfMv7xmTnO2t2rJgvw1VkbTY4RDaClQcl6XERGqFX7Rnaprl6EN9VpHf0Z2g9DgM2j2fNg+cl
	kPrBDojr3YF+G0f1xkSkwmsQdxj+rwPYOVqiOwHpu1SeaoufO5FUpVA5htoaFZ5/xQJUxvi5fuH
	FhFMtYROhIGqW25Pv/kCbdUAhWYbeDka8J4zahrhjTWK
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbeb603179mr103889305e9.0.1796476579982;
        Sat, 05 Dec 2026 05:16:19 -0800 (PST)
Received: from [10.51.95.111] ([193.118.38.93])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm234738985e9.15.2026.12.05.05.16.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 05:16:19 -0800 (PST)
Message-ID: <7722db94-6ff4-4477-83cd-8b1d0f0e5e4c@gmail.com>
Date: Sat, 5 Dec 2026 14:16:18 +0100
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
Subject: Re: [PATCH v3 1/2] dt-bindings: bus: Add Altera AXI Timeout Bridge
To: Rob Herring <robh@kernel.org>
Cc: Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261120-feature-timeout-ip-v3-0-affcc644af5e@bruker.com>
 <20261120-feature-timeout-ip-v3-1-affcc644af5e@bruker.com>
 <20261201204917.GA3857649-robh@kernel.org>
 <4d006f6d-aa47-4828-9fe4-daab0b2b7e99@gmail.com>
 <20261202184418.GA3576746-robh@kernel.org>
Content-Language: en-US
From: Vyacheslav Yurkov <uvv.mail@gmail.com>
In-Reply-To: <20261202184418.GA3576746-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02.12.2026 19:44, Rob Herring wrote:
> On Wed, Dec 02, 2026 at 07:43:18AM +0100, Vyacheslav Yurkov wrote:
>> On 01.12.2026 21:49, Rob Herring wrote:
>>
>>>> +properties:
>>>> +  compatible:
>>>> +    const: altr,axi-timeout-bridge-1.0
>>>
>>> Where does 1.0 come from?
>> I tried to follow the naming from other Altera drivers. The IP itself does
>> not provide any version information https://docs.altera.com/r/docs/683609/26.1/quartus-prime-pro-edition-user-guide-platform-designer/axi-timeout-bridge-ip
> 
> 26.1 looks like a version to me. I imagine that's not the original
> version the IP was supported, so you'd want to use the 1st version
> (assuming no IP changes).
> 
> Don't make up versions.
> 
> Rob

I asked the HW team and this is what I got:
- The original Quartus version where the IP was introduced is 14.1
- The IP was updated in the 22.2, it has a "legacy behavior" parameter
- Probably not relevant to the DT itself, but the implementation relies 
on the interrupt and only report the address. The difference between the 
legacy and the new behavior only if you want to report which operation 
failed, read or write.

Do you think using altr,axi-timeout-bridge-22.2 would be acceptable?

Slava
