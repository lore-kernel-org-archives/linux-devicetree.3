Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437584;
	b=GgsezvmOHBgvDsYfR3yuVxP4kSUMy0nJxKtdwzGO1+JnWWQkwYqSMPO26MbjNpEkiiJS
	 I9xdSBoYUwKYFpqa9Nf+8DVRLQ6jd4k6KinzTyjZuQLCEim2gCg5LLu8UGCN6tWz++3TD
	 vHpZ4fsvv1KwuV5dgNRWnVNn89QYhS3e2rZHnc1wIoj63SvYzXiAS9XiHnpNkJbT0Y+/Y
	 4xl/lW/BbytW909iZ26EhNktMN0jDg5xSbdA/JzMqZdojW4NtaM0OkRMJFt/SOoKsxFvT
	 gHeGZBISgcZFEh9OTgpYbYq6S4NnxIVfB72ev+8gR0uheTyd2OmU0JFHN2rE37RQH5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437584;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3/fTmqEcem4uYsptCOUwHN6Bvh7Ghh/FVWnBWTuF1V0=;
	b=TQeOTntXfZemlLAVAg3xdzHUaijgT/1GXqMW1VpjND1lOsh5GnqmTvD7r19o3Eksb56g
	 R0IxdK92fUrqiiyuk+MoZRm0GmGJEebpRNLzFYq+KebbfxHBnSbPy2CgiOC8XwnM44klx
	 DPPggP/vUdNHNyTIliqmfUFzFNWXmxuT/7Z/29TCvfG7vo6kCKlyRgmXH9zHH8PJ/zKTy
	 qJrDwTbOGtmKLuOjSdrbdHQd3pSX7YMbLI0mLjJfq9/79JdC0dBdm+dS3/9tJZuOT65aZ
	 HJPQag/uI2+yJYNgxkNkFSvBiM/schddEg9Lpa55jFpPtgu+XALmJb9rI3/NFfExzJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C34606A324
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C34606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so17416995e9.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:13:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437582; x=1798042382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/fTmqEcem4uYsptCOUwHN6Bvh7Ghh/FVWnBWTuF1V0=;
        b=LmLJNDUWAvilS4HjI7DjcpAGUMXCkTsjdSkm+qOPNepPFx+Q7I5aIDBnU8o3Y9ngXs
         +ohTiJI2Ft1vvyoH+5n8hp5RupMT1rfdBCVbsUew71y5PUUCDCkjdYazxnJyYWZQiyCE
         zs2OsV5Tw9t8nTWs3vXMmaogdL9ZlEHC4N5xayNA3qw6lDA+KREIfT7wOVrQUUpH8J7W
         ECzY/2XMbJR7u2qof0dSIUEUH+e72ZjcQlSnZp3EnQSeGtdRcGTVYr1JBoOXpIX9n1Se
         J/NqxzZLeGcC0fD3TMC1R1P/yzTk5IOqDTxN53sF2MBeT3stnBX+y++wUO3jSzAKXnAR
         aJzQ==
X-Forwarded-Encrypted: i=1; AL+hErHD39bDRiRUQDmDZqi8aeYHrIX1ajB5TsXxNG8ENvuFRHDrWKDSNhOUwOcOh/IG2gu0ZLtP+u5jq87/@vger.kernel.org
X-Gm-Message-State: AB4q+uHmRMouw9PibZzz4YYNdIEM5+TtPIC7J6XxE/bMztGvx7fIOPgy
	KnrY5GPa1IBIC9+vdtfWwUgqOLr5dz62fAglXyItk15NNPCXPX33h0Od
X-Gm-Gg: AZFdTZc8Mc3Y+Qk7JxKntThrT+C1GsrhxwOOAf4hkKKtIGmxUgLAgo8lFDefYuyLakD
	f3v6USy1HRdDQABaOWeZAuVkPobUSfxfsH4V3UNEZusNJJ/n+envcnsktvAe8CbO4rEvMBlQn/e
	zwTU0RbZmM7PLfZuXOkEUjNtM9KQt4XNvGsfxsPCtx8+8lj34xlthFph/RwHb1s4DsXW4Eou0Eh
	LH3Bxh1lPp0lgz7w07tZVjr309PuaNxmXQkl+THGf9eUf7P3/1/B6JJQqTfmTQyvwffKfcztWAN
	sQmRqq6vAuSx1MRjDM5fLruEQs6eUKAne0je4B+zwBx7v63j/BsO2vQnuKq66xf1oNOdpMPPc6u
	1/ieR2Su/4RMtg7IQCOycYHYnejBWrlwmDdsha0LSYL/GHao+goT7mqIApPZHlWzeBI6MpnBVHv
	T4UdLVtLrwsBO7eOHzByRfNvrv1mZiB4F1K6GrQoHzS+mJSyL5LH9Ycb67IqSVMQmYZbAb1FMu2
	4kaIhmBECiXEZv1Y6bnFJBKFzIhTwc88T8uVaOY1+86CMqGF8K9dWUBWG4GOfg6jgUt0qlNL1bh
	RdcEvpVh/YWYqeUKnJGf3nFKoZHjnMuVAmzH6Tt2hJgJCVO/V/3q16ATnZm8loboyHFaxfr+Xwv
	/AqVYQaFFvGXftfkqIufBtgo8tYQBw5zVJMyuf1380Ozolg==
X-Received: by 2002:a05:600c:83c8:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd93488a6emr50150615e9.3.1797437582217;
        Wed, 16 Dec 2026 08:13:02 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: soc: amlogic: clk-measure: add the T7 bus clock
Date: Wed, 16 Dec 2026 16:12:56 +0000
Message-ID: <20261216161258.1715473-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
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

On the T7, the clock measurer registers sit behind a bus clock gate.
The binding has no clocks property, so the gate cannot be described,
and it is turned off at the end of boot as an unused clock. After
that, every measured clock reads 0 Hz.

Only the T7 is known to have this gate, so allow the clock only there.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
index 16893f427532..be5955e14559 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
@@ -36,10 +36,25 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: bus clock of the measurer registers
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: amlogic,t7-clk-measure
+    then:
+      properties:
+        clocks: false
+
 unevaluatedProperties: false
 
 examples:
-- 
2.56.1

