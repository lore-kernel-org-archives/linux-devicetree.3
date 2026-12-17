Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545428;
	b=WUZ6gjmAGPkj+WD3A0nDI1IxybrzcSbNNTnRDF3pJ9guJF1MpBBw4++5+PQx8XRLqOSI
	 WPdHVhXEX3Z8oIEQwm/wOEXKhNiELH4pUZBYU9MOdz0ITKl/u4Pdnnx0BPSeq8Fu3dtxA
	 32KsyUcEP0C3OwFHF7SLTaX0iIVmawberfKG8FQUJpW8ThnuLOYVIY/2F8qXrf/C25etJ
	 aI1ATeMBHln/jonu6zkpkHcjBuGBdvw2ZY+LO8E1U0RHdqvglY4YnMzjIyteMATCQ/u90
	 p5ciYrXxltGpfJddjLNeVH/pUeGPHiIBwe3QFeMtst55/ysTqNNvR1C3eFskaXsYEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
	b=Wt6LCt1sTeuCWYJcBXpzDpwBGQOTdSziXIAqUIH1dXJiKjbuAkQHDR33lcJNXX3x000R
	 aBDuOOUHI37gy9Xx/tyEZxrIwFi8GDft2p/iCHb3p5mu5US58lDVEthdJS/6T5S8raMne
	 zwSupqGTYjWkEY1hia6ORvxCWN/APasMiSt44UBB8Eiv0YLPhjH3scXwL6wqX/uP+lrHG
	 Uy5plhA0/oIK0KVc4amMReGfFuhbN4Mr015u+fNmH03rHcKFR/MROje08sIqfM4sBlBfR
	 WQAUu2XS+XXdkWyv7KrB7CdiAJk7bLvK9ftBvjxb9Yusu0o2J/Iu/GVLyvIOKHxZf6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=XvV57NGa;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2B5606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=XvV57NGa
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8479f46ecd8so509468a34.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545427; x=1798150227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=XvV57NGaqrtdCJ3eOInQ1pgm8ua1/UQTvmLQUMh9SqlyTKuTM72Eg964jWl8Lw9/XD
         ErpW2trXo9Dajj3mO2jFQN9I92z4E5R1Swl1Sim1R7sD+EZ+SHUpDzFkOkTdSakZ+57P
         bYupNh41zrlZOzeb2tSNlaT0Ikgn9VaZIZrC+5/Ajhe/DCBMc38dUSi6Zcthp9FM/UaT
         vRCakDDw15Cz4KaHu6dcB0iH1trXcSG15asaFb9mxoNUQJXW6ntNl0EYMCtPUSfc7xB+
         2aBwCUx6psvjHd0Qka0lfzD+5t7JOt/JoWXMraM3NEgwHGPxG4pfvnwJ7hVwNVDfPwRI
         k50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545427; x=1798150227;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z4Ra3o9EJVfXhaKmg3XXlKvX3dxL4CvVFZwEMWy20tI=;
        b=PY16Aw97H5/q355g3co1Z5HjGwbKuKpr89xggIHXkJyH8libY8JVlkD1dT6NaP9Nt3
         xZv2SmYGtKixaGLNFEKzAQF7+Is+4VmVQaQIZsHiMNq+WBCjq42O0ZTAcZhTR+H06mmB
         U6xQ38njyTkG041dFCgiWEkX2baEgPcJ8sblXxn4tHLfcW6av2LsC8bK7sZSbc6TIQsQ
         /2gy9Wkl2ZVcjpuCJ/1JnshLc/htOZUl8WpMMmAu8KdTnPKA958k3F7B/ayF6s1vbIPr
         aczNEoxlWQ67oA/QAGCgR/o7+z/e4g69K0F2Dm2yLDYl3/qqZ6hTtrS2Hfx/AQtNKnPa
         Z5mQ==
X-Forwarded-Encrypted: i=1; AL+hErGcDxLWDkM+ER3nr+gKY2EbzO1WB3UqEAUG+MsfVwYde/6RrIfHeWMDuO+4BHUESrWuOJtRSwT5Xav5@vger.kernel.org
X-Gm-Message-State: AB4q+uGzR3p8yACjy6shVoVSWp+64r+8cNECyXEt0Gl/qBUJY6apZKao
	mlkuFg7RQnQcFbYOF8KsXqVOdR7ECLGHGgmh4nUVYbA31ufIJ1Mbamjz7UhP6d/qv2c=
