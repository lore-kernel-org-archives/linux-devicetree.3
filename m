Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207681;
	b=g/TJ1mc2x/NOnC/0mIsyFL/juS6zM5pYdnSYBUabygenhaTxO8qipJ2GlHw0oWCMuq0C
	 0LjJ6MF/Oq+yv8iNcSMdFvqUz9NHhi0MkZWauKXQEoYcvs6qqjuUHPYaXxEmJWKXtTLOJ
	 4zmoEUHPogVXU2Kb/3PjIANGUD/QqnRpzyk5Oh7kRCkvNjF2QtCGEZUFThRZj/88/NRs2
	 /b6Ukwo7RAxP5Rh/w6LiI1uA0tinNk1XGjEg/cKVfDTSraWUtZBxI3WKs4IvxnKgiIKzk
	 jLLmiepG+Ctj2zNuAyRpYnAqVpMS8Ngp7kJUD52Qompdl88J5ZKLfeYyChQJlkn/Dkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
	b=wyLPQEEfmrZ9M8iUtgam8xZmiGZdseqDQmkPiIfbsKfE/VoaXGggpK59cXj0IF1tsvmq
	 r3doYc2ui2qcb+N9bQOy1jbxekBtYNuxPLzWkpQPpi61VAudzJcnlV6W2+nGJGd3mevVp
	 sZBVGssr0WWOBQxdCua3xDjFQSCHvNza7x+1l+KAJR4bp1noB/dBzY4b7MqzAvIt/VVr+
	 h4nmUVQScnTh+GraFTamNxdk5nmxQ5OWPiJVRJPfednSLn7GJLg5rD1lbNUOhzKMVBDVc
	 S7j+O8GHXak5HnVd0vhkGei6UlK5C+wKHdd0mYk+T1vZlNUKtTnix4HnwNMS02yF9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aheymans.xyz;
	spf=pass smtp.mailfrom=aheymans.xyz;
	dkim=pass header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HEez+2tA;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246E460A383E
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246E460A383E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aheymans.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aheymans-xyz.20260707.gappssmtp.com header.i=@aheymans-xyz.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HEez+2tA
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492f0a1b685so9281950f8f.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:34:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=aheymans-xyz.20260707.gappssmtp.com; s=20260707; t=1796207679; x=1796812479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=HEez+2tAuiF2TrIydW7Ev1qSyC2PzVvasJYrPAXwzjNJ9pavqBPVZQSYe0dWwfD7Hj
         /GP8VnFcklLW7YaAH9mYxXZE7nzPHA3KMNaaTRXx/mKGJfpb4z3+CfJnKqN40P8jc4y8
         WNRzG8UomFmTUQlmR1ytrSjtm0qzZRggLPaZl/Ose1rrwEvaHzVYSGnKvYeTrbtakmIK
         TwZjo6alQkPYDbdwyV0FEEtX6gnk1CEFIUCnGyt5IayQKqojCOVewQGXCr51nrMofxLJ
         LZghBsK+RWr+CsQRnhXxoQc47fT/nLi0cJFk2Gx6UQBnkhXVZC27T2Cuhl/fBTr/lhjQ
         1+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207680; x=1796812480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3bov8WXnzSGqjy8eZ9dyPbGHdZmKKc2TC83J/aAasM4=;
        b=NMls4Q4diTeN13iBash2K5UPxGeEQ4tEXngg5ID26JygKHE5YuOSccyqbvQEc0yayD
         X2fLNI7uzfYrRNQZ58tfzivPqkC9351ll6aIailng6kCP1ZK/DTto/K9yHxMxhNsx9QG
         YSKHpcGvKhFsaj+DfVwUyV0fezFHq5+NNIKFcLqCF/LQLqbRhl01bj3UisqyTXXvhRYh
         A4kV+ZSIUYubpxeSs/5CmV4FSFdKtQSCnnlQx7ol/Wf19wlaHOCboDAREFlmYG2cNwmE
         uikIBODOhAoCWlMLIOcw8PLA68AS8dNO0YoEFTyO+D0Xgb7mHcp76O7R6tZfbRQF1tRM
         1K8A==
X-Forwarded-Encrypted: i=1; AL+hErHIgNGraaQCQIyDebRlYWYu78ZAY95Si+mxYRASr1HWhbv72wm9DzZ9iumSwnvpUY3jqurj54yyfgFI@vger.kernel.org
X-Gm-Message-State: APuU4Z8na0U0sWLSVI3fwpbhEQzFpMdDhNcA4PFV1J1kNa1kyGPC2+FS
	rmqwJReuu1Tu6ttTF0t0W+NeabDC3dYrk6JNs2RDCgSEI5Bxu9GG5Kw2env4Hv7nRNI=
