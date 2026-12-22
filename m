Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952710;
	b=VtvRpSDi1lj1ahM6eOLXa1v2StxFGkD8Zw1LTKuMHC7ABT6zWPLdvm4QTVuKNA+7VzBr
	 VEZlVtwQL/vDpt0pbiJYvL1XzpsrPHV7d0VUeQn1/4YsR7kqdrc1OqlToAkMbaA5EdPrj
	 Cz5+t+dJGIdNKeD9YPlsJjRTw2ayYGo9lbzoXah3JPY5lBv3S/+3ldfUSQs/O4EEi/SSF
	 EUv3Et6Ipzu9DPu/SYiWvlW9BEXFyxC/wCOj1EzuqmM74ymou+29vCVxeg1Bvqax9svB2
	 2CgykRiz8Ozp/qp/ix2MPrnKjiibNYNsWF3oNM3CnCRi6lTVRdBHj5UMY6kZ+wqqzeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
	b=Tz7aCbl1urhEPof7X3BEufHO/rtaQYeduDXLaQYgkWT/KSAZeUTPLrE3geVH8kxejgME
	 ga+MR2R4DntvvS2ZbxU5SCbPmKFna2Py+qmOWO5+I4D9rOn2EXxJSmXZtniJRpMIHS0Kn
	 dXq46C2LMD3RM4w9JaL2Mp50ilFEwBE1WO5pkk2S/AMIiqfcA7b55T+qfatROGumQAHM7
	 Xuke76d52pXoaU3m214kfEemHaw2AOKy94v1R0m6Apjp/4xRB7ic07PrWBqJV6q1sOGkV
	 QVpqwDl/FdHD2xO4C0PjRjSeBXsE3zDw0bpPfYw8YGargl0zpKBRsjKzWrtp2E8D5WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="swuRI/gE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA1C606A33D
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA1C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=swuRI/gE
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so145690566b.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:18:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797952708; cv=none;
        d=google.com; s=arc-20260327;
        b=d9Ig5i6DCzi0JAYPe8MRED+/uu+4Bx3EL3L5PNJN4hND0OJObODdEUnKCjiQJ+lgjx
         WrpklmG7PezHMIHxQvz/BJTe+sPBh58ZvLcBPgG8F7agDSBKtJ33v6Ck1mV3MM0GrlAu
         aLDel7A/VCFmBvlBeSKZPWMgPUqN1TeI47FCf0Lv4DQYhrAUAh5DRkMyWmSxnkEYeVLF
         KZ9BEpdrMudBqg7Ht6TzKv/UfBjURCV1jxq8x7ZP94ZE0csM8kdiZV6I5sFM4vceK3xO
         vClaYtrftcOzwxE+UW4enynF8QeVvMZ7AvwjJdwf3lgdd0dubtn4DrLHg8sL3c3ZGcty
         BtpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        fh=AFggOVeXol1tplsDa3zuUWXprkTksq4lOXmSj/7tmjM=;
        b=rfkb42OJLkToYKM7xKPaygxA1ly5Su11L6o2h+e6Pbg5ixlUtHWNUKjS3iDCwsYsjE
         eR7XpZvrzskQi2UW1vLF50z0hNDimqdcrmZ/pJ4Yc5w25OE5a77/2MYaV7mmOp/v6vUx
         30YZPFaGXjouisLD/zbRuz1tndfm9zVNfJm+de1NGZ452pO8eE+pZcgwtZNNx97z8TCH
         gnVxUtklLN1flRMUEECPZeWSDvf5zyKtgBDq/Kl+bfH0qzst5AK72Td+sjTGVwQSsM5d
         WWSotCdy7lXy6TCp04ydDl4YaV74RgFySXOPpiLpEirN44To0yR2hWyz+rbbiW9RKvPX
         fUDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797952708; x=1798557508; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        b=swuRI/gE4/e+6wlcXqKwZZ3AMak50R6DP0qVr14YOcKIKrOfya4+rpc8YRg9vHU2Ec
         yiOdFFPh/cVyDzZywZr2Mq2ZGDOQ3XhZ4t6PZhZbIiaLwKQewj3vF8SxdHnw3DrlO9mH
         6vt3zUKlsdTo5mVPrtkzLN1edgEEoI2kaBDvxwIGeV+2hRNgTbvJQDuwplsUNYAk2gK2
         t0fvWXBb6L74FLOvQrV7p5HQVjNbPOlUIPxKDbp3nOuYS1PfEq10/1eqd+4sFMmN5uQc
         botmgewa8P/hXapJ4N1jqM7PwAqBGtgTEjnK2Y2KCku6880ZRVjx32BQTeKiYzRfd9DZ
         gQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952708; x=1798557508;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4A4svoqe7FvDapv45KPZJMZOIqoL1w5EBz97ZAHhn2w=;
        b=ySIgIDiAhu0ktJvNQfI6QipX49KCxEigDQYUQfmufHh9rLv4tuF0sh3EHppr8XZpGy
         mG+ftFFLFjZBs6Ui8aKCUoHO1WrUUuLVBTAF7l0VGr68syDKTyBY4dj7AlwaqpT/Gi2o
         7W2FIOmYiM9nvF6/W2zDXebryylMob4k1shUX1smVz07wLS9AUOb5FNY1YycpPR/gJ80
         5yljCOhpkL1QO3T7NB/nEpamGtwwVqHiKz8hdIESpstF3U2fvpJ+9T8yAPB2IpznkYrI
         EcggrTbWEyEstujKf4+sWPdJUMwi0QPUv6A2LoLVd+DJ1N069JzI54KfVuxCHOu6Msp8
         Q0Lg==
