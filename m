Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624889;
	b=g1f4Fg4rR7ugSaGuGSgA4iegMt2nVOdHy+WvYFlDPiofhaRHlK+tjJblJ8j9nVHto3Kr
	 e82hAUHR2UaB43Qy1DhqM9JV8kT30D0J2AU6JWYpOJAKky3UXk4qvKP/qLr6dyOgpcO98
	 Qnntrxla4ea0xO4DeF/MCsq8+MMI2+mGvSjn0QWFjKLXYIrzzZjaZnxI0PPnZsFNX4kKI
	 D3XL6V8+oTmG0jDgN2a0tGBtAmp6/aZD+QnnsgZCP+sAduDl+l/q2SyZJwHLZnn722k0U
	 wRGHzcEWPmaN6shtc75e2UV5tei7M36bDxncwFaeQ5CT5OnGO3ZtpfjpqUBX9qJAWWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624889;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=NvSWxjxwqdtwwyVqxfMCK/n3xrOC7DUPPc1gyTA025Pgxr+vH01c0Rc1is6CrVx+hlJw
	 KROyukEVykgzH2kiaS2kO9ZnRETKoPiAAjFK948embyzO0sGv0kri3O2l/oaHRQHHzScO
	 2ZD3lesmjjzEkRo89TTzCIU10HW5jzKcSCTEdjhIIU3JG6ybJb7+5p7X3334l4aQpdEFx
	 NLSPNyAiaxfxu/Bo3u32ycmj3ewbm1TB1/wSPu8r7bymF8Eb6jewfhuGQyraIjjF7tpSM
	 IvK/bCJR4t3tspnzCiinrG/IJ53V0t+rC3v83mMDJMXzCqx/u3vSoG8tHDBXUd/8ftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LkypJvsb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aXOaEVu+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDED2606A68B
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDED2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LkypJvsb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aXOaEVu+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798624887;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
	b=LkypJvsbR+4b+EqWoE2FhxCg4Q1dDDsCqvrvqNu5CVFkLNTU3HklcQJgxgiuFbRPBtcjdz
	00Pn62T3dDNQSRp5nGxDVNe11nqYyburrILvHpHBcOjjhRy7UMCdxNuiwOBj1Axix6kINv
	gmkstzv8o7jgZ2vU9cY/UWSq48o4sq4=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-80-DFe14VMoOkS8GzmleDnd6Q-1; Wed, 30 Dec 2026 10:01:25 +0000
X-MC-Unique: DFe14VMoOkS8GzmleDnd6Q-1
X-Mimecast-MFC-AGG-ID: DFe14VMoOkS8GzmleDnd6Q_1798624885
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bdb698fa3dso52158035e9.3
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798624884; x=1799229684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
        b=aXOaEVu+Zw3YMQ9MUUuOXwF43Cfs26+aK8jtXBU8YSGy+uZHGmvlKpdRBxmx37hn73
         joSlmfDsOWgevhVNAJL1D5y0IOPtinVSA6kjRe5gXgKwJfzRmiTW8vP9nXTzYKF7DL/1
         TkkMsWI/yoggQuwa8ZpsSSiN5d/LA3gyvS5w6rzw1/xSz5j7r+5pM52CGgD9YUROUGtv
         hyL2tO1Eu1tyCVQulXmX12zcj5XO3Rk23LXHMY/cmT5+hYVqBIIXgdgNiZYaz5L6jWyq
         Va/F5uPuUikuJrZo60IUB3W6rvymJcDxcHU1SIQQqlUl7WzGdnt7vdTZMX1iqSkx8qP7
         Bvmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624884; x=1799229684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aurpnZkr7hU6WfhcQ6YR4FtekMumULSZItT7lYGKG8E=;
        b=jw2pEPJmWG7CuHqP/D2JcOOvqo6EzaBTeKwWoYaH7OvPOQZcn7/AgiJHwTjTU5kULz
         7qnDasjNoaqw3hp47pUv6LsvMqChE2Wx3ZGvdz0wopc4XVqpT54kwIRiU6LAPcvOtZkl
         kQ8y7WEHOm2dZ5yf+LBo3UKiPOayRude1Khi60RCdZ9m2wlaUCPBG/nDbYhzryiGa1WY
         +9CPbxIeTDWJhi29pdq1hOYBwEwRArhdTg/crvURR2fM/+fUZzyTiCjCdQZGPDoyE6+N
         n/iYqin/ZG9ZgdxfXKYhQq3CJ3Ky0AS6AqT5VZcjWD1d5LalW0KXXeH4voNNP6Nx07Bt
         6Big==
