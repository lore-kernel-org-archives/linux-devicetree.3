Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545438;
	b=FOjv6lBndBcINppaBupKkdi8oB4Shfcv/f+B6siKHLwliwZAZdEj4BNiF/PTNegy2DHf
	 bNt2WvNMfLNLu6TnJ+hiZTd8Xz68dWcJ946IEaKf74oDGQt1nNj2+1Dv3x/ozeDBSKG7u
	 HrUPD3O8vRMzRXzGLCfAg59dY++/8YAyHulbYRySUda9G5n+GdRHwm4l7phXv/qxWX8wT
	 25Wd+ORzKCPQfRcrZ33il2xAl+oQ00xhwgj5mOmMih80DtBzmLYvR0v85IqnVSL5QTH6Y
	 ZV4+unlGxRWKQvq0fvEfEVKAlC7oMtnEkkPs4sG5eksNTi5yZsyKBl+einSBQhcw3sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=b9iy9F5I5jNytHSEMhXqegmG7JkEssIHBd3d2loXnbY=;
	b=RhF4cXW+xixDrl6/jQ7huAkid5JNdGLD6udLNxdAkP4QTiCOz5ubcSKZj7BqULW+jhbu
	 75ijbOXPxxGPJg/K3l4PcgSaNF9zLxcd/qzbLbrKmnOl+JvJUAHL6idIbQIzlJ5e6PAa/
	 670QsZeXEoLrcWou6G9wFWqfR5TfUOxMe6GYfXsV6mG4zbl/G/ABC+WbscbuiG5vlYrjR
	 Pvm5lwBYLxrKT34d+1JI+7GEr2GRq7ELmyM6A5rKQUuJxw0SYiMXyaUAxJePXTWJxXpFB
	 nxv3hVcqV84KBKAs5qBN1kkKXVG+xy73lhwkrAnnGzZtytNZC4204Y3SgGBTFTBWqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=AdyFroNl;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C4F606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C4F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=AdyFroNl
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71ad5f20016so896049eaf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797545437; x=1798150237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9iy9F5I5jNytHSEMhXqegmG7JkEssIHBd3d2loXnbY=;
        b=AdyFroNl7Te9cUiw6/kWpDBk2NMXKqQwdUNKGQNEcbLt7t/yCFTGfUvegFkq93UoQy
         t9HJ9LU29M61noKu9e5O1cGcmNNbyId79BTxXliK79/2n7OyJl3Ja9PpYsRKFKfuqzQo
         BqEF7gHZR89b8yZqWxWMHNtqdIbKRnjPgtLBM/JDEauKDnsW2JmCnUMAhGLL+s3GOR07
         NEiKlt2ve/Hse0t+cRiAAWS6yjE2hAPf8JpzpWiFHXYeWHC+gm4WOgMMtWH/uJ+EOIBM
         aDZz3E/bZMjQAkdINI3OPrGP8oHd3QBl8+48Yg+jg9DxXuk+mc4KmJC0kLrzHahsVOef
         KtrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545437; x=1798150237;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9iy9F5I5jNytHSEMhXqegmG7JkEssIHBd3d2loXnbY=;
        b=RzuJlN3TJLLy6N43E15oC+THKR+CimMPeE8R1zp5M+KRtLoIKa7cWhvIWafL4D6MZH
         IYYhGzK1ZK2x/rQgEGwOnndPAR4zlFNulEFy7Py09CYpfpquuNIZI81z/qwtP3EkkVPj
         WBvtODzYWgc+9ZjLAsPsRI/p6OA3QH2JvDgPMzXJIuR3/u6XelTTxjKQdWLgoKBUarW0
         nYlzMnIQ1Ut/A0cSbKstJaR/PSPKv93cYjTb5ltypsXKA4nmDRBHC9Y02ZsgUgCxwMoU
         mp7J4TV5bzbx02SDiKxzJcYnZvin7O/7wlqm5lAL35/ZjaIwuSUcXPJCp4HKAsKHeSDQ
         T4+Q==
