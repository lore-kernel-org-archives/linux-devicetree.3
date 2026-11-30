Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032198;
	b=wfEvPNza4jeJiFMcsiekEo+wzRrSG4oVkB77hiKBrIfO3wU/FEkZp0OFhipbXluMrFkX
	 oMY9X0F/1XrkRAaSiMu67j9+OI9c65UyLbB1GeWa/CofH5FzFD6NXhw4e73cwLUAmXrB7
	 PAW0xSbIKgPNl42KPacxlRa2YAp3vCScsiJP77d5hxpQ3quLp7sRHcszoElMi92QSIspj
	 iXDYjcWMSOzPCYXOm9z7f92xRGQLfczEqp681uQD8cL99utQBi1JVAO6P7xYSu+VRYZ9m
	 2ag2BwBYKTPm/hcrvXdlYY+VCjzx7Ge74iLtuz5XdvJiJhAlJx8mPqeIafPZZN+Aq4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
	b=ztIWCtJmTZXOGQds3sgennyxQyxXQPe4b9mFUkNUeONfjE+egv+JchlCVEEnQ+347h8u
	 M0tOICHKlPN4hDT+874qfgUSQFaifmkFeUIIhWfyHjP+exwZbbPyY7mHAovO4Z0jtiPc2
	 irVBGhn20b1lqqszWtpVHnF7krhBJg/UGwBvpQnFvX7PNvPFXAkVK27qp8Q1hfCWxkH3d
	 I53IiXNNI3wZZEdOnzV9bGDIfRFbrixbKcI3NPR+bCYo3jntb5x99PFiLk0Dpb57CKESX
	 vCHyTRPsbc9zqIgWlSY8HR7IA2jJckkHkgXS3T9D2pWP42rdQBL7sTcIY7lsPYuWuiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRNmWbQ8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C4E606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 09:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C4E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vRNmWbQ8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4526438f8f.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:49:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032196; x=1796636996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
        b=vRNmWbQ80hNvP94QUZnJZgd/f0teTMCy/40jYs/sG/6l+886MbzPh2v6UcsRhDKWHr
         BDvKcNoBakMPFRK1Zq10SJ+A4JUJhHSb+yfTfPt0Pqs+sH1/IESD456s5z1tEV3asiei
         wfvNa1Sg3g0uWe9hckYwMmffteM6ssEO+Vm7hqgXKL6gEiXR/RsKZvg6fmYfXENk+ml+
         JkaQdRvgapaGImAn372AtzxvJp2Gq6kgYfBm813Yp9rftNJ7mavOsGWw9WIDGnDlpVWl
         ari1TMegfSJv9FL6tsyO1L7j/oRa8nZvjVLSgktjcG5GEX0S6RPQK+HW9wNCgYvoKMx8
         iHjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032196; x=1796636996;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Ms5r8Mdm/yAJdbILkopaq88Nk2v0iHHuByrfMVmqyo=;
        b=v8VLKMLbIJ+IOuqPGg6QHrMKQVHSfdlA734/9Auh8/VAQBwqy8LcjBkgLY/kA4WzhG
         +PuCmy3sB7XwhN5NFYZRq/abM7/Wjwgiu4LW8Tldw74NJItCuxR2IlBQZC7687dnji6s
         QCuGfpNTJ/0CGccoj4ruuYK8Uo04SUlmZ5z0NT9rL9wLWHsRNBTC7DMsBRStVKx46STt
         l9AoKrT/VGq1PJNV/PAMBfDot4Qv7LlaC3caVraY6w7GF2t1Yf/NANq3yCMy/n/ayic/
         QcOkr9yOUr1qwqQj9UhxlSvnSy0SIFvqss74a544oOhXGX8CnKN5Ujf5vYg9OmiRndY2
         CyGw==