X-Forwarded-Encrypted: i=1; AL+hErGaFSY5EKNyJ7VuJMzuDqkUpkenzhQrZT6bGSXPxKOEXNjHVbgxvimDk2dbFPOsRx+jsV0afoawQdWJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHmPx+6pPQkJuDNxcn08h8nor+EpEdiLusjkCtmY62TuEw/1LDZ
	DJL4fqp+hAulr7pw2w2I1h9oyvV6g2bbjJZqIjW0A/UU1jiIUI9G5BHLlkkSNfeDdZEh3h7aLc4
	QkJvammMhDlh3oYiboW2dkdy4AZRyO6vOt7zQzAaqb2CPd8g8FvKxkV18XeUbDeQ=
X-Gm-Gg: AZFdTZfdkrdTfzQMoBtovoTwtr/cXuHDyS5q2p3yLcxD/OdSla1JrgKiOzBvh+iezUn
	9AXsGUMmvZQ/1eCfKLBjh8o6g1o1yfFotJoZSPKxnhO/S5c1vNK3pOn1vSY3hXeJxB/MjLPQaaX
	u9THSAuOSFYi31yFuraFxOunDBZBwnMxYLeoLOF27YJLWGk2RWTMIzQ0rKkpPxTR+NwtEr2hKDs
	F6u0gHBMUFvzDdOtF8fvs23YVx+FbGKIODspfv10kb6/5lhjadojr+8n3FdGfUbn6WknbBFHoE2
	blucPZtZIjfFYxoYVZPI9Fhmv7U7OC41BPs9TOz94XMm5L2Gnhqcrb7c5E/eXZFTGcONz7s/J0k
	PrXGRph6PZEYWbBxvUf0VeUgpHF+GA534vt9Oab3ipeYOLWQlDEvEYLFiqlNSdIPiQ/LvUCPNjb
	+dHiJ6EdIOf2HWVJkg6UesuU9ScED8RR1AucPkOnvUgwSZuked02Tl1Xm66BZF6WRiNG7SMa1/G
	57PHTAVzNIvU0x1fEiyx+h9eqZ78VU9N9LPIL5FoAyl47mBorzEyNGX/EUryNA3Cg==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405100335e9.4.1798624884551;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr405099805e9.4.1798624884153;
        Wed, 30 Dec 2026 02:01:24 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm618246305e9.2.2026.12.30.02.01.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:01:23 -0800 (PST)
Message-ID: <096bc191-dbab-4085-93bd-80d9229db336@redhat.com>
Date: Wed, 30 Dec 2026 11:01:21 +0100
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
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Inochi Amaoto <inochiama@gmail.com>, Junzhong Pan
 <junzhong.pan@spacemit.com>, Chunyan Zhang
 <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-riscv@lists.infradead.org,
 spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
 <20261229-curvy-fervent-quail-bded4a@quoll>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <20261229-curvy-fervent-quail-bded4a@quoll>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 29/12/26 10:19, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 03:23:12PM +0100, Iker Pedrosa wrote:
>> +  ports:
>> +    $ref: /schemas/graph.yaml#/properties/ports
>> +    maxItems: 1
> 
> You cannot redefine core properties.
> 
>> +  pinctrl-0: true
>> +
>> +  pinctrl-names: true
> 
> Drop both, why do you need them here?

Ack, both points are addressed in my tree. I'll send v2 in the first
week of January.

-- 
Best regards,
Iker Pedrosa
