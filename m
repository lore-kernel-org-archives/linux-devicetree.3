Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745951;
	b=nSnmiwP7sjbgGjnH00R7g1l8FcJzeR6+CQM21Y3k9uTS1juA0nu6l8rfFQ+dZshdBE+V
	 QfEbRToa3iDpxJMgi9qs/HXlLHey0qM+oNSVnGQtjtzu7V4+o46On1LymZ5xrRXjOrfhi
	 hH1B5QY9jrw6KCngrhkATaAlKugTqW5RwGbqYsJeAqNSwt0V6SXdPdnxeslVIQB3RyAoe
	 zjChez0An6Wrgt3tjXki1J2pmNjbJP7hYA+CYHHA8WdjTeREuGsz74pa4H6dBLfBEfzoC
	 q5ju0LhmrOzdVwasE+2MzbSzSguqCyuVKGrTCf1WkTKoylpOtbrkoYk97n/zanaKkYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
	b=gz5NNAJfiTIfxOnC1Hv1xVWg4G+6jlK7G6LaEciC+RbyXBejj/Tn9gCV02pU9lMBgjYn
	 rMHfazQWzHEgus80rQotyvD86V6iovsJkj/qV1P0QJNnVnlaRcsC4axEbIg58S297JsB+
	 fceqR8DN3Li/a+/SXk2EBgJX6qBRezBAqMeCurllvqO7vH8fNtlImXRu58HYR/RlpeL81
	 pK+//oM98g+M/8SaGVLu8XbZjB/V4QCAfsaOFRI7WgHrBxQP/e24d1AIUMl+4TAeLMPcw
	 zMYHkYCBZnhmJntkfSBHqTPNk9Ex+Qw4TfH6+pS+kbf/46nHbWGxm09sHLafDNwaelA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FDBjCbG6;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095C8606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 16:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 095C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FDBjCbG6
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so39673825e9.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 08:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796745949; x=1797350749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
        b=FDBjCbG6yUshfoJfqh6rdT71/FKhCOjHJ+myUMzI4btnFgT6JBPOwjg3VPnNKVGPgt
         WFbqxh5C6za7/Vls1C5O1rHynZMsPWN7gQQUVJCw7b8H5BDf+61xc2INMzE8pCH3PD4h
         SA3zmJosYarIJppJ3q6bTo7N8K569ED+OcghUqqLTGhXDCBTkKWTubTg6H7yJvgw9j4Z
         mbfbGAqimKew0ENf1Mxd99Y3tr1fT6mOCb6scI5XmVWqlFOR6eoKjNofsY0jcbIbYbyc
         3w5DCsSHY6MY4noQezK2k8KaBrUOMBTiE4uOrY0rmkv15d/hvi1aoKh6qMaTLmDJ/2XR
         xCYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745949; x=1797350749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+OGzRhKDmZgUEY0voiBxcLn1mOuGqfVcJeowqb14w7I=;
        b=j7jMhW66PiSuer/yCFpE1HX9zgbe8DzOxfaYFMeXjsrRHIKNp+ulrxMGTz6b/tkJ0f
         dFuiV2h//ikLES5gn93122qI2u2AV5dCc8tbFZf29tIsajgPcqYzSVZVMNFwHh/yexrN
         nJy3ySGi3JrRSxAhJ3tYrdfOj1+7pe2wCqbbEBhJe/rUJk4DhFmP9ez1ZKJGNuYp5Yk4
         Zppc5NVdWzJVTT1Cqof0+HvT1yK8WFbX4Y8Nz1hLUj3GiHppwOD7H0EacX7gQPKW97Ia
         pBtWS2YRwt3FIZgpGs7DoIxPIBTljtmM5XpAJkRFyO/GN1dd8ihGvCPFdrihwgFwQDiV
         dqdw==
X-Forwarded-Encrypted: i=1; AL+hErElXE301OpNzjUrU0G4JtKKiPRdUnUlS7x8WAJ102WP2i1bBKAXwzuIZPrpo61F/MnytYopo2DS068i@vger.kernel.org
X-Gm-Message-State: APuU4Z+PksWlkqVmAwF/Kn1iSF524y0DccP/+Aa2x65Uly3V/SgJ+2t8
	2mQSz9mnBLpt1hKudsRsRUnJVCcNT/Nb33qZ1/+vIzexFkb5lBV88YgEL48nZ0ig80A=
X-Gm-Gg: AZFdTZfgCdU6a/UWq7odvHQbQcpOLdijPBOxX2nJ4WmDnLYtCGYPBtrECWDgsrZi6Ks
	6WYTmR6XgmxHV5hxNt6JTzAaoBRMIPyjk4wjJfI0ptqEhw7IHQIc/fTcO5kik/bRgbXa6F9rQya
	+xEDRWW1dyHlSiQEfdqlm7xC0A8QXQjUhZVRJuuIePFca6cG/Ry6txZORhe3YIhe+lHvPmaLcBY
	j6O1O45KBO9LBr1P72lGOkNEmw2tMM9sBp16T1TvF/xvW776EcSk2L69u4y29ZSwP78AXtveScF
	GQZ8V+WGnZJY5Y+eiQBdnRkWk2rmYh5NcJixE1zxc63IbEQyliU1YsHqhjpRIucoz8IBLXZvXgk
	eHL9sbtwLi5t1UyFkoc6LJEvcAEKzCpcEU5dvMeEgPpIWyhvAOk8ur2TSrf9tJ+sfkbNFbRJv9H
	9eSt/w0Mek0l8/+6tiei/dcUxvVeZIlXcz4GRDfrBeLpgcC32KYOeNh1FsKi/aNuUIAZotVJzoR
	BNy0Lj/z46bJFlyh+pKipElTRSrYzc4WhV9GcwlILSo/jRPdk5djUFicci7s1bz3KRFrovBmoK/
	G+guxQhJmybthznNGykb+PHK5gF0I+ADCXum
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bbeb84cd78mr285443565e9.7.1796745948811;
        Tue, 08 Dec 2026 08:05:48 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c5206bsm82717095e9.13.2026.12.08.08.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:05:48 -0800 (PST)