X-Gm-Message-State: AB4q+uFrUu898QVjrU3wwTf2yI9KNfagb8dXwOAe1IOq7EgAwTWCtANk
	5YXyR1lz+VBA7oXcni/8ev+7DRW9if96iiF3mSS0gGrJQmsHJpwFecff/KhxP1oeRso=
X-Gm-Gg: AZFdTZcwAtWSG8wccrzmHZE5ZoEMe6L8W9EtIx6xoiaGbP/Ghdyf8jb0PaPH4YjzIFq
	gjxiXH11llKrWDgBEEPOMrvYV0zb24A2Ltis8u0+oAhaIxCF5TPxElb991X4VmKN/fygAjAMEUG
	1eNwN1fzsGYUjgR3AWvirPIobCNG2vmXpYvg6GCIV6GzetjispVJavovQ77f1iL3EfZzsOulA8I
	Nia3ibfUaisqK0l6DUn+SIC0I0udEozyporeGunptBLHe/b0jjFFTVzjGimQT+9rwmlPLX/II62
	3K0Cnu9I7VtvgJdRSpVXLZeT6JWKDGFlIEAyXRo4j9JIzl+YEOekFRtqWugJUWo7ValCS9pYWol
	GJdH14TfzJeJrBVhESbFqyJdKZZZBcsGcPMYu2h0fSkCteCoRXGC4q3HXtb/sc8pPesxeAhbYsM
	PbO/dPcafi6JCgSYPm0QHYJiCtC5bQ2AFfRWrXO4lBu9ruKfIanPeqyrkQMsJM9JWBi2MWIA54H
	DMNxcZIyl2CAK2ZshtxqavPR9zpUwjTHqIbGwYgMouKh+WcturtqO0ha7lwBTTjhyw9obniVGbc
	JvwGYnsl7Ut+GzHslv9HEKcLogEEqYG6pZJApSIClHO3AWquKhKn+Bo=
X-Received: by 2002:a05:6820:c90:b0:70a:598b:12a9 with SMTP id 006d021491bc7-725d9741aa3mr2378372eaf.53.1797545436599;
        Thu, 17 Dec 2026 14:10:36 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614672dsm9468947a34.4.2026.12.17.14.10.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:10:36 -0800 (PST)
Message-ID: <fa99796f-f48d-4bae-b2cd-98ac536ce31d@riscstar.com>
Date: Thu, 17 Dec 2026 16:10:35 -0600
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
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261019030129.1470307-1-elder@riscstar.com>
 <20261019030129.1470307-2-elder@riscstar.com>
 <sashiko-outbox-178426@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <sashiko-outbox-178426@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 10/19/26 10:01 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential issue(s) to consider:
> - [Medium] dt-bindings: net: snps,dwmac: invalid items list under reset-names
> - [Medium] dt-bindings: net: snps,dwmac: missing toshiba,tc9564-xgmac in snps,tso rule
> - [Low] MAINTAINERS: wrong filename for toshiba,tc9564-xgmac.yaml binding
> --

Finally getting back to updating this series...

> commit a79ac6443d5804b83846d7672a48631fcd49b078
> Author: Alex Elder <elder@riscstar.com>
> 
> dt-bindings: net: add support for Toshiba TC9564
> 
> This commit adds the devicetree binding for the Toshiba TC9564 XGMAC
> Ethernet controller and updates snps,dwmac.yaml to allow up to three
> resets.
> 
>> diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
>> index 2218a492817fd..ace827ee4eb6c 100644
>> --- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
>> +++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
>> @@ -120,6 +120,7 @@ properties:
>>           - starfive,jh7110-dwmac
>>           - tesla,fsd-ethqos
>>           - thead,th1520-gmac
>> +        - toshiba,tc9564-xgmac
>>           - ultrarisc,dp1000-gmac
> 
> [Severity: Medium]
> Should toshiba,tc9564-xgmac also be added to the compatible list under
> allOf in snps,dwmac.yaml that guards snps,tso?

Yes, this is why I was seeing errors when trying to include "snps,tso",
and adding "toshiba,tc9564-xgmac" to that list in "snps,dwmac.yaml"
makes that problem go away.

