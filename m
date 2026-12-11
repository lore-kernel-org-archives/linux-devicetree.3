Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949364;
	b=Md+K5Z2jSoMpIK69U7PRerj4StZlQ0ZTvON+EwbIZbtGTjR5iJykmNVisjij9/jpd31p
	 sZ1W7ws1Nev1zq/+9FjRr3dWyewRO/CsuP0zq8E9ZBr0QNaIlDxQjdN9gE9B12wGF0VFQ
	 OiJdqgG80AoY844gGIp6YIbaW7/1EeY5xTyKQ/oLCfAlfnQ94TkS/L6nBaWjXhl3JehKP
	 wE6ohW0Gg4T+cq5CpM+9OPBBt3weS9B5HWPZxCC8WuKNFhKYR0qzYO6WPA3dTzwqO5/oA
	 KvJPtOZb3gJkhtASuabVwDFMA9DarOTcxDS0JPx3uEb5DzNxmz9qnJDbo9eaz+mksGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
	b=wmdm+oq7l2si/vMS6pAnvKawqI15MtyMt1V5R9eRJbINgg1Szi/RYyVZ29L84TleYOBI
	 Jq2PHAM1oLcRPPxeQ9WUmJxc19R+/K0RqQaJW6NHg48JHfsWeRzYyP0Z108guxUwK8nM5
	 JzivJ8xSxKASfIrQu6T20b1QvUN4AFJHMzMqbY63uBQeSEciXWNGbZzWKjMgk1Y3Y9EB9
	 DN2xhfQz/R/uCy3FQFmAD3pMTrrDRicTv6ttET0W/OmZBVvjlXIaU1x2jkXMqAo+1isYX
	 kLh99sKMUjLNE5ZvcxiBrRO7q3cvAY+bjycv/unSXtPYE1tZBkLygAEvOW3YKnkEUCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED55B606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED55B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L5O1DZNf
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0918f9e6cso490365ad.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 16:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796949363; x=1797554163; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=L5O1DZNfnOZM6MMlGDX1dlQ0CwDN22lmfy2XFOibIGpF0DophneIBjiqyzYGdro5TZ
         UtTPyyufZqkDOO7uQ+7KSMOTh7wJUMmevXL7r1bKWv9eCStoEiPfW4M6bl6VNk7Hjmqf
         1AGzJhqGe6bcUkCSDwIREgU8ZnNWuikZm3KPYpwPtVjOHaoGNy5ggegxilsMSTo9HB8x
         AXIZvKISEz3vuBpYaeEE67ZFni491VKzaHJV7O5s861v9bMU03TYc7Akj0tVEYWb0XJr
         L9NxL9QjLvRZ6X+s7a4IHshuby598povsaABWBcpBskbY6gPlk//wZsyadEy+85pDL5M
         Z2KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949363; x=1797554163;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBja5nAdqvuSBgNfJ/wco/lv56BmQLegVoujRJPKhBU=;
        b=Ogt/P5C+/4lb2CuDxCD6ouYEbS43TnDhhLIjKRvWsx9uKID1UDKgTW0kVOhUxfrCZS
         V6L56qZ2ff187p8bHaFy4AOij9oEFHlBSWZyWkewwECDmHWRcEN8GDltGFMjlC0JZWKR
         lmPvHoIPZCT0yVlN1YrMo44ZbbdQzLjBJphW8RBlFudHNWgtl0w3k8xoXlq84Q6XeYZb
         qHWcQzxRdAKVU1xGRiE4rTqJqLgl/HvYi98WGbVs5SDqRUldmtZjnQj+2ZGDnAmkaJa9
         Z7WMxTTKVvHdYJ2cJPvfipx7z1VL6RLewRvx7eR6l98P+uetxpb1BRl0uHNcjTGuK1j7
         gyGg==
