Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573789;
	b=K14fYHKcpEdZLtA57oLJY+ql8jhzvsYkiQp/FWo/8AZhwResjw+6/2opW2d0Zpdumsi+
	 sNvgMiC8vuvNfkLZDWeJwV1VFTEBORB8gu7E5HXjBuqG/ixvolZAC6HtG+ftWwmfwweNk
	 qkSZWDASRZlb/Iz3F101eeWOpIiOGZWNI0lW9pOOeLUeM8J0lpD6+AX/HWhK/sAIhMqjj
	 BEwn+aqawxeJa5oNOCHu6AgfiekewwmTLFrBTY9L8mLPQi9RCeeXrvL7Sey51wawaKar0
	 rES5NZbDXpmpQtpiyVhr8iGBjO3Gw+A7wE06lOFG5kzVDDnLE6xdyKQLRUEbPk7WrpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
	b=37Knppxxwt58q9xRg98ZpaZbSu/03s/zQIc+uYv74DWaj4JYcISzA3dGOtnOb/FehTl0
	 BXhpc4u8Jpq6nSwZRH/ctKEDYHvgzaRkdN4qlQ6mFg9s8imNyp1mCLkbEAxXmkE179TIk
	 4o8/bSa4tfDtIjrE1HF4Jd2V0Co/U+Ws0/94fA1cooGDxdzx/6mL2JQyxSy5x0qik7t+s
	 Z43V78AhQrom1i4HpXwPiDckJvJJuEqcwllgI4hZh55/R4oUzFD04lK8+vmuWBj6lxTPX
	 Zvp6wIx+ieTU0KQaY4P5gIdQokU3hfEA2WdNhy9KutzJAFcFCiySwIL1uGcnqmxXGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdLgYlDT;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CDD606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CDD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdLgYlDT
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so46393895e9.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573788; x=1799178588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
        b=OdLgYlDThvqn6qEo98SC3nHXmeA31Loqcdyplz9dzWnryDa/gBCzhj3DFAl9YKrIhV
         UXn7s5WscITLR2BYsyvamqF22HDh7Crj6MrzBiasKAYwf/72ms0JoSPOOFDpVe3aBry3
         tq9EsX/N821mxWYnqvds/lUKdp+Te+jOmDUt8iTxXM8TACe8BuV4kBCOQB/3hHuc8YyM
         EnRqGrjz+PFoJSPbkRoRbKpJDcLOymLdx7LutCPkr4DL1JB7Mm+ZOII4NuVlO6VHJj0t
         1xmBeh7RupfhhWeD9wDv+W1Sz5pVUXDk+SKRN2XgfW0GGeCMI6KA9LWZJM0q5Lp+OKbo
         NrPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573788; x=1799178588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=APeJ0L37NDdb7eMWdrTqJPgG+wxn/fbgrLTNtlNS+/U=;
        b=BMb5nXcDonE4NFK8bYhQ+Yo021cll8Wb6k592t4pF4khp+vM1Qw7MMI7v8izkP6PLN
         QTfYeUP7KtNyC9f8uTRBSRUrNCyzWrLic8ubBUMh82zaZAlCUMo66o9bCL6t4hwEb7Qz
         oFVNco5C4UCCBda7oVc2Jy+CoftlbJzUeqCULL0hrkGVFHWnLDWjGtehjWwAT/iXTAEw
         spzoaCH0/u5LwMkmPXrmwXslCLKWxejCuz7b5D3bWwi9bOEnP7Sb/4KUYLz9WZQIr/tf
         xzjyoBkOdOcGQM8vD74mkWk/LUOfZhuISp1RBbFueOQwsRgSDuIrbtCcvZwbEibHzry7
         cIpQ==
X-Forwarded-Encrypted: i=1; AL+hErHm3hNwR9aBpx3SzkvgHp/hDqvgcRRK28BInn+fHzbb1LcJ2JZ6rK1fVoVsT9lw5Aeefc7IqkhNKuna@vger.kernel.org
X-Gm-Message-State: AB4q+uHcHaQH+ObkLvNEw5uUKFHragKiYlMt3x3YVD0oH9mWT8E7DUEV
	SCl7aMZir7wS4mKtimZmjRIUp+t0zl+lt9BUNokQWEOjN5Boi2N0wzsv
