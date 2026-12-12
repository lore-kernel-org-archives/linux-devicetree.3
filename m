Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079751;
	b=urTBZDLxL3FQBBr2zsc3RRzJ5lzEJa9zmjy2OUnxdSqSmLGUlEV0EJXYPZ+ocHiv+Iek
	 dNNgzdTP61gAEOrm0ukz5InNbi+d/km9/2gzJ9b0WvaEtFDN3ppIUGra9hpiLxpfpFOs0
	 9qEZ7Ka3mzS4vFhWi+5SVmvt+ghFyydc71wu4aRfPJ1ZRJdX2bLEvDCsVIWl3k9I0YwjA
	 cNyyO61qY47Tb0LXeSIGOp1zXz2I7N5StPo5ldFyGiPD8uVVZbnaa8+Zc4pazxTPzYaT+
	 0qqFuAi1Mn3peoozd5Aia8euEz83ApueOaykwKgHF1qkcSFY3QQlsI6JPlumBCD8+6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
	b=UMg17cbNtv46fNnIG7pf3mGwI+lmMojypJocDrKS/Fu7ZPpfObutzgmU4jR8EZfWZVVT
	 7zkuDCnHYIdudPUFa34cvK+hEcZR0p4jiSX79YPIJQSk/PtWvqIgQnsdKu5pSogRVP2xQ
	 8npFwYvN7YIb2EGgumPF7votds/IQFIBoG2QGrmr3IypxeohSJ1t7RQo9htEHuCntfhT2
	 shlESRwYTLo4C73Ib0XShnq7Dld/e3UxHZgksGVfwR6pvlow/JKozArMi0bsKqE9Bs1gl
	 LOcHh0KChPKv8coqjbQKDVOmJi2VDSEf/bxFDAsPDmB4a8GtV3pt7A4z9Uz9wdER4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix01oCb+;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B481606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B481606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ix01oCb+
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so2980383a12.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079748; x=1797684548; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=ix01oCb+HD2G8NBsUQOw6blg83mprB2fu6X0FP8JXsxzdlA571OT8BKz4nIiwBQlVu
         SrhwyELriciLuTtNDmPy7T29gZqHZ5X5XtDk2Ftfy9vgJaC7apQwW/SiS5nNOt0k98Uy
         HbQBwZtpcbedPbuuIiXy7zH0Nf/LKKu8CtqXyWhucSriJChixRz4LaSM9CI3Xl1ulAWB
         tHJ6DwlKIkUL0aKPLKI30vPCvduI8YnVatcE2oBbnykScW2u4yCb2Loh6cDpTsP8id2Z
         hh3+oUnmQJ22atTJhGEdJN/2E9UZxH4reytIv4vZ//PjsX139sGYz9HXs18v+c+b3ANm
         HJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079748; x=1797684548;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=BR7Ql/nSISwKdmrstyqElONRcvKYGPTtYVNEE6DvhHGxGxgtmec4N9EVqBw7tzUVE6
         7FFSt+nF5g26bMWc5FYcvtdm1F3Sy08yhRNd3DaPav+XQiVeLujpvWjAn+mNtjuhNo2y
         Mc4Y8eUGh9GPYqgV0i420IDl/ET5TZl4oipSAZsOiFe3LdnXyT8Ur3blQKUNaYLy8QqA
         Bxzd+3VEpIwghiJkqDqqtpQYoS9Q2w16rqD9ZYUfVS1MhrhEYl+qFRHAroq1J5Y3Xb2z
         VpMHO1Jkp3SwOkSzxo2risSOYCuC4SrqbakRpb1OWwJdFKq4HwhPfHBee45LEDV8eZEz
         xK9w==
X-Forwarded-Encrypted: i=1; AL+hErE/trRNEA0Na9sr6NNCy1le1t5cMT7cArTdYDHiLnPUfRvhfmPU9TTB8Pk1ChyyWDxBAgYt/w7hPh55@vger.kernel.org
X-Gm-Message-State: AB4q+uFmpVlchftXsMgIdsRJPR5fg8UwMNWwF13K934njU7uJ8MnWre+
	lWIRb7qrkAbLCfWnMjX1S8EHUE3nAAl2lVo24QWKPaFlLhqoZMZWAFna
X-Gm-Gg: AZFdTZe8dnYybEEDDasdlEfYTSkI4q7zaO09URo9HzOo6t+ZwFYUT3aS+kTb4RbVjsW
	P2RmGDyA/xS7HRw+HNxi5KIstepFiBaI8kh7xktRm+kVego5n8evmmbfdMMnB9Me8Awu9oCO79T
	8dY3DAI5EqBqUmEvdlDQTiCh2VwEEtVStab6i+s2p5sqsC4a4AIRpvF9poQcFeBRDAz+ifnFT9C
	Ne6WWuLTFQVKspwD0on1UBSkC+1+3pe0JmcFGFxkQGey1S50l/SMCV8xejUpHQgW6HsrUdSp0nE
	EkB5L1TBNHNLsLOt2mZc5nzlzml+db++2zfq7TICnumIY8pLZa6HaVom4EGL0U8tV+eRAsjS+cH
	X4mIC2Wr3SbtzSzV4DfA7U9YAt7Q1n591NiXIf1L70RjpzhviT3UgiStQBLpmmzTqSy7eNPxVwo
	OIw8PzYJK4kHa1/rXVlgoKKF0hYIvh3CcDVNHV+kjNHTabqZWL3XiepQbq4RZBL7jnpfQxHZUiP
	oO8ZLLu8ZS0prcFsh6LgxWSyfwn1phsJI2Zf7x6YKBwR4R8KdpoYTZxxYJve3rbj7iXcin+/F6M
	l08SdP1kpNccj+MkEMqe9GNI0bTlrPoq0gorvU9at8MKIYWVbSbjhKf9O8Gu5+xjp46j9t1AaA=
	=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102476566b.21.1797079748357;
        Sat, 12 Dec 2026 04:49:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950074sm189118566b.15.2026.12.12.04.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sat, 12 Dec 2026 13:48:57 +0100
Message-ID: <20261212124900.1492494-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-2-wafgo01@gmail.com> <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Krzysztof,

On Thu, Dec 10, 2026 at 09:16:52AM +0100, Krzysztof Kozlowski wrote:
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks! But I will drop this patch in v4: Linus and William said the
watchdog is a separate block at 0x480, so there is no TWD node for
BCM47622 anymore.

Wadim