X-Forwarded-Encrypted: i=1; AL+hErGKpJVatf9Gm0GF2/8UMp2Thl2fB77MRTNNUoAuiFAh4TcyuVkntvDIQYR8h17i+RMbf9PT3UDsJ6Na@vger.kernel.org
X-Gm-Message-State: AB4q+uHWjApQmTphX6ml/fxhQVNgXdFi2YWlvtgUIooxeeE/IhSOGNh3
	ymt+RL4Zn86PjjH3QBP6lYCiAbjDiMoM0eH0dSP/6PYyMiV/au3Ksdt8rfgLL2yS88HUkptuqSM
	CJwmD5ljXkPaoPBd0+QnEgm4y/Nmt7dk=
X-Gm-Gg: AZFdTZfhWsZ1LGC/EVg7HKr8SRPov1fcwZbwdsLA7nqE5a/5xlTS4k3i2R7PMIynw5V
	+kfsV5v5TFES4UoSTxQPjqR0RTrWlUmwadIAY5repWTDCy1kgs7jwdxYs2+FTBo6kx5uh2IpL3s
	n0FHItQLFdHtuQJSfbR0hZZ3fsXH8y2DzhFNHNVKvhjsgj1A7RSP61+qcgxn/LUCW7Vh5z4fEgD
	oyy89LpBRXYolOXLDRYhj5wbi1p8qRPPvVWn7UY93MOsbouWAqhM2fVhat8TL7VSmtMQh8jC71O
	7HAbVl+VW18C94Yxk5bLHysewS7a2SZou3/e4cqwz9br8hLVjvo24HGxzzBvWrEqWjj91ukY5dI
	EXGkkUXlsCk/WWk+Y8EbrehvbEUF3MDhic9rTM8ii3RDyVCyUcihuZaEDriJ63dHQYAfW+1WFmL
	EOATnMIPeSZKrAz69w0g==
X-Received: by 2002:a17:906:c150:b0:c52:5d33:2dc2 with SMTP id
 a640c23a62f3a-c59ea5e33d9mr151512466b.5.1797952707579; Tue, 22 Dec 2026
 07:18:27 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222132506.337248-1-jerrysteve1101@gmail.com>
 <20261222132506.337248-2-jerrysteve1101@gmail.com> <sashiko-outbox-284400@kernel.org>
In-Reply-To: <sashiko-outbox-284400@kernel.org>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Tue, 22 Dec 2026 23:18:16 +0800
X-Gm-Features: Aa3M54pbKrbHr6diCRp5A8F6nhFa8W3cFTJftNtGrpKlE0YmHEe5-lSimg-qx8w
Message-ID: <CADOC9A_y54JCj7PyfHyxZ9Tzo8LwHoOBuN0JR51cbFB+D12WbA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: leds: issi,is31fl32xx: convert to DT schema
To: sashiko-reviews@lists.linux.dev
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org, lee@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Sashiko,

> [Severity: Low]
> Should this schema declare the issi,22khz-pwm property for issi,is31fl3206?
>
> In drivers/leds/leds-is31fl32xx.c, is31fl3206_cdef sets
> output_frequency_setting_reg to 0x27 and is31fl32xx_parse_dt() reads
> issi,22khz-pwm when that register is defined.  With additionalProperties:
> false, dtbs_check rejects valid issi,is31fl3206 nodes using this property.
>
> Note that commit "dt-bindings: leds: issi,is31fl32xx: add support for
> is31fl3236a" later in this series adds issi,22khz-pwm but still forbids it
> for all compatibles other than issi,is31fl3236a.

This was already addressed in my v1 reply [1]: the IS31FL3206 does not
support `issi,22khz-pwm`.

[1] https://lore.kernel.org/linux-leds/20261219095622.112833-1-jerrysteve1101@gmail.com/T/#mfd1e525fb2d678e6b6663fcd605997f19bad210a

Regards,
Jun
