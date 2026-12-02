Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254031;
	b=K+wGY4OY+aXKYMU7PtnVHdIYNXgXuHuiyUFGzzy0jpC+gJoLdRJmiGLGlUYKN9hVkhHh
	 5w3jAWPFecsgQLrrou7xYqGCY+zI0U3SWv4CHUHhvuaqbEbLFXAUExu1h7kvUrCV3WEne
	 pAn29ivGPvMAA4KcavzBvaJHbFYFSGVzjgHuAXFo+e7n8ImhdnnAaDOyEUg2w3+B8gjRr
	 WhsqvE0dzuTes5Z/MjxW/FXmw4H8lImwAslvZ9sLjDap6b932pvjcaTXtZcQtdBM/lHJZ
	 7a+zqpxYnn46bkiPFMHUW0Ozh1hkPPgN1tzigo9IBNczEa5nGFforV0hejt+tqp/aZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
	b=xv2OHFpKb3PiA0MeAGzTKHeci6BXuEZJw3qd/QLygwu5OOF8V8VGNNWP6MBU5orNO+60
	 c8Wu3gG2XzJuroaXu8AbKTIv8mi/2+MG+GESaY1mQSlXWZ6FEGUyQmhrcLrb5hpgc1j3o
	 IVFiyKf43cSJY05d2y+t6nOSp+hG++d5m4JNGiOrzGCbuN3z0nJOAFCM4gepshsdBEsH3
	 DWF2YgZfRohUz0xs33zS38T87JJKRgBgIzPs4Qy41qmciMm9+8sc1BjCeZXnkm8r5OJPb
	 liPJSa/06JD/aKgdtvY5knHIo0y6rDkqJj+7Swd+r+ekGWaI/pu+1Q3xF1BOu29FMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fim8bd+R;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B514606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 23:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B514606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fim8bd+R
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04fab527eso102670315ad.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796254031; x=1796858831; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=fim8bd+RQd0kWDBYPzTzTAyEYEFvxD3xDaJBcBIx2PZKGQMx5DBENFtJWZ6G9CPuKJ
         rLTKMRL/Gq1zr6BplyoIOsHe9V/jvfVl+wR7hrksys4GPUoWf5hUndz9Yrz7XXVCm1Or
         1Vt8GcY7rJ5Oqx9QJ0trYibQLyFWda0cIe986HzAZvMKJtr1w/rF+PGe8SXEN12U1D7g
         FWJ6b9MH/zCvEEJBmNIURHe+Oc9GFVlfxmgB4HWsS9ZpZ3+SIz1RyfMEYEAyR+JbAr6x
         hgIiPqr0KyNEpuxZUaXZB3cMq2tB+QOFnfv3fV9YqPKejvDtRmS/XJ7BR4K6/BDr74fn
         q2ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796254031; x=1796858831;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YegjZqH7bWPXHypW+67uEeurq5m15wvRc5NBdIdaTmA=;
        b=oH7Mhm5GZJJklzMtEIysPlu7cz7h1bxbSl6ggczKwg9izkpahwwjIpofPRo1EdXjg3
         KZ4J3xwiY/Fp135OmSiza4L4tGqKTFv8iRq7TDY/X+jDL5DnlG41Z5raTTktDL+jUav3
         W6d4wpn2sJfcuoK0dMt2KGZ3bqapwRbEBlASqQB6F3LReQgqA0psHr93mJw9gynHstmA
         IHAc450LHz7/PRf8XCRIOhQUqQJtqkOhMsdeym9/VY49EGgB+oJomBfY9QGo74v7DKU5
         8E9KuIXK003f/EdU5+R6VRkGfFsqvL5Y4T0FP20b8biGOSvEF7wLQikJdHv+hGqez8ps
         Hb8g==
X-Forwarded-Encrypted: i=1; AL+hErFkO0s92xCTzUqsYC4OXxylS3VzCqIBG7dz1NJ5unWvmBit9GVUfHpPut5hd/paVSMCexVNEkfN6r++@vger.kernel.org
X-Gm-Message-State: APuU4Z8m+j2S8mjqbUQkF8A+JayDCKwkFjYsBsDsb6j0pSF833Yq2pJ5
	7ACb0xKLnfLYIUWAW/hOOWjvSPhWSYt7xvkqtLbx/vvF6N2s6Z7QffuWPeAb52icP5k=
