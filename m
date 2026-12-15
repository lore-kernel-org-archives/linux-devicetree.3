Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797332721;
	b=r0oEJ17QmtJggllrBB5qbqyNGWB5617bQTU/N3JTOMgGsMXiiFcPKY9gIQ9CX/kS9W97
	 yYbU52fBDM2N0YaWZQVGeA2SBBF7YXoIWaag1Hj9wQEKuU4jxH4E4Jch4TcOBGcdO5kAB
	 NM73qYObSLZgp3y2Arx0nXy2kNZ0Xo8arMygzEhmqeQQAvbUk9ailTNJD7pIMduND16e0
	 sUy6NCxwr/ZQqVUrMD+pn0WD9AzlOAQtMw9R8l6E2iYDQuvxOAnFCj4zOWAbiYT8NJWFK
	 5BhklUG1tJzVuaMgh22gXQfMCb/o/PnKIhjKwibcLCfj8VleeRVaLvMAAEoUp1qPXoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
	b=PCYVnYLGf2Acu1g2M33J7dthYSyeHhwHixWCFzeC6eEgWjPk0SfppNwo7PPOPrSg9cKa
	 2hh+rbI7hBMlzpT0dofd4shWgMACbA75WwD2GTFMHO+ywyGj2jwCHvBcSX+hb0Sr+HusU
	 Kl06voBvUQdrSQ7UGCKWFqlF29XNEBUr1tVsIHjSTS1mV04g0SqZ/qIerL00GEjgtlzuA
	 6fpxLeBNXb70cPSy8WRrn0oqYsAJMkHTTNvUax7GkGTokBa2hnvzEwwhM+21MzOSt9ycr
	 vz0RUA15bFBy8Ln+o5PgOT503npcRDIeA/Xa13VcNKl/ndIdwu8GdBgdHCF50wo25sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IgV7nCcs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1540606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1540606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IgV7nCcs
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f05bc71e01so3796345ad.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797332720; cv=none;
        d=google.com; s=arc-20260327;
        b=MAy5+wzM6fHpSjNIKXJYfwpXU+i5KIfRdou1y1VwuPfGKQ8i44o4jF70vHrsxNYyT9
         L7WahtjfaQYDdSUNx4X/8olVyfEYVdOB0awx0V/H0B2LAOcfUYdlLWnH2L99F5KoZPga
         BGzLYIbae+yHBxgZ08jPNjpucjmlu7F02Bpb3H8FqngX9nK4zMsxKhXkDTTaU80Fsf4H
         1p+IkVJEK8q0vp7IIaw5kse2YW8izZaaukaAuNW81FROoxdMLE5nDWohH6kTADbxrmpn
         eIg4OcwP/Qf2XbP4NGokgFB2PEmdtRMg1IuEIQ8xFZS4ZLTH9uBVWqBp3Vhx1OaGz2jl
         H4Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        fh=LRxfAkPp9Ga4/uRgONrFG3yqZ9WpO+0Z7rQEx3ujnVc=;
        b=rdFyY0oNzYimLri724V1CT4hNk+WiLbDyjIAQ446zuKgYMt7Us9QsvDz9s5iIi2VcB
         1pHrGcfK1OhrqeZasgMnGRAmSOABt1dCqFSuS38EWkxK32HGbusP33hl12izcZYUxJEo
         mVWNp4wx0laUMpO7PCqzNPyRZPSTdv9XzTphLrD/DRAIuGYXOnHrSFx4hYNOyEVLJydW
         KiCjAWHaVKoI4BqwQRLoUB2G890iWevQ118p4KIeVTmKshCGTC4appqLFwK5OOQs4uO4
         wsXRgz3Pbog2raP64ksNAy0qA/4zBqFnLay/tHLJSZWRydSIboFVAAV6PfL3ENR8vE7b
         3z9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797332720; x=1797937520; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=IgV7nCcsE3iSi8DxkQG5RSpS09jSy05xnJEZqcuTCTdK8Bf2T8G8UUs71xxw123aUz
         FxPIlWm+S2lq4dMidHanxiaW9wELuEjRVf3tKVj4QoA6QL0WI/q1w0w/3WgS2q9g8gj7
         kEeYF8EHMrLi3Sr4/qrk54N82litINjek3GUnC4hatOpkUZnjyXP4+pHN1q2fT9MT6wB
         k127Sh823nuvl0oIT4Od1nkECRK0ubxQYVnrlwmYf8ic8vE7rQaarVwYYMIwK7eKJPOt
         /csqp+QSsL/7lHmFV60RAEZXtSgsEjvYlZuWYStlX8Q7jIl/oxkQU+4TS6YlSegh2yXx
         Pp3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332720; x=1797937520;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OV9LVEnQoQWuYHX85D1Ml0kV+W+Pzu6UpBBcB4TglUQ=;
        b=NmUugmc0HZ2LHN/n2w9QE4fC8mwjNAg/6BqIUifyXscvGXqvvmqghdlRYPv1Lv6SKG
         +TbNlUyK162JFjlpIA3qPUvsbduPIKMWkJPAZJIxjxnpnr9y7kh6hpEJMXwrACKafUj0
         by/cF7l4/apcnJx3EUtxwB1VMWYpeyFtDMpB12e5uglPPG1fF/k/VJ+KyRKkpgXYpD6c
         Ke9m3W2/S4uZDb6ajItEg6teDn15NNQrFFMg7q8+o7rZg4EGTJw0vLjQc8Yc1KHLpSVV
         ssmhmNEf49OYOQmsVGP3HfeHpYd4a8BRDPmWIitfgai3UJVfVXVKq9ckv25BR5dBavu8
         Cr1Q==
