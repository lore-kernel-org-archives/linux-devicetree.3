Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524246;
	b=3prTOUpE0jRii8nQeN0DWUPQcVHBRicCoktqiPK57DVRq0BI7hPITK91z8t/ofzjHRkZ
	 8QnP45gk7Xc7AQHOw9D3QIIrIFbwd+JiQ2EJbsr4e+KXtotOu1JIQGBNCo0TwhoLGmMcn
	 mWFHDOabnihFMNlqFJTEhif4HfmV8kYUGgrqjgRNN0Y2OOdDfx/hT6Zt9wE0g/oKryk6v
	 Iu7U470NZPrZ8/7YYY1Xl/IIej0l845Wp1fHACEs15Whh+xeOnTl+DDh2n5Ozf0lyiZAV
	 UDl43C2xnYIAQb4pQiu61RG+3VypuGWCvSo/rABNBYPOi76lwNwh+b9Pih1q9l0/Xug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
	b=XWSDBC2j/6XY2Z0Bq1Q6c75UaSNAZh6PPK9i0ariA/6tkXlAVJnidZlehPluC0zNJNGB
	 Bflj4z7ZF0aI+rIofz0cognWLCR6ues08FzpVNKT6+6Gbd4OkkZBrPL55rPBC+jtPxPvh
	 ak5pLFFdhxzvL0/Nvbe8G9qbdOCdL8hXAX040HnpnXAa1qcBWzPdxZOaSW8C1uR93a9oV
	 FcHDFrQ4prn9qqBhOMagNaPFvmzw4fes9trwJDyst3fXFF45H8dTvlL3mqipVcweJn9ad
	 WTaMVr3Abne84m9lVhimH/tC8lTgsS6ZrZDFuJ/lp93FRf9Uzy8nN43jTyTy1Cx6ZJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m13xSjNQ;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E59D606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 02:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E59D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m13xSjNQ
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a07078200fso1193045b3a.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 18:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524245; x=1797129045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
        b=m13xSjNQ1oYkpKtLFDowRtZGeDIoIAYttCxe1EzjMNaZFhWtkQdOyZcrAR88C8418q
         SgjEAzAZVwegfZW5q8jZrlJpCBTqiqPpo3ZU9U6JXlFlVHz7HrWpw+O0nd8rikkBF+HR
         JlqQRhesREJ7KxPtyH6Ivkp2hv3BxaH7k33jNIGLIc3wnO1+VWClRiLMq9PcAr+FiOu1
         sxv8A3hJhRFm32bdtWn/zq3PJkrLRmniIueYB+zjI9hS7SZdZSyS6BDxnoPYgXUpzEKD
         3VRbzsqkTK1ICbKTjJKZzRk+zSpQKKKhisx1Y6GynSjae9k9kwSRHzhcqvXfwXhDCC4V
         9pQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524245; x=1797129045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iEKpVFQI2JNDFllkulPA8da6eQo09jJz+7OOu9tcXVE=;
        b=rECDAL3GOkW4zEkjUpBKLCBa0N2kbzYHRTn8yiaCrWO0BNFnZCNI8kL1x41Apdjonz
         XYSgOgB58EOaPvfizP7ig1qse3zey2H9AgJxX2RblaynHHVU7/4l9OInjUVw1FuyjZu9
         0fUybNs2gE+q9/iGadgfgI7wvTfcbPk9p7THYtTtswm82yLNXMCloc3KuEYh1x6Vc7Pi
         jHnIQ36NOluB64YIOwqeWUEy7mZFtpdvoC7869eaiyoytpJJm28+SiZefqhQ+eZYLBur
         nPZsp9B8M3wZ3Rtjb+79/AyHkSg2+W8BGPzNieqlde45WPiZUOCPP3Tj2UUApVuRiB/r
         gW8w==
X-Forwarded-Encrypted: i=1; AL+hErGpqWo1Xs7oHOlV96xrRxJqL+J4IWg4CNHEdViWPpdupNdfCMNjAp8HU44Lj+rCIRuhSALb/EoBXPpN@vger.kernel.org
X-Gm-Message-State: APuU4Z/ukQUHNkUnzsfuNGOfqfzhnV+RD5V88K2xNBnn7XwDrsIXaGgD
	DE5jtw1S7qCw7VLn4W5v4h7Z6WMjutdRIODG68BGjAvuunsV7QgSBh3R
X-Gm-Gg: AZFdTZe9kC8P71sOarJNbTdmdjOoKxaV9IRocr2LWXFLExCXyKU60CdhB99+NOcILhg
	2Ta70jRyNQ22nnd7lIALkNaYjbRUaIenabh1FpHx0xnvkeCoCgDcBuLSRIgwRde5BKwA8MgV57I
	Xthjh/tL90Ys6nzfu+SLxZXUd7P890jJ76P3vlE8V9u+h2SelZRoCext9DP+/VoJ34MCXcKdQui
	X8Bc2UYdFoRBtHUxzWxXf2re4LXtPjxFZbZq0bAjulJaaSo9Zt7n3/OWHybCoLFKCx9+mMWb5qP
	/h4FrEtxVFhNtdLm3buGl6YhyxctcNl0wQ5c9ETJ61xYlHC5qZzz+t4VtqSRJ5OQmZq/00QzFDA
	M5pj7h5wMUbA9MRCdWhwYpzcjYnH9nYfmL9IZSB7uVoeHdeZ8PwMR3zhPUbTK+fZ3ML14fqg7LO
	0DYRGcT0f/3exNjdPG0N2qB5VQcZ4c8Wsgxt4O0zGt55vAuZ5YTen5bI7Tx7+cUwi1gifCAm+kL
	R4O4u5UaKKoshK8lp3xaXaduPx3QVtJ5OvKRmRxBPbatuTGYUwFTiQkWswTsR19jqmsVove2BSC
	kzL7ZCf0E6Yb8laWDJhgT7vzACgDvQ3Ytbm8oFbhpN03ECzU/MsQSJqroA0GoVBc/syatE1raG+
	93BVIN+NcH17YGXNUeqvzyhI=
X-Received: by 2002:aa7:8892:0:b0:8e0:91dc:994c with SMTP id d2e1a72fcca58-8e091dc9b1fmr1441276b3a.22.1796524244798;
        Sat, 05 Dec 2026 18:30:44 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:43 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 0/2] pinctrl: starfive: jh7100: validate pins/pinmux groups
Date: Sun,  6 Dec 2026 10:30:33 +0800
Message-ID: <20261206023035.36598-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The JH7100 binding documents each pin group as using exactly one of
"pins" or "pinmux". This series encodes that rule in the schema and
keeps a small driver-side validation helper so unvalidated DTs do not get
silently accepted.

OpenAI Codex helped draft this revision, and I reviewed the result.

Tested with:
- scripts/checkpatch.pl --strict --ignore UNKNOWN_COMMIT_ID --git HEAD~2..HEAD
- gmake DT_SCHEMA_FILES=starfive,jh7100-pinctrl.yaml dt_binding_check

Changes in v3:
- Fix the dt-bindings patch Fixes tag to cite the binding commit.

Changes in v2:
- Add schema validation requiring exactly one of "pins" or "pinmux".
- Factor the driver property presence/count checks into a static helper.

Zhiqi Zhang (2):
  dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
  pinctrl: starfive: jh7100: Reject malformed pin properties

 .../pinctrl/starfive,jh7100-pinctrl.yaml      |  6 ++
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 2 files changed, 49 insertions(+), 18 deletions(-)

-- 
2.54.0 (Apple Git-157)

