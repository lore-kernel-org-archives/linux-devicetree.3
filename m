Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650919;
	b=FOorcPdqAoF5NKS1fMlajK9T5PiLZ06q5b353tFk+MfytlyusmKcqDmP/67tUrFCGTBI
	 CDA0OdrLCrzeS0CDtFXqhtQ1e2EU9v9ybcRBw5Nl2euQbYeB0c4D830K/y4VEbBCImBk2
	 7rNvV1rbhSQQF2I8RVuAwhGZfZXbdaPYmLCAzpMJy8P3U631uHhGO4lEiKSJUOQ4qeo2D
	 WJEH2Hzu2brzkTvhGfOILlgRvnfZGRaaZCvizDQWnrJ8O0WXbZWh+dpBFASNhel0etsxQ
	 /Iaqq33/iuZKYqpi44QF76f9uW8MgoCiigdkS4xsDqbF48eb5KZygOCHJ3ed9TK9YlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
	b=ZHc/3Sp1p87lpvl4GAo7nvBdD9FSlDXDxOieHumBJkPFaVm+rZxDA/DzvjioC8VD5182
	 fYjz1gm20AUD+0iZ9425tzNqnOks4f9klvHV9u2jG7cjQMjp73TanT6aeO8xxyvUIdDGk
	 3Yubne5R/6A27ct7BLw5/kI+9k5V4ADVLta8EkgwCngbGiXfGYC6cn4C8eqeRhT3rQjGO
	 G+rLenkQsvyT4fXA2YVsaCFXvpF9B21NICD2PGdKYB079bCgCzQn4rRBeXcCyruVP+52X
	 fDEbwrQ2hbJhAsobZQ/ozC1z9jXE5nb4J11NNnhshJJ7s7ZcmAoTmP4XFwsjqGKShTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=RoZeSPpE;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DDF606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42DDF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=RoZeSPpE
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-48eee44b908so1585568fac.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 19:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797650918; x=1798255718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=RoZeSPpE2y/AgZmnAGBM5FCj6vh8yKFGgR2qx+IoDy+gsN0uTL/FANK5kv4ywWeMrg
         uYwqSbQyC7OMi78/1n1/9KqdU7Y4LCwlGgXsGE1ycPV6qeZwr9LbE/D02ke9AEdD/C0N
         4JdDQbfc9W5K4E0HHlFI6b+CC0LaM8hXxeti/De9advlKjNmnPpL09BPp8scQuWw5CYs
         yKnBtMOwthHzCILqoxaPdwAWGVYlUQGEsUOH2SHvinmyHtCcmIdjnM+V5mNx5JwDdWp9
         /myU+n0BByP5Y6bCKP+EXJxxzMBerQgyoH4h3djuTF9UproJ/WJW0qSIwzNIQ07tmW0m
         p5MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797650918; x=1798255718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlXykIPQUIP42dh8x1yXhRkOhM1zyXuH6QBnmm2QZZ8=;
        b=dt6o+JZQ1QHhRX5imEGM3xIHHyCKU5iUZHtfPxSVzpwQr3pCIlVNp00qgKgpMViIGN
         jUR5zt/8paEb2wfAtdUeOt0i6/jmBmZE88qSwsLh6Iw2OrzlqUpuxGamhIdj/RVN4Y39
         Y/+BUUaG00jMnj6T92iVKnbgqqExJGj/AJo/OX4nV7noqK3g8GCX15dTLkXx0mr3aV7d
         ZpYu+iRF+Qn4M7gTVuF/G4/aEgtXn1oY9xe83TRlwfX0CD1KWr7adbh9WQ4tGSEDztBU
         AcIXVBUZ2Jiv0IKKeZ0qGcpDGpDKxNKO9Nxj4kPuFJVyqAHPovbWgRnbTA3tIvvd44uN
         AXjw==
X-Forwarded-Encrypted: i=1; AL+hErH8rGE63bZyBPZ5n8sXYcH1te1QLn6toeOKrXujMYulYlRiQ3MxK5ySXXr6i7Ysuq9gm/4+Cqgu4osd@vger.kernel.org
X-Gm-Message-State: AB4q+uGtYOn6EsSrqnKTNnW1F5ZC8rn0e/HGtj0KWzCRVUqu9Mp7kIMY
	71kXgdVo2ZtH61U0ItGAhMgTNYZ/YZii7YULv+U2UaXDNt8JaLBovXy90R7n+i/K3ls=
