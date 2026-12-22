Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955690;
	b=AiL20SFEI+MCGJbhu+BKoYRxtyQTxLdBgWBDeTyfvpKhRGL46VthVNDOd/2J4lzOp5m4
	 /vfpUp9sO358GjsYRXixSTuJaX4ee7Oymi9EyI/xyutmYvgKt0CcPSoEaVNybIZd1apQj
	 cCW5elVVOu5OlExXQe6QXxSZ1bEIkrbjzB2gYZNXE/bOxK9K0w22rjIKQkyGX9LXaUgUi
	 aTrjPjluEE25Th6WbcaeDVEYPI1IxjYha1pi11wSfLCfASIB7VHs2PuLWehg7pig9iqkW
	 B11Of09sN6oZSLd91dNZsgpNGXnt5gicNlpdihl8xvRjWiHzOgCLWBCwdoBEFxQDqkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
	b=pyFgvIJFEXCAI2KQWfCGQiSzQkrLw7cd6EJl0KZejA5A8fcqEzxBWkIGV6GrYs9QkN+Q
	 oo57LQzOCodWbvZwCO7D4suUYGfTP+YmOSzpszi62SQKle0L3ZBWG4hKg2VxsgDLB7y2Q
	 P1LZ6cVE+ieS6j7Y9xw2YCENghsvMKEG6QH76jJ41u+DFf4PzAfBIWSBLfkW/hJRYoBdw
	 nwA/QNaIs5CtTnJdG3HxFSI3tpYw3sCe9AlogtlIZT4AcoAvCzV0KvDxiYRZYgynskRat
	 XCSpYMX5sSThs/ZkkO5KOsMY0/VCXvWIaKfnP1TaxVn2Oq+jFmxRDlSHJTYbemJ1+Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D5A606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 16:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D5A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmzP4daG
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-51972b23235so462999fac.1
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 08:08:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955689; cv=none;
        d=google.com; s=arc-20260327;
        b=f5br07bNMLqhXibFOe1PYt3afRICdqItI/V9s2R3Kpc4p0UmGaa1ADixOum265TJoE
         AxOlN24R2gXXrhWIAh/MrHwP4VXSKAaieNONGhZ8k7LsnFHJ8t20/mwvmXkb5DcqNJJz
         zTxLh3pmADaup+PYlboraMRHltDwRZM+RFEW0K7tmsAPY4TMwRCrGV0J4rNEpGl1Ztcr
         Rk5OX6moXDIeBtMVUFOMF3EMj0BEmcOVa7R2O4XXFdy/J+WkpHPyML4E67TNMzIiK9lv
         sWnHbvmG999H/3R+bXiKeJ5P3qXXzI8hE/VVeq/txIA/SiltyjV7C9j/A2NRjLPrTyoQ
         4UEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        fh=wvlcBFw7d1O7/5c4eh7Oi7iNuflB0JJTa0Jh1NK3Qa0=;
        b=QrEZfmbtzoDhxYOgOYuJ0yUw09fljRgvfQxDt+7R5NPYD5RjbNJQ9iVnANTd3EJK1u
         Qv/EJC6sVO685spA8PhoeRJ7kT9tdL+aMXglNOjiDSP9AQTkyAeIyHj1jwjr1yvrjjcF
         f/tfZbhvkFLJy0Ia8FN9KwuBvENE5le4qRlyvOgezH285XQSx/zmMAVaqMdSOFDFDcVG
         mC13ps/NnSgaqGXWj4W1aeRf23ZUYMQZ+tqR21FYCOfqE0A5LlWC6hL2qc0JM+tk0/w1
         A5fGUpDlDKuxKyhISBd8aO2769U8VroqHBR+Oxo4j1S5GESP98jSW1YJwhTevfiQldYQ
         46qw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955689; x=1798560489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=pmzP4daGsKfBcUawc5flEmoEvonuM3/aNx10AP1jMtDQEOodHfP06S6mPgVJ9o/LyK
         vDgUi7SDbXN+ieW8xcVtgaVRS4DTveKdhZW3zYWW1KWuVbsdLeB62lP8eReOl95SbFwX
         dDYMeEF6hxoDZMUHqUoLf6tdVHTpTGidzWbrip/UFw/O5W6mTeWJno+kvUv1BeONHCz7
         j/ttgOUARmmFeXUbebPGrOE1j1uyGe8UW1o9ybcoAVu8dmi9WDUCy+tKNXVsuVnzipQq
         75qQFVI9wCICJc8dSaLGFd2ex8TtkF4Z3lvl1qaFjiq6InniU/5tpl2GvCm74bDk27R0
         lAxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955689; x=1798560489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CjktddRfJ4tRCihE+JlKVSmd+yPlvDIjfE3G4UojJ8k=;
        b=oboWVluiFiBOEitIKHJ3fbZd0yUqohVzFQ6uLmRztrTskmp08JaphCsowZhNWPkJ68
         V8Rznnt9c8F4kI9tzfrNZWzd5oyp19KeYNaRrVLvxYZSzzowe5UsrsLRakDaSR6UbkTE
         jmgLn7YY+38HjahA5/kypB/m3hCsmuBJGMZrxCk8rrKvch4B+7aeTpYblwRSNlSWP1f2
         IHz2nzafQryudHCsFr4G5wsuJOhIKbDA/2p//umngki3kMdy4FQdGYQWHytIZR77K1BL
         poTLWw0u6AMS+EwQIs05+qNf8AEc6OXjKruiPKWy2Ap6cm7Fdcgnor3smUZBqjJ7agZg
         t2hg==
