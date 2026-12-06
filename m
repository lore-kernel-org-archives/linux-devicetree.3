Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534184;
	b=GIvrpPvz1bshhU7oh0Sg6BBlO73ZHOOL11lyXZBNIuRh1hizaCYP2Lb2nD30KkmtGdUa
	 2J3K1pxdn/bH6JY3uyZMrPXMEkI2yjykpVgutPIxWVPXMukJc/VGhCsZPKeypc/lXoH9p
	 nBba/3fJyNpbjStn/+nMxPsApuVMmIuMCakZMBcBgq5Q4RAUXtTzAy63F7LFSv6jfRs8w
	 peKk7DNi32J2r4Zc0FVoHqNxSTKHbzHKyofWD8V1QGRJcfGoDLvzhyVuEK6oIOHBCx0ps
	 nwUt0gFWQSeTLWQ0sERCtIXQcMpyLsp6FaiEGX3tPQRt4BlneDToyzLefDHmNMlPJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
	b=qdeUZai+KgHpjJ7BftrM7KdCnpkj/r1NivQzahZaaZos4t1mQjgeRaaUaHNDHVgCWaIM
	 vWECqZNRxHA3GTdRJsOCyacxDigpq4jYZqARdjrufkhtMLPdyHGwSb24vOqE8Uti6vlhH
	 LJ7jjBAugh05SGqLnb3S+e2ozjueZJKM0RdsBGQL6Ot2SGDOg5HMWP1ixnZfXmX4ofmY/
	 X8mW3sezhk+RQ8vs7Ol05+Gt2Bm+Jk5Zwqr9ksA6xv/d6wgdb+KH9Cc9e8mxPLbLn+Fik
	 CqgKR1UfZGkgxjCp60wojHL3ANked6wv5Tud7Qtp/R1Ao7o6RKFpBSvmAq7sEu5LDpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/zWze+T";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B324606A330
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 05:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B324606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/zWze+T
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38699cf08dfso3311846eec.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 21:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534183; x=1797138983; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=t/zWze+T4p59YrPCtaKlGz4NE/pYmNoFNP2g91wLOGq9pi1Z5v5g9CtbPrZRPGGmkq
         uK/NjJLHkctSWmwUq4120gefRPQw9INWq0FCGz6V4hBTyFnGj7pRa85EGTOpnU6tl/6o
         TFv9PdCrgXEQ2tkgiflnW4PloYj2V8AyZQezTdBX6Lxu/1sSQxdguskHdzrbZvacX46l
         JfS1xS4MpJO/YhUco1Azy4wkLi/SrhKnBNwaa4YMMssjvhFhvaG9Fr7umbTVpI9RDV3V
         Si7b/J+OsuoE06uLf3b8YRSYFhb4zM3I2reIfc+ssMz8G5NXWesmmOQA1ah8Hd0hwisJ
         8anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534183; x=1797138983;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=q8PXCPnZEqQbNfFVwAC4BNTL8qUxN4K//l36AAnixkNGyvSJQ+HwNqiVV0n8V0pjAj
         wrJLsSwGG9OE7DNz+gtkEk2hCCJb4VVReDt+umjT7TaWJ/y0vX3sVp8n1qHJwzarEa0k
         4cVllTIpU2fD5aQZb9OE9Ry9iCYSh1/ZEDQenALGM3V3044LvXCA+zcMfYXKNC1DChme
         D4W6cuPHFk/5vx2fYHCtIunEgfWRKYrst3VWOCueaaEMVedvu7WqILvUjlRU5PZIpMFI
         /u7TpkfdLWTzAat82sOcjRu7F9SHzTrw7AMZNUc04/BcMtS0naw6NeOkFQbTQ1Re2rcV
         TAog==
X-Forwarded-Encrypted: i=1; AL+hErHzSfbKLuAF2nslEXcvyKY1SgbLyLjn9NVTX407P/nGv/jCL6SkiAl/xn7bQmYJLgMTfjQeXfg7M/TY@vger.kernel.org
X-Gm-Message-State: APuU4Z88uf7rKYngLqI5Siljb8PK+C2bxzOlag9rsF46leIUaDAm1Smc
	T07hHitfo1sN3dk3ln1ETprqIiUZFb37aCC6pY9hmA/bNOzsqJTjvoEPrqNK3fVF
X-Gm-Gg: AZFdTZfZQ9u3nysGuEFQIZSAEOJFtzjgPaxoXJCHfY04oIgRczxXqTxrtq7usibuj57
	yJrHjgB7ejFOLwOCZgz5X5rW5XDz4KZGslVA55J9YR8aEERhb1EEO4JFfHFMGZSsZUxzUcZBW+3
	pMhNSIsOtMxZ58YvpiLY2XcAu+v7P8CS+OQq3ZTlcLby6BaidhJ7i6w5JByLGTnKUD5rd5oPKOt
	i4ns5o2j3hjxqeV0iZv+5HqZ9zz0bfOSxtkvDqU09Iyhwv5IQ9FChZbUpbVCYWtJhg3LItZUsbg
	RPryODuqYf1lroZ5b1FmCiq41kAlomi83SGieV6hiCQLdZdwLG4JlA8y3N1s/oWY0oRtJDZB3rc
	Esqefep/7uclxiwXUbAyvA/unnfyO/XjLl/J5s7ZLgMGlkYf9rzRJXoosZpCJ8rwqR994uw76pD
	wkpdD/XtgOgDvmUcqsZKaUzX+5PmZFLc/gqEpESJQMikvQQAMC+eO4cGYVLypfDJte1l+aVLWFT
	ffBb8o1HyNgvdwuQmIbl6wv7CgOWQa+lfJlLRX3gX1yjiKM+JGAxc/nLG/g+PWIN0YTofYC4hoM
	61N48ueaq8WVuabEVLTeBxijIGPZP8kXZZDL6yHQta+kCyB0I1e4iyXrXe6syjHq2e2dvov94KR
	sBCG1/5IoVoYwL7xz67iNP509PBWf7g==
X-Received: by 2002:a05:7300:d213:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-3875211bd90mr6601042eec.16.1796534183545;
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:17 +0000
Subject: [PATCH v18 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261206-sm7250-v18-6-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=880;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Iek0wPbNgnvA9RR3uq8PWC5Nc8mc9/VH/211tSNi/84=;
 b=p3JT5A6ehAGJTFOBopADuI6ZpQYK8nifBmmlvkkJd6WTnus4kowWyuk4PAIAotjaq1bwlDHEU
 OIFV5zul5O8BQsjMifbjberdJ+iW8J7owkhHZx9F7VtHWeo+QKOdBd0
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