> 
> In Documentation/devicetree/bindings/net/snps,dwmac.yaml:
> 
> allOf:
>    - $ref: ethernet-controller.yaml#
>    - $ref: snps,dwmac-common.yaml#
>    - if:
>        properties:
>          compatible:
>            not:
>              contains:
>                enum:
>                  ...
>                  - snps,dwxgmac
>                  - snps,dwxgmac-2.10
>                  - st,spear600-gmac
> 
>      then:
>        properties:
>          snps,tso: false
> 
> Because toshiba,tc9564-xgmac.yaml references snps,dwmac.yaml# and
> defines compatible solely as const: toshiba,tc9564-xgmac, omitting
> toshiba,tc9564-xgmac from that list causes snps,tso: false to be applied
> and rejects snps,tso in the new binding and its example during
> dt_binding_check.

I will implement this fix in version 2 of the series.

>>     reg:
>> @@ -174,17 +175,24 @@ properties:
>>   
>>     resets:
>>       minItems: 1
>> -    items:
>> -      - description: GMAC stmmaceth reset
>> -      - description: AHB or OCP reset
>> +    maxItems: 3
>>   
>>     reset-names:
>> -    oneOf:
>> -      - items:
>> -          - enum: [stmmaceth, ahb]
>> -      - items:
>> -          - const: stmmaceth
>> -          - enum: [ahb, stmmaceth-ocp]
>> +    maxItems: 3
>> +    items:
>> +      - oneOf:
>> +          - description: GMAC stmmaceth reset
>> +            const: stmmaceth
>> +          - description: AHB reset
>> +            const: ahb
>> +          - description: MAC reset
>> +            const: mac-reset
>> +          - description: PMA (Physical Medium Attachment) reset
>> +            const: pma-reset
>> +          - description: XPCS reset
>> +            const: xpcs-reset
>> +          - description: OCP reset (deprecated)
>> +            const: stmmaceth-ocp
>>   
>>     power-domains:
>>       maxItems: 1
> 
> [Severity: Medium]
> Does writing - oneOf: as a list item under reset-names:items cause
> dt_binding_check to fail?

Why yes it does!  I neglected to actually include "snps,dwmac.yaml"
in my DT_SCHEMA_FILES variable when testing...  I will do so for
version 2 of this series.


> In interrupt-names earlier in snps,dwmac.yaml, items is a mapping:
> 
>    interrupt-names:
>      minItems: 1
>      maxItems: 19
>      items:
>        oneOf:
>          ...
> 
> With the leading hyphen in - oneOf: and without minItems: 1, items is
> treated as a 1-element list rather than a schema applied to each entry
> up to maxItems: 3. This conflicts with maxItems: 3 in the meta-schema
> and rejects multi-entry reset-names such as the three resets in
> toshiba,tc9564-xgmac.yaml.

On this particular report, I will correct this by adding
"minItems: 1", dropping the "- " before the "oneOf:", and
reducing the indent level of everything under the "oneOf".

>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 149bc44003bda..55ead3d1007a8 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -28305,6 +28305,13 @@ S:	Maintained
>>   F:	Documentation/devicetree/bindings/misc/pci1179,0220.yaml
>>   F:	drivers/misc/tc9564-pci.c
>>   
>> +TOSHIBA TC9564 DWMAC ETHERNET DRIVER
>> +M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +M:	Alex Elder <elder@kernel.org>
>> +M:	Daniel Thompson <danielt@kernel.org>
>> +S:	Maintained
>> +F:	Documentation/devicetree/bindings/net/toshiba,tc9564-dwmac.yaml
>> +
>>   TOSHIBA WMI HOTKEYS DRIVER
>>   M:	Azael Avalos <coproscefalo@gmail.com>
>>   L:	platform-driver-x86@vger.kernel.org
> 
> [Severity: Low]
> Should this file entry reference toshiba,tc9564-xgmac.yaml instead of
> toshiba,tc9564-dwmac.yaml to match the file created by this patch?

Yes, this is a mistake and I will fix it in version 2.

					-Alex

> 
> お伝え
> 

