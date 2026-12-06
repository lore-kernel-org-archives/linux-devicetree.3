Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534194;
	b=qmogAF82k4HaXiGk+G3wVIa1J6hf0BncoQGz9J7giDLE0wjfpbLYHr9/Me1ylNC0nj5p
	 ycvi3jLgG/c5Wznn9WeMxOnztlYbPRtUfcSfVlCZN23mN+m6ZfARq2E6+vI7WeVYgI5o4
	 XlSueOcgZ9lpBRBsQIyCPESK5aPD3wux9Wya4NO1SzqOxcIXzzC+D/Ky5XyyavMZQ2rQ7
	 78vgOf6SurjtBY+wNrFKhyFd8WKLTDfO8UsHFTNOBSagn0gmN3NLXGdkH/Kjt9MRmrRc5
	 Jo3lr9Gt7ZiiimeT81cZFoVXJXs5kO/mZbf1EHma5qABQ9Uv8tMH6fmOMtcUu11Np9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
	b=uVTbfKk8ZJxDu1rvEygAwXx27pMpU3pA1QNi+0HLXsClprTIu+BgyTcXDdzyXHYCBGV/
	 K5iSirUwVOktU6hUdAjfvCLIGckhYUL60ZfzYlkkO3yDbyZREOdbZwuN5WLFTAm2ATiOh
	 LYhc5C93goj15DxFvw6wInwR7cTPWcc7Ywffu4D+EuKdFDZk8OZ8Yxy6q0xSdwMqVxiJc
	 0rLIn+k4bbYV9JfPcWV5r291ZhGjYWyxQVIyt+7e0wqelbchsTd3XniceMsvfJb1eG83O
	 3i3XRpQIcXKbnLCSmrq5Dahu/QZPSz3HwgeSA7k/CqPV8t8K7umMiwwx/TtohMK7FOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C72606A322
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 05:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so3185825eec.1
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 21:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534193; x=1797138993; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=aa+musZiCCWdfGPZEzH9lJw5wfjlxlw0mJEbCSTjubTgoOMMG8FFwRjKQW5U/nkXaG
         frjtEb5bc3VrWIA1DHNgGoPsOVSHMwfNZ9ORoa8r1t+Z4YSeg1b8ymiLNnEKUR7bltxx
         5tkzDetr/Mrz8AtG7JNVPBnjhY6i/QkLg8C0gIiTrw6TtPyhdyX7lGG6UV2hDlVopeme
         oNtL//XpwKnAypRT3k+3BXwuHzPmFXpeeq3lyuwVh6WgwPkQRu0i2z4bwf6gYXUh4x9F
         3WQZPqLx5nrIBA7wM/XlgO4WZhEj09tlXmljxZNxjf2uxjfcm1EHthbgnARG2KQpMLRo
         /q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534193; x=1797138993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=a2kTHgzTrbIOCLEW28svar7mFjtj6c2qefuEISNbsjX1SJcaFbW1ci5aoI7hJ2cGB3
         EvxPq71oR4Ix6xPs1E7pBsw6O6o+oAfo1Xf0ag4jGkKZi6WE2CoE7g2plok0Zxb1HkDt
         W0CrIku1LJgAiJI6LXXOLAbj7VQBCuSONboH5IBMAHNBwXivjxCYcWnRHEG1L7Bdgktv
         6LZJErDLUgMDUleTIgV/38PBJumc1yW2kSd3ZvuS1N9tCi8lO4uLkJE5X3keylB+i8xV
         +KTExUA/+VKTBxcAeUqK9z9LG4JHWS/hMo2GxA7VQcgG1UMLFTs4UU3aV0zGP8ZrNjrZ
         borA==
X-Forwarded-Encrypted: i=1; AL+hErF7a7MktRnm0KHuvlkSHT04ZHt/s4yJFOXGDOK7PItnd/yf9lXvzOC9hTy7Y39JkK/GslNh/FeMJ227@vger.kernel.org
X-Gm-Message-State: AB4q+uERozuLxosXkbLzre9LS5EDnFQNqPpS1yGmf4dYfAnmkP9oCCe2
	rvNwN6PsoBU+W0vfHhYBpPnQ+yRAla2WzS5HH4uVsWGg9LPYb5/0fI8b
X-Gm-Gg: AZFdTZd/C8YQXINMjGEto8CBPZKZJuRmDJbYu4FT8UFsYczL+eghrHTZu2lUWK3wLjO
	TkwqVENsZKgv+N03RGUtUzq9rhFG5kMH3M3wFr4hu5gRnjqEd3soYZE4C6FnSb3wyOsuF1qNNjg
	Xe5MpA4ueYZYEuSrjSM4Y12kEcTjK9I0NxX2ggmh4NA5GM75VJyHLAIhf8CGzu/yNKPAIPVZ3GM
	Wud4Q1lVY517crtDUZBqKDp0l/tXmgIv4oYSXrITx5EjjKWCcWuV1NW5V6HNsHiA8zrZQBJIQwN
	a3xGqhBgsGh5iUAdRQiOa+f8psXIQLombzu+gr56bPI2A0xYd4ZW/Fr5t4J3u3Kf80f0M9YwG+B
	sVo1aTx57HTXuBg2+hhICQEPPsEedII0SPabNv9aYUmZa3xyaGD9xYkcpaIwSXI1QrgAIXZEiUE
	rttyje7/dHwRC0oJ2Cxi67xzlrPRkZWFlg4pROMdMVY48n+aeNcYs+2S4Ki/He4HuQC69XtoS9l
	NW9Pi4vTRcBlrDy7dTVlNTVhnIoPzmc2VTuoFxR0x6z0hGzcJ8CpKYwE/2ZUcXVVOMgVA2CPUm2
	M2PKzI1IfswZKtDiE/zfT1hqdHyGAhsItJxlMfHkkLIoZnkSPqIfOjQ/m9yPW8zMS+a9xHUtduY
	/9zHiNHw=
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-387521e7a98mr7430884eec.33.1796534193283;
        Sat, 05 Dec 2026 21:16:33 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:32 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:18 +0000
Subject: [PATCH v18 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261206-sm7250-v18-7-954befb935bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=1196;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=147AtSBGxFF0QYhXl0NHCsAVFha5o1ybZnYo6HBnHx4=;
 b=5Nq+52HCZ5wPrkIRis8wauIv06SnQ5D3KKFiSH6lVwEtcTYrfG7Rw1URpVDLi528lAxAbyfHL
 1lvK3+jSZrhBxeueofp9PqhhTKpaKkMasPX8N0ZgjKypXLlJGH9QF5/
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

