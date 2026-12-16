Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430330;
	b=fZcOKMJVmKdBbu3u0zV0j9fweVkTKFvCjHbSpLRIr4iaTHOl9kHsI6MpLDIq49RFJegj
	 yJ++66z8uO2qNAkU3BG9BtRWdd91wIBq4etSdOOHIcnKVGQXOGHxXXIHaGK63w+89NB6J
	 fiTVqqZCguvS5Es5++Cq2YldhW4qJ/zb37cAOsTsJ5bAj5vts3uydlUCVoiEIhaIbwpSe
	 Td6MW3X9ZqCtYwjrpN1OaWC4rWdXiWDhNE2njOtlSRrykEa82PK6ek5FSjA1me2S9t11g
	 JPD1NqTbDQPyetMowFJfmTJGH5zz3X6Pe2ldacO99FNCUXtw3rWBev3nQ5Z23qz7tJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
	b=IPVmsD3QERNepOwehkGe+DfxRlg5lYT9SUJ449G6Smp2BHmlPgbtQ7Tw/Kf5VNhOzHce
	 uN5uH3xZVtBa4+6qIxMek9TFBwT6bCqVhMKIckmB1PCuw1ImjyhFvDgNZOzX09vM1L7OR
	 uvnhuTUF88PqKxj7mGhZWMRDP5NxkAkUWUjF/weqsP7LaOCIr0p/EzKZG73i/wN3tXarL
	 zTGzEgTXrtHAyToWTFIt3hd5lDTo1fn/RcYzlzMrW0eqyY4c7vIITP5CXnr1LcafxY/wH
	 C2PROnfgxtc61UpGnpPsFolKjEmEg0KJBNSJ7HouFuP1Ikt2Vno+AtJFpPuIKi3h0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hs8xfuu3;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F92606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F92606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hs8xfuu3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so1261235f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797430328; x=1798035128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=hs8xfuu3raw59fRx4VRf+igajSPIm/P/DsTPzMzG7Mhw3V/7jUVSN4id0e1VYqIrsg
         KxJnPotJMuXrGm84p2PCIOv1dRi4Zwt90eCrEJ/prsrMfm3nVRsKVqmnH/Zq0Tz6IfAV
         7cAZC08+BGf7p/rQnSVhfhlvYpPHoQKwQwX8LhloMocJBp3Z1Ba3arxPwXD6fi2hMsU2
         s7qlT30wcLYEpPn4oAP5uY8QPkyQovb1lsBw+OZHyWlRewKaopwrocoUVOSJ9nyrd2nb
         Q6wDZUfsiRSdiZDLS99oe1ZpdnO77ApDfcgVw6MvdcMj+xV8IsROEIl91VHgQV2+o7f4
         Ghww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430328; x=1798035128;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8yCYypPdSSet1p8gxXHw+zUpIjm13sTe3wyxAR0ew=;
        b=wAVvkXUQgjVFs3t2PSMkseBtJVlMk9uPBT6ZBuU9sPtbHLvbRWNrFtbGE/76V8ZgMk
         YBeKqtIvyZTxNYoIEgVaz1Nt2NuobQ2iH4Eis6ur6wc/vy6ozRVcQTvWZoOCjh8nJUYv
         xliug2/OH0ROTcDQ/QFkMAJBy+8K0cSiSPPyS1xuq1URPBYCldXhQeygf3qnuTVizoNS
         xW6X/KCAWBXpR0fRuT2a737j4GpEmu4MPJB2xFIRuFdkiMCm05gPgoTlV2rr6Se5BS+9
         fCtPlXSvOJU217QByy00fRH5jWq2uf6jLFeGMKWMb6yXWVz+yAmJZ101MjNAYvQUyxs+
         rusw==
X-Forwarded-Encrypted: i=1; AL+hErEmTza+cvnozHDQ3eQV6sb8N2SQaAhoO53/EmxpQt1S4sKvGK8YeWDgLzos3yvYEpcGGscRUsWrwJUR@vger.kernel.org
X-Gm-Message-State: AB4q+uEk1e7ZOlBDIbapJkFn7/iwZzcUUI0zQfQUOmjAl0c4yrNDkR1x
	9mv2l9nl/YotXDLny/oLKEn45aqBQefcYK/+c9+pKNYsXwoBeKdQyvdNauf1pSypoMw=
X-Gm-Gg: AZFdTZd9Eh1pXYNeCMyfjn0CvN0uhzzoh8ZozOYeofHGHM49lCum209hSjTnquLJofw
	3qZ5C1r1A+hLXNRhvuFQQowC3H3Xfo+g7EkgmUPrA3YrJ+GTmq+taeedZpJBJ30h+KESuH5t7hw
	sOlUkcSULEoJ4Wb/dfDUx06wCPNG6XX9VyT8i+sbSusLlyGrYQEVIoKBZP/CxzIY10k3/65Pwvn
	jjrVnBCqZBOzRRcHOVMcHzkn4YQl4d+2yrDvlBloq+b5uvICjkIWu0YwPrnLvm5m/duye937shE
	OTG8am8j7emVH+sHUWWulWAOgsvVmnO7GOIHiKZDnEaApTik1kquV0DMG0Zqho+Ze58MAdyyQwM
	Qrjzx34mBqd0LYM5XyttdvVMUnZkqVH7P2bxQ5GaRk011uNKZ2ieL3vnBqYRoCZYFNy4pDsg8gB
	WZRlq7XlQDUrWSpZw97rTCt28UkxMNaxUAPzX83TT0liFExP+Sy0D8ffSFFU0pdDNKoX4v7C6k9
	QTNtMwHtYgA1vm3B+ojKnQLqOZbkhYADTUYdzGXvCnPjh6qs48CSK7obj2ryBFrzS4sRWIOfAtE
	20eslGiMc6cr9Kc9BVxNehUdvNRDEdTNe6Jn9yJJuyg6Jh6m4sIiVZ/3EizHLulKYDFRPKmnkQ=
	=
X-Received: by 2002:a05:6000:220a:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4eb65e7b678mr1048156f8f.44.1797430328585;
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Received: from [192.168.3.100] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm6143076f8f.8.2026.12.16.06.12.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:12:08 -0800 (PST)
Message-ID: <57d9c35a-bad8-4943-9aba-54d9a2eed65b@baylibre.com>
Date: Wed, 16 Dec 2026 15:12:07 +0100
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
Subject: Re: [PATCH v6 0/7] ASoC: meson: gx: add base support for I2S audio
 input
Content-Language: en-US
To: Mark Brown <broonie@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
 <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
From: Valerio Setti <vsetti@baylibre.com>
In-Reply-To: <c18f254a-cdcb-4a1f-867c-0130a2003e70@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 1:03 PM, Mark Brown wrote:
> On Wed, Dec 16, 2026 at 12:16:18PM +0100, Valerio Setti wrote:
>> This series is the 2nd part of the initial RFC [1] proposed to add audio
>> input support to the Meson GX SoCs. After the AIU reshaping series [2] that
>> has recently been merged, this one adds the audio input path itself.
> 
> This doesn't apply against current code, please check and resend.

Oh, I'm really sorry, I didn't noticed that you already applied the 
series to 'for-7.5' branch.
I will update the series and just send the difference.
Thanks for the notification.

-- 
Valerio

