Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940932;
	b=hm3xFljZjK4iwEwA9XPM1vf2Hxy+9RXr9qdcMzk4g0akN3uiwgnZbwUvWgl6ZvHeGtqw
	 z2SaleXdUOJEAl5cc/kuQWaneYIOFmHgPsVmpIITcLNtTYW9uturcxglhpJ/dokNb/4AY
	 rVynd69rmtvNlapLjIueu0ce4PR8PU4vO7HaRPW5gPpNd2yERqZ9PyMGxI1MPDGSC0FjG
	 Et2Epu2DgSDM9eVFGp8z3Q98yrMfXczO/yxE2eWKS+j7S7t0IfiK76309MpkPqljAgF0T
	 OS0Bbdo6hNjb+i7zQpPV4vRJAonb5FhDSRwns55kV/CrIh+s1of0vBnxOOsCXKUBGtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
	b=cEZYRJfmAtSkFsjw/3ReWbcRVz4hwp9XRmMmcF9hfPHJqrvp/9vmeKrEfRFIh2jYJR/I
	 5pieHCj4t5QvNOzx2puknS/LepcambtDg4iXv7F00Bx4DVkNrlJUoYhWM5kZYQezksnj8
	 +ug+obILszgHL4zuyNI12FzRkK8mRTGLg4lIO0cM0uuPYc/BkvxuE6+I51pnT5Wv0coLD
	 YDtgX9bta9C1WAG5g+ym2MAGAORG8rb3yZagvXiSqSN8lOjheEA8XSA1a3Bf6EyyuGIcl
	 sNYW5VvORtD4aYk4UYAHteHo73Jt6MmBz3Ci0vSpHbu9lfaAxip3zDQ/c45UO28hVPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY64z4ug;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0FD606A334
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 12:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E0FD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UY64z4ug
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2384e6587so332457b3a.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 04:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797940931; x=1798545731; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=UY64z4ugnbJjOKhAVan44OPKWgauXssEg7R952TtKF9CCjPz1SzXICSnFonTF5l/LB
         iooDX+EXvASnBU7uEo8a3RPr7dN4ydIWqTxEmVVQWtpu9SZx1m9VZcVx7/NPFtRPXe2J
         OuK/8ZcjrY7Ob4nAS6R+rWFLj2Jr57032rcR6IFqmx3tRqTdl4OZUv85mUjj3GmbcTjW
         Ok7hPHeUUy9plbdFoYfCkfop8rPrp1eEQ+vVJMdB3DKpAOlEkzOk/HiyKejcQ24pflDl
         /eT6Zmn5cEr8B1OUOL+1nyKWjqzru+wAMCDgxXwZFqnfy6Ykcel1ozzIBNy/3hGLaX+g
         gARA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940931; x=1798545731;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D3gX3nxhYJCOn8QlRTQIIJXZQ1rw4X5xROClyIxACC4=;
        b=1KN89PtoA/4RWeYmngwo7or8MwT3P3GdOTds8ZPlzwqfx330FlU9BSXKkG6Jm9MEyC
         4VX7doWEXNPSIqJYHOfwIHMiKEU1pj48jgTFYRGbi1fsOGdDJac0WZL+scCHyN6dKCgQ
         RIx2GDmv1FRb45iM/xa+XeaEMLztnTZl3RqKaa8Xi1CfxDt9/41RxVcOa0UBmjANjzZN
         YM9LFDD8mWB2v5BEA+5+dbgfUuiVW96OSHoMoC75TDNNYiOS6e+fV9mJNhcwWgWFm4Uf
         BLyztQ/MP0ZYPWwXrOv/MlOTzR67yD7IFP+T8jJARiialEsq5e64kgH+naDAEedBXsZ4
         TaxQ==
X-Forwarded-Encrypted: i=1; AL+hErECD+mBcWfBRzZOBX4adanLlUz33D8yz2USX1tXMnMdfK2SzCwcBEeB7EujjqSZg2ZsJQKWpD9f+6Je@vger.kernel.org
X-Gm-Message-State: AB4q+uGASN304OvfnmSCackDdzVcPbZmBDPVzpq22omNbu0VchSHZ02Z
	WcdYqQZ9LM8Lo9Jo3HTpLlqg9yWHVPcf67r8uGCb051Ft+CEOWuoW5mW
