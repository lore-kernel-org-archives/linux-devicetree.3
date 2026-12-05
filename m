Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474395;
	b=EIckvQx+rYKD+ysTzrbSpscUKmEHbCpRD83aRpTDu9oLtqPaMgLv8jDhIGnUeHexIQXF
	 akfCgXPm3UT9KqUxgWmQ9tR/U6y77sSoT1ZCX5NNuVPkxKISusG5vmSzx550yEgMdKALl
	 D1Gh/A+e2C2OQ+TIb8iOAu2b1dMv998SCpSrKtKQX1AdTRzn3+yyfejCmNEs2JnfxlrkM
	 FRfMGLtsRLMjS3zCgAEfairf2eNtUiRT0+cbW8cfMJjmKrWYpwI59gVDORRAkmt5BAdoQ
	 IpGptPaVPORY1lQn9T67A++jJb32zdjmw7j4ltY8kwm+D+CqiGG+ewHnN/yarBKTryg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JPUs2L2zf4egwLQ/XMQx7X2wVl/+/xAh6ttMjwEgoX8=;
	b=27FSrVOaUn8+yWldhWnTm67ks9yTBs88TNpN+j266cZmtQ+vgWICa9KWudPaTazZDG/Y
	 HpRwBF48jdu2u995Pv1X6xjH8l2QsY9AdVvhhZk4I92yV1ElGQM/tJCSprxY/5v+k+G8g
	 mr+Hxrv+kME5hMjofqxGBtcPCwgXN2kKhMWiAhMTB3Rs7QB04N2qEIqA464avy7ezvr82
	 LT3d+Lh8L4/XlgsABmJ8NKr5e9igiDNmFaTBThjr7jOrCskBPLKV+sQd1LI4vUGqPHs8W
	 pjTRPbCzAB/Igyh6rVzpXT326VRZ1fHUBJaYFD/qoyvGgFgC/8zxP5BtY15126czf7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrUk8ozk;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E875606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 12:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E875606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrUk8ozk
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso16588031fa.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 04:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474393; x=1797079193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPUs2L2zf4egwLQ/XMQx7X2wVl/+/xAh6ttMjwEgoX8=;
        b=FrUk8ozkyZHo+tjysbBHvDq0maB6ZyiT4FEy3p2+Rz+gOtucC5QQiusCK7kGIwam/g
         hHfxx7DIdOZJ7TFKwMohQyYhA4GmppZ4gExi/EebVNgU3RpPV9F7epr8jUBgXTj5C2Jb
         o5cvGtGM7z1TwEhMdASmfnYtAbsMTWyyE9jiuAmQUaqzsdIlC1O9cbTLv9d0QRMpwPeG
         GrJUauuwqgDn8kXq6ZFs/J6t9nBGhAXeChX5Rr8tSVa7W/Pc+ciuhfL+9yps/EDXX6iq
         YBvs0DicmDpsNd7s9232bXTAONX+LzmB61ZtnNfR+ZD9uybYIxTzd/2wj9wviX684P9m
         eSyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474393; x=1797079193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPUs2L2zf4egwLQ/XMQx7X2wVl/+/xAh6ttMjwEgoX8=;
        b=AZzPCtmG7qJcWiMQyHRqufOFEu7/Pwog+K2SYBSB+Hn+cAGsUukekwZ3jwaZ2Skvtm
         yT4+vHGAyh6buW/CBEs+k6p4Q+n3lq/BS/z0wbsPZx7/b6r4R7G3u2AYE/iKKVWcLImq
         r4og1PrP9NJ3d1NGPRKHMy0i9HMhYHqqEYPWe7g3G2SkL39ImH7vo5m9BW6qjEmbVWU2
         eVzt7H+xteG9fG4w616qWPzG/AJVqVgv9Dj+9xx5C9J2OtmDoQHZdM+nHU8272MicRbl
         N0dTJ5fQhtNLbvYdMtMGb0GdrHHHPlFpDsumJtgDKTi9Jk4Ei1ObWVeZ5A/RyJb8Olp6
         M+aQ==
X-Forwarded-Encrypted: i=1; AL+hErGhjltvIH13rBHP+hhELODPYXQA0V5gernd9eRFI2Bzlpo0oMDIs7PSCPDnddzr2uQc+e9o0hDyMtdq@vger.kernel.org
X-Gm-Message-State: AB4q+uFnoIGMX/T38YMHQjldseoJsKzWZcFWEqrhEHgQrcCDKB8T9nwp
	oaNfh5znyieMLCCeqHB/R6l5jUu2pxUz+9t6Yzlvr1c9kymWELcEskav
