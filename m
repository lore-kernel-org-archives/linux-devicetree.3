Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316569;
	b=aNARXqRYreDgLKzWxsaI+VBB7iqfe33BdX+9tLFpnePSI2n5z2LHZnT7JI3SQTPEr/E5
	 CRuIjsgoyn17P4gH0/Y9Yq7Cdgg79fbY3V8OJCaQwV4ppFZYmjwsncpsFDfKGELTxKZtq
	 zftcZtmAtHgV/0uqfwZstAWLaC1D0Yn9Owo9g13gBNk0qZVsLhfJRos0ol7ph2uTdN6XU
	 XbyH8IrRB7q77FDcHfd01dXIF5N83YEUQFCVtael9qcH7fREQPZ9yWlrVDt3U/mCy6b0X
	 tYVWEUlj8lIsXKNID04FjdzGNyRjVgRbB7hBWuS9dMTb/ylWZifL5Sfi9T0fNnoJaKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
	b=OlMGDYqJr6waF5q/AUCQnKqmbh33AoMdrAnBQ5bjvRFriRl9wkIvqoIvHVkIkJZV4rwC
	 QZKBVxG/nvT9JBV5XAANoJ+SUmB0FBZfZK1EI/KHRM8fL3qg9Sy3vjtJgB0CnLqFweF7y
	 obimQGFINoXOodtLksjxla5a5YloTG+NNmeApld5XbdHQOOcuZPBfQ4iOotUpkDRrIzda
	 oghdcidoMPU02PsWftspMfxJQpqC5U+rfcHiMMWage79MNh7rp2jiqRaDVyTIhYTl3NGi
	 nJQOrCiHBXrmH83LlFF122HRp8SePv4zWxhpWSBjgnoUblVHdquReeTlG5Lr+D7P7ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205E3606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 205E3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ILWSQgv9
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491846221ffso43957f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796316567; x=1796921367; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=ILWSQgv9W9At1CfVyB8p4UsiSqCHWbxn77UUYQZttYr6UcggakgsTJQbCVZGVTRLNe
         Hbum4wJYcSC2WWjy8c8Iv8c0ye2puCNckpxlq4t2lLvX8n6eQ+bSSKr8VV0DIheV7AYm
         StbfTlgzdS6w3I2PSlNzmEB8c24NZLk3XLpT5AFkdsTL/Dx0PwSUNjvNtpc8UvLGdBSe
         JJpdg2C2QcfaGW8DWoC4V2GHHp7n3rFlMZhJcah4C+QIPtGEOQBGE2Ir9kV+inAanuXv
         1HHx/ayAwhRMQn0hPFowutXPVhOlUXw8KKJDQH7DHgUdPk4AtfmGHjcSdsQLiqFR/YLG
         3WRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316567; x=1796921367;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vxnwi7gDzc73ztUYEfLH2Bmew426fxxzPeP8NPt9QO0=;
        b=AFllACsYwKvADQqtjeqb0Xip6wrRzLfr02iiPupsgm1IJiOfgkQ7oHkF+hqMPicud7
         SBVAzRSbt2xdlCh1uU2cSAmfBh9mrjnw8rVQ4qLQRrq+EiQkthgRW/6XgiZ4HtR5rLKG
         x7Et7mnMRUDw7HrsSOGpVSw4FTUdkg8rjHwVPiZqKQJQWRmi+AihXJbs4wzxElP/gVd3
         Hdv/ciJ6AooPUZlpyrg+m9MfhuAIdHdc9mT7VQW+4scjwYi9anpxMOUgJYoNDIitofQx
         nAT46gb9JbYLZGNIXsJO3xRl5zkfzTSRJQkPRadPveRXbDmJ3mCROm1HIV4E4+ZdSXYB
         pYcQ==
X-Forwarded-Encrypted: i=1; AL+hErH2K3za6jA9DRM2pZqe95Vmho3Q63vUm3CPHxDSLhbqtG8d1lcaTAWs2jBZN8xcz4cG9gXrw9EBO2i7@vger.kernel.org
X-Gm-Message-State: APuU4Z8OMUYek0dtQFImYNQH+PPVpCwxzaTZjg4c9dY4zadycYi93Y/j
	riuCJ05KLGW3f0d+dawFsC/ClB6y7Dw/zW+0LNyxB0kFlwsi2GDkQFqiodGKVtpzEUE=
X-Gm-Gg: AZFdTZdhjfhcpj3tMQ6DlaYE3iRONHggD0pIFySH5+H7eDKaSZKt11FFqYCSJDsrMWe
	4NH65CsQZWtxFA3OqZD5IzgJ+aKTv2KI9GFge8krSDvP4Qw0m3bO7XTJOuM6YZpctDeuLZp/W6D
	cKvkzyqJk5cB4PZsIMMftgKbMX9y/abx4iWOEbXaVBHIUUTBVnF2TXW5BxkVb66QAm9z6Fu7FEP
	/aLjnpmrlInTcPIZf0Bp0r2dtdpMbGuEOPDZSfmXVrcflNAbk4FtVmA9Rtj84nKzav3RcHBfjew
	UFLWNBoUEloQlOV09EjhK9JpCTqfsCI4U9f4EVsSu0NuzdHniGP7fmxu0HPID9UE6zahfH6tStI
	+4t3KUSIXj6WfXcziB3/Q9Ho0NYYFtIMHL600q+56da1SATPgAcA4w/h3hRCIn67F6wnQbG772U
	h3tTpRoDv8P88Ro4TM1gcNQrxvd8uf8tsbK/Tz9B6NV9Cyl01wRqlciX0w89Swa05ay7EqZ4H5I
	buMg8qVI/MP0QYmfUc0+r49pGkVFBwkcUcsIHHaVGr5caP8ltsN7GbNkTsRPYmX1U+WuoM17+V4
	rUM6l5LJ3VaZYnnp6K2D5XAfFH/RX+euMLKHynvY
X-Received: by 2002:a5d:5f08:0:b0:4ab:f5b0:a7f9 with SMTP id ffacd0b85a97d-4abf5b0a8fcmr77712220f8f.4.1796316567557;
        Thu, 03 Dec 2026 08:49:27 -0800 (PST)
Received: from [192.168.0.167] ([109.76.79.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm152956f8f.53.2026.12.03.08.49.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:49:26 -0800 (PST)
Message-ID: <05a5ab30-ea60-4bcc-a8db-0a2b2b380a96@linaro.org>
Date: Thu, 3 Dec 2026 16:49:25 +0000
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
Subject: Re: [PATCH v5 2/2] media: qcom: camss: Add Glymur-specific resources
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Jesse Casco <jesse.casco@gmail.com>
References: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
 <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-glymur_camss-v5-2-960a6030ca6b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:21, Nihal Kumar Gupta wrote:
> Glymur has three CSIPHY instances while X1E80100 has four. Reusing the
> X1E80100 CSIPHY resources also exposes CSIPHY2, which is not present on
> Glymur.
> 
> Add Glymur-specific CSIPHY resources for the three available PHYs while
> continuing to reuse the common X1E80100 CAMSS resources.
> 
> Fixes: 09d6c30d3fae ("media: qcom: camss: Add Glymur compatible")
> Tested-by: Jesse Casco <jesse.casco@gmail.com> # Asus Zenbook A16
> Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
