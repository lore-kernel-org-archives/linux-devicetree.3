Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835930;
	b=RaChxGy/OpUSqazL/nRQp3KCxiwY80/OrZmWcPfV9+YLNOD+ea0A/q8n0fc+NwInp8Xl
	 ExlyqYoBWFe+VAYzoax8C+YfHJXiJ+9O9C0oVWYavXQjxfCYq9UpCucqCVIeVruKJgvHb
	 Kf4vSYetG8VTG6g2yqWBsjKR002jcdV+gwCRxf0du0DE2cKhQW79LpxYmhMyuzU9XCcU9
	 RceT8Da5GzOMsVf6N9nWFfXWYp+B9BqIhpt+2QvlXNo5QxYVkkr9bYG0nfdb8ZohLWPYT
	 /szr3yLzPZDNsXczPpyai3VlumF2QqV0BoHEbGLz5u7FeOqKIe7fuI3SI+Er7wGCZDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
	b=pJrJPmCiETAss+itplccSsPhfjlZtAIqkOMTfPMyVHTD3BjQwGl4F0+LYuwlYm5xGHi+
	 yBSWRx+657oIT+Kd7ue0Z7e32Dp80IboEaRDDeMXH13l1BcT439g+Qg0bB+OFTDuSSvhn
	 4AAnhH5sFC5hwTXLTsSoVvX1uJnRH/n4twy9WxmMWMRmpiKaEHSeJcQtz+uwAriLSXXiL
	 aMaeN3I5vl1I0K8A0ix+yHJDfFiWlC6yoGvCdd6ctY/9X8Q9eaSpPZOqhkv0b9sKzQp2W
	 mFE4hpLPmqd/oCkHIXSj8dV6Chg2pEHmCx+Z62iHPozrw5FNhih3fF3DyyuWjVMibOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZVjE8Q0;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E03606A330
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E03606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZVjE8Q0
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso9760665e9.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835929; x=1797440729; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
        b=CZVjE8Q0CSD0kbVoFPoC/RH5UoRzYnyhcXmvaSRUSQJ50Lm3wXgfyzlIxdhbjQVskZ
         qdAb/a2lFnCoHqSniCXvPTjo5q2DXeXWM4gF38Oz7vknPegsKnQOu+mRtBAw3x3KYGei
         0PB+xE2E1ZJ+vV2+vWbwItEo78P1qZ1is71w2u69XL4yL7chOzzgEbaXzUCbFSC6sehd
         /py/i21PWNbcSn325PoYJyVhHFNCCVORDCUVoE1zWJ44/qb/kxJvssO8jJTQ/CUIJgyt
         5gBR0ScCt5sTPbzrZUV9++tfc93PkSYPskRwl+l2HMF8tRV5Nml8egefqZH7RYxTMSSo
         cIHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835929; x=1797440729;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DsMcFbk9cp+1R69JHH8dbRmd0okeug1fu9gQH77jccs=;
        b=WCc6Iol4p3dR+/cq3DoAXYKsoCiU/J2hc8R4SQ+4tv5MiwUWk1Yv5xAN5R4jNPU9MA
         qviiAZJEOonC+u00NCcMIaQZwMii96yrIR8i7i0GdoQ6zTGKnb3XGz/IQtu31v2LJOJ5
         dRLvUiscZ+OzdZRSBm8MXM30vip5FSTtaF4fi/HqMVKLupm02y/hQmtqUcgP0gaCFA1q
         5/2eey6EAQzOgRTxD/lfCHqdjcXT+kjKDKPHQ/xrN7ZxuniZX12xIJAwMpcwm282KLWr
         W8SH1/tXbKT/ZQD2h7tgnWecglg2Dz2rKBVeA3y2l/wYyqpxCu6TAtyuFgLt9ygtRIax
         f31Q==
