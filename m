Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724957;
	b=4o+F3XvVt0wnSlbi1HZjH42p6OPpdaC0b53LnfsS6LDbJe00Lek9g2MxhYcfgp05cD0m
	 Z8KWt8n/XkMKlIZjh+HEDGV2MJiUI4VN+w7FdXX2G1DppMVi6gMfwkOy83WY7fXqKHZyp
	 zTymJ0qH6CdeFuHOyB2CCBQKHZfH97s9kTu54YYN9ZGZS8+SFKEnFDhGiXOZ7kQ9OB1tB
	 e8TsZoW042tA845XshBRvPyD1Kd1oLGDjk48ppir4iQOLVh9QKRZ4DNQS37iTHXmUJ7a4
	 8MIusKU3Wf7ZsrsyMxZZFY7kWwYfZRyJbOEshY4D+KW2sPQ7rrpbpcgLqEYgdD3oq+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724957;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=zrVgI5MgBEznwjif3NkzAdrMKPnCkDoY64VeA2CV28k=;
	b=4pnEG147R6SVv4qb9XBgiSe95sD2YFSSuo6Jvma1VwhO9oaOPqqdLnjASeeYQFwEjdTh
	 +VTN8+T4kHiVWn8D/1W3TX/fClQOyyqohEpwSkBT+UvtWbSRuahMRyDN8BeKET5kCaH3/
	 i+Ey+JJwSsjA8BUTrd3PO07xjFNkgkOWWb1myA+n5Jq8U9k+pIdtJU6sDpy8mdIGTK0MX
	 1ZPFJiqIUwlaB83u1zbJfIbnlVZJYEvg0IPEz7QJWtNW7OpOdj9/HTjPEtjDEIWdq194u
	 gjYz0QMg2mNnxuB0+4p/xerNcWNNcFge3Q2lzUn/76Xbmg04o+RHhGEhBzA6kb0sqtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XeVas7rp;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E22606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29E22606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XeVas7rp
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C1B9B1A19BC;
	Tue,  8 Dec 2026 10:15:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 964C360259;
	Tue,  8 Dec 2026 10:15:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EE67511EA0BDD;
	Tue, 08 Dec 2026 11:15:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796724954; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=zrVgI5MgBEznwjif3NkzAdrMKPnCkDoY64VeA2CV28k=;
	b=XeVas7rplX8i03IKab5JhGnb2Y7eqpGkGFQbPtryfZe27f0Mzu1/ybP8QUa0OYejsG91Yf
	o8/1vt8DE2MnTZ72ECmLP46fZw2p0YpppHGUSOMnbbkXiZDYyDvWT6lI9RyXhNtuwsBbAX
	ffWyoJmnieFfrIwRWJNb+cLLADS32G6i1IAU+FSw6FmhKCfcwz7ow5jPXEfSp8UDiSP+Oa
	YS4JwOGWmmMVRiTya9ky3kH6UisIFsLngStOOQxI4VvReJHkyxyqfCvrg0WDIZnWf3+2fQ
	MXV2l1EDLr+N2k7L1M1KMmfnXGb42Bqx8gt8eNbu4KtlN5zwTmXrkoVxXBwxrA==
Message-ID: <8327f24c-276d-49a9-91e7-a25ad57e177d@bootlin.com>
Date: Tue, 8 Dec 2026 11:15:52 +0100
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
Subject: Re: [PATCH] dt-bindings: mmc: snps,dwcmshc-sdhci: add snps,no-phy
 property
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Terry Zhou <terryzhou05@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-mmc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
 <axLLnqiwDD5CCT5w@xhacker>
Content-Language: en-US, fr
From: Richard GENOUD <richard.genoud@bootlin.com>
Organization: Bootlin
In-Reply-To: <axLLnqiwDD5CCT5w@xhacker>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Le 04/12/2026 à 15:18, Jisheng Zhang a écrit :
> On Fri, Dec 04, 2026 at 11:42:45AM +0100, Richard Genoud (Synaptics) wrote:
>> Some SoC integrations do not connect the Synopsys DesignWare PHY to the
> 
> The host controller can support any compatible phy, so
> "... do not connect any PHY to the ..."
Ok

> 
>> SDHCI controller. Document the snps,no-phy property to describe such
>> configurations.
>>
>> Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
>> ---
>>   .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
>>   1 file changed, 6 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
>> index 9e663e24defd..9cbe4da6f757 100644
>> --- a/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
>> +++ b/Documentation/devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml
>> @@ -87,6 +87,12 @@ properties:
>>       description: Specifies the drive impedance in Ohm.
>>       enum: [33, 40, 50, 66, 100]
>>   
>> +  snps,no-phy:
> 
> compatible string can indicate this no phy. I'm not sure which is
> better.
yes, that's what sashiko pointed out, maybe something like it's done 
with canaan,k230-emmc vs canaan,k230-sdio

> 
>> +    type: boolean
>> +    description:
>> +      Indicates that the Synopsys DesignWare PHY is not connected to this
>> +      controller instance.
>> +
>>     hpe,gxp-sysreg:
>>       $ref: /schemas/types.yaml#/definitions/phandle-array
>>       items:
>> -- 
>> 2.56.1
>>
regards,
Richard
