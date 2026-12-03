Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257144;
	b=XQKbpBPifw6gVI1z5HR6k0PcnU8xhmyCF76vNbbl9cMo/mQTLP1nW1OOTMu2N3THwQKm
	 mYmfhVEVM4H/K6K4qxl6k2HOrOjFTAHAOP3W/8EGbMVmzXNR/Z+KLdh9uGcP3kZyBgsaw
	 joImoOiQkdg4pc75v/7ObGRGzb+qOj1+ffowGCyLfhis+f6qgJNdFvnWssW78oEe3XcRK
	 burtuP6zuZFVcnbbwjG+e68fmbjSw2mNvQaW9d9wEc+mrwWZEM0BWfeoLY3XbJf7IzOdh
	 gMxprm8NQzOWRpJ7hO7KjXOKnIri9ynI80svmrfHgfC0Pfnff1Fp320gHy7SKzsZTFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=AphRSwF0RxeknpOr7V2wqCBHsBcjvK1nCe7AntYSvAY=;
	b=WVMH5M6GIXw6q1dUafl1beWtQ6CJ21K9oHE6HkQa0vnBYd+1fsPAkt/t0yrdWzvpqkh0
	 y2/Q+U7oiZ0VNWFGq0s+7QdH362YRLkycPAfLgQTvvpK22/pKpAAoUhZIFKFXlM7e2sf5
	 i9v6b3MgOjVHYcstCpORqMCSLC88UE4LcfFPpWLo0G/FvNDn8L9RT0j3yFnkfLMHdLhRx
	 SZOBp0OnuCL2p9IP3jnTtPYCBHKY5LO4hr/VcNM2XvuWp+LrPjxbIEjsIe1Hr28rdxmg8
	 Tl9V5eIK9ayjW7PZlsyyI/g0R9B7gS2fd2bgNrdsRTp6QlpuN5trg19BZTBb8WFhmXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S4uvZYxw;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D34606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 00:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=S4uvZYxw
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b439e37813so7473564a91.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 16:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796257142; x=1796861942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AphRSwF0RxeknpOr7V2wqCBHsBcjvK1nCe7AntYSvAY=;
        b=S4uvZYxw8VcyO9grMACoOCnJEcM1o1jutlURK1cN/qLK1Mwsf3vq4jwhJyYTb3caLx
         wUYGuLAqE3j3uxgOUUYOTPRzMu+NyYXRqgomwu/Tu5OpUxwqfuYObrKImg5F3zk6g/QW
         4GO8ykqhlH5V0IJ98g+jmJB4dEJv1mThRXPAB+REN78MtwZ6THh5wP32lhFYUqbP3O2L
         l6in8hk77zhFyJkAf5yOu1njjar6y88ZWP9DsXnNyJFFiNV8XfPVvAvVlARshOqLfXGW
         tDrN8VFnpDCdzjumLvnZXUGICC52qzkpbJffX2TfR0am0em4i8KYRSgkTYPvfxuVfL/r
         P/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796257142; x=1796861942;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:to:from:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AphRSwF0RxeknpOr7V2wqCBHsBcjvK1nCe7AntYSvAY=;
        b=lCNj1q2ORlW17f4/luvadrWsV6/wIuczA+VgJPhqG+VF1grgQLSKwa/z2gueR64TOG
         N7NW//tPbhXNe4AcWJEngWFO+yH20X7KL7HVFcNn6y1YT0E2CRtngA/THhevPtcoFpCL
         gkOKtj2uhS4/RPz8W+0+cG5Ha3E7I9fOj4kDaxVRn6AQUDoUPcjNyWBK3XSko2faTKji
         rnxi4wUcFdPz9K0J3rnpHDQDDCKaKFbOUuExaXAQrhd3khRwnh+J06ehAVPJuqaiFPiK
         n5f8dHUeJjjvzhrozpEsVH7lEsUsELW+4e1nqwOIxf/vKwYVgsEYFkUKfu0b82zIGm4n
         03AA==
X-Forwarded-Encrypted: i=1; AL+hErHQsc8Wh52kB1C9q2T69VyUK9qHxbnVDZ04sAomHbeKtYaYFYiSyDc/eMrTXJaoiCDabcVNwabk39LP@vger.kernel.org
X-Gm-Message-State: APuU4Z/7JDS5RTmnSDQ+D8vgukIkMWXAZGmE2Oz9P1qPHKCJWavdLBaH
	vUdoewQpkmb0zBr0npe1tHcBaFQyPSnO321ADnc6DVko6ShkzgE8nxURmSs0oFzuEHc=
X-Gm-Gg: AZFdTZdfEGF0YYM8FvaSXRn7bNgWZ7kL5qLOc7Vk+bSbRuj7zCyDtKOWJ0e3AMr62Sa
	UWsyCKgHzEH2emHjRf5GmRqKcwnalYwwrUO27gEiqN9dArUlesXdonh459hsyqIcP7DRxPlWoiP
	+ZSAHYMSFzGAX/zPlbyIO9e7/YPO5OxL+ImDblz3mpjBWPG9V3Sz/FI2siaINVqRkBUfXk64NkT
	amlGb56uqSMrRfbra6VWShahoA9Z691Qh28gemzWV1CtplJyG+xzk4JOYVP622VMENy8RDaOinP
	5v1mXVne0pV4NI/WSpX+0XphHweiog9W2i33UENXFS04x7TVFt0Fs4U4zDT1ED4a1n+oB0ZWf0t
	WFtedyPW/ZK+UjcPu3hXoP0xn5D4IMfrIpGtnU5aNU3uDIyQ7gHDsp4TpXVUE6lOBrWW/aYT7hG
	TrWcdLW/luZnu+bpxTwUYw7v7IJ9ewP/mD0b60hmOxE7EC9oUTCscn619NKl67qdk6hrBHvf0+m
	/VlOxI/jVqtFeAUMllF2WWyAWBbOD3u+MpLcneGQJFNKS1Qr/5WNTzMMR8uxX8XkRA99ya77mag
	vGJT0IkFCJ64qM4lxP6lsIwsG2k=
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr34193609a91.58.1796257142499;
        Wed, 02 Dec 2026 16:19:02 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d10d11sm1389871a91.6.2026.12.02.16.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:19:01 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: aaro.koskinen@iki.fi, rogerq@kernel.org, tony@atomide.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>
In-Reply-To: <20261130213825.3927544-1-andreas@kemnade.info>
References: <20261130213825.3927544-1-andreas@kemnade.info>
Subject: Re: [PATCH v2] ARM: dts: ti/omap: omap4-epson-embt2ws: Add
 temperature sensor
Message-Id: <179625714161.852619.8594892084072690357.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:19:01 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Mon, 30 Nov 2026 22:38:25 +0100, Andreas Kemnade wrote:
> The Jorjin SOM on that board has a temperature sensor.
> Type indentified by looking at default values and register width.

Applied, thanks!

[1/1] ARM: dts: ti/omap: omap4-epson-embt2ws: Add temperature sensor
      commit: 5e299f153a87c8bce75f29f3e6773c5f52c3d345

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

