Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209400;
	b=Gu8d39h5QzgNlS491eyMXxobbh0Ar5EFjrms//YCeXTErGfgLjtAiYRdDrqwFOTa6Uq+
	 E4RL2+9pN3u8eOMaBhSHs+/FnnabMEv28pqelEDMX0foCzMde4npWECd9c6csBdVNEjfp
	 UGEjq0fttgYAG+h5mtCRb3TjHpGdx26og+2mm6Mg4ZOwwcq0CaCVkI3Fzu49RjrYwHFC9
	 ecTj+zAwG0yrark5Lzx8L3r5iPHSZJLq3Yi0XmAQzr+i77jFCEx88xFaKHGP25xh8P3sO
	 hyjSGqHamUY4Y2QXp3J6LZEpDPzms8njJVBDMFCFbmyMNKUCTY8IdnV3gyI1t4vHylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
	b=D/w68HGRcBqH2LGOfbSKnks3Rs732nLgYWFXTMLu08UU9AKB77kS/aSj1BPrTG3zbOP4
	 IEeEcyRNdHZUVdLfx15qSLMvg1HHKNbwIcSgIFDRFfKuliDu45l50CbE7AkIp2Mwh/t6d
	 XFek77L3z1JEzq8pVs/se0LG+R1RIS9C1fys8viY52t19zA6+epYDgdXc59Z5B0Wdms8N
	 6wFX8LeaIGNLmi64Etj34z2sopOl2F3qWy0tJ+xVqmEYfdeij6Ls5f4GMLh+bm+9WSLMG
	 YMTOfzX63gRZE1BPAnk0hNAfp2IX00JtPljmvfh/Cwi8296KrTqodzABv9g272xhlNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YL2enJrw;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADBB606A691
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 11:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADBB606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YL2enJrw
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so134966395e9.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 03:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209398; x=1796814198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
        b=YL2enJrw3M3Jq3CTQhBs7bmZamt8c8L9m7qNKFLnVMG/r9ALxB0ZMWF/PwFzZwdTB8
         pynigAWm5EmvnwlWHu7+IgWUrsqO6X3kgaDuDR3ml9w4U2g8Y6ZXGtdr1pUpkfgjRhFc
         nfJFqrcC7s7xvNnwLFCAuej0/jdD/Mo4n0UqhnXOjpQTOCyJKFqqjqs8jYHBAq0OoJtj
         7PUQ92zqqTRhC+0iYP6t/e+RmU7ZZguvczKJ065Hvd1i1OsFMppoa1hd5be/9HjAa9cR
         h+7Y+odv+49i0Mx2VMer9GkX2LBdh4E8NjRj/vwOXbepVU0M7SSvajzhsqNXS5xdIrX0
         z7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209398; x=1796814198;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
        b=2ZDomi+Obk/5WBK8yA7lt6+WBXtEtbRzOtc4Y77XYYvAEPeh2OMdWzLJm98WZ0e2ML
         4955uREpv5DqcG34DzkMD4R/Dct+k95FKsLNOJYiFk39oAY0ZY0ZEw+jANVaEAgmRuk/
         AHqYYK4gPYg/9EWi6X9Rzb1Jip+ur0RRfQJLFoE4oodnXuYrhtOLURiOrAv4J1HEEv0H
         gDDNGQTXtfXvC/PJNUEHpYow3F6jyv8TU4QJgbtZvf3FrCVnYqLkbUGJ/Nk05Iw+H6TO
         Ne5/HbrhLcxcvMhirFNZq4HkbZtm/nXT3rbE6WtO4gXBnpaTRWuJKSyCTXNr1n5fhk9U
         dNfA==
X-Forwarded-Encrypted: i=1; AL+hErHCLUzqp4Wf0qKj2t2vojvVQbTI0hjCUNR6MDZb1UjmcBX7wpxKf6bzPt1R3E3OKtRZ4kzkezam4IoT@vger.kernel.org
X-Gm-Message-State: APuU4Z/nj1majRAWE6QW4o2+pd9zURwCu5I8/+F0M1ihSA6ExF35Z2+M
	DazHbyUkZ+5ypMlGeIZok4FD/ENfUV8PQjuDWLoyX0nIs2UfJiPlU7ACquh8nO47poc=
X-Gm-Gg: AZFdTZf7jb9rwsgFCG/4PfDGUpvvhitI6Aga2OlTqDoQBI4qWByPFaD8auunDQb1nbh
	F0gV7DuPrRisMI4rk+CY19OD/pBAei5Pnl0p+g+X8/T/fAjpqKoiD45akWlmWrerGzY61vCRVyf
	DebjrYbTD1JHRv3oZQ/fPS1aqPmZcOeNtkey3/eGNOPZBptRXHcKNLMULJRTMFx8XbN2Mu9PB2W
	9hmgTKPDsRArw75twj+023X/EZ0ue6ZGaFEiIExkIe9zRAChCRZQ1/1i2j7z/k3GjR9NSHK5xJH
	y6wtLNVWS7MDKSwgC6xKeUhlGwdsko3nGxyyxY3hf1r1pdnLpooGfmmz5ICRUwxLHEB6+aly0XW
	gG4z9RX6FX85XqUkgSO6M4dESRHqByFu2U0jO55Di7ggiA8Eun2PvoOlCGaRvibv7rOkioOXXhi
	Gx9RWUMoH+j9Uo0vDXwnL2ZJSwg9jXP5NPYvIfYIthrT/xVl8lhvyekIxSPFK5sg+hMUFL0z1z9
	VewwpIFO/NYgtyADiB79kFLvPq2Xk09eVEpbktZwHGTvDgjGMIgQ/uLUwp5xN3Q+KfL4SqmW7bo
	1f38/r1ftNWto+9G1g9XHFx0pXL4EwYaT1PE+p3ZTcrgydMomzY7/BskRRm8YbIZav+VS+HXI3Q
	2BmwZvA==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr303884845e9.35.1796209397736;
        Wed, 02 Dec 2026 03:03:17 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:1397:4c5f:e4a1:9cb6? ([2a0a:ef40:ee3:3401:1397:4c5f:e4a1:9cb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm774948435e9.1.2026.12.02.03.03.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:03:17 -0800 (PST)
Message-ID: <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
Date: Wed, 2 Dec 2026 11:03:16 +0000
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
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
To: "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>,
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Roger Quadros <rogerq@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 linux-omap@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
 <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
 <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/12/2026 01:16, Kevin Hilman (TI) wrote:
> Ettore Chimenti <ettore.chimenti@linaro.org> writes:
> 
>> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>>
>> The SD card lines use external pullups and so the internal pullups need
>> to be disabled so that they do not cause contention on the lines.
>> This bug was revealed by correcting the effective bit mask of
>> the pinctrl device. Use the correct macro for DM8168.
>>
>> Also fix typo in comment SD_DAT2->SD_DAT3.
>>
>> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")
> 
> This commit id doesn't exist upstream; it was probably from a local
> tree. The commit with this title is:
> 
>    158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")
> 
> which was merged for v7.1. I've applied the series with the Fixes: tag
> updated to point there. Could you confirm that's the commit you meant?
> 
> Kevin

Yes, that is correct. My apologies, I must have taken the the hash from 
my working tree.

Andrew
