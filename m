Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258934;
	b=AyJKNN9M4w2bL8cTe2/4WS6USNEcVK3QKfvbPTQ3a/ZJ5meUZajS7dr9JK/Dm7mcymwb
	 MnKbMwrlsXxoj4PWArhcPw11rjvTxOIg2K9U4P6y6Jvzseh8cmrjwer0tSwOh7GdqEyJb
	 0HoSa17hFESJb3b/qZBnQ1kWfy3myYKO6vnymsViUqOv/9RHeS8ub63X1L554eHQhTCSq
	 W0umX3aGlcwQrzK6jDf0hWYDGcbPhohiyF4VDQ1e4XnR+01w9x/iJ4bYGVmVxknvSuoru
	 2y0sUJmgcDeGk1hkegyH0hKwhxIrmGO+okw+QHgXVIVHhPaDl144MNr/1P595JEo2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
	b=4ep164zaZAnHVBKaBeCFlerG6nqoc8GY8q/avjedCBh7Zp9rGgn6wpyi3vydnvf0Gyw+
	 mb+y1SC71VYlg9r5N1px/cxJrv3AeNAuXM06N9seswUBXSKvSWzHkUyecJ3S6/o8RAdlF
	 txdF1qt+0fpf1T+j+A49b9WNz6aiUAoQUNaBPgHmEczmHuN32S/lbTutwFKEdBj/RCKcT
	 E0h6jkva93I8tmKv4chjFsqd9fMvBwKpeP77JJAcBBhdCc604wC6KBAe4gComdpb+i/iW
	 OENiDuB80n05Pg5neRA/bdaHLSd7/Kf71lofNY7wpMYgf6+fHnkRM2sHd+HYUtI92pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZctO9qj+;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66325606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 00:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66325606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZctO9qj+
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2592828a91.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796258934; x=1796863734; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=ZctO9qj+34pVHoDXMUV60TJ6hkHgldx6HZ3gdyQNPN+qAZWOwRLeEFVFvR65dFu7fa
         ON636qn9IupKcjHmc/yyzCtHnTykcKJsq9ZvmaVh9LLKKLvWEfsbDtZ3xVd3hdqdCfdn
         oK886CWkeUEnnKiJwEyqbaDWHxFYJiCHZVKZL3fzaM+LLGG50aPhW6T3qsDpjz3qPBvN
         vW7TY9fGyAEqcws47nncRv4QLYIBqWMMeZr90BXc8QDWv+7Xt9yRjGzoZJN2ycll6eEg
         T4GhL/ewOX/C8QGAQgxXbc1PwPMEOWjFx4FZ6dZQ7zLGwAheqleGACsC111BbNGbCIS0
         r38A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258934; x=1796863734;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kMkkLi/jVHrtTw5cmGARtAJtOds4vIyD/XY2GkrYQpU=;
        b=iUET71tFFNQfN2ZsWAZB2sSOE/I/uDAX9vA+ZWFMKJnxAVR7mCMu7dlhs/vDdmo0i8
         ZfvYJnq455r7dGyievwIfDWc5nrGH2TUlZfkrG9xqkgdR3LM2DXl/jN03vroVdsdPGRW
         Y1XZdqoKagLS4iRoCE7tU5VmAGuZfJE1ijfW8pLKzEwpAsWKJuk0ApsCZVq0ix6GyXYu
         KtbAYvj8uOWgfez/X58JbF8ajhXFTqEBfz/MQHxgOWmVVtjsicWWo6juTaLvzD7ife2i
         FpkRmdCfblmR/CmuvK2t0lJv0xoLvpyDe03d9es+jsKDuWrA2t8DZ/kNd72buoudHNn3
         DkZQ==
