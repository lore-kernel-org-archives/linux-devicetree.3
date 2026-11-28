Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910357;
	b=aYhhulzlafH3J56Y7JAzEP+LgYDUuLBpeS2ZpQzICEE80jib3fRrGRxsQCpe+EsXCD2t
	 4Sfjv9LvV0RorBU1tuqwT7ltZggfC+jo1tYR28RyyV1AZDNfk8z/pz6QYDHdsZjY3GBX3
	 ngNJbtMdAwOWLDPQF7nTDWwSxuH25C2zkzhUUrox9YXTwdgftW626GV/j2rw2REgczT2q
	 QGRZDpMbuZWiAYo3YvkaHwtykj9zmCAacNt7chxWPttFRc3ULca5MehZotDqPVuT2Yn/n
	 FM3VNICXeL7uuq0NsTIDjzhLjoDm5eawykSs2C2G5tZN8ivyEHYO1MfiY+GJ+L8GN2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
	b=cE0MCfJdOFxxb39TevgksuPcbUQLEzhPDAW9PFzCz9nksmE4YP1+vijpvKfQJB8NkFt1
	 TC2Z48UILiieqSOgXigE45WMAbT84u+vt+asaC5Ds8dNNk0W0aSHrd9r5oQJZ2xpamdz5
	 HL2maWV5NjrHqN+6Y/Ywcfec7YslsDMLk9Ji+b/mystk6wXE+8+FsTKJ954HGeR0pcevZ
	 lrijyBc2GvUNFI0P9maEOJqV87ugl2pdBOVTdJNLFNz2JsbTC5wm3o/KAaczGl6B3H3zM
	 gIsiKdFKgZkAk+0WFwUk3C33zXbpJKtBTKTClrBXucP9tOWrnMUI/qt7CdRumMZX2Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lucveq9j;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B32A7606A68F
	for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 23:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B32A7606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lucveq9j
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso114016765e9.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 15:59:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910355; x=1796515155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
        b=lucveq9jGrk5ELEL5AQrr2ZcrVIBeYN7Crwr1vT8yp4B9Z1V0VKX75vl4NBZVTcD3a
         9ZV9C8DvFMdnw5Yei5VREQN1oQixSVQ2HKo6j63hVDAOKdYJ0p8vEyn0kyDT2S3bDTl/
         AgGEoMhbh/sr+NqGx0hJaESHArVr66xCAgk6ZdZekDE5UEQcUrnu7IJQdr9TiPQaYBtq
         dC1DE/BdowLBuHX3XbRMAUIiXhOIkmo1GXCuahMTo/bVpXopvLjXbGdN4e2knnXk2LEU
         NtZrqBKL12GDKggLdUOEx0hj2JC/dYK4vJauqXimkco08xEWzHMzEq4BXPfF2u52f9PD
         p5Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910355; x=1796515155;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiopjBhBEjczwhgsWUQuOdGd2q2kcbCnBsFfB0xZoB0=;
        b=peswQh+RlMS8PW5/TeF8lf0ZXiWnWOPtUjVV9Wgcy685+anp4ZoIe+dl2iJQvZW+W8
         E8NuyLAHUgnadZEMX707rr4QAu1xHndrEvZWu2URGTzparnbReJ5k6EhKgTvuC76mM5r
         oulNK9srdVC1JRVFZXyQr7xZ7OJvwms+zkfPy5MrB6WBvRpIczMT6bt/kY3oVXjDR9IT
         djW1RDGLZ371K0pHmqCDPYVE22tV+zP7rvNT/v8GsjgotbYJFe3gOX2mVkkY2+q+1P0v
         PTdSOOjSui8XedgA9zZinz/6cXHMgUMC7lCoGqjJ+JO2uuJk0r2aNzq4/S/xv//AdeeH
         o+FA==
X-Forwarded-Encrypted: i=1; AL+hErFim1KYfN5f31uxERcY4GvrwbxyDRU+2Td5AY6e7uQX8KxXNyaiSHYJQI6DQQQ2IiNc+jnNZaFiTITE@vger.kernel.org
X-Gm-Message-State: APuU4Z8lWfJUg7bo314UL1E2KO3Ibv3Cn6VOHPrL5j3hNrSaWuytSjvC
	KZ7grEtz9yPSgpnjksibjFt2xe3P15QtyCzYoMAMGHw257F8DAu3nokn
X-Gm-Gg: AZFdTZdPgOPpjrTZ8a5vAP6B6udf3GxEs+7jPvOI/4xjfMv/dnQRTJ/edgKqnaxBJQ2
	61/f/7EqNBWQBMQsmi0N0cD5emqDaHAtxGbBL7E0RWkRH5Oe8CNYHpGy6gv/qhrox/oNDk5mkSp
	2x7+wSijFvOtERt3F52gYNerGNlb8lmcZRnGpEeMajVebYssv2pR2ei2ynszbXGdCTm91SQrwb5
	91RHUkxI1+VaHaHu+/KFTPAUHGNN3POk8ZACIx7w7OlkICJlVzZgjU3s19nclsrXExNssG9M29d
	U1lOq4ao0t4RF5zehvpZOzgDlHL4h4+cKgnvsISpZcZbGXrkGraGv9Z0NJVO71yJROH6cCEgKS4
	AbJsnY1rLKxpawgnXquc3qm5PU3maSGte0hXSaQ4SzJOr8A+9r0w6q0ALzw8p0i5DNn9qcmbT0Y
	WQhzy9xk7Ebax5LJhYaESHCQAoszcn5F6d7CVqIusXMm1AeCd/2WraSqqQT+h+0or828/PG3Fu3
	ZBz7jz5wS0YxzEo5KpDngLRNSk1+NRVh+keFIHp8bStOVGPg3pZ23zLnoXiWkKi8AQTeTDCCOJp
	thVtaguT4QuO+4ZQtqMaxuxmnnaoUvd2TY78KXzfLaaFJdtMh4pleBnmIL99U2Z8WUOvxxVCrBU
	=
X-Received: by 2002:a05:600c:5487:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bb88813157mr579695665e9.26.1795910354943;
        Sat, 28 Nov 2026 15:59:14 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1125648955e9.13.2026.11.28.15.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:59:14 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
Date: Sun, 29 Nov 2026 02:59:12 +0300
Message-ID: <20261128235912.978710-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

MSM8916 already defines the bimc/snoc interconnect providers and the
qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
is missing the mdp0-mem interconnect path.

Without it, mdp5 logs "No interconnect support may cause display
underflows!" on boot and does not vote for memory bus bandwidth, leading
to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
timeouts, and subsequent IOMMU context faults under memory/I/O load.

Wire up the mdp0-mem interconnect path from SNOC MASTER_MDP_PORT0 to BIMC
SLAVE_EBI_CH0 as documented in the qcom,mdp5 binding. Tested on Samsung
Galaxy A3 (SM-A300F).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916.dtsi b/arch/arm64/boot/dts/qcom/msm8916.dtsi
index e39743e22..c15d13f4b 100644
--- a/arch/arm64/boot/dts/qcom/msm8916.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916.dtsi
@@ -1588,6 +1588,9 @@
 					      "core",
 					      "vsync";
 
+				interconnects = <&snoc MASTER_MDP_PORT0 &bimc SLAVE_EBI_CH0>;
+				interconnect-names = "mdp0-mem";
+
 				iommus = <&apps_iommu 4>;
 
 				ports {

base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0