X-Forwarded-Encrypted: i=1; AL+hErHY8edCAworJ/y8VMcEK+o9X8TGLxG0nz7vkwKb02PZhyQaLiXY9+h5Ys2/uAx8XYJmPy1MLcDx8E58@vger.kernel.org
X-Gm-Message-State: AB4q+uHTJdudoBaZx+en3pZKOF14rlb+F6acSSaSPn5DV3QhgbRDQ+8+
	0M1v9SqZ6oLXhe4hvKiM6ukMdKrFkmJkECQoh7z4GM7b8GvBDQSrrKEEmbHmkzBAfjUsizGCGCy
	OQ4epcvMJjzvUA41m8tNRy+72dcyRDeONtaZ6KpGwyA==
X-Gm-Gg: AZFdTZehSvY0GA5FYfQ2Zh4DfSMKRHWTf8HyilRjGhX4T63hHd8agh5Bgkx5N4WUP2o
	d+9UzQbW4AnxTq7ujhJ7Lf/qzTC6PKlNIlinIEFOwXFK6vBIoVFUrkXUFQwPb0ejvF9q1e8hAQj
	X61rsb8Rsp82FIMLjeMmHvIHgQQfIDQfpLCsE8tSqQikbiHqtpecgIrXHWWffdJiw9lmFkLxLqP
	4akybfalX5qftHtzOs2OlBrBAbRbwbLCIf3Q9Cq9sYQnLsghCnhhgR+SiNuWP5MZt0lvI/wCXG1
	b7OFIw1jNfyFuop4c0T9A1nyq6voukmIliadt2IO+vOj3rE5GLjRnjOPqTsuutNtZYuq+4tgnfQ
	YVCUlb1nYbJuZd2YdB1+J9P0IALfqQlAqZQrfqDchHIXYYDoMv5Ddq/32
X-Received: by 2002:a17:902:da86:b0:2e2:d09f:d770 with SMTP id
 d9443c01a7336-2f4a92cf467mr82361575ad.26.1797332720264; Tue, 15 Dec 2026
 03:05:20 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com>
 <20261117-mt8196-smmu-wrapper-v1-2-229f04d9f693@baylibre.com> <87pkvlovl5.ffs@fw13>
In-Reply-To: <87pkvlovl5.ffs@fw13>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Tue, 15 Dec 2026 12:05:09 +0100
X-Gm-Features: Aa3M54qx6g0D-TiSEE50J3VGtW9JhUz_0kk3h1FVu5-svJNqwBhSUZhmILWrkvU
Message-ID: <CAFGrd9rpU+HN4V9jQ1ZM4yCJt-X_ewMWsOuvvPMqJcz7CCgjJA@mail.gmail.com>
Subject: Re: [PATCH 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Radu Rendec <radu@rendec.net>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi Thomas,

On Tue, Dec 01 2026 at 16:43, Thomas Gleixner wrote:
> On Tue, Nov 17 2026 at 17:31, Alexandre Mergnat wrote:
>> +config MTK_SMMU_WP
[...]
> Please put this next to the existing MTK entry.

Done for v2.

>> +static const struct irq_chip mtk_smmu_wp_chip = {
>> +    .name           = "mtk-smmu-wp",
>> +    .irq_ack        = mtk_smmu_wp_irq_ack,
>> +};
>
> How are interrupts in this domain masked?

They are not. The wrapper has no known mask or enable register: the
interrupt handler of the MediaTek downstream driver only uses the
status, ack and ack counter registers.

The sources are latched edges, so the driver relies on handle_edge_irq():
a source firing while disabled is acked and marked pending, then resent
on enable. I do not see another way to handle it, but I am open to
any suggestion.

>> +    chained_irq_enter(chip, desc);
>
>       guard_chained_irq()

Done for v2.

Thanks,
Alexandre