Message-ID: <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
Date: Tue, 8 Dec 2026 18:05:44 +0200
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
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Douglas Anderson <dianders@chromium.org>,
 Jassi Brar <jassisinghbrar@gmail.com>
Cc: Lucas Wei <lucaswei@google.com>, Joonwon Kang <joonwonkang@google.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Subhash Jadavani <sjadavani@google.com>,
 Peter Griffin <peter.griffin@linaro.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
 Juan Yescas <jyescas@google.com>
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi, Douglas,

> +  The "host" of an MBA instance has full access to everything in the MBA
> +  instance. It can access its own private set of "host" MBA registers, the
> +  "global" MBA registers, and all of the "client" MBA registers.

would it worth to specify that the global registers are read only?

cut
> +
> +properties:
> +  compatible:
> +    const: google,lga-mailbox-array
> +
> +  reg:
> +    items:
> +      - description: Host registers (not accessible to client)

why an AP-inaccessible host region is described?

> +      - description: Global registers

if both items stay, maybe add reg-names too?

> +
> +  ranges: true

ranges: true allows any number of entries. A maxItems: 1 would document the
single client region

> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
> +patternProperties:
> +  "^mailbox@[0-9a-f]+$":
> +    type: object
> +    description:
> +      Each sub-node is a single-channel mailbox in the array. Mailboxes in
> +      the array are spaced 0x1000 bytes apart starting at offset 0x0 of the
> +      client register region mapped by `ranges`, so a mailbox at offset
> +      `index * 0x1000` corresponds to entry `index` in the global registers.
> +
> +    properties:
> +      reg:
> +        maxItems: 1
> +        description:
> +          Offset and size of this mailbox's client register window within
> +          the region mapped by `ranges`. Must be a 0x1000-byte aligned

can we make the dt schema check this constraint?

> +          offset matching the mailbox's index in the array.
> +
> +      interrupts:
> +        maxItems: 1
> +
> +      "#mbox-cells":
> +        const: 0
> +
> +      google,rx-payload-words:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 256
> +        default: 0
> +        description:
> +          The number of 32-bit words in each mailbox message from the remote
> +          processor. May be 0 for doorbell-only. If not specified this is
> +          assumed to be 0.

("If not specified this is assumed to be 0"); default: 0 already says that

> +
> +      google,tx-payload-words:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        minimum: 1
> +        maximum: 256
> +        description:
> +          For queue-mode only, the number of 32-bit words in each message we
> +          send to the remote processor. This is only for queue mode where we
> +          need to divide up the message buffer into chunks.
> +
> +      google,mba-queue-mode:

so google,tx-payload-word implies google,mba-queue-mode but
google,rx-payload-word doesn't.

Would it be cleared to encode the convention directly, e.g.
google,tx-queue-payload-words,
google,rx-queue-payload-words,
google,rx-payload-words

Or maybe have a single convention property, e.g.
google,mailbox-mode = "rx", "tx", "half-duplex", "rx-queue", "tx-queue",
and google,payload-words.

cut

> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    soc {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        mailbox-array@5240000 {

mailbox-array isn't a generic node name. Shall we use mailbox?


> +            compatible = "google,lga-mailbox-array";
> +            reg = <0x0 0x05240000 0x0 0x00010000>,
> +                  <0x0 0x05250000 0x0 0x00010000>;
> +            ranges = <0x0 0x0 0x05260000 0x00020000>;

if host, global and client regions are always contiguous within
an instance, we could have a single reg covering the whole block.
Is the layout fixed?

> +
> +            #address-cells = <1>;
> +            #size-cells = <1>;
> +
> +            mailbox@0 {
> +                reg = <0x0000 0x1000>;
> +                interrupts = <GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,tx-payload-words = <4>;
> +                google,mba-queue-mode;
> +            };
> +
> +            mailbox@1000 {
> +                reg = <0x1000 0x1000>;
> +                interrupts = <GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,rx-payload-words = <4>;
> +                google,mba-queue-mode;
> +            };
> +
> +            /*
> +             * Mailboxes at 0x2000 and 0x3000 are allocated to another
> +             * processor, so they are omitted here.
> +             */
> +
> +            mailbox@4000 {
> +                reg = <0x4000 0x1000>;
> +                interrupts = <GIC_SPI 254 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;
> +
> +                google,rx-payload-words = <8>;
> +            };
> +
> +            mailbox@5000 {
> +                reg = <0x5000 0x1000>;
> +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
> +
> +                #mbox-cells = <0>;

direction isn't described for non-queue mailboxes. This could be
doorbell-only, variable size TX or half duplex.
google,mailbox-mode and google,payload-words would work here too.

Cheers,
ta

