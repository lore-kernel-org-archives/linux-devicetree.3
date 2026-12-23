Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025039;
	b=A28t9xR0z7G11uBCEnJpCvo5bfsuPGGT8JNeAm710kpGwdJKCiMiTyMS8RefwX/tZKit
	 3h0ttTvEWuX5B4+6DT0G5MT8jz1WNg/2oF34gtsHxtdXwspHtqiS/2zKBj2U4hHlkFmQZ
	 PylIZN9J2SHgXT5SCyXFtS1hmqr7SJ3wh1uDg65eCMd2Pl6sabsn0RctelFJg+FN1HfbW
	 Ak70q5Yfn0GV6AQfq2CCmFywq6xwEX8htotpLej5ZgVbPYG7q8VpT8MZhCRKo/PrUTspe
	 XTxXoKVYZe6i1zZdoiZOQ9TX4f8yBR2omcuk/dSWGmZlGd0IGkehbhNBQ7uEP59h0qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
	b=aHhaXbhBHmloADOZapqMaPuq3JaZXF59IqwXhMjCVtP4da8iV17tB5ElEzejj87rQyQ2
	 bQhN/y02lfACm4M1rRZqRJmG/YofSX8UBTK4Em0EoQ4TOlwZzVTwnzBh7jjiOntY2b2la
	 sNcoxYRv136d5sIiE7Ow056xY4UcJp9lilaR2efEkTCR9WgUKEoZORiVrSw18Y6d9JGQz
	 ZTqXarbpMZSsyn0dwM2ttyQfc7S+ixC69BQgfiZldRRsWBb6JeDy5rhrGWi7oyRLWhTgl
	 GkI6t2cwgauMTZ+9QsGpCr5ia/X8wcW0LZe8I3qsDMmFt1nQy/lSdwbGcjV0CKl5NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C53606A68C
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 11:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C53606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NfPugMZu
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so13874165e9.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 03:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798025037; x=1798629837; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=NfPugMZujkD/dlSsJcDRz1awVsW2gTMSRvxF3boRcoYQPxp41nANC/ySCruhmi9+bM
         zPVh/loMPN5WWvXclmyHHZQEZzaQpSCxe/6CYGwv1d6XczE++ke80HCor9ARozwspL/P
         RzkA5lTkKoRoqKRbYaa3pluuvubHU283Ot0HOjh3NHuFXjPvUXk9MFLOK3xKAoyEALTr
         B5Zkw+L1SJYTUDh5YW/WmdoMBHIhbNPj2I0M816TU3P+IOdrsBedPqxH0yN7YFBmyx+1
         3uqnAC9R7reRF9XrVuOlaNpXOQNAb4iaWBOCBsQchvqi5lIkFW6y/5uLZVQ/XZFVxmxs
         xQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025037; x=1798629837;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwVjEJHDHuzaW8pHNI76FeTBSoxl5vqR56TwzOH6WgE=;
        b=eLt0b8QF1MSjQATX8s2B27vB4Ke0TCOO6lTH4phrVKY2hryreOqSKAy1ZwgXcPxjAO
         Dcn7Tpog2LNMxBP1olQRtzSi1QArn5YkwsvPLqwd6WK43CEhKMgIgqqYHmSMevipx8AJ
         sGoqyLwGknvtE0eHsGj1U4Bo9A1Ex8eE5/2E07LSWlofDRQYWayMGoR8RxlPZtVP5LhF
         J9wfuJJw10LFwG1QIn6ODjOHKfOh+SzH14N3FAb6uJPBXG5G7Pd9hmZckkgXiWe5FYMZ
         K8I+b5Pt9zgVp5z7wOtVbkBzZGBzsN7UVZJAvFfBSCnh1Ml7Y6+y4P+YWJioN+gBK9F5
         USvQ==
