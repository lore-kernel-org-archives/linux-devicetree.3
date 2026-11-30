Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046424;
	b=rI7UGFWGQ+q1PWyb2B5fbDSDQvwgD8iA1Vj4K9MCbOMlryozWer7nbm14ltYZYfOhfca
	 GrTuuVfDchv0Jzz0BB/tWUdYKyJYZHMlLATOzRDELKysXWu7uhl+ZeZjDTg8ydzBwOmxL
	 SRhGC4RrcyhjuJRIgDpbd0q2lMCZxmRXAs+wYFaY5aM0j1unsEeBe16HAmDf8CDkr4uH1
	 qpXpItom5zYm6adf3/ZWb8N/NAuePPCwUSYWZmIrSrGWRBNrSS6uHWPv0Z8263/5UvP2g
	 o+GfSDkqlEyJ/f95dx0roVRhdtSCkzgXUjsCwkd/V1z6YQBNwFpLZRd+/FYbQv6KORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
	b=zPr/cVGedm2RwPQ45P0KKMs+ku741SyNZtlywidScbC7Vvq+rp9PffmC4y1UOpm/0B37
	 d6Kgurl2pBGF56v5w37W74w0nBOG8LCza/k4+Qd48Hp2REiVTem2HMi6xHED/jPTQUqUa
	 lSWvNUuWbsX2+lgzGxWP3QS++r6pcTHF3h+nhn8d1CToON0ZmU7qLxMvaTSj0dZCiNeQ6
	 4N7u8yQSJfXNtGa4TbKMeLzK+w3SBVGxUpLKt0WkHXkIGqb2CgBcWTK9QwWQSbW6TxJ9V
	 sEDlmR0FPP7DSGkoimmBKJVp9w9fjV7l9hK8MyWwhotZmL76VXO09eTZ67DKbH1vUqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09880606A325
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09880606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMb4Y66x
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so7388381f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046422; x=1796651222; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=xMb4Y66xLaPkuKCKhkoUZbAZe5Cs6Ij+lVYSIyPeQ8/Y9GZaf8k/1lLC7BVbal/xbk
         fIp+cdtsgdQzF+82Jhern2dNVEudap6WUxbYqRvS8karjE8TCWcajg7BCY8svmM+Oqyv
         F5MWi/2r3BhmMSZM71HcXmxrnT62H2qtp2SlpB0s6W6QqbgDb+cH+wGi65UEGNS7miA3
         Xi4j3nxuJ3j9gGCBfbp7c/W5o6KAyHm82Zh8h6fo1lQB+OUp/m0yMth/5aKRQrDFYcsA
         vvDyYYMWZv/LfkTox5FiF5zr4G+PPlYGoLFKBdRlN5DXDF2DKfQJx5PzoqxVe7zowA5Y
         1Jqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046422; x=1796651222;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAqnpRQMSJczTys8aPTP47KYEUbzo/wbAYQYASV3jQU=;
        b=y47zQ9TpkiHstmLr6S/Ep3+0ouYrgZD8yQBKJn0QWndzTAM1x3s5F3geTAHmFKZs/h
         dfPqzXKnOer1hychGtrS2lKa2Dr35t5lW5OLOtovXNX5QtkkNA+rwK/pqdky0cP4lxZO
         p7KbqTlzmMihOtNIpA5q2dErf1cvsGBdRmk1JdEOVYpNiy2hEP+w6GMCbV8wrcUZOsD6
         2jFD2jQf3ubLD4KRm9jx82y/j02aOnraG/mFdtuOw0aj70v/8h6hacI8HdegifCYxaW/
         vYpXxDnw9kIRn2aJaz+ZdBdc+gVhIj5o6VRC0P2qwTW/JbFuMmETmlWPBpSXERudO6B8
         mADA==
X-Forwarded-Encrypted: i=1; AL+hErHa+QBNXk4vUmdmkUPx3nf5ugju7CLz0CCNGgC0rlkRqGcREZDOUuTG603X/HM1abBKSENHapEy5Gsf@vger.kernel.org
X-Gm-Message-State: APuU4Z+oSbQ5BSXxDXZfqe9Vakqj955uowu2U2lC4dRLGFVfkgUuVV5M
	uHSP/t9rb1r6BOIz/4v+YfjMs94wSWa0TmO0FwnBXJft7YaC6hs3Ddno
X-Gm-Gg: AZFdTZfTUl5/+24Z2L2A2+fAx0G0TtB483R9NMw1OX7AIaWYmEelIYV5zwlozvUQoNV
	T94/ZbbqZoMNjvr1T3IopsDnynvu4Q4HgRtYgBB1H2PprxSgvTqviK81+R+uM0HI3gQN/lOsILB
	9M3y0V7C5dEwpLKnQloGHFAufd4YDZ+Lc6MbSqJ6SFNQQrOOUsKTc3Y99RMBpa6y3MY6eOyrABH
	2d21dzTHj7dfeyMNmWK6X6GNIJobeZcKYYa9gciODqMJ/RMAxPzkWa8B3ml4I9iTkIrRJwKDEdP
	ibwkNgnr/tVvYPV91rChFRRBUrzddnGYaBQGbqNhyv0EulBykB17sgpn5aS8aZflOEQM5ziLN1v
	2+Wv3olQ4K1J/MrMqQH3ojh56GUqZAcNvs/wwDloG+smlMQNX00bVtbfDQHNmyFgvVyB0tZfiuh
	gBJXLBmV9AJCseiT9FDLpk0ssSMWs7RcQ8mijQoiwXHcJspol3YbJpAHxnyqYfFx8j2bkHEZJpr
	vRfArUzKheiEiqvvJXcmK8UcacLi1fVlJOr4Jd8c53JeLJsRYhooaPWnvcy/H5g/qbWtzp/KBMD
	Xi/vXG6QD5mJK2cD+KBKXDO+UaObSBeduNvC5w==
X-Received: by 2002:a05:6000:1847:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4c6e973cf96mr4639663f8f.35.1796046422399;
        Mon, 30 Nov 2026 05:47:02 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:23 +0000
Subject: [PATCH v4 09/12] dt-bindings: arm: qcom: Add Samsung Galaxy XR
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
Message-Id: <20261130-halliday-dts-v4-9-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=2499;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TtiN7Msc7uTuW6T0CJzI0zGrguODTxw5QIVDsu3TZtw=;
 b=7vFKm49YG3kuRIU+c7x104hKR4ym0Mpd2VKg+GPGDnbFBN4NTwwN8fALzpTNqh3WlCfYOPYn7
 kw4MUx5XP2qCsWm2kaC+E0qjWFBBbPeTvEIuwSU02yxSCXMhuDcBo3r
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Samsung Galaxy XR headset, which is based on the Qualcomm
Halliday SoC (SXR2250P), and register the "halliday" codename in the
SoC naming convention schema.

The vendor firmware has separate device trees for rev22 and rev25.
Each gets its own compatible, with "samsung,xrvst2" as the common
fallback.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 Documentation/devicetree/bindings/arm/qcom.yaml     | 7 +++++++
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..9d392329d437 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|halliday|hawi|mahua|maili|milos|nord|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:
diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870c..3817a52faba3 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -107,6 +107,13 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - samsung,xrvst2-rev22
+              - samsung,xrvst2-rev25
+          - const: samsung,xrvst2
+          - const: qcom,halliday
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0