X-Gm-Gg: AZFdTZcIZZr3LaXjQeITDwqGF98aW8SpUYH4GisYEnLVO37wNkTZx1mCxNjorbpbipU
	3NdpoyxG9JYxYCLKYkck/047bG2HehHRE5jYPYYG+Fcy0sJ7Jm9PoCW1TkQOq+viuD9AnpJgMLK
	tEgsuHMmstb8w3233eIWYox+Uefp0Thr0o0tOvtzKKzhLSpLQbIWHHcvwfKO8u6bGOHisAmUQ87
	HEgLNsD4Rr+2+w7NoEME/fIBf1+K6tx4z+t+XiJ29hmx7ugNq9VgWrkfyZQGghE2+JDlgFJRg3p
	U0bccBxGGCsyuziybNiJAvAUmYPcr9welF56D/SzFrjjX/fEN7V4Su2iRVn06sCkwzkscJ4kqlU
	OL9IjSs6Agn7Lz2/Jlj4na/mOpSrX1F+Fw3fjTd61ko3yTPJOX+P7VyKlRLXWESq/uvF/IJgaPq
	/ZET/b2992lenLvPM6QEib3L2NbpDBOlx+GOzuVB6bTUFTzInG+Yga/mC2EpukVWZ1IkONvUFMP
	g30/NuflYzTqO7adX/11vp2F5ux1dBwk3vx/i0Ji6Yac4VoW/2AGzemM5fLamPMaP874K02SfYt
	T6oklGT9p5iILYAMwrT/DRkrsyyzitiLrIe7U4zBzoR4AQ+5LfN9GlQiW+Ej8D2w8sBPHqlhBUk
	=
X-Received: by 2002:a05:6a00:3d0c:b0:8e1:40a4:f0fa with SMTP id d2e1a72fcca58-8f274ddc692mr1472915b3a.23.1797940930830;
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Received: from [192.168.101.188] ([212.192.12.80])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm8427766b3a.35.2026.12.22.04.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:02:10 -0800 (PST)
Message-ID: <b5e20c01-0029-4a91-95ab-8a0b450fcb17@gmail.com>
Date: Tue, 22 Dec 2026 20:01:55 +0800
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
Subject: Re: [PATCH 1/3] dt-bindings: vendor-prefixes: Add vendor prefix for
 WalnutPi
To: Conor Dooley <conor@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 Andre Przywara <andre.przywara@arm.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <cover.1797812116.git.iuncuim@gmail.com>
 <3cc7f62fbe7a2e19d7d9a777da87e1e8018834a4.1797812116.git.iuncuim@gmail.com>
 <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Language: en-US
From: Mikhail Kalashnikov <iuncuim@gmail.com>
In-Reply-To: <20261221-detached-santa-a2c2e1a3a8e4@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/22/26 04:15, Conor Dooley wrote:
> On Mon, Dec 21, 2026 at 08:45:31AM +0800, Mikhail Kalashnikov wrote:
>> WalnutPi is a single-board computer brand of Shenzhen Lingyi Electronic
>> Technology Co., Ltd. Another English name is Shenzhen Zero One
>> Electronic Technology Co., Ltd. Add its vendor prefix so that board
>> compatible strings can use it.
>>
>> Assisted-by: OpenCode:DeepSeek-V4.1-Flash
> 
> These tags are nolonger used.
> 

Got it, I’d missed that

> We do not add vendor prefixes for brands. If anything, it seems like

I was going by the recently added ‘teclast’ entry, which used the brand 
name; I’ll correct it in the next version

> these people (based on their alibaba page) use "lingyi" as their
> shorthand.
> 

I think I’ve seen that page on Alibaba too, but it’s a different company 
– without "Technology" in its name.

> I looked at the walnutpi.com site, but nothing there seems to mention
> lingyi. I did see mention of a 01studio though.
> 

"Ling Yi" means "zero one" in Chinese.
Today I asked a company representative what the correct English name 
would be. It is Shenzhen Lingyi Electronic Technology Co., Ltd. I think 
it’s best to leave that name.

> There's two company names in what you mention, I doubt the walnutpi
> brand is owned by two companies?
> The latter seems more plausible given the stuff on walnutpi's site.
> 
>> Signed-off-by: Mikhail Kalashnikov <iuncuim@gmail.com>
>> ---
>>   Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> index 5471a06f93..f1d53eaf9f 100644
>> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
>> @@ -1887,6 +1887,8 @@ patternProperties:
>>       description: VXT Ltd
>>     "^wacom,.*":
>>       description: Wacom
>> +  "^walnutpi,.*":
>> +    description: Shenzhen Lingyi Electronic Technology Co., Ltd.
>>     "^wanchanglong,.*":
>>       description: Wanchanglong Electronics Technology（SHENZHEN）Co.，Ltd.
>>     "^wand,.*":
>> -- 
>> 2.56.1
>>

