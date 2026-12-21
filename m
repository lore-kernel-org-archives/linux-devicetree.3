Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892799;
	b=sVD2Grakz0K2kRfTZvTDfAAOKmMac0FDXs7aiLDgBMXEGYiR4bFEoPlYnD4xyvurDb8z
	 ElcWNAzm7TU5X7Xa0mfnv8aBufpLMJtswxIHAeLQ5rqrRv9z9Y+H4Y7/2ekyZMLfeKqjd
	 m1wCo90fincrSA0ocC5zCfJmmo8DjY77SNgTHYa5ILknfGoUlOZUZer1xWqsWWuW0ph15
	 2R7H8YBK18vHAzQMTIfFWm970IqPYNhiEz1lF+Y3r0zolm4gQKeeHmk2OoPl3L0omuSpU
	 6+hwtcEXw/mhGX0wwkQmXeGYdopl+vRwCDarkarVU9oTDumRo3jpfsRW8SxisAaT2xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
	b=gHa7UOEwoNkU8qKhJR7NJAd7rfD/492/tUOsdZ+pcIx4y4W9ZGRL44qkIQ9GB4A88kLK
	 HuRP8xRegSyc2eBjwnxjBEjoH/tZTpzcl/5uQOHrLmx/m7zWJVZ7OJD43b248qMaXz4Vj
	 B+Qw8BR4Q77nBdr72Njm43nhbSQ6V/+Qh+EQpSWO7AFn1QjsvE4wmu5RisBjYi2ZqwDRY
	 /p4EBeXx6ZU6AI7plEA0hs3tyKh6CVGbyX+b1z0NMqQwbMIBhrA5MNkLGDM6V8fDCBrI3
	 RsSKnrV/Pu3U3Hp8yPiVr0nc+fy8zWY6RFl5T/Q0/I4bt+MG7gUh4oN+Cblstq9Z55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T3ABMLoP;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAD3606A333
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DAD3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=T3ABMLoP
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so36514166b.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797892796; x=1798497596; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
        b=T3ABMLoPvUoZQswZXVqYPuGgjgMMJsHBUZ6NXkXqVj9OWk6BlNfsOX6+mwlcam8NDk
         2qvudbENDWm/Jgdr6iq3wjrY4ngsa/cNgHoARZkjBEYststt4+o1m0IcHIkCd2icGuEi
         AKYj5T88P12KbyqLpV0b+MH8cZnY8XZUUYDGWMPBjMWwQfTw3matHX6N0Av2B9gEpQM5
         3z27BS5cTC8jw1+qTR/pxF2vhXKaVsIfhlGLX9MDZ+5Ze53KhL93re1hBG5bHaWDoUSU
         Y6m4jomG4Fi3+ofC7rRqf+RJyiDSzUFRi+gwz9MTp2IT0Xzuyr1Z5nbNLjlORnvAUllh
         xfnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892796; x=1798497596;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+MELZ5RhcMxdYEkxo+mDAhF7hJxbbySWiRctEXn2i8=;
        b=YomQKFQMC+jI4fexL8I96Z9IoVGVDZ/rEndo2aKlNpYKnQrtKbEYirR4S/Ycc85Ueb
         5dzDe2U2hblGJkXAF5Rnl8ryxxc2VJWp7HApsxxXoSwk4EAIscuTyrDYO2AMtXxQJKyy
         f7umHiG18IiKV4v+zvkpdpHTXEr5ujbJQjs2THb+zwwjna+bLfI4NBCSqzvV+pxBjYIg
         27j1WGyeJUHFXe2/SjZp9eIGbf0zGmo+Na3RGHFKuCTQuRcpO5iay8uBQaOEvVbfFAg/
         4pQrlcqG5QR9cB/1+d6Np1+L3n4tJa05g+gqZpBFChALpLRC4+9Z1x1uFR0qGT+ELO8I
         3Zeg==
X-Forwarded-Encrypted: i=1; AL+hErHtso2400XwC52fsAc6ZHUuMSkQ3XmdkEJH5Aio97AFRc8kAi4y+QIhN6fsSiABFObjP58Yrrb0e72k@vger.kernel.org
X-Gm-Message-State: AB4q+uHqWLr/+B2FVMq4q6L+/Q6UijbzkDV+2QTkM6Yy23L9omqfaaD5
	4kBR3GTbdSdgqN2fFlJfC9VsteozPGqyDJ1rHlF000mudtRnbigGctmRfZP38daUUg==