X-Gm-Gg: AZFdTZeqIa8IyuFkjRu0uNRUBK/mURmhn/HD0wAC6w8Xe2+2so10ikDNPiKa78gvkZl
	lmkRG7ha9iR7WyyCigL2pBqWeBs20lbZAdMmvAdZwxs0Q8yPf+Gf/NYRB0dspepxirIlmdH/drS
	l1iQkA9AwsP42tFqWN/kb2sdjSfgHsr6ZiPBAvA79kLvv46iv2ROvygNrtBVyio2be5x4Y5Cyli
	mViLlDJTHbsLwfvU7CBopEPflEJ2sBHA+nUEQ5ct7Ojdsu+WULmhJka916qdDz0kCrRf1VNfoSQ
	r2AeA74Hq6/AwJYNWi/92RcWfExWvUpRwHj6sy1X6M32HuZjtgaZvx9BXhi1GcfK7AoYiMz9rXD
	cBdyIxuTuN4aSUG11fNMX2hVDq/gtquaH2wtVnNbzGv5pAOTQUbBGlf9fnBtvj3O4YRXzPQfnaB
	rnCqnj6m6OoG+lwxtnt/R9vDFK6kRc3rXqKcS/OUiZaKmqZwdYo3I3j5TpmHT2EHRgRY9X4nR9F
	H4arl27p5fHvPiYhliLHq+kjLXxx+ZkJe3pU0oP65byAwc/kHIYi0xVmzDE4WZ6J6NKYUPjq9PH
	LY13JkMVlosFau1p6KZzVh0wpw==
X-Received: by 2002:a17:903:19cb:b0:2e9:6333:fbb8 with SMTP id d9443c01a7336-2f03f1cf443mr458686155ad.12.1796254030628;
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f03f0dbe86sm209206835ad.32.2026.12.02.15.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:27:10 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Andreas Kemnade <andreas@kemnade.info>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Roger Quadros <rogerq@kernel.org>, Tony Lindgren
 <tony@atomide.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andi Shyti
 <andi.shyti@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>, Paul Walmsley
 <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>
Cc: Sicelo <absicsz@gmail.com>, linux-omap@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Andreas Kemnade
 <andreas@kemnade.info>
Subject: Re: [PATCH v2 0/3] ARM: OMAP2+: Convert OMAP3 I2C to ti-sysc
In-Reply-To: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
References: <20261110-i2c-sysc-v2-0-490cda69e350@kemnade.info>
Date: Wed, 02 Dec 2026 15:27:09 -0800
Message-ID: <7hecbznu0i.fsf@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Andreas Kemnade <andreas@kemnade.info> writes:

> During suspend on OMAP3, I2C suspend oopses. This is a longer standing issue,
> in the past I mostly tested runtime suspendidle behaviour on that platform
> (including uart autosuspend). A change in the I2C driver fixes some corner
> cases in pm for ti-sysc based systems, but breaks systems using the deprecated
> ti,hwmods property. 
> To avoid that maintainance overhead, convert the i2c definition
> First fix the I2C quirk needed for these older chips. OMAP2 stuff
> is not touched due to its planned removal.
> After OMAP2 is removed, arch/arm/mach-omap2/i2c.c can be removed, too.
> I may try to check again if there is some safe fix in omap_device.c
> but changing things there has a very high chance of unexpected side
> effects.
>
> Handling the commits:
> In the past (e.g. around commit
> 42a79edd4a3dc1bb8e89fd2849f9e8e1e1c13977 for converting musb to ti-sys)
> these changes were handled through a separate branch to keep them in
> order.
> Here is a hard requirement of the order. Patch 3 can most easily wait
> but having patch 2 after patch 1 is a hard requirement. As the
> affected devices get their devicetree updated with the kernel,
> that should not hurt too much.

I've queued patch 1 for v7.5, the other two I've queued for v7.6.

Kevin

