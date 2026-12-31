Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717225;
	b=R8q5KkyctyqSCvb+HtwSYtwTIy/phBsCqCKJNGe/+orzdQJYHu3iXvyp8y28pWjxHmi5
	 6ZK8Klon3aGHV1OYX6bPB6TOtAWtCMI4usGqnSwJvynGKuxbwWSbT86BpZhaZxM79T67x
	 hdEVdEMCVhtAJ7cSYFlnHZ8uisYxoOo/4q8A7gIsLRhNoXY8tXtxhtE/O1YKqQiOdakBL
	 aUEAkwwloi7UXkWa+CImsEPz8WWV8neLwoBssRSM+RLXICRtc91QZF7RJ5kbx0fpTF4TS
	 wuWjvDLRyw0J3bkIY3WBHamvCOrk3yO9mRPNSbDlyErM29c3mq7BDGUMZZq38jGlxBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
	b=VZn45OWUkGnr+zXAJNCCRmYaSvYjTvfQHFpNj24HTxvjbTQfFJZJJMjQhAct7vCxTtoA
	 QK1SntRa2xWRnEereD3KtHNVS07jf9kCKLJVn8vN9edcHGIiKufbq/Gi6cOnD2DOlWoin
	 iFzJdT98uo0lUnMem8V+h1yAmbWxYtw3oWfbkUbdv2SKwo/AlvJRGOWpeaIT8RA6esIYv
	 zLDfBNRbZsZLpcZ46dWjqkI+jp1BpUess4uxObH+NrFGEfI2dckKKYPzdjO2G6fIybYlR
	 jlEU/9BHYX6LyKUy5dO3il5Z42SoDk4uCeinv1f0b88Srb+FkjuQw4oNGS2SwjV2xhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Mgj/jkdi";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037EE606A689
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 11:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037EE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Mgj/jkdi
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf48982fa0so3542095e9.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717223; x=1799322023; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=Mgj/jkdiTNYRNjxBJsSle87D+3EMdxEUmlF+k8Sk1fqylgrfVdoY8Sy3VvuG0OdXyI
         PonBeUlJjmJMPZ5pgnyegW6KGtMZ7zn2RbDohoILQUS73Lp0sFaidvALy1CXLGZTGUpx
         IkOLwdC97pfQ1+8MsN1Lqt3vtxspznw1WWLVdqIwOd/c2/XPsn4nrxyE2aYzEr5E5QYm
         dxjS/v9Mvjd3LGmimO1/YcIkAs9XzEVBUV7HLzy2MDjU624uVJRgn57l2M+zBFQQd36E
         WgPrVVSUYdVcSQf0Ka6ZM0yo+bgP5R8uyzOYgYQhEI0nmCQrpA8BF1P7g5+HBUCnH+LJ
         ORNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717223; x=1799322023;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+2A5aCM3tEpY1dPigam4cpe7UEz1ntPJEUDwarV5mkI=;
        b=kD3shCdS/VcHezY9xKwCSPaxFDWzb7D6wOqJIetz8bZVdFxIl09vElw5uC0lOTEYEI
         L5+V9AN45+vODCuSwi1io5mpEpQsKaNfjiCB5V0cWyGSUzvYoK7sGY1p5sPSlX/opwNg
         n1wwQGPUt6Ga7HOhEXK0sxzd7fBBH3LtwSiIbtbX5Ks+YkZvrYPL2NLAwMC13navD5+U
         93ZauphxB71nfzWgpIgiDenjmbaMDSaJQE/w1NoWGlGQgCX9KxpoFmppL9M2QtU5o+z4
         glnZsiYud87aeyCTBVgute5+N2znCNf5rtyYETgPjMREdL9+6BoKS/YxuRRNU5vDc5IH
         X5IQ==
X-Forwarded-Encrypted: i=1; AL+hErETTC7Cv3ig+SoVTfQDHL4/1lJcFJ6sXTRPYfIn0+Og4kRUU011CCS87/bjEwLQyf8PW0miBuBu/2P4@vger.kernel.org
X-Gm-Message-State: AB4q+uFawPCCLpC0TsAi8XBJOEKaNbC2sUA95II1ttKRHI+U9otKbSQR
	C9jrQgJMnwth6IPw5Phf9Fh58q5YhxWt0jCetAXxXqRYu4sBDyrUq/gyhigaqqsyueI=
X-Gm-Gg: AZFdTZe+jWPLf+l26X923y6+25NrPDFUVFeXZ0C/LMQG9wJxlCEu6LtPbn6BPwqIJb1
	4S4rHhNpvzR9eKs9jMif47xI16HLc8OFFQ6aenXURPMF2BH0CvILuxOiZwUDPHqOdO+8MBblViN
	GC3ZyG8ubInVPqwn3MgdarZPj5Nbc5WWUEJ7fHRV/siafbqVC7WYXx1OHPJZkxxQGuUNPSzeZ92
	YivOm8pYLRSdEesIngYV3iMQZIJGn4Rza7mwOT8RxwwsCplZsJNfoqFuiOEqa8eHUCoNF4ocDRa
	xZ05vs6pwRPtlBPcUEWTuO1kfm/5zWZoufNL8pZIrqNQzLSKmfkIMk62hoK6J0V0GHrfBFq3ztk
	p0B4EugGqh4299Q0+W2UEpoqYX/muPcoq+9wR2XML7vi2OWJEh1/QEUeashTmrUqyQikdKojyHh
	5X0Du+pWJHzDGgxG89EtlW5f6CIOO/4k3WGsDlhbUUBpQoxmrJsRV+5+/bXUJzNWT69Gyjjjbes
	Af06Fc1a27u8swNJaGLSxNC5QnMyg7EwQd6ITyRMgFDMKAu0hkfBWaO/6ojlThxnVpd8hwooQEA
	2Ogs9PlXIAiQx1JJ2Py1S0L54ScA2y9cHz/OmOxUKmZH1KFwZr3WklRzVsD8
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr455258255e9.4.1798717223341;
        Thu, 31 Dec 2026 03:40:23 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm1097558945e9.3.2026.12.31.03.40.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:40:22 -0800 (PST)
Message-ID: <89992d68-53a5-40c9-a2bd-2bc57e9d9963@linaro.org>
Date: Thu, 31 Dec 2026 11:40:21 +0000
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
Subject: Re: [PATCH 6/9] media: qcom: camss: vfe-vbif: Add support for
 settings for vbif
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <-aFlW6-YZzG98WaK8a8ZLDVaAggt1RP3UrKg2_GkC6pZ8eLSDKzdq5Q5aYNicMgeQ_5IVOmwW1MqKY7cGLwreA==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-6-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir<muzafferkadir@mainlining.org>
> 
> VBIF settings are different on MSM8939 and MSM8952. Convert
> VBIF settings to be specified by soc specific vfe resources struct.
> 
> Signed-off-by: Muzaffer Kadir<muzafferkadir@mainlining.org>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
