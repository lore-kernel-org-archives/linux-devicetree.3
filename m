Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352178;
	b=pqCauzIsG+aT+bhVdHd82J15ZfdGWzwkbptVAZ6bJnauvk84L5Nt3KVVie8nK8FtHCW2
	 NMAM67UwTZair2jNmGJmG6SG9ARTtYUnRfhIg1SwqElC9soQfdYb2uz32M8UK7OH+QzCI
	 lMO2HBin4fi1lmp5fEu09Wla33N4QSMwhT2LM6h/rlPXN4GZHFHAky3bTdS+FUfPaDom4
	 u9c67z6FO1unTzCyC10wDDmTivrlJ2c/qbS69R0cOHhCRyymkUEnwdRZEwSp1cuLBM8gk
	 oAOYXVleZvG3OS/Uc4NrykrXQ8zsiAFvqKKGywp3EGs/NoDcLglZ5bYHplFRI/6OOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
	b=UyA3Rjxw+lV56Bq+AeqDVxyVlwFnuON2Thib1UZbIOeqJ88FR3Ezsm9ufwke85W4e5nq
	 ymEYVfoIky0cDWf2NSXBEoqHfw9gSnQMMrbK8zgtBdHtb1Sj4nps7wUSZdJH8o/yRRwND
	 Zx3X3+kBiUxrQTgfpjZwaE1xxd+7aBItZG/BvnCLMVzzPuK27fgCwYxlvc/ZBnNLrO2xg
	 MUZh1o5Ogcfg8/HzaUidCNJN0jmSPdEfknXi3sT8+neoomrc45JIt8HIMDkf/WXYMi52E
	 K5JuEUV9YmzPI4iWvMChnUS+3TmDz+fH97T0y+dZ40R36d1gityxkSHMY1JGwxSv1xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=InxJpo5f;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5A9606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 02:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=InxJpo5f
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4d7034a99a9so348431b6e.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 18:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796352176; x=1796956976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
        b=InxJpo5fwVxii7o3CMw2WlXU72spCyo4mnm1DG0kB+/uCLTjZuXyLSp46ABFg6HTJM
         8iTP3TF8L4pZQYhCxZMQNSvKc+AHR+fxHjFLtcS4z67RPYCKFbf79Amthi1x8koVCBkv
         3tTfX6JiTNkkKyZ5q/z9cHy/D6mtMWfUGdojJL4uTmpS6PWCHVgyB/BrK86wse8BgzyQ
         rcviCc7oiRSTjbws0GYnSQNNhPYEBCdHZ5DD9JxbJLUDPNRVFSV2QkhEn7NpemWf6Y3r
         dd4sOg9Wg3w5ipNJp/RZ0bo5zM0c06C5473KUdmFmnHE3cAIG5+raT0aRNpxHhumvCcd
         necA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796352176; x=1796956976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnPuS4v45rtiXNsonuP97G/1UlnPTFvNgGvgsyUSlHc=;
        b=xrFQ3hZHBrP17pZnkIzalBBi86zWdA7QCKEfln31FCUI1l9uRxPWgZnwHg5wBxeCU6
         fZOuJgMPPVyQQUBk5XscXxBmnYr75QgevX9i7A0iMPYCFNgMmP1X0uR2AIdTnaLHXUDh
         VZB1z9v56XKZytsGxKLKfrWh26loqSSEvSbV80eB0UFRbsGqCPVocIIg1aY9ZunK6g0u
         ZkeEFzyoagQexmYIbIC8TXxV4P6uRO9VfsJURDA4nxvt5b5rWa0mpPSGjf+7QTZlcJ8y
         5YOnHaQ9ErTgxABa+m7gYLSVZToPREYayKHFfudZuB262u2naNRZtt9WrQhZi7T6T5UO
         NDUw==