X-Forwarded-Encrypted: i=1; AL+hErGWhYq2pE49yjoBWtRWsClW3THAPpmA6rRjGoq7uOJJvcKacQ25mQjNDu0u68dAyvJyZtZybgYxmBwK@vger.kernel.org
X-Gm-Message-State: APuU4Z8tCbVLXh8GFKXaicWahNRxXEJIZEMOQfF47KBTwD/nDP9VR9nr
	2ZaED3fbPscBWSgnSky0ZX4g+g75SbGttHl/Vay6mGgkTixCFxoAihBr
X-Gm-Gg: AZFdTZd7qnmbkamfrB5+FlfDivLC0X8qv24gxKJ0e9tUj6TLGEyEUysGE7xpVVHa4uB
	4UVpoCysp/8inMzZc16FkWrsXWBvuURKVUy4YmktXmsnHNSzRG8Nhc4NAVwxVX4mwKJy7MZK7At
	cMbaSgVRDObnvEUWL9ZOBgRHVNURdCOInEgvQbXipjGANcowefi55+eRbd8PeOS5bNSmNCZNZJz
	54FH2/a9rX7IZVdNcm0weBXaZzQ2scYNt7qjUQQEKwGlcK5zYc77/4ANgIarRMkZrgBrNGMlfK/
	XkaMr4RmdLs7Si+fi/ex4q1dtvcrXNuqFk51JkLLTzK8lNXefW3X/emvDuaFWoiErHQsyVxNU+H
	6W+yAGLMs3ZQJwVtpbUmpTTorPBXWWkBSV71jLbOskiHsuzWeulGVhcjggGxVRSXVjQ97ziFgBl
	u3uzmqErUspdj/TnTQwZFV6xgpHoUB9p+t2L5bYUON54pJrteKqIbzNEtoM+AQyjR9i06ktkZwg
	9XiudZVkzc6XTQGDLM578YPU8g/O/CCkxyf92l60uiuWrYOnwX+2Ir5dg4EHq5LrSyfC2vlGLjd
	W1AvoyP0r5T1I48mMkdNnTOoIG6DYTG2U6ibA975Pa7t+xJog9wt4fGfkzgUC7s6ww==
X-Received: by 2002:a05:6000:200f:b0:4b7:6dcb:e906 with SMTP id ffacd0b85a97d-4b76dcbea3emr35601290f8f.43.1796032196253;
        Mon, 30 Nov 2026 01:49:56 -0800 (PST)
Received: from [10.51.13.84] ([193.118.38.73])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm62244237f8f.49.2026.11.30.01.49.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:55 -0800 (PST)
Message-ID: <4475424e-4a72-4b10-a813-1e992ab788d3@gmail.com>
Date: Mon, 30 Nov 2026 10:49:54 +0100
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
Subject: Re: [PATCH v12 0/2] A proposal to add a gpio-enabled clock driver.
To: Jerome Brunet <jbrunet@baylibre.com>,
 Vyacheslav Yurkov <V.Yurkov.EXT@bruker.com>
Cc: Michael Turquette <mturquette@baylibre.com>,
 Stephen Boyd <sboyd@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Brian Masney <bmasney@redhat.com>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Jyri Sarha <jsarha@ti.com>,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261130-feature-clock-guard-v12-0-d0978ad15207@bruker.com>
 <179603166961.3729322.2241747840642770671.b4-review@b4>
Content-Language: en-US
From: Vyacheslav Yurkov <uvv.mail@gmail.com>
In-Reply-To: <179603166961.3729322.2241747840642770671.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30.11.2026 10:41, Jerome Brunet wrote:

>> ---
>> Changes in v12:
>> - Use new devm_kzalloc_obj() API
>> - Make poll-timeout-us mandatory, use polling inteval as a max of 1/10 of
>>    the specified timeout or 10us.
> 
> What is the reason for this change ?

Since there's no upper limit I didn't think having a constant polling 
interval would make sense.

>> - Remove range check from the driver
>> - Link to v11: https://lore.kernel.org/r/20261121-feature-clock-guard-v11-0-00c633a667a2@bruker.com
>>
> 
> I had also asked to wait for the DT guys review before reposting

You point seemed reasonable enough so I just resent. The v9 was already 
acked and the only difference was "clock-output-names" was not a 
required property.

Slava