X-Gm-Gg: AZFdTZcOkrX2+r1ZXA4BwI5DZHxFAkmaGsJEXz7cNLev4vRWkEr1OErM/0JCtAZC9IO
	VoYg8BgKok75Zs25Tr7sd/uCvHL4FtFK4KCEFRP+JeD4fnUPRgAVpJsRLbj6Lv2sams1b6bLdU7
	SfOOt5ylLEdsKsd3+CL6pY23fzYpQ03TkOJCm1Wpu7uxuaqIavPbtELL/JLSf5MOwrDtN0KZ12D
	/2JficL68RmyrqU2rxP6jDnHgTGM7JzYofh4DbPcIpKzb6wt1eoJcgCUd+xLGGzVZwejbRWFTob
	L+MPPTEitPj4vDKEf8Ii1JER5A1r8BicdzXRW6wXUTELkHMLnPdzbqayIC9EkL4xdfqA0/JaMlO
	kiz43JCwH30I4Pj+d3CxNZ4RFpZ3oEp+ysWx1/7jFwCCW/vuMPy5P2OkGMZrQWs2kuE0b0of4Wi
	d0pJs30m8LN8k84W5DOkH1A8hdzjZCpRmBRVb+B29IWRgwopBwq3FHs9LpA1isgo1+XnpHzFa30
	7rWBRet6OuX+lh6dDpJc0P3iNNweZ60ckETyzqPtv3AOiVXJdrlpza3ctfoJ4oWpvfIGdgKmBfo
	etPL/DrS8L6FsgPF9r1/rWF/pdfuo8e3qpCVwJhU5vlIOYVgfGmvdkS1g2aU8Xh9uzHtWVH8mQZ
	7Y7DBXPiMeV6gaPA=
X-Received: by 2002:a17:907:d046:b0:c51:bcdc:15ba with SMTP id a640c23a62f3a-c599c771571mr490650966b.43.1797892796570;
        Mon, 21 Dec 2026 14:39:56 -0800 (PST)
Received: from localhost (c131-94.icpnet.pl. [85.221.131.94])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f332asm197516566b.40.2026.12.21.14.39.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:39:55 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 23:39:54 +0100
Message-Id: <DNQRSZMORJSC.1U2TH4G8996R1@9elements.com>
Cc: <verdun@hpe.com>, <nick.hawkins@hpe.com>, <p.zabel@pengutronix.de>,
 <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <pabeni@redhat.com>, <hkallweit1@gmail.com>,
 <ratbert@faraday-tech.com>, <marcello.bauer@9elements.com>,
 <linux@armlinux.org.uk>, <tan.siewert@9elements.com>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <georg.hackel@9elements.com>
Subject: Re: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset
 controller
From: "Michal Gorlas" <michal.gorlas@9elements.com>
To: <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.22.1
References: <20261217-umac-v4-1-5b09ed224277@9elements.com>
 <179787964439.3147.12386142076949050350@kernel.org>
In-Reply-To: <179787964439.3147.12386142076949050350@kernel.org>

On Mon Dec 21, 2026 at 8:00 PM CET, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The binding in Documentation/devicetree/bindings/reset/hpe,gxp-
>   reset.yaml describes one 32-bit register (reg =3D <0xc00000c0 0x4>, one=
=E2=80=A6
>
> --
>
> dt-bindings: reset: add HPE GXP reset controller
>
> This commit adds a devicetree binding for the HPE GXP SoC reset
> controller. The controller is a single register with one reset line
> per bit, and the binding describes it as a standalone device on the
> GXP AHB bus.
>
>> diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml =
b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>> new file mode 100644
>> index 0000000000000..715e26f8fe41a
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
>
> [ ... ]
>
>> +properties:
>> +  compatible:
>> +    const: hpe,gxp-reset
>> +
>> +  reg:
>> +    maxItems: 1
>
> [ ... ]
>
>> +examples:
>> +  - |
>> +    reset-controller@c00000c0 {
>> +        compatible =3D "hpe,gxp-reset";
>> +        reg =3D <0xc00000c0 0x4>;
>> +        #reset-cells =3D <1>;
>> +    };
>
> [Severity: Low]
> Is this 4-byte register really a separate IP block? It could also be
> one register inside a larger GXP system control region.
>
> The commit message says:
>
>     The reset controller is a standalone device on AHB bus of the GXP SoC=
.
>
> No register map or block boundaries back this up.
>
> The GXP SoC already has a shared system register block.
> Documentation/devicetree/bindings/mfd/syscon.yaml lists
> hpe,gxp-sysreg, and other GXP peripherals reach their control bits
> through it with a phandle plus an offset. For example, in
> drivers/mmc/host/sdhci-of-dwcmshc.c:
>
> dwcmshc_hpe_gsc_init() {
>     ...
>     soc_ctrl =3D syscon_regmap_lookup_by_phandle_args(dev->of_node,
>                     "hpe,gxp-sysreg", 1, &reg_offset);
>     ...
> }
>
> drivers/i2c/busses/i2c-gxp.c uses the same block for the shared I2C
> INTSTAT/INTEN registers.
>
> In arch/arm/boot/dts/hpe/hpe-gxp.dtsi, offset 0xc0 under ahb@c0000000
> sits among small sub-blocks, between timer@80 (reg =3D <0x80 0x16>) and
> serial@e0/e8/f0.
>
> What happens if 0xc00000c0..0xc00000c3 falls inside the hpe,gxp-sysreg
> block or another shared control window? This binding would then add a
> second, overlapping node for the same hardware. The reset driver and
> the syscon users would do uncoordinated read-modify-write on
> neighbouring registers.
>
> Moving the reset function into the sysreg syscon later, as a child
> node or a provider, would change the DT ABI. Could you check the GXP
> register map and confirm this register is not part of hpe,gxp-sysreg?

Already cleared that remark in the previous revisions.