X-Gm-Gg: AZFdTZc3UVkPKoxx9rWuji4JFSOZWiQClLWLCImDWJMuiMuBL6Oazh4yQVlVnQqGfjN
	NRjc6pUdmzDQsQH6SUrXDuLd+FerPR2aXMutMmT5v2HaaRpTPpXO2QfHibMCp83uI0D95OSPvt9
	Y3vBPL0NPVHz0TgfSjXiq1btbSK+u8c2u4wpGG0wsj+CAewtWFywrz2mWK04PxEe7EuJZFmeprF
	d982QbCUALgHTmDGTwyhyMLm4h5KbKNULUytFhILos1hoWRfmxlSfbYwR8U88GpecqgG6vQLGYD
	AVI6edksDbRaNR1NONbUddgC4NxpOO8HKs7yzspjReeREZ8zclMjN0PZ8b/tSL9B3FAb2A20cWg
	Njj122eVcCPRO4eg4VQwGD6iCWlm7hnwZgmB7mv/JlQaTY7sqhTC9fK1f3SlkYJcMa+Fqyq5IVG
	i81nMlndGsahIqjqvR99xyHLt5dWz33xzvg+9jA+k2Aw0LgJ7uoaTyXImTwYF8QJ3ZLUoDlou2I
	TeQG9wzCxWbuXLbo4CA+ySeJ5rEgR9BLp+r4Je55oQXmsdaXRJi3MGl1PXIkY45dSjpMi8ANDWg
	e7MRgkPscis8VlrHxntxxy8zOtqnyF8iQKAVSjWaA+0QbuNjqKyJLC40NI9ip+lVqhQTMlRRXxo
	Lsr0kAEjyCUfG7/Q=
X-Received: by 2002:a05:600c:e544:b0:4bd:b2e4:98a3 with SMTP id 5b1f17b1804b1-4bdcf8df17bmr280593255e9.29.1798573787817;
        Tue, 29 Dec 2026 11:49:47 -0800 (PST)
Received: from [192.168.1.102] ([90.244.140.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1379f6f89sm44458967f8f.52.2026.12.29.11.49.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 11:49:46 -0800 (PST)
Message-ID: <2d87bc1d-8c01-4bf3-a133-80254b2811a6@gmail.com>
Date: Tue, 29 Dec 2026 19:49:45 +0000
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
Subject: Re: [PATCH v4 2/2] leds: flash: lm3643: Add support for the TI LM3643
 dual LED flash driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
References: <20261229190601.231571-1-rillian.grant@gmail.com>
 <20261229190601.231571-3-rillian.grant@gmail.com>
 <sashiko-outbox-291996@kernel.org>
Content-Language: en-US
From: Rillian Grant <rillian.grant@gmail.com>
In-Reply-To: <sashiko-outbox-291996@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> [Severity: Medium]
> Can lm3643_torch_set_brightness() abort or overwrite an active flash strobe?

Yes, on the same LED the last request wins. -EBUSY is only intended to 
protect the other LED.

> [Severity: Low]
> Should lm3643_regmap_config define a precious_reg callback for
> LM3643_REG_FLAGS1 and LM3643_REG_FLAGS2?

This only matters the registers are dumped through debugfs, most similar 
drivers don't mark theirs.

> [Severity: Low]
> Should flash_cdev->brightness.max be rounded down to an achievable hardware
> step before clamping brightness.val?

The value is rounded down when it is written, so the limit is never
exceeded.

> [Severity: Medium]
> Is the enable GPIO ever deasserted on probe failure or driver removal?
> 
> devm_gpiod_release() frees the descriptor without changing the output level,
> so HWEN stays high while devres disables vin-supply right afterward.  A
> devm_add_action_or_reset() callback calling gpiod_set_value_cansleep(hwen, 0)
> would put the chip into shutdown before regulator teardown.

No. I've reviewed the datasheet and HWEN should not stay high once VIN 
is off, so I'll drive it low on teardown in v5.

-- 
Rillian Grant

