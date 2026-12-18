Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632076;
	b=lszihRA0gbwS8252kQytuuMsrQUfR9f/n6xv4qPMhjrnfkBKSll9UynVtLi9YpZXDfc2
	 FyiTZzwBi2qZe5TduhwraDBkSN1P2kIXufws0UdW83DM6rAt9ooevivh0dIKMdakM6jp/
	 n09PGrmNJhqjMT1Jx3Xk37XdUW+w9I3Mu/v0sSuimNtg+Ad9FOR7AIYMtMs9hrIrPOwpE
	 nPjYtnzMtPbNmEQxFJZshbQIonT8SnuDW6pVVGDyFGcBYDr4Jvs53iVmAjGrqchxeZ4Cu
	 GcCtXmo3Bud2U3C5blOpSvQwwlVQOyv7PDZ9SUd29N08LSHsotWJIfD8Rg0HFXKMMOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RZljaUvF9BafROLunoK/0IcpTiwIEeRQUBI43o78vck=;
	b=4gp4OoRwTOb8bcxgcOgAK0c+M/ClIsHj2YfKXYZyRh9Ufsd8qvgt0FKVceEWNGUtq2yd
	 e86Gr8Hf/pXNTAfhWyMUSNjhXf6zJxFvvjN2xLEXl0ThTNqlCDto3twNSbaJk+ucFydUL
	 mXl4Y+bhv6BSNxA++/Z+9NCHBCNyIQRhvkrW6FAUVTZ/VJzHUo79shjoY/nmuJQVw0s5v
	 dcyYgQFw3ei7bUohadVasYr7cBw7GZuJS1WDS1NHUIY/U2fyIoUTiQULgDNF7MY5VWrES
	 SpQeMv9ZwgV68FvdpmNYiz5eNVl6yEFtrZe6eXNDBMrkCuAwFptIs+0BC37+p4vjyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=y2dovKgT;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695D2606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695D2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=y2dovKgT
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71c590bc244so1472335eaf.3
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797632075; x=1798236875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RZljaUvF9BafROLunoK/0IcpTiwIEeRQUBI43o78vck=;
        b=y2dovKgTwrnwvE4f6RURlHoaC5B/+5L2u0WZB1qhGjSVZe09IgmqNheya+tTLnqdtq
         XlZL45uAAOlnJPJwyhKjrdCCELzPq/l0D/ugChMhaMu09AqiEWeXRF+DNPExo6gHBVtX
         W+3kGDA8V41Jpt6Ly602PCDMpZ/rk9XZgUUpCdTBDWf2lHnykgOgGA3qykm4cNlRTZFu
         HAvNFz49hHhVzkIQrAXOHT5kjbhiT5RqJPdEgj91hrVmrQquSf46E5C5kygOGzEzigz9
         6+Z4fKC/iulmtHRrOYGOixU34Q+VJstVH91+4qvIXdLq1gg3c4mttKQ8Y6uWpADxmRTe
         SAxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632075; x=1798236875;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RZljaUvF9BafROLunoK/0IcpTiwIEeRQUBI43o78vck=;
        b=TYlGuTsJTg61MRc6lyG8eaT9uMbDKZGRqcA7EVJN66r3GTmjMzSSD4egF/oTBIIUED
         Li3NeSyffS3cjgHzm8kR2nN3Ptx8F1Ccmg2y5KjpMoNVICUMf0CVV/qIIiotC0WoeZgC
         zQ2vhjh0KkvAkuJI+oXrspuMZY91yqhJrTW1nNZN6WIB84QzJhnloECuZNl5DO34ZBGm
         RGWK9dtvKh0D1BQsHVi/cv47CILiO+kFe5483QIsOchs3uKHj2BaGGeRZlRj3f8JDJF+
         czwWKo0f9uNDSRQHwsiLFvZwElW9ukDNJs+H7HzLcjE6t1vL/gWgG/XfawfW9iWS2qSz
         d3iw==
X-Gm-Message-State: AB4q+uEqpCy2FNEA7kIvXlon698NGZp5EPj8UshN88P80QaJl/DTO1tB
	wF0vLJPtlJyQi0eli5g3nOskLLP/cmNV4CJ4ccWJhIVu+75NvlV0iWXbd9OpXG9+q40=
