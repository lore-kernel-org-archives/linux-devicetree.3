Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140899;
	b=ijJ56qc3APi4kxQaXLO2uEac7+akF6KzMkQJ0i8M5MhiSBFxGMrhbjz94DxkPS++Hl9t
	 a/qFh1unz0KcdhDGIHAh7A3YzyeVljdXkCA7PKd+Kk16FDVzA7oJg53c2ibgpELBncyV+
	 Ni48j9nFCZkZ+zEaSDeIcdWlQAbXrTb4/DNvgdg4N7GXF8zIq6dmwUIB/Vbg3kD1cnBxg
	 b7xxlrAMosISvu0VMXrbXtLB6XvK5bXwoyXrzNJJC+X7ZhEwma05B++ePAEAMKY0AUHjU
	 U5agIAmxIhw6L9H9Dg0mA1XGTgNOpG2aSzoakKHxY5BRW27uncbMo+XUmqojqbNDK4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
	b=cQ7HTJ+V+IMcUTHpdYEXmwwYu5hDgT05B53J7Q/zoVtskiKZHekLCzO8vVp5/vTdbV1S
	 I5iUO/ki4nIRVVXhYSu5ZQlH6sI9RPikB/ZSe0yDa45MB6ilxCngXcIL1nRS013eMxMSL
	 urLVrzRQTY0fJMITXNrrTeovbFs8wibLU0w1Y2JJbuMQpvkDKJvjTyFQ/55hoSVMfBzdZ
	 eNoqryy7ukVAQ35TL25PBg21bHyq2WH3V/czHNmK8dwT243trmX4617aWcEx14UjZA9+M
	 Z0XfhuASticyaz5OhV15JjoSyGMa7TfRhLolOILpVZHexHRd19Pd+R1S2nObBT2gCbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="qV/Ludj/";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2179F606A687
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2179F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=qV/Ludj/
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso16990600a12.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140897; x=1796745697; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=qV/Ludj/n5tKlw1LghRhXwR6XrNaDbT+y8u482pwxBWFqbQBw3P0G6O0NnHYxhtHPo
         m5puSvfcwdKpMyRrj7aJjQFHoCp95lSOYv9aI+w7kfIZWMczYqwuAXHS23H+OYQGLTpR
         HNcfBEntIIJ6KNmvXnvvgA+TOkD2qrkhOsKYhwzXu8PQhFU+cDOjgicDGOEnS9dcZ9Fb
         bYyna0/7+ZQptg9EdNGfkKtuWP5sKJtQJtnSzQ75fIpp0bjDtG5pTSADqLflDRMyQy8B
         uiKv6hJUxOHZ6R25Z0UgIOF3vTjQkcUtfdMsHkOcE2NAHCkLZ0NIdupwjZpeps1OHOEK
         dxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140897; x=1796745697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=Ka26P5tlYrLE7TOoQxKv8uR66SOTB5Kzeg6z62npb3gVpCgISkjrwLHGAVjNrzP4Wb
         lslFnmJb6ovNdKLmDlMbii+FiGPRBBfqUDhJsibNjUADYSGVxURD3+C1LHJaRbg05CIJ
         jMbuYkIuXLkgILawr3oTDgqC8WeZZOM31NcKd1EkvQbEIdHDLpG+Qj+ZC+gNj5z9vI+Q
         eLYoPMFv7RU/IEqZRiuKQuDJl2ilUV0KmCJlubp75m4/XmR0w9J4CQfZCS/ddvWfav3L
         1scupMCJEJVEwurk5BwZqId4EHJ0KOjSastAncQrpU7z6YYF6i76LjVCy/jIHO+rMrgb
         lTpA==
X-Forwarded-Encrypted: i=1; AL+hErGE4mAEQheszNw/pa090h034UYYkvuhMRsu2UX7svp9uwhqlRs5HMLWhB5bnIj8rV9YnZ0g+URqFY33@vger.kernel.org
X-Gm-Message-State: APuU4Z/7v3KQ1R6q8XQzk7hV8Zk903rE5EBYJlfNXrqM1+U7mQQNk5+y
	oIB9ShZZ51r4zozPVNlzo5JSMV20W4TPdXXSuSX7O1l+e3xwLddbtcXjtMJ0tJiIE6Ol1pninKP
	Fv2mL
X-Gm-Gg: AZFdTZcuPlCwD1uOHil+WP4pxbzHCdIpduT8/Ng2pHrWBWEYmpM3e/cusvWChfTlkht
	T2uP27WkelA4UH3rXmQjrRoO349d+V6pRLX2UvhurKUASMt0GvDo0+0TZ0J/rzJfVkmTPT+LLcW
	Rr+iKKQ+qqs+LVuaoGKRwrPG1zXunf0MtzxQc60m3Qpi3TzJc1Xd+PnNr8kcfLtrEcwwGvaWmMY
	4V2N+4zPOyp6xHMRfr7LNZEuSjhDqB6XhyNyNCMz3iByBZDRnkYere6m2jJ13X2N+vmdpJ2NAhl
	7qmuRLy8/TJ2K3o0VO4TJnjGlSwSGSFPbtxWBx2YXO+lwkM7eFV12FzhecxI9kT1bzgdUB0DBQX
	oHQMwIGtd5/fjrIT0XTLHwm2iX/VCX6rBfdeYExs6rVhg+FTxc/xF/1D+VmsAi1b6Ytxent8R8S
	ySd/941JNwtdN23W+jwuyzZfM9PAE3V+ld4jyU0anoFBXyZqmxnXjvd4+HIoP7mV63cn8bAJLMW
	cU8j4ir9NWPK1vAmKgLBOEHyHJuixGViQMJVHJZJOV4NQ9ZjTFticwcYwZ5dUh2CnJ1bfZX03n1
	YnvxDd8CRex6crNxoDkeC9NsvBmnxhS0Yata+aWY6sq7OKY+0XdQvLWPP1CigV9iz9uq
X-Received: by 2002:a05:6402:4001:b0:6b7:a357:3761 with SMTP id 4fb4d7f45d1cf-6ba37ec0a9fmr27155826a12.31.1796140896558;
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:19 +0100
Subject: [PATCH v2 2/2] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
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
Message-Id: <20261201-sm8650-camss-clocks-v2-2-aa78a823751b@fairphone.com>
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1843;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=tSbYgEYxZBWeMO6AZMBEY4sZuSvK4h3xuBWp25b21lU=;
 b=P3JwKl1c4dDPAS3CqDw5xN9706uTdlbpPR5nNL35lT0Dc2fltaO45Zmx+AQMJ9Ao+qQ54Miq7
 LAEn8j37KEgB8YI0JRCoNBm6DPaN+EjefeRe/qoGULgZnxEwVCeXM7O
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Found by manual code review. Since in the current camss driver both
clocks get the same rate set, I don't expect any changes in behavior.

Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Not tested on a device.
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 86fbb0fd6472..bb771c95c3bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
 				 <&camcc CAM_CC_CSID_CLK>,
 				 <&camcc CAM_CC_CSIPHY0_CLK>,
 				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY1_CLK>,
-				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY2_CLK>,
-				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY3_CLK>,
-				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY4_CLK>,
-				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY5_CLK>,
+				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
 				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
 				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

-- 
2.56.1