X-Gm-Gg: AZFdTZf4/qXxzRY2BQqhNAucfWisHs+k6KYtog+1p5zXS1nWixn90KvGlrYw3KItEhl
	yfM740wQ9+c5zQWxPnV8Blou4l54Tf9nx7J3ESe7HkIPLpZ1rDH3R/0bgrrawUlcq72MXODwMCH
	IWcExQGTb38SFVBYUHsD1xtG627XbpReYuBkUfHUsqPOH1ZUG6lT5Ts0bLer7DV674PQrQAQlws
	6gzECSyYNzlzWT9+baNMF/EaCMEWR48+QEoEhvTSWLxz8XxFnL+Ross1MNbyIs3vXQreVji226e
	Zjs57nBBJaTRrXCF/iskPNDCqJEr1hMR5RKVXGFDKoNa+FoPoreBJNi28LXyMEPmKmIP84UmSt/
	VyLtqazARcG8IglP6rrCVKQF/t2JFv1bMUp5X8r0Up71yW0EHy7tHtv6tAKOMKh+OnyTcf4/2Ex
	x4q2IbWyYlhww/Lvj/6VpOxn3zwbF+svG1gq2DWfOBHBZch3XimXwJ8qHMH0qG/G/+1B3T5U704
	LFbQFXhXF22hZDCsP+z1WvTa3H8GMW1WicIFtimSuPpwltIdFgcZmM3zeqLiE+yEwis9SOaC/07
	Sby4hLnScOURGyJfqdIUcFlu2WQb8l+lBtd7r2aW5q0MaAJa2+JXLls1/Ji96QIdIdOnbRRMbeQ
	d/QA+nyxJa/lyNDKSm25pPgJ56Ir5XqxLr6cBvVL9YUvPUIAxox2IUjsMfiSHgS+88PQVPt7IkM
	8xS4ZCUd0YPkMQa9xZgtbMSOODpGY1LemK8wngyznNK1iyRHTKeNBNf8ibY7P+tMh53b8=
X-Received: by 2002:a5d:5846:0:b0:4b5:fdc3:33ca with SMTP id ffacd0b85a97d-4b5fdc33455mr56805973f8f.32.1796207679491;
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
Received: from localhost (2a02-1810-b422-d400-cd2f-cdf9-6b2a-3429.ip6.access.telenet.be. [2a02:1810:b422:d400:cd2f:cdf9:6b2a:3429])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm73585160f8f.6.2026.12.02.02.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:34:39 -0800 (PST)
From: Arthur Heymans <arthur@aheymans.xyz>
To: linux-wireless@vger.kernel.org,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Solomon Peachy <pizza@shaftnet.org>,
	Pablo Mazzini <pmazzini@gmail.com>,
	linux-kernel@vger.kernel.org,
	Arthur Heymans <arthur@aheymans.xyz>
Subject: [PATCH wireless-next v3 10/12] wifi: cw1200: check sdio_enable_func() and IRQ subscribe errors
Date: Wed,  2 Dec 2026 11:34:29 +0100
Message-ID: <20261202103431.3727508-11-arthur@aheymans.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202103431.3727508-1-arthur@aheymans.xyz>
References: <20261202103431.3727508-1-arthur@aheymans.xyz>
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

cw1200_sdio_probe() ignores the return value of sdio_enable_func() and
overwrites the status from cw1200_sdio_irq_subscribe() before checking
it. Handle both errors and unwind setup on failure.

Fixes: a910e4a94f69 ("cw1200: add driver for the ST-E CW1100 & CW1200 WLAN chipsets")
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Arthur Heymans <arthur@aheymans.xyz>
---
 drivers/net/wireless/st/cw1200/cw1200_sdio.c | 24 ++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wireless/st/cw1200/cw1200_sdio.c b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
index 2f25cf0028eb..b992f6cd6e79 100644
--- a/drivers/net/wireless/st/cw1200/cw1200_sdio.c
+++ b/drivers/net/wireless/st/cw1200/cw1200_sdio.c
@@ -330,10 +330,14 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 	self->func = func;
 	sdio_set_drvdata(func, self);
 	sdio_claim_host(func);
-	sdio_enable_func(func);
+	status = sdio_enable_func(func);
 	sdio_release_host(func);
+	if (status)
+		goto clear_drvdata;
 
 	status = cw1200_sdio_irq_subscribe(self);
+	if (status)
+		goto disable_func;
 
 	status = cw1200_core_probe(&cw1200_sdio_hwbus_ops,
 				   self, &func->dev, &self->core,
@@ -341,15 +345,17 @@ static int cw1200_sdio_probe(struct sdio_func *func,
 				   self->pdata->macaddr,
 				   self->pdata->sdd_file,
 				   self->pdata->have_5ghz);
-	if (status) {
-		cw1200_sdio_irq_unsubscribe(self);
-		sdio_claim_host(func);
-		sdio_disable_func(func);
-		sdio_release_host(func);
-		sdio_set_drvdata(func, NULL);
-		kfree(self);
-	}
+	if (!status)
+		return 0;
 
+	cw1200_sdio_irq_unsubscribe(self);
+disable_func:
+	sdio_claim_host(func);
+	sdio_disable_func(func);
+	sdio_release_host(func);
+clear_drvdata:
+	sdio_set_drvdata(func, NULL);
+	kfree(self);
 	return status;
 }
 
-- 
2.56.1