X-Gm-Gg: AZFdTZcytRqjmT5xWWXlffbPXsxKM7UyYU63+K5O+5MR1bLGliMM80T+PM0SRMcor34
	En7orXsO8hfHRjVQ7NRK6DUkgfsw6ZRxXb3ElMVWlKuROLlHYqF1nKM5sS3aj19Ew0TFXtZ6VWL
	jtYsrmVMyUhI4VW33k16CMXl/GYqan8AZfF6jy7CzrA0PYKe3ugH+KEzZz7ID2kYZtaWIJaqJX9
	mz4WK/uRNukL2J2btkNK7GjmVOoL97ux+d2KxFvirmWKnY6ypKUjnv/SQ9f2+2/ElX2TeFF2zdX
	bq9qYoFOqHWI4UrxUJAKmoZovmsm9vdSulMptq51kl0EvTJgLWvMmAD/YB0XFT6p8v1Hyh+V9s8
	QDBJNiVFNOZbdSjkxPK3ee3K7glS6gptKI1//t1ysksQkvZbZPR9dATuPxrhP8LHg+rRSBAQmTF
	AfqiRBvJFmJokOl268K8oDQXtTxtbXj7OtAZygWH29Sm5IC4gLUnPyvJe0+NwjmZO2W9+Qskpa9
	cbWQXci041VNg/uDs2HhXuI1j+A4VRVxeQ/MnQkgczLJTlkFhbIKh/Nx+OobArJ+Clw5HReW8kX
	+zokPgpPMuBpfpgmO8ezaEu3Z16XNIiq+c/tgkwiUvxqprQfacAwKQ==
X-Received: by 2002:a05:6820:f145:b0:71c:86cd:d813 with SMTP id 006d021491bc7-725cd03d3a0mr4162107eaf.13.1797632075305;
        Fri, 18 Dec 2026 14:14:35 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-7214e2407d5sm8424874eaf.13.2026.12.18.14.14.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 14:14:34 -0800 (PST)
Message-ID: <ab35eff2-cdb7-4dee-ad2b-953fb52735a3@riscstar.com>
Date: Fri, 18 Dec 2026 16:14:34 -0600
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
Subject: Re: [PATCH net-next 5/5] net: stmmac: support the TC9564 SoC
From: Alex Elder <elder@riscstar.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-6-elder@riscstar.com>
 <sashiko-outbox-178430@kernel.org>
 <f64d23ae-22b9-4e5b-adab-ccdaef7946e9@riscstar.com>
Content-Language: en-US
In-Reply-To: <f64d23ae-22b9-4e5b-adab-ccdaef7946e9@riscstar.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 8:53 PM, Alex Elder wrote:
>> [Severity: Medium]
>> Does calling tc9564_mac_disable() unconditionally in 
>> tc9564_dwmac_suspend()
>> break Wake-on-LAN?
> 
> This is a good point.  I haven't personally tested WoL, so I don't
> know the answer, but I also don't know what specifically must be
> kept enabled for it to work.
> 
>> In tc9564_probe_config_dt(), plat->pmt is set to true. When Wake-on- 
>> LAN is
>> enabled via ethtool and the system suspends, stmmac_suspend() programs 
>> the
>> XGMAC receiver and PMT wakeup registers via stmmac_pmt() and keeps the 
>> link
>> active via phylink_suspend(priv->phylink, true), before calling
>> priv->plat->suspend().
>>
>> Because tc9564_dwmac_suspend() unconditionally calls 
>> tc9564_mac_disable(),
>> all three resets (RESET_ID_MAC, RESET_ID_XPCS, RESET_ID_PMA) are asserted
>> and all clocks are disabled without checking device_may_wakeup(dev), 
>> which
>> clears the programmed PMT state and shuts down the receive path.
> 
> I will investigate this further, and will find out what is required
> for Wake on LAN to work.  For version 2 of this series, I will either
> *not* set the "pmt" flag (for now), or will ensure that Wake-on-LAN
> is working correctly (which might imply adjusting what happens to
> clocks and resets on suspend).

I spent some time looking into this today.  Briefly, I have
not been successful waking up the system using a Magic Packet,
and I still have no answer to whether asserting these resets
or disabling these clocks has anything to do with it.

On this platform, the Ethernet PHY can provide Wake-on-LAN
support, and that is where we intend to implement this.

For that reason, we will *not* set "pmt" platform data flag,
and will set the STMMAC_FLAG_USE_PHY_WOL bit in the platform
data flags field.

We intend to support wake-on-LAN on this platform (soon), but
for right now we will defer adding that support.

					-Alex