X-Forwarded-Encrypted: i=1; AL+hErHjZ86A3P2uPiUQvR21ydmgAjuMM2RWdE/YhLCfSqmhz5XApuigsFnu/Twbx/oer4LC48pnyr6fg3XW@vger.kernel.org
X-Gm-Message-State: AB4q+uG3JyA3kUp7P+BSTQoTrF9kFjJ/BJibcf+9dF/I1jI5F5n6/ZSu
	L47KtvLNKCQ56ddFZx6AO2K5B5NVMSXF0hpVoC9BNE8dtYYEwv4M/Z9n
X-Gm-Gg: AZFdTZdO1OtNKFSp/oxNUng0sG0dzdGdRXOl8ffO37YaiLfmkuOmZXJQzUx4tbt4GsJ
	fep3SF5SG0BU8bGYESiGlKFk2UGup+hDcYFpvk3QqWak0v8BzYOXUojUnOOZOZjpT/QVdjERaCk
	IGCUIFAI18z7EocBesvGws5ITg1kE+6xLGkqryeo7yhAITCFrKWqIJEFVnTH0MxvmuFIC0fUDP7
	bS2ctbPgnDSDKFXm2xghxt9GR5f3tFgLhvYDBlow2hcof3OlcqTvjTKvl0j9xrPkw673WpR/LfM
	mblXAvejovD5wMBdNGLTI07pYZu2TqBeNFWoJusXm3HU6A25U7lkH0eP7zyXr1Llx06/DfUfe39
	jzpBtFHj42yBdSXyMa4JdnzUM3zxaRTP+X2gOtQRD7dUQusW9YozE9f50WHZrf3BdB+vVD8YB/g
	XpJY7y+h8tWiBrz1C+MK6ButMibh4xOhDkwco3NnJmnV4AjxNYxCG6YJGNL3QZitq+euxpnwl+J
	Tlio2R+CxE1pOQLriOH5qpyNAeNuM8CTkCDuPNXnzI56MW2WnF2AkUAzTo8six7tCQ4ZlRL7945
	+CmX7tQntP3PFc4c+Sp9OLMsJT1d4HB2o8o16OYJmwBtB6eiH01Zn8PImy/YLJlEj1EJ7Mv/2wn
	Yl1Rs
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr9454785ad.44.1796949363221;
        Thu, 10 Dec 2026 16:36:03 -0800 (PST)
Received: from [172.19.1.51] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990e57sm3495665ad.33.2026.12.10.16.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:36:02 -0800 (PST)
Message-ID: <a61cd138-8f71-481d-afe8-fe17357e7342@gmail.com>
Date: Fri, 11 Dec 2026 08:35:58 +0800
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
Subject: Re: [PATCH v4 2/2] dmaengine: ma35d1-pdma: Add MA35D1 PDMA driver
To: Markus Elfring <Markus.Elfring@web.de>, dmaengine@vger.kernel.org,
 devicetree@vger.kernel.org, linux-hardening@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Conor Dooley <conor+dt@kernel.org>,
 Frank Li <Frank.Li@kernel.org>, "Gustavo A. R. Silva"
 <gustavoars@kernel.org>, Jacky Huang <ychuang3@nuvoton.com>,
 Kees Cook <kees@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Rob Herring <robh@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>, LKML <linux-kernel@vger.kernel.org>
References: <20261210000342.1841100-3-shanchun1218@gmail.com>
 <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Language: en-US
From: Shan-Chun Hung <shanchun1218@gmail.com>
In-Reply-To: <795c41c6-03a1-4cf8-9de7-4caffe07ea33@web.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Markus,

Thanks for the review.

On 12/10/2026 5:20 PM, Markus Elfring wrote:
> …
>> +++ b/drivers/dma/ma35d1-pdma.c
>> @@ -0,0 +1,685 @@
> …
>> +/* PDMA registers */
>> +#define PDMA_DSCT_CTL		0x000
>> +#define PDMA_DSCT_SA		0x004
>> +#define PDMA_DSCT_DA		0x008
>> +#define PDMA_DSCT_NEXT		0x00c
> …
> 
> Would any enumerations become helpful for such constant values?
> 
> Regards,
> Markus

Thanks, I will use an enumeration for the per-channel descriptor 
registers (PDMA_DSCT_*) in the next version.

Regards,
Shan-Chun