X-Forwarded-Encrypted: i=1; AL+hErGeSOs5uqR+UhWKF/1mkN30wEKvcsQmzVNJ4hygJ2s99p/bj0fZw4SGatX98Ewu+4YwWkuQcHHD19S7@vger.kernel.org
X-Gm-Message-State: APuU4Z+VP59Al4O54YbCbvaWKAzyrswsxLMDyNmOv8CxUvUBP/FL5AT/
	k8yD5Cz9W8ALbGSm8PnFGWDzzvbsTWvrjrLkANrRpdg/iHJL42wcmkMV4cbPaPgnyfI=
X-Gm-Gg: AZFdTZeQw6nbe+NFEZGqsrnTRAD9YQjU0gdtvo1xXhiwWO7IKPL94MY5AvVUkrXXSKc
	ojnr9e6K1tVIaqQ/LYQOZQKY4dJ4fKzNEsG+1i1MdWVhy+VKralGtr6R7cEY+7UqJQ4682VD//x
	ZWuP+ooMtozURK6tDM8bCAaP0qn1GDBHWXKNAbcr4oC32uKoXZNUhEuQPMdHYKlTJs28TnEe+AT
	JlTOx9cB26phU3cdkdMnrC2pX+psLjbL6P/tb7+pDq6/Lp+XEKApcE3FZSZMr/72NTGaTct4tN+
	LETuf1StrRYAWoC+BS2jMayDNYcPGO9uLNmwY/p/UJz6XcdKjrL4f2z5nKWKqMbtbAqAhXjsO/2
	c70/bI1sPDgrxoXfsHZeiy+fDHHYtnvd89RLS49vvPQLZzw2lX4d4ProBBIAlTL96lWe43Vm2Z6
	EK11Cstz/h93zLGRmn2ymyY/DWYjf9ehhpHfRPeePDegqJEVNCvt6u0sGE/BhfkJt35z8i2UVBr
	HTbKDjED3CF+/fX16fvdeV1Ddv4ohEPnL8nqcdGWGf1vpLcCdBHeo6PzmB1meum4XiOs76tKPDK
	tU57eElzn8A8kOAQjNLSt3jwux6CLO0=
X-Received: by 2002:a05:6808:3199:b0:53b:87e5:8c9a with SMTP id 5614622812f47-57f2075368amr700823b6e.17.1796352176595;
        Thu, 03 Dec 2026 18:42:56 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6a74e8sm572711b6e.7.2026.12.03.18.42.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 18:42:56 -0800 (PST)
Message-ID: <00279b9d-8e3b-41c2-a1b7-7a73bd7b3092@riscstar.com>
Date: Thu, 3 Dec 2026 20:42:55 -0600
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
Subject: Re: [PATCH v5 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org
References: <20261203200948.1595470-1-elder@riscstar.com>
 <20261203200948.1595470-2-elder@riscstar.com>
 <sashiko-outbox-248615@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-248615@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 2:18 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: clock: stale critical clock claim in
>    toshiba,tc9564-clock.yaml
> --
> 
> commit 4d0e4fae8599dbb4b32f9fb34cb179cf3508509a
> Author: Alex Elder <elder@kernel.org>
> 
> dt-bindings: toshiba: introduce toshiba,tc9564-clock.yaml
> 
> This commit adds the Device Tree binding schema, clock and reset ID
> headers, and MAINTAINERS entries for the Toshiba TC9564 clock and reset
> controller.
> 
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 0000000000000..2217eaea05e21
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
> 
> [ ... ]
> 
>> +  The clock controller exposes a set of simple gated clocks, which are
>> +  controlled by two registers.  Each is derived from one of the internal
>> +  fixed-rate clocks.  A total of 21 gated clocks are implemented within
>> +  the chip, but support for enabling and disabling only a subset of them
>> +  is provided at this time.  Two clocks (I2C and PCIE) are marked critical
>> +  to make it clear that they should never be disabled.
> 
> [Severity: Low]
> Should this last sentence about the I2C and PCIE clocks be removed or
> reworded?  After the v5 update, neither this schema nor
> include/dt-bindings/clock/toshiba,tc9564.h marks TC9564_CLK_I2C or
> TC9564_CLK_PCIE that way anymore, leaving the description stale.

Yes, this sentence should have been removed when the comments
in the header file about these clocks being "critical" was
removed.  Easy fix.

					-Alex



