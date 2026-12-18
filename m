Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575709;
	b=GX6AXHhuG9Z1ZOi5y5oVOUMKCiOneuoS2gLp1XRfDspWte+0h8PFqNfWsLylHgScO0Qr
	 z9bEYzBOB33OcH5CTmOBOjhhF5aCyR/Ht9i5RVOJhoLfTE5sLMVLsVySXA9I9RKRHdTQd
	 q4r0aSDLWrQciUbvMjsmQVDIPBPgNCkepB6AIjsaXErZDT0l7xvMwJvu3hT6P60YqAn61
	 qzvVfCFVNBhI31jZz/1grEXujDIaSRwlL1rJJuwQWswedv2k0HPgi2xIb7xUZ/vheTZUc
	 HzPsuRfdR06IJvmQSdWRS5JBMxTmoiTW9AeH/4zq7NWB1vrHI/rLtTwuBS6hzrD2Dxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8O6X6y/YKyW9q3MDJgZdU1F8LnbZOpCUb0WanMnM9yk=;
	b=jL83Z0z2z+jfRFdcirvS8/lJUupzNqoq1eH5LRIgycAUNP0jbimDhLDJYZquFZ3IFHgR
	 RvfDV4e3LriwMROH8ZxqXzFaX1/XEXqoamPwLzBxTZ/A3P6+002/BhDcnYgbU6YXpdCZI
	 RZuSpyYz7MrD9MQ6juTQe8SoN/cikz7ZfL3+j1lSNNsgoBnAbAxBfxCV51BsbZK7HkWsI
	 SSrKa2Y6qvKy8zL7UXqSZReZWPLlLtWw/sz3Uq5lfJGWTiG8OM+T6DerfFvxbpfVT+ydb
	 GSYPcIWYSgnoYnMz30JMbnXEKfY+NP1NoNvtxpdSxUifsvg3wNlhj3PqWHT9+E6rPAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gKaCO/TW";
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BE6606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKaCO/TW
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a3e8548fso1028521e87.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575707; x=1798180507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8O6X6y/YKyW9q3MDJgZdU1F8LnbZOpCUb0WanMnM9yk=;
        b=gKaCO/TWiw4VwOfFdSXUX0s+N0KC0oLfCw/USYXqrVW2QJ5wqz3cEM+uz3iO4Dag1G
         dPCxrdBTP/vR7MNrWzVp2UNprQAXWEkJJ4caUkJXXG1g72q5YUagmK+9jYGb7t5OMoZI
         MKgLVO8qk+C9ZE402YIOQivIuaTfvoIp07Kg09sqcxeT9g9A0Ws6Tu8bSbMIJAKEf2H3
         lj6f4G98jrO5s9ykbKX311xeSTw7jm3obyb1LrIrsD8K3R1zNPxVxFzuk9CtcWQhEG2f
         BpuH19JCOOirZ5QAMf0rRNJTMYHJKKE9U6wqKnlYarXNApjQFV1UG/vOug79f2bUuC+X
         aLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575707; x=1798180507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8O6X6y/YKyW9q3MDJgZdU1F8LnbZOpCUb0WanMnM9yk=;
        b=r2vTeKPgpTYVaGn3BgC1idfVX/0KYHRP6nnuD8NUsPDCMnOIingylsTNikGTwdxLdm
         QxM3CkPfb66Og7XQGPr1dkKzo1FVzg+4aGNwjp4NnG5RiP4LkQxuGVr4NUsRlgmH1TjE
         dcKoAkLGJtEzrbyHU4OnUizEEvpWsTQjOMihJLsO3oUJbYZ+fV9/IjhU9nRa4uyeZQHK
         Rz+80Meyim2ADO2u8/TbgbitFPUJVQCKMjW6Js21pC5ObqjdxJn3eWzUjcOAKjmM+Odg
         aUNi+FW/L2sUF0+NavU58oUkup9Q2D2PiC8DpmU3RSxD8I/LV5rP7nUHtmLdpxtNU31e
         372Q==
X-Forwarded-Encrypted: i=1; AL+hErE7FMQHA0ZJnMMWqK/3X3JzJU9tkeDdk6IVRLEY6RxFRAR9nqywXE4cIFyyOPKpmwr0lecSTe7BQwI6@vger.kernel.org
X-Gm-Message-State: AB4q+uEbUnzHPvt7YzMzJkJuWZhH4ngPxK9W9zmEtR0G/Swr5G0fqQB2
	NVQEPvMMpSvrMnuEt4G1J59lsFu1rK8ENh3Pe3omb2IzR7r0wVnEBbAp
X-Gm-Gg: AZFdTZckzxTcXKcgs2eNyoWtldvDErKC1epsoAuPwy6peREbl5d6YXlBD3rwP8gq5lu
	aZsvZVZ9P/pMtFe11E/m+MpHswqzBYNrHw9bxwqXgyqOElcw47WWMmiRfHGr0ouG3p20uPmauPY
	rjeJMEjlmgHXUm9HCs7RUpQGB/ba6MltnSwlZiDyeScit+zH1mb6vtV/Uuc5EPtuBayc+RcQ0I7
	zaUvo4tKMhG03QLAwfK30BgPDxMlSo/RdGzy0qK3hl8gQbXMI7x7F9ZqOYQkAooi+/1XGxlgOS9
	eQu4iqLQktYmTgP/+tFA3APEL8NhpwxSEhEWwdj7DXC6W9cBbCZtGrQrJrQrncQHh6yspVPJdzb
	S8E4GwLdogN3M9/mOgFhkUQMekX07NCAuYmKoPtpNZd89sbaLf3PbftwBPTTT6q0MgO1VlzIhUH
	ZJut2APHQbCalDfe4+8PygN9lTRFuNxCFDUICqLH9v5o7H98ZGHwRlIgW2PyR7YJaSXIRHpZ486
	CNhjX77U6bB/6OTIUR1OTAsxV7A+h/Wmp4FLeuFSCQDTHsCZxDalsLJo7k0L9FLOVOrv8NH36Ip
	RauVd91w/us4hgAKef2fquTiALhuoOOwJAdobFK5MVwivNBu16AkWHJ/I9PaLZ02iTsQ1XnNTig
	6HBP4xdAAzfuv9mUA/gTUFtWESF5cR0I=
X-Received: by 2002:a05:6512:33d5:b0:5c5:5490:d811 with SMTP id 2adb3069b0e04-5c55ae9a9fcmr1084043e87.37.1797575706720;
        Thu, 17 Dec 2026 22:35:06 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040df08sm2243060e87.62.2026.12.17.22.35.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:35:06 -0800 (PST)
Message-ID: <d50238a2-9b85-4093-97e9-7742059b27df@gmail.com>
Date: Fri, 18 Dec 2026 08:34:55 +0200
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
Subject: Re: [PATCH 1/4] dt-bindings: iio: accel: kionix,kx022a: allow SPI
 properties
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 15:30, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> The description says that the chip can be accessed using SPI, but
> currently properties like spi-max-frequency will fail the check. Add
> support for them.

Great! Thanks for adding this. I actually think this could also have a 
Fixes-tag, since omitting SPI properties feels like a bug.

> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Acked-by: Matti Vaittinen

> ---
>   Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> index f07c70e51c45..2e2b516c9e5f 100644
> --- a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> +++ b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> @@ -50,7 +50,10 @@ required:
>     - reg
>     - interrupts
>   
> -additionalProperties: false
> +allOf:
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +
> +unevaluatedProperties: false
>   
>   examples:
>     - |
> 


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
