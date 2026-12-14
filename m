Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280540;
	b=DbZQ1ECPb5DzlxLdhx/YQphpdAR0+0J22titgvcyUMrIgjDiVU/5j/xjJgC+m8wOLX6t
	 dXr0Q1tvAdwU0dKCqYPZVmkxuCXXu6g3i2yJMRssjoe0Ig3pgELlQBF6nDbDkjsMm/dWY
	 0s8uExrt0IWLOAJwzwiDbRa9psBRaQh5DqgeuLhzXt04or8gt1WyKsQhAI1FcW7OFy+K2
	 2NT8fQhaHjU+SbIFsOH9oOKw34uq5CJBo0Kx5uG9oGEXNgfmkdBHHxdHvh9MfQfU6BHuK
	 QNI6bgW94ltYbFKHZY+GexgOLE7YiKQ7ZLXzOfSDffjTiuKrjGdLTlNHknDJUM2uG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
	b=aBSISSYZ66hpvvx6/7bPRS0hIcr0ieroGkfL08IdORi7PfSfrfjITf5RRgAVCpJoQ+PI
	 KxxJug/se7+eUSw12Z1HFDs+wLF77blpcV48B3+zBxFIoIaKD4MAdZVrHsotN2RV8HTgc
	 fdWi2Ad+Qa3fHd0iDUPXagsEP0RtkTm/uB0xZiKb2t0/TaUJUlfjgxQsAreBctSDAFvQH
	 PYj04lahv+3zzy0XNUR8jdNde79Z+j9Q3MlWUHaUrxu1oOLv+q0kEYhUxQY6Wc6IN5D6t
	 piLFZh2nSrn0LvR+HA9wGxwCVn1O/Mt5sAhUM7KK8qg6oghVhmo0GjKAG8fnVmQBVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=nw10NBc3;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB939606A321
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 20:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB939606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=nw10NBc3
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc36889656so479085e9.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280538; x=1797885338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
        b=nw10NBc3JHaePtUqcIQs+XawQD/t3KrLy/bgqpyumoMEm4G1RGi+ynuPH2BSjLF8UK
         1+aDf4mKb1o90vbYbO/U3YiYwjFrKH5+WyHi4vqvf4LSZSSNL7qAHNsbxEvPiZqFRUSN
         g6FO+Tpjd7kwOlitoZ3jBYhn4JKaSLFhaJhMV+HiHTqSZdlNhHc7gTGcqwO1o81isISJ
         JXpcIkbxiAGq8UHUPYlnFaxum/N2rfalfhxR+4EC/BHrrOmEJSWNj1vrUqRC8ukluxKc
         U2VDdHSyN4ztxuW/1aQeYAXj9idAtFXih6UJ1rtFfv4HwnSP/zSXg1ura+4VSedYDRmu
         /PAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280538; x=1797885338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzlROrURZ1nfCxdZ2J/QVnaOb6OhUko5kBLp35ThLMU=;
        b=tDfG7PDoT1OqKte7bEIRuVP9ce+gVnce3iXiLHwpibc29YQG1Vz6gLVEbQBKNFC7Qu
         oJanq0VnM/fFJizy/S0nCs3RhE7skC6my2dUk/+tzd1G6WVZUpfnOZt/+vSznaPS0tW2
         L9efKjjszFIlomXX3v0VWsdlo0PjI/RRe92S7fstQHQWY1hOOxmVaHmTZa509gMvQhaM
         4a/Waw7Kb5N0UYVVY63bzNdPiGbVUKUeu3LRG8L3GWPCD2hCB47FaPZaH9f75sm4hBk4
         8d2E4zej1nPpNT5f8vDULrgiAi/AB2HuVIYfmpUqQiVNLAMCxFE3lvX5rKoBdADd+5PX
         ZE4w==