X-Gm-Gg: AZFdTZchY5yrAj0LEgXoUg8ubZXnIQgHBKnjweK7Wd71rbzTVNlw0IS9FtzwImXzOyx
	y2GDDJSt57YySypEIbuhd9Jxwdeh8mNG2kP5REi37dJiuiUgjuzFISeHRgTHnXTKZem0vdx1ff3
	HjIyTWD0tZ9RSxesZDXkMf9aUg/1FTngwA1yfoeqeHDaHavW2ddKJXTuV0UK8/vx4w9gjM5uvrs
	fY9xmC3c2RbGmDLefyak1y/90OKwprRmGhb0Tq4FuiS49/pzVVTde2JsoHeiavD5a78SPhdssOl
	TsHvPx1w4gwsMg3Z4CyHX5SWLvBlsKx9HIMfylmb6E95tlAIYvPI4Bvt1+7AQZ0LoFsja5SYkBF
	XnaVVjkJzLwm38TBxIUAtDq8/Nq+FcLU3VUfeePFhJJ12d2JpiaEFYcCOwbmk0b8slfAirfp/SJ
	jd6Y4dymEfxiPj6+fqZADyMveUlS6BZt4mFCLiXNBlpIQsDYT3m0Pa6DZrFIheX8A0pOk1jftcF
	ZyB2yGagqACvxA3Nhr0eOY2lHR+wL+mJT1cakKVCPTrFf9rko5BD+DJDGREWSQNUTKjo3JtTiKu
	rD53hKQlcyWncGF/0U82wugRl7PtGAHq+g3gnHZHQo83Ikn+/wJtQ+vVgdfM1owZ7W8CeeO+fW8
	l+CPHcjI5U4PbkS6NPl+HJ9GKPHYKn7uL/3thQAT7xxi56qLW5qcXAG55SwEM02y7a8wkpmqQm7
	/4hOVkUK03E3C3rm34xg9deD8iJFZPGGU=
X-Received: by 2002:a05:6512:a86:b0:5c3:8280:3da7 with SMTP id 2adb3069b0e04-5c3861aa356mr1184544e87.63.1796474393170;
        Sat, 05 Dec 2026 04:39:53 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa5564sm1441973e87.74.2026.12.05.04.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:39:52 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sdm670: Mark the ADSP FastRPC node as non-secure
Date: Sat,  5 Dec 2026 14:39:47 +0200
Message-ID: <20261205123947.1063981-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The ADSP FastRPC node lacks qcom,non-secure-domain, so the fastrpc
driver treats the ADSP as a secure domain and creates only
/dev/fastrpc-adsp-secure. Userspace expects /dev/fastrpc-adsp:
hexagonrpcd, which serves files to the ADSP's root and sensors PDs,
opens it, so on SDM670 it fails to start unless the device is linked by
hand. Without hexagonrpcd the sensors PD stalls and the ADSP restarts
about 40 seconds after every start.

Mark the domain as non-secure, as SDM845 and most other Qualcomm SoCs do
for the ADSP, so that /dev/fastrpc-adsp is created.

Tested on the Xiaomi Mi 9 SE (SDM712, which uses sdm670.dtsi):
/dev/fastrpc-adsp appears, hexagonrpcd attaches to the root and sensors
PDs, and the ADSP keeps running.

Fixes: 2334f8419168 ("arm64: dts: qcom: sdm670: add adsp")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Commit 6b032524be16 ("arm64: dts: qcom: sm8750: mark the ADSP fastrpc
node as non-secure") in the qcom tree makes the same change for SM8750.

 arch/arm64/boot/dts/qcom/sdm670.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm670.dtsi b/arch/arm64/boot/dts/qcom/sdm670.dtsi
index 1df63c38cf87..a03f44c53871 100644
--- a/arch/arm64/boot/dts/qcom/sdm670.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm670.dtsi
@@ -2735,6 +2735,7 @@ q6routing: routing {
 				fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					qcom,non-secure-domain;
 					label = "adsp";
 					#address-cells = <1>;
 					#size-cells = <0>;

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

