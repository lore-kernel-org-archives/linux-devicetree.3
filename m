Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581462;
	b=2Mwf4amHJpTLtYgbB8qWsf4M8aJ9CnfCrKRHgDbt86FGk0l/nGADf5nP3dG42coENhGU
	 cM5maXKijVQ5qhelOoU4y/Xz1QMBT3tkhmY78VAWQYl6Q2usVyDoFMHywJC7YqFaKWuO9
	 nOs1JVo0r9zhGkLDMCMOLgl1xtZxhMmdRbTnuHamVXdoE/0B1rVrErXUcMk1XyVACTwYv
	 +6OkYOzbBe6YmEnTCz8EETOJtPiATAI0aq0aqPnEnzO+w15pcbiCa/HT+obUczYNaCeD6
	 ZRx0/z8bb0Mu53mVF+qukBO9ac9PSr/rwBawuZh7syHDE3UPmW97WcHqXmuXUIN/K5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
	b=lyHnJ/H1CgMnAqmirZv3lFulKe7CJfl7s/Oxpa1ObColAvagyAugvHACY2tVV/gxTXgm
	 AfYOs27YsrgYpVnozdi8JPy2kadrPldkZKxedULc5hqoJza3QSoAuzOuKTnAJ3HW1RoFs
	 GPx0l5xx5z7Itp7omVrnPBzrsIH/SGZpyf00QOJt/kAUg8MXeSRx7lpzsznCbkGvQmq3+
	 uz9WHfsu+QyHPnUg4D9x7Aji++cawAD3ctWdY8+QdRBXq0nPHD+3i+Z6TQ7ncxdgZz6Eg
	 wNke+0qM8wdVk2eSqu+CSNgGoBPxRnA0xD+K5F+LB2oQSJR7WcQ/8Ne2ko3mJbcOnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEF7606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 18:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEF7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zB2Q+XmE
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso3883548eec.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 10:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581461; x=1797186261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=zB2Q+XmEKe0VPECOND4Z8qdd/hgVZtiqG9iqOgMAp93m1qq2JbpOLWsyYQ56e7WKNq
         3F5ZDwmDTkb3uBwuR9QVJ6Tx6mNEbunziV4sEUZUpnJ8loVnpwKg7p/gFY8XwG52BPlJ
         EWHXSipAgesFnicTleLI2YxI51ujRNwVzVMxKTG6eEcIIgr/bbd1x9uRZLI7m7ggRKGv
         Wr8Du7HsZfqBKdNu3pxEI1xHWl9VgJjULRlJdAhc0nzFDxFGPo18dsJQWwvu7Lhon7Yf
         a72JqrR5X6Id6lFQP4Ew+e1jhMiBgdJAo5MFgM4mK5Ebzqn8lA91llQEDx4IM1yigNCf
         eoiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581461; x=1797186261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFgqZZ/QvPsBmAAw+qE2mW8Ppw4UCRHhSwZh7Mf1cBo=;
        b=I4tDGfZfk433FIicbhpsFGs2zsm2C0jbtOe9ZkMkk/pFQLGXdlw7etc0nhAMg2qRIJ
         UwO3aAscsQF3bI6z537OxYhw0B97DX0S4zxLlDo6qlLmk0VvVOwKKeP40l0Lmz8qZYey
         /FoNzNRiRDAOCp3cEpjQXvv2Y7nlkAeQ+P5Da/s1yG2w2/JaZyoc/ix6MwKJGoFCx5tP
         q7xqeW3pm55YDBMtyQM2YhoHzRpwUShaYEcXC4EqxE2o0muiNrzhuKh3jNwp1VMaXLPW
         LbVLNqGMmzfQCAtReTE6y/hKuh76bKMuYM8mw9Eot0ZA+JydfLujlww0jfLsQn0gVt3I
         x3sg==
X-Forwarded-Encrypted: i=1; AL+hErEptCwD0Ra56m1tES9NFt9MD5KRrY3qbSPdPFTsFWogs1wnocMYzL/6AyS4fkZVmS3WOY9+fv5qSpPV@vger.kernel.org
X-Gm-Message-State: AB4q+uF187bX09hlaB7z0pOubasqoImZ9FDI3hlpGbH0yd27Ygvgdcsh
	3FPwz6+u9PDWkTl+qCrnax/0j+kV7kCd73gDaNU9Xpadi2cNIwwQVug5
X-Gm-Gg: AZFdTZd3PztZ3CIwJyUjD0XPxUJFipYyk8q4dtEwJscmhBRyMgPTWHkZT5yhDrJkcPM
	4H9L/9XO2Tz6xyoeBZba1if64we5F35WvoM8Yp299UkiEjmKWOAw966PgUVu9fEQA1wa23yXWTj
	gWlG4RsmuJw0OTwDnnSDcg2I/E3qStbnCdpmJwCqdP7rTGqGv6GEDyFGOknlNrDBkoJtd7Q5tv1
	fLS2JKNZTO3dz9+P26HZYdMqAeLw3NKQHmihx3OyAlSiNQ9xJC2z9KgMTufF5maqfFzKy6m53iS
	mOGgTBsgg8xlSb2qBkxnPg/HGlVNzMgJWMfTd1XqgZZNdqZJznVU+7UCpEHfJVggvNSUkRfbvGt
	yJHfUaFb7Ga/j2uUP/ZCnRkuTWfzC0o2jScXEUN/rCfZqFqDavwRvLk2M/k01I96pM3vbEgwR6v
	UN2AKH0Awtsp6mY4npCiwli3NKu79brPDO/CwQFLyEfiwulbHe0RNM4aZ2rXi61VsgkdJ0guhph
	5CcWM1EnVu5yJDPNZilhErWPnY+VgkH5+ziJZLLI1OUzbQEXGbZ+IwVcHIzY1FLycX/mkBPi/66
	2IBb02lh8FwGQsGG26DjAL0NCqlfgZ2C5jdK3L9Ck+Zan8Q=
X-Received: by 2002:a05:693c:60c6:b0:387:428e:611e with SMTP id 5a478bee46e88-38752147b1bmr8857530eec.23.1796581461450;
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:21 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 1/6] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun,  6 Dec 2026 23:52:59 +0530
Message-ID: <20261206182304.105150-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index dd7996960de3..ab46a828f9af 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3