X-Forwarded-Encrypted: i=1; AL+hErH3bmFZeKgjtO831p+46DNVA83QBxRKRxYUbSOuwMbYs0eHA8F27RKy3GTlnYSw0I85UGmDCjUSjFZj@vger.kernel.org
X-Gm-Message-State: AB4q+uEp+X2MpybvVWNFgqZYVnRG38XoJTF5DzeGdFPr/SxmW9rGakwr
	+I+vWSV+v2VZNRAPoR4jWy1dxgZVIfyFwJjxahKszBF/Ruw2YO68H2xmUnGXmtYqF522Fg+YbOB
	BSlZuYuXAZRoMifufV3yeX0brsjJbICw=
X-Gm-Gg: AZFdTZcefPz7LbnBhJuFifpBuuiErT3DUzbRyHQLhoYGcWz9C0kG1HwXfQIUctKPWaT
	pSLRBMyVzrO++mdqzksdDgYcg0qcECEoAWc1nRPJC3sf32VnfXLJfS911ttoYWAwECAbolrVG7n
	Saw/8uNemVm/lWBNa2l+3X314lwzDQlnem1PB5hlXImPmVKwoOTjvkB98VKqREztMffR04oSIXk
	mLZ8kksPVcWpqdzWuVmiLlp6Hb9cN3m9CJ8GyQD2YeMFUAkEW/nMMhZ4Lm9XctAi+9AekDw8E2u
	wG5YaFGzZgkDVHg6PEfF16XPdeH7hF9CpXYQVgyquT/o1uqu8mL5NzSZQMmNqNlXuvJlESbZMMN
	tZRepE1G3aJPX5f+kxedrJKlHLyETf6UstXh+krNBJMUVyujqS2FoWZXH
X-Received: by 2002:a05:6870:5cc7:b0:519:8e28:1dee with SMTP id
 586e51a60fabf-51a71ae233dmr2222272fac.3.1797955689512; Tue, 22 Dec 2026
 08:08:09 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:08:08 -0800
In-Reply-To: <20261221-debonair-voracious-guppy-3f323f@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-1-98160fd7eabf@gmail.com> <20261221-debonair-voracious-guppy-3f323f@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:08:08 -0800
X-Gm-Features: Aa3M54oodZfcg-Bymlj7d9qYsrfYF2vNRkCkj38gfzrLZQGhm_KzvNIR6vj70OY
Message-ID: <CANiBRxf_CsJNT5==gTqA3hzzvgBR=RkFC_=iLC1UXVnu_y1n=w@mail.gmail.com>
Subject: Re: [PATCH v3 1/4] mfd: sec: Skip IRQ handling during sleep without
 an IRQ chip
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> This does not look like right commit. It did not touch the seq-irq file,
> no?

You're right that bf231e5febcf added the S2DOS05 device support
without changing sec-irq.c. I also got the no-IRQ path wrong in the
v4 commit message.

At that revision sec_irq_init() returned 0 when no IRQ was supplied.
The PM callbacks could then call disable_irq(0) and enable_irq(0).
With an IRQ supplied, S2DOS05 hit the default case and returned
-EINVAL. Only in that second case did ignoring the error matter.

> Honestly, also 360d15d6ef6f is not buggy I think because each device had
> an IRQ that time.

I went back to the tree at 360d15d6ef6f. The I2C buses were enabled
on Origen and SMDK5420, but neither the S5M8767 nor the S2MPS11 node
specified an interrupt [1][2]. irq_of_parse_and_map() returned 0 in
that case. sec_irq_init() accepted it, and the DT parser left wakeup
clear [3][4].

Before 360d15d6ef6f both calls were inside device_may_wakeup().
Moving them outside the check exposed IRQ 0 on these non-wakeup DT
paths. That's why I'd keep 360d15d6ef6f for this case and drop
bf231e5febcf. The hardware having an interrupt doesn't by itself
give the driver a mapped IRQ. This is from reading the code and
DTs. I haven't reproduced the suspend issue on a board.

In my held local v5 draft I kept Fixes: 360d15d6ef6f, dropped
bf231e5febcf, omitted child regmap IRQ resources when no IRQ domain
exists, tracked enable_irq_wake() success before calling
disable_irq_wake() on resume, and removed the three stale kernel-doc
entries in struct sec_pmic_dev.

[1] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos4412-origen.dts#L193-L206
[2] https://github.com/torvalds/linux/blob/360d15d6ef6f/arch/arm/boot/dts/exynos5420-smdk5420.dts#L161-L172
[3] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-irq.c#L350-L361
[4] https://github.com/torvalds/linux/blob/360d15d6ef6f/drivers/mfd/sec-core.c#L208-L225

Best regards,
Jiang Tianyou