X-Forwarded-Encrypted: i=1; AL+hErEAsRp9oRdIR4/yppbpsUnrLg4p+6uSBQw+F57WA+udQ8Li8kuLIGUi26mRDn9A11FoDGx89KkEC6D7@vger.kernel.org
X-Gm-Message-State: APuU4Z9oyYDBXdaHnRXSg79x21PPhzG1spHOUh43wFLbNJuCRE7UDBJp
	6BnhKsk/7j1IGgSmYZg3whGzooSuDIEyAvspri0kVnE8ALdaXNFWTIDn6NJ+zg==
X-Gm-Gg: AZFdTZdtthUE8R7dE14v3tJ3IM8NOHLpnpOsCnwYpv+lHA0UB4+520Da02QHRBd7cgZ
	uNeAdRSkDSQZPDpmZG3hjg03/pEat2Lov9seIPRgV+0UJbJM9NoLyME6iXRcZWKaBaaV4ONJV8s
	I6BwaFmm/rHl7c0ZnvrAElVc1h1WngNxEyu6GWMEXGzzAZ69MEjiMU9hqV+oCUVFE19x33SUGwc
	5CLqQ8zdW0NFWL5ORlVNSmpIiIARzUb6zMm1/VII4tZsuC3TX38g0fwy7dzn36QKZ3+cyPT5VoL
	vuVPHoJy8zSuygt9y1v6iDfQm0/85aelzCE+LAIJFe3PvTKw1r8QAC3spem4jeT7vMWnGFzSxxe
	CqWZ9LkRsnD+/pKCXXyYsvTeKLtv4H4YhHE/SeoZpvoMwCNVfNzMYQNn517DUwQHG/m46Gk1Aob
	uBgYxZLherH857n2uW54gnPv2d9XsUM6gghQvBCKREM5g9suHWc1aCgIABB4hGB8TUpcauNYzfs
	BvMrUtqeqXEYyh0hjDEMcEVz1BIaQTBW/3hT3Xlw6jbD9ECmMFn+y8t3VBZW7xyAevLIZDwoboP
	cjJgjMjw1q69eVKi5j2YthMSHzfzHSJxLU17BdDcQ3wo+KJVV6dkXhvgSDUoqCP/DegpdhwAsVg
	KjVpYt7jpAeNP+Snu9+/h2gqZKHJ0qiC8JS9SzYXAYwyR8abWulKFWMsBhFgTxSklCp91qIrMRT
	LG/fIPMA==
X-Received: by 2002:a05:600c:1384:b0:4b1:2026:6b41 with SMTP id 5b1f17b1804b1-4bc0ed3a289mr69780405e9.30.1796835928839;
        Wed, 09 Dec 2026 09:05:28 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:28 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Subject: [PATCH 0/2] Update email address in MAINTAINERS and one DT binding
Date: Wed, 09 Dec 2026 18:05:24 +0100
Message-Id: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3dKClMSS1PjU3MTMHN1kE1MDS4tUAzPzpFQloJaCotS0zAqwcdG
 xtbUAd+StnV4AAAA=
X-Change-ID: 20261209-update_email-c45098e067be
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=705;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=d86q6Afqinw++cI3bhXkMOJuLMFRv8kb7/sLkP6EFiM=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrrClwgEP5++NX9dYaiBmvdT3+O/SLLlruxbXVgfn9
 NrOUNjZUcrCIMbFICumyFJ/V+pB5LFzT7/5HF0IM4eVCWQIAxenAEykazXD/6IkFtvH4ltkWbIE
 urQZvL9u3ZDLHeQXdVbkZ0ixqv1HTob/tc+s9iyu+Hxj8epK1VnGUxcFbdMQ3rJsuuydr53eca9
 uswIA
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The listed address does not exist anymore, but I still maintain
touch-overlay and the affected DT binding.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
Javier Carrasco (2):
      ASoC: dt-bindings: xmos,xvf3500: update maintainer's email address
      MAINTAINERS: update my email address for touch-overlay

 Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml | 2 +-
 MAINTAINERS                                               | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-update_email-c45098e067be

Best regards,
-- 
Javier Carrasco <javier.carrasco.cruz@gmail.com>

