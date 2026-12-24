Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108409;
	b=wUgm1EIzf2GqK/YB+EBLc36rVwRDlc4B10y5TB7L6Hi/u+xqfoWMbJtnYjqzcEpqjwOc
	 oNX0XpLVF97gsF0Bx8nF1LDjwkAdKlhknojVLYCvCV1sYmyf/1LD+drpinIepGM/hJkKE
	 gcDs449uCR550LMctlul31ZZMzGkp4PVVw7iik78smyGmYFWvbUdFk9I8xs5fDnPjcYiJ
	 2pvLJNLUpPhqqeT6IpDJSocr5xJS0u5gy0EhekgP7WOoCv9eruGgRwGajJ6RPW3dhpu/r
	 QVO86wRXXI0/ClbJ9ti1whg00rBceAUfZMbW9qoAt5EyIaN8RTL3ZkXNAjjGC/6+C4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
	b=YW+9gyxfHw4xQtFCd3Xi5jJUpd7TzqpOKP/OHh+P7hmf7AF67gMQHJ8549bUz7RYSKru
	 BxPv3vYIaF1GvBZBqv4Rm7Qsn7hBjkGJreHRxtBl0NHlAmTyGzyj/r8pQxyTQS4UArI6t
	 I2Y4jZNwX9lOClBgcxCQ6uDt87G+VdjhOOCFaXDuzU0pR4s6l1dZQfkOQGvsbIOKi669r
	 oZkPgJ1DYWj3NVVZro1+n/jotb3pLZCL+pE08At+2jwSaZoTzZdyRh6I4c5jEb9iHLb+5
	 b14B6GS52zh+p1yOjR35lSg7Yn+3vRIhlRbIvPHTIxUK+NbTuU4JCXrP/+WM1vtS5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E4A606A337
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 10:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E4A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iq2HaFj5
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1122484f8f.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 02:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798108407; x=1798713207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=iq2HaFj5MfoPbcVllI8bqV6jgdQM9af0NuYk8t1pLDMynY+g19JMnr8DOfc17gOk5r
         d3JS7LHnuprvJBPfms/012M2Zlr8uqDWaF97nyvettZH2TH22McUY60CqGONl0eu1XDH
         7+9K0ntT1+Z9ClBKll8bGRajK6aKDHXNu85nST5/UHWO69Lg3PhjehYBR14kOlEc7NQq
         qRNfy89Nj54+LmfDyiiJo7O4gtM1Cc4aj3uWx1naxWMhYk/k9SBIQ8PrWWqLVEoLmxQV
         WS58iXbqk4HZGrLk4ebicKBilcXZl8l835AJ5E7tOak2ioXwZG3RNjnzLyGgP3xbwx05
         pctQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108407; x=1798713207;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tJvRt8krBbCCEAJJ0+0GN5E+cdAwHPk31OUIwN9aWE=;
        b=U+pX4AAgnc0i5mWbKAvB1l6Q+aBtZafKOj0mZO/dMs1nbo/T6wcm9TdFjsdm4S48UI
         Z6FyPXr5MMLOBxapzN2VQdNYjD3xL0CxbDNg4vwl0JFYulg70FxID0WyAIFHWlK4rk9H
         Q5eB8LshqFJ+W/iIT+SI1tsMzdPZjnYBMq0XmaOISIStPhGUZhYmXFKXT2tk8uP4sARe
         OdmHX+9V4YCfMSvP304j6KGXT15aRQl4/8rwxCIWEsUH/lTiovv1wHVdqQLfjwKWWmc1
         96ywTue7kITnj1n0hrjo6dI/rgzgwExR69S1o9wB6npBm2L8UsbF8Dg9wiqEjuRwIEfq
         Ie7Q==
X-Forwarded-Encrypted: i=1; AL+hErExZbMfBbWRjXZSOY/cT6thEg2FoqzyRR1iNYm+GaPA4vGdp3Dh4T4zUCTic0Yz580kzUbz/hYQcwni@vger.kernel.org
X-Gm-Message-State: AB4q+uH6hzdCMUhbJax4J9ZZAIOuR9/7TbA1DGpref9wu4G1U0CHlnPs
	pfKIJ9nqTSLODShpxdqqPHGbZTErAqcHgvI39YJKiHff2NwMK3n5rzL1tWNfPKX+sYk=
X-Gm-Gg: AZFdTZd9czt/e3c0h0afbInrb1175cXPsghDJ+mMkH+ou1CrF5IRkophFQ8ZSi91ODY
	6OEr2XM0H3PQwMTmUFVhOC08cGiC8E0Vp7eRmUmuhRYojUYd/SjyOXd+7NnjHb4nP3dTkyNmwKF
	g1oCUbDwIzP4jyoiBYnjlORX2HwY3TgKIdCduQrsQwqtV9lXsi48bw+ljlbi7CNXZHYUHls55wb
	pjj/W/WN2W2auJCfhR+bZJxYgNu1uuD3NsHw/EzGDux1wuwRvbv2zL2SgKa98EDYo20KP+XjJA1
	k2V+v7iZ4V5f7PUI3y6SJZLw5RQ1m1prTflmREcjkeD8pQgNElq9f4IJIpLHjRO51LI1hhdgni3
	nvlsoZd/YzDeQeE8gdFOGuJ7qrjAplon4hH5078382ULUBOBp9A9Rc0y7Pztv969w4qaVPADjWR
	Z5Jc6R15c8HSPfe1ctgsgqz+P6beOzWx511HCMp9BxWHycIG0q63Jd70j2fwlN0ttdmjH5l577V
	U2Fa0S9rhoKzmeXMRfKNRHxXK2i4AHki/A2uq1uwgufGdq+XWTNjUggkBM8NO86Y4+WE9a+/baQ
	qWYzVflriirHvzTIqvVjhV+iEGRU+7CBCJXECwSVEUwaZvoJJVIEBsgKNaFmgTvA
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr384081f8f.8.1798108406867;
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Received: from [192.168.0.163] ([78.152.199.105])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm11714960f8f.28.2026.12.24.02.33.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:33:26 -0800 (PST)
Message-ID: <e2ed5e88-6d2b-47d5-8b79-eedf370d2db4@linaro.org>
Date: Thu, 24 Dec 2026 10:33:25 +0000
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
Subject: Re: [PATCH v2 2/3] media: qcom: camss: Vote interconnect bandwidth on
 SDM845
To: emcp@enser.io, Bryan O'Donoghue <bod@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Robert Foss
 <rfoss@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261224-b4-camss-sdm845-icc-v2-0-eecdfc9d4822@enser.io>
 <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261224-b4-camss-sdm845-icc-v2-2-eecdfc9d4822@enser.io>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 24/12/2026 03:22, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson<emcp@enser.io>
> 
> sdm845_resources has no icc_res, so CAMSS on SDM845 never votes for
> memory bandwidth. Its camnoc masters get whatever other clients of the
> mmss_noc to mem_noc path hold, in practice the display, and with the
> display off capture stalls. On a OnePlus 6T (IMX519, 1920x1080 RAW10),
> ten 100-frame captures each:
> 
>    display on:   10 of 10 complete
>    display off:   2 of 10 complete, 8 stall after 0-1 frames
> 
> Vote on the AHB path and the first HF port, with the values sm6150 and
> sc7280 use.

Trim the commit log to here, the rest of the commit is just fluff.

Then.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