X-Forwarded-Encrypted: i=1; AL+hErHXYvtpN5iSfn5dbFcGVK/LFX4//cmpUqVmxOA7gizL6JKmRFy6/6hIALMT4vF0LBUT8zql8sj3JdMz@vger.kernel.org
X-Gm-Message-State: APuU4Z9sdgdDvCHjrsE45OeqintDbI8de9/H/QwMsBrbp5DsLT+5wKEi
	b57sbhHYayNQL5/V3JLhdW3nWDQnTpDXZl4MBJ7ZtyGxuyBJyH75jmMj
X-Gm-Gg: AZFdTZeLEyqMXW7k2r7znw1pp0E+FoVZVZ2SGnbm08yhMkxw0Kftr8hPyAtgPGnv35k
	2ABWX6sTFZEGATQJwj/7FHvmgt2/nGLoo5d/SuzNC6txZqlRxSXrWjHNhPhZMMbDb+5PqEA1Omp
	4gimbbq3xAXrj1eQY2zFWps12gsXlEiATqYFNcADQoX3jqkJq+sJUmXV0Mu3B/cN+l7nbttcVU7
	alqifsQ6m1HGkIUij9dNPET3205M2re1JtIAD44/eGw9Qztj/hyi0c+U6kJwB64xyORhlFFqTRS
	Qwn0V412JWqv1CxHYEJeY1bXVpz4LB62G8VbV6JxVcSIkUncvbMylPKc1p9THwAPjMFLtMyjVEl
	qor9IDjpG4O7v8PFLraEdUEtqTUR7QOOyIrjHzaccN5yK8ekJBFATo5mGl51tbTJPxQe8k76vmG
	VLeXrg6EICnwMiZplkRtV8aCAUnebwC9dizV9sDtLsKS8bvaMKP54lms/Yjk80FFRO2XONUWj+7
	kqWdOb5AvBI646drexaUO5QtsEkGo1rnmAMw8794R0j/IDjZPdrapbphbgVWxE9IPONWM2ESIa/
	8gZHSyyByDKMrhnXOfk4nwtcK518F5fCk/5cjxgoVLkAnfM8xrYfiCHsNmk+4xoIz/BTw8r1fDK
	s
X-Received: by 2002:a17:90b:4cd0:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b41c925a85mr43768792a91.24.1796258933559;
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Received: from [172.19.1.48] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e6d1sm1482778a91.5.2026.12.02.16.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 16:48:53 -0800 (PST)
Message-ID: <ac11805c-241a-4740-abcd-86423573e518@gmail.com>
Date: Thu, 3 Dec 2026 08:48:48 +0800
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
Subject: Re: [PATCH RESEND v12 2/3] i2c: ma35d1: Add Nuvoton MA35D1 I2C driver
 support
To: Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Andrew Jeffery <andrew@codeconstruct.com.au>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
 <20261130032346.1720769-3-zychennvt@gmail.com>
 <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Language: en-US
From: zychen <zychennvt@gmail.com>
In-Reply-To: <axAxYeQGI5HEZ-yi@zenone.zhora.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Andi Shyti 於 2026/12/2 下午 11:09 寫道:
> Hi Zi-Yu,
> 
> ...
> 
>> +	if (!device_property_read_u32(dev, "clock-frequency", &val)) {
>> +		if (val != 0 && val <= MEGA)
>> +			busfreq = val;
>> +	}
>> +	/* Calculate divider based on the current peripheral clock rate */
>> +	clkdiv = DIV_ROUND_CLOSEST(clk_get_rate(i2c->clk), busfreq * 4) - 1;
> 
> I would use DIV_ROUND_UP() here: rounding the divisor to the
> nearest integer can make SCL exceed the requested bus frequency.
> 
> Andi
> 
Agreed. DIV_ROUND_UP() is more appropriate here.

Thanks,
Zi-Yu

>> +	if (clkdiv < 0 || clkdiv > 0x3ff)
>> +		return dev_err_probe(dev, -EINVAL, "invalid clkdiv value: %d\n",
>> +				     clkdiv);