X-Gm-Gg: AZFdTZePtrw78hxH3JageCZmXllBh9gbp8uT9/fxRaIUFIjT6rJi7zm9N6UugvIiCf+
	94Ibr24CFQJKdb7TNbDBH/dmb0q/95Xq540JxV6F3v5DJKA8ZY5cORqxzMVsIkCJXDludWIWGdY
	ivvoNssVOPS/einK0xOMoxP1aiPJGnC8Crq7PCj7Po8sGlK/1uKlMX1SbOJVEDelv7V1ajE8kDG
	PFncOAcSGYTiKKefuuI1XiSJYl6suPHnuaebrxTATpbOZLlAU3lClJZZtogL3HlArma17gktw0F
	nO+ELUVCoC6WA+VdpPD1aCRcis/4Ojnt0juItZh0kz7CP8LoQS9v1n06qle/j1q2vhPsI3YUxNx
	klniJQCkeADtIuCEJrzSUnnHsMYxNwPoPgotRXelrpA2pOkv9m8zIVvJ9ioW51En9YMZP8pj4A2
	jSsw+q6UKODj4hOiRDfXcC9OpnLbnKYtLEOdIsBWuOb24JqWmwLNDVEGYhJY2T0quZThuUosdRc
	LEhBjmq7nmHBpw0G9CGyxCVyL35tleNI6RmrebfnXDi8oiw4TV965BznS4IIKX9wrrUlagpb7bD
	PTqxikB1FKLDntKyn0Iu7GaZR77rGUEIToL3A7LEB7yf9CtNbk6LfQ==
X-Received: by 2002:a05:6808:152b:b0:4d6:90f3:74b4 with SMTP id 5614622812f47-5827265e743mr2205382b6e.52.1797545427354;
        Thu, 17 Dec 2026 14:10:27 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043ecd41dsm7637410b6e.17.2026.12.17.14.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:26 -0800 (PST)
Message-ID: <5738c671-c72c-4bbd-99b1-47369dfd2b73@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:25 -0600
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
Subject: Re: [PATCH net-next 1/5] dt-bindings: net: add support for Toshiba
 TC9564
To: Andrew Lunn <andrew@lunn.ch>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
 p.zabel@pengutronix.de, peppe.cavallaro@st.com, joabreu@synopsys.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 daniel@riscstar.com, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <7ea35e21-aa5d-4ded-ae4d-fb88d072cdad@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/19/26 7:41 AM, Andrew Lunn wrote:
>> +  snps,tso:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Enable TCP segmentation offload.
> 
> snps,dwmac.yaml
> 
>    snps,tso:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Enables the TSO feature otherwise it will be managed by MAC HW capability
>        register.

Yes, I needed to add "toshiba,tc9564-xgmac" to a list of
compatible strings to be able to use this.  I will do so and
will no longer define this within "toshiba,tc9564-xgmac.yaml"
in version 2 of this series.

>> +
>> +  snps,pbl:
>> +    $ref: /schemas/types.yaml#/definitions/uint32
>> +    description:
>> +      Set the programmable burst length.
> 
>    snps,pbl:
>      description:
>        Programmable Burst Length (tx and rx)
>      $ref: /schemas/types.yaml#/definitions/uint32
>      enum: [1, 2, 4, 8, 16, 32]
> 
>> +  snps,force_sf_dma_mode:
>> +    $ref: /schemas/types.yaml#/definitions/flag
>> +    description:
>> +      Force store-and-forward mode for both TX and RX DMA.
> 
>    snps,force_sf_dma_mode:
>      $ref: /schemas/types.yaml#/definitions/flag
>      description:
>        Force DMA to use the Store and Forward mode for both tx and
>        rx. This flag is ignored if force_thresh_dma_mode is set.
> 
> 
> You should be using snps,dwmac.yaml to provide all of these.

Yes, agreed.  I knew I should inherit all these by reference,
but at the time I was working on resolving many, many warnings.

I no longer recall why these definitions remain, but they will
no longer be present unless strictly necessary in version 2.

> 
>> +  phy-mode:
>> +    const: sgmii
> 
> This device support 10GBase-R? So why in the binding only allow SGMII?

There are two Ethernet MACs, both 10 Gbps capable, but their
PHY interface options differ.  Port 0 supports XFI, USXGMII,
2500BASE-X, and SGMII.  Port 1 supports XFI, USXGMII, 2500BASE-X,
SGMII, and RGMII.

Each port attaches to its own PCI function.  We don't use RGMII,
but it is supported by one of the ports.

Anyway, should I simply omit specifying what's supported in *our*
binding and just inherit phy-mode from "snps,dwmac.yaml"?

Otherwise, I think something more like this:

     phy-mode:
       enum:
         - 10gbase-r
         - usxgmii
         - 2500base-x
         - sgmii
         - rgmii

(Should the rgmii option be constrained somehow?)


Thanks.

					-Alex

> 	Andrew