X-Forwarded-Encrypted: i=1; AL+hErGpxNXYwmc+bqTnLyHDCDSA8RP3m7/0EsARpEh5MilIFpJUacK0iT9NZR2qd/Rkvg5c1BiVMPLqIj0e@vger.kernel.org
X-Gm-Message-State: AB4q+uF+RC67p3Y2nYF3EvHb6X6gfOPDmUns97Qtwq3f7Yum6rtvAOB5
	zQqTnzftrHVwAF65EUHCFgGkj8Puw/3soLkoOf2likdteUewNyeUWgTXH/bZKT7/898=
X-Gm-Gg: AZFdTZfzDfi5Q8oDoBTFI7dEXiOW4dWvNCNzMIsDRyVoADthpLxW3+12WQjjjpl4mrq
	ptK6TuMScloyZPkSax45PkWCS4AlTHIyHZX3iCKPI6foHFqS/yw+UL/n//WnrysiKeEzY+4uhNw
	gzXA0uyTVjk3IIhvl17Ef+WAPiSp4Dt+lvMrssaRrJlOVJNbR4Bms4/2/DgxHFUYJhrPkSPs4g1
	iWDP64Imapr+38t9Zopeog1aIHo0ln+2i335vZRNAsWxXGApIbbFpl7xrUOwJeEEVwY+FLaHqcD
	/Fq8cY+2kZv/khslhc9mItVCp2txsAFzIIy+oGmlvzNoAg3+uVNqsA1Vg6zWMrly2IbaA/h82Q+
	UJLTL3QMO1DYddHK007O+CyLmzwjq8PNosnHjkU37/LaTYDOMrOecS4nzSpcwYdQHVpwEgjfKgy
	JcSCBYGdpaedxvTgdUKnpck5WBMS69METdDK/K8o3pubUkBeRI55OxaEIgeabytKzE6drOKWTi4
	ykchRmg2IpS0PtI6W9M7AZghyGda1LIkSDAcraxMdIBnrPTAObIwzPxdcJwXxKd+u9OxAEyGDJ+
	mF3/i3B5JWp/QAsih+IloYB3RzGV1J8u+kpsXyTvB2qiCVuXD4NVyPARVIeKzowh
X-Received: by 2002:a05:600c:638f:b0:4bc:ae4:81f3 with SMTP id 5b1f17b1804b1-4bdcf8e76fbmr93841265e9.32.1798025036710;
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Received: from [192.168.0.163] ([51.37.213.121])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d788e9sm242807135e9.5.2026.12.23.03.23.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:23:56 -0800 (PST)
Message-ID: <0be5af49-92ec-4baa-afd0-d152a11fbca5@linaro.org>
Date: Wed, 23 Dec 2026 11:23:55 +0000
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
Subject: Re: [PATCH v2 3/4] media: venus: add MSM8937 resources
To: devopenm@proton.me, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>
References: <20261223-b4-msm8937-venus-v2-0-f29e4eb6e7ec@proton.me>
 <uN3aHCaVpd4EODS4PGJCDwhVYEJw-L3KSkPEv5nB7htLrO1znH2sjPSx8L5URboCP5tgZHy2zYWvIhuJlpJL7g==@protonmail.internalid>
 <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261223-b4-msm8937-venus-v2-3-f29e4eb6e7ec@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 11:13, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim<devopenm@proton.me>
> 
> Add MSM8937 frequency table matching ftbl_vcodec0_clk_src_msm8937 with
> worst-case encoding loads derived as floor(freq / 2316) from downstream
> qcom,profile-enc (cycles-per-mb = 2316), downstream bandwidth tables for
> encode and decode sorted descending with 10-bit columns zeroed (10-bit
> is unsupported on MSM8937), and msm8937_res using HFI_VERSION_3XX, the
> cx OPP power domain, and qcom/venus-3.0/venus.mbn, then register
> qcom,msm8937-venus in venus_dt_match[].
> 
> Signed-off-by: Devon Openheim<devopenm@proton.me>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