X-Forwarded-Encrypted: i=1; AL+hErEz7ZxkB0iWD+YKBVFp1R6XD3d3D94j/bWrHtmHv3gX8Li8gIsMdX6jQJ/Au2VUsWEHu1RZ6v+DZdOW@vger.kernel.org
X-Gm-Message-State: APuU4Z+7IH9wW5ZVCt6XEJXLHfjnrBWlCNsPUC+TuNQ4ohVbI0bNBUlO
	ohH7e1T3P7PTPcyjPb8+Xl0jxvxdG58Cig397eRvOVQ5Pe8fX2Rp1Uxq1h6Ubs0Xyew=
X-Gm-Gg: AZFdTZdahe3lc/6lnmg7NRQ0lLwsNm+688Odx8Qa8KvwZlcckPK0ChliUYuQHB64KY7
	vPEVNQvRcpzMxNzN0qCR2OOKbtJM0uTM4osQfhCkRYpDFXUa/dgQ4TR8AOZAOpHzlNVM942UvCv
	sqWET+bpquFulh8oXqb0IXfI4bXe5ykUWH+/OSNiBn51ykcj0vEMS0rJhU1jOnKbL6aLOFBXHza
	U+fF5BqHsKPhqb2C7L3zpolIbdFMhKb3k/flQJBR3u5W1VH7A1AnngIPGWmQnFkvGsKMHWIzjpB
	2dEVXsf1W9aVtnhicpQSfGRXCpRCtR0+4YKylpLbmLN8CJHdTYDdPsOvb4IzjCDQEIeuP8sx13b
	nSfh7CpfxflKNvuPWwPlKTuTUqwXjV81gEMm/IwUZEhtTKXs3KcQMKcmcnAjGEb51GBfUIPosRd
	0Pe11bkNKo1ldYqlvOQWfLAiLurB1VAR40fF488FbKmDe3IR6tavn5TkEyPtqfVZ+qqiSmhSvN6
	1Hbqtou3rc1LvgBsX/3yikKR55G8nbQr8O+Yn3hVIzurZ5bDrijWK4NaLGGAmfu3LYcC1MTiyi8
	z9U5BzVjvbkPSb62QSQLj502PSaLIRNTqoE1f7GLGul3YuyKIMlk9kPy9Jk=
X-Received: by 2002:a05:600c:83c7:b0:4bc:252a:19f7 with SMTP id 5b1f17b1804b1-4bc368cae19mr117480185e9.27.1797280538271;
        Mon, 14 Dec 2026 12:35:38 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm1084845e9.0.2026.12.14.12.35.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:35:36 -0800 (PST)
Message-ID: <ebe713a0-7ac6-4747-a974-92536f4f2c7e@tuxon.dev>
Date: Mon, 14 Dec 2026 22:35:35 +0200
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
Subject: Re: [PATCH v5 07/16] dt-bindings: nvmem: microchip-otpc: Add required
 clocks
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>,
 Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>,
 "moderated list:MICROCHIP OTPC DRIVER"
 <linux-arm-kernel@lists.infradead.org>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-8-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-8-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> The OTPC requires both the peripheral clock through PMC and the main RC
> oscillator.  Seemed to work without explicitly enabling those clocks on
> sama7g5 before, but did not on sam9x60.
> 
> Older datasheets were not clear and explicit about this, but recent are,
> e.g. SAMA7G5 series datasheet (DS60001765B),
> section 30.4.1 Power Management:
> 
>> The OTPC is clocked through the Power Management Controller (PMC).
>> The user must power on the main RC oscillator and enable the
>> peripheral clock of the OTPC prior to reading or writing the OTP
>> memory.
> Confirmed by Microchip based on vendor internal documentation (see link).
> 
> Since these properties become required for the already-documented
> microchip,sama7g5-otpc compatible, this is an ABI break for any
> devicetree using this binding without specifying them.
> 
> Link:https://lore.kernel.org/linux-clk/ec34efc2-2051-4b8a- 
> b5d8-6e2fd5e08c28@microchip.com/T/#u
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>