X-Gm-Gg: AZFdTZfFU2qpLc1tiLLp2cND7NCVK800VdL2aJZZUbk0jOgG9maSQO0nk85bhYRXH6u
	mtjnW3LbwWXDSrulZzGImjLyH+e9DtBO5aj4F0YQdVc18/WFkJh9WFQT03RpAB6jTtmWanFf7VI
	pENbQETZF6bXWXKk+9tVESq94V0LA9w2gPr2Iy997mP8o6hqm1p6gjXHrmpeBWAnMdfsEydNTPL
	qISDxhdmvwmi/XF3mO+DaWOZdJKEUOgHQF8cHj2oIOLOlN6yNH/4aHp2wl/uhIBJoniT7K47BXL
	3+u1+p/iCDTSINKS8XI9RJtQElJhCylABoDCaRgEqRMj78BzS73U/IFCNhf0EgKQQLk6yitGH/p
	IObgbgDMwTjYdRz/aecfXGf0h99i22s2/zhK6d6FHJh0vRwgVq9Gw/kQqpynIkOH9qoZwgUFLiw
	LcUH4dE8lTl6nmwS+R9epfgdoE7QyCyny80lmYcbwkYAszzRlQHjwJ9oerhKCZLDXtw0+RO3QKz
	k9q0nMrivrGwW1CgCXWUieN7kgyNdIeg+17Ouh2JsPFEFCRG/nCcK0kHVrN4v5H4fe+vd5k4Heo
	ez1lP71ytznlK4vwv7eBKP6/3jsswOkSFjeRRdJVIXGMobLIsCpuNQ6G0ERkkX8Q+gHHmBeWQpk
	=
X-Received: by 2002:a05:6870:82a5:b0:4a7:424b:934 with SMTP id 586e51a60fabf-5121ad9952fmr398949fac.12.1797650918142;
        Fri, 18 Dec 2026 19:28:38 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b8210d1sm648172fac.17.2026.12.18.19.28.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 19:28:37 -0800 (PST)
Message-ID: <51e91d97-d6aa-48bf-bc1b-8c35c38e845e@riscstar.com>
Date: Fri, 18 Dec 2026 21:28:36 -0600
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
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
To: Andrew Lunn <andrew@lunn.ch>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
 p.zabel@pengutronix.de, peppe.cavallaro@st.com, joabreu@synopsys.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 daniel@riscstar.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
 <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
 <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7e2b7331-8b50-4e69-b3a8-5c01127d26d8@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/18/26 4:58 AM, Andrew Lunn wrote:
>> Anyway, should I simply omit specifying what's supported in *our*
>> binding and just inherit phy-mode from "snps,dwmac.yaml"?
> 
> Seems reasonable. Make the C code fail the probe if an unsupported
> value is found.

I'll do that: inherit whatever values are valid for phy-mode,
from "snps,dwmac.yaml", and have the code return early with
an error if an unsupported one is found.

>   
>> Otherwise, I think something more like this:
>>
>>      phy-mode:
>>        enum:
>>          - 10gbase-r
>>          - usxgmii
>>          - 2500base-x
>>          - sgmii
>>          - rgmii
>>
>> (Should the rgmii option be constrained somehow?)
> 
> Can your support all four rgmii modes? Or does this MAC have hard
> coded delays you cannot turn off?
> 
> https://elixir.bootlin.com/linux/v6.15/source/Documentation/devicetree/bindings/net/ethernet-controller.yaml#L287

I was aware that there are different varieties but thank
you for pointing me at that great resource.

Our board does not use RGMII.  The 10 Gbps PHY is a Marvell
AQR113C and and its connections are labeled on the schematic
with "USXGMII".  The 2.5 Gbps PHY is a Qualcomm QEP8121 and
its connections say "SXGMII".

The binding would allow RGMII but the C code (initially) will not.

Thanks.

					-Alex

>        Andrew

