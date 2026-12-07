Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633780;
	b=p6sxEu7QGTVVAoP5hV8rLnUXwqhtr6rJpdJ3VLbHzo7pWCN7tJq255p4NdKPZ0iQiHgn
	 DkvZJL2NaMiUHODAoVsnBzWWjekKagRgb6e8VaAXVB2IraxpFQEdeaAjSNS1RXKN39OMc
	 khp5B2qVWnKU/MOD05yEopwBYWuNFqeasSR6Wj47N5kJwxjcTCP5Aw8sRu8LWBPvqLTQU
	 /xwbSE1wtDgRi8awztz4+zNWgZJZnyKSaOlYsGA8hBLiFJTWciEqsIaezqxV93StUjCr/
	 aZ7T84mJD81e1ZKgtKqLaw1hTbAl30t1gXzxEH5GkCq9XebAxd34sP/VTh6XDusVLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633780;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=LeEMoj+UWg2z30OuCqiT8NcJ8jEWBjk1+M2PJckGy/I=;
	b=jF3qcNdloXNbYE73DDLsokLVyaqZKcyRm2JQ4WOrRMp/h5eTu4J+Ux/FI6bCQK7Irs2Y
	 +HcRqlXNroTj/XssmMq7strWTYDAGwXHmtYp/MLEsofERcWWAxwF/P3dFupkYr75T8V5s
	 EiTYpNjuFPZD+UrZWDhD2rpP0urv29WeRfihP3q1VO0ylp+OKgPnYp2GA2WgHIf6ERlpD
	 vVMtaWq00rijfA9cCrNkLfcaTBiebvx9pNkZrDyJjF5yPBRL2yyb+e++7GBevWwRt/wwo
	 6FEiHmNTjznMm1RrSlgtAgpPeGFveaQJmRMbmkSE7nuIRCZ6dh4/KN0DC6fD33yjwOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V1kWLQCr;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97FB606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=V1kWLQCr
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BB45B4E417DF;
	Mon,  7 Dec 2026 08:56:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7CDDC602E2;
	Mon,  7 Dec 2026 08:56:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 90F8011EA1531;
	Mon, 07 Dec 2026 09:56:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796633776; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LeEMoj+UWg2z30OuCqiT8NcJ8jEWBjk1+M2PJckGy/I=;
	b=V1kWLQCrXVHEOlJIs2sRHgpd14tRVusXP/AKPhx3PZtCqdQpNjS3yi0PN7pABkn1TS9pPu
	wcq/AbTU5abI1uaFO3sJgrSIhBln0pAwlBk1wiHtH+eE4LaYt3wyOdokaJ0FP9IzoSPdYC
	jWXp9sbnC8Y4ektH/GOf+YUduqlXz5GXj2o7HsPnNlU7RVEWqXmA/m7Dujsi0cHe3XWi2W
	V4iBaulYNa7Vm6ANTEoZ0D+H2OxYwH9jOi2E9FVRAMzfKGCSAYqnstM9tmIVowMsyCWiRU
	SPTy7MCWSvhLDlhwAqypRa4JlugkstkY6y1Y6hAQfPxk7/slLuN9q4VTE4pb/A==
Message-ID: <27677433-4423-4cb8-a21a-98dfe57e05b2@bootlin.com>
Date: Mon, 7 Dec 2026 09:56:13 +0100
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
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jisheng Zhang <jszhang@kernel.org>,
 Terry Zhou <terryzhou05@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, linux-mmc@vger.kernel.org,
 devicetree@vger.kernel.org
References: <20261204104245.1188981-1-richard.genoud@bootlin.com>
 <179661742416.531324.12085542099772852530.b4-reply@b4>
Content-Language: en-US, fr
From: Richard GENOUD <richard.genoud@bootlin.com>
Organization: Bootlin
In-Reply-To: <179661742416.531324.12085542099772852530.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Le 07/12/2026 à 05:23, Krzysztof Kozlowski a écrit :
> On 2026-12-04 11:42 +0100, Richard Genoud (Synaptics) wrote:
>> Some SoC integrations do not connect the Synopsys DesignWare PHY to the
>> SDHCI controller. Document the snps,no-phy property to describe such
>> configurations.
>>
>> Signed-off-by: Richard Genoud (Synaptics) <richard.genoud@bootlin.com>
>> ---
>>   .../devicetree/bindings/mmc/snps,dwcmshc-sdhci.yaml         | 6 ++++++
>>   1 file changed, 6 insertions(+)
>>
> 
> Ah, and one more thing: no user of this... what is the point of such
> binding?
Well, I have driver cooking in my U-Boot tree using it, but not on Linux.

So, would sending the binding and the dts using in (but no Linux code) 
would be acceptable?

Regards,
Richard

> 
> Best regards,
> Krzysztof
> 
