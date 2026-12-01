Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123402;
	b=lu/QVb4hGXLVIIS0fEsgBk2AZuoYspUPA024ZghICbnEG6WKXjr2a8KVWmHv+rnylKNM
	 16HxErYWkw/xsR7Q9xr/g/qOWMUNXYAcwH3D1mCGof9F2sJ8ggruCqVs4HO2ImcSd0VRy
	 5b6h2GxXzgFgltLJ8SlrBiCTK+r1MoRScmb8n9TZ7IWXFDxMEcVAQcuc6+iolJxmUIrNO
	 heur14qFvHTPe+QvaliN5YBqr+gG+OcWJZTABXbBmdUU4ohkbfCDvdSvtifa3RO03KfxG
	 A7K5lWx8lv8bD8h0WH7lUYFYRFlgn5kuXCdolTJm+KpmOrDM9qRfFPzwyTSF3+8JKzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
	b=Q+Q/1N2QJhjtTV+uwvGjqKzfyoPb/rlDeGNdE/i31n/j7bP1cBn1ikvuwygBvvc/W09g
	 qfQXJ3GMatXpr3hn9HREhg3DUBmNEX5WMtHcrBCcn7xnm6V5XQ49DoRyZnYTbFiNGSWkX
	 p6DXCy79PHP9l7CQ6a4MaeG4z/zITBk1bgc6ox4vY4PNE/L6DKEFIghDsc0jAHvLEZDso
	 cIlw3VCa2oAIHdFfoq/DO+IClWc33rbYf8+SCy7dNVwm9ZplIaYRSJNdImm+F3fOxM4aL
	 sqt4fwNyZ0a9EdgnHqI/OBBi6ND+oCBBv/kYzprZNip9uxh6ydcLMNJQNc0exvzLk7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lKrbxjK+;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9C2606A330
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 11:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9C2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=lKrbxjK+
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50e26763a4so1000373866b.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796123399; x=1796728199; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
        b=lKrbxjK+AdSNyE3FwsWV5JHjPIXQq6ffJ7LoruGe+2HcVDL2Zlegb4ar1RbcAZjydw
         gKRPRksdvVu056TZKlDdc3cdszMXv8mvQ1pjh29ACiJ+Dlle61dVQqGivPT/3Xee8vSo
         wC8I6iXpSjWYgaALQsk90vy9R5WYt44SreVBbA2sYWIYv3DVckkJ0TL4T+5nzlf8f1mK
         N6IWnvByxsfSkLyvizQzrf4C2Pm1ofeMGGdAVsLzTbHx8RG/cDc4tVO99pa5eeB7GG7I
         qIoP0Sl8WuHLNKElgkbcloidAeXZcWglGvK/gzgaMekG6rAZYospYumefqdU5nM4CY8W
         3rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123399; x=1796728199;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=StsO7ZMaBepoxcdtrKSBVqPNWUmTeyuSgauX0Vp+T44=;
        b=Y0arkOO2BOXeavvp7iLknn6HQynKwGVNsXpagwzbb9Y+TJHfB4BitkJKvln+IzljGl
         un74Ry4WqN9k1gkUshXHluwtV9o8yFbIINnI/znL6S50z4YPDX4I5x5bG9FQBNs/gbxp
         5Q6Ea9EZMaevNSIMnMeW12A6hS8BPP0NAcv9Tefd7rWpEsQU8SvpeYASOL80iEJ9Hz8n
         C8aLgt1Neflwa9Ah3FXnZRyE+CYiUoTUZKBOlmKGeLn8ITx70OB0VJ38DyK7R3Z7naGO
         WGL73RsswzOgV3vt5hzauMHy5e8z4gEYbcf5AsGMxkhkR1PHqwh1LoPv4L90/sUJPbh+
         sEPg==
X-Forwarded-Encrypted: i=1; AL+hErG2odpRV6IPPkcl/daduqfWZUgwe10VzpDqYN74TEotU4nSkDMOUz+Htja+VpAPhDvjm3KLCUA6Xi+k@vger.kernel.org
X-Gm-Message-State: APuU4Z9IYSlHedJ570oau2TqRs38lBjxoOtv2DhaLOWkhifQV4QTKHl0
	fIyp1CjIoHmq9D5qIHYifY4MCymMPJn/0ZxpG+AMEMT30e9VxPoY+gFpZWETY+FzGYc=
X-Gm-Gg: AZFdTZcWcIZmBeD8ckcyX79mmM+NmzBC7LLfnNIIS1JNpp3UbAtjuDbGWsDoo9Ur7lm
	SMVB3E8b8hJ34SxE9y2Ge8vRD97h1n/TMrve28wJIUOF4kuB4n7IguEzVRRirggO32cgfW6Evxf
	+HUW2cPjGeUQmmD2CljJ64IX9bhFWu1l1RNwtoeV3eSl8G9qsIS8MDZxZneR1pRJy7r1f6OmKmA
	Tx47ENWgYqlwoxow5d0hs40uTPOwy5lyNhoPhQNU5pDRvAwLO/DMlFHsYBeZjbnshj+dRevehCK
	PxrytckGHkWDtlt3wIqAe5kvq/nfJ5WEzzIwE6IVeKQT8HXdI/+FBx3EP2D0mpaKxpM+hkvjDqL
	u7s0JQLiQSTi8HJQG5g0V8CAL89nKsQEmoVXQBGMeh8k9oLEGCYB4A5ltPyw70Pb04hnDv5ejmT
	ADQKPmpXMiAu5LL2DP3Z8M4kbDg7PWVD37zsh2JBYN8/ltpoEu8ffz/wIJk9JssSL2HQLGCXYkv
	uqNSYQIUPLFgWWA2ronp0ehxvwSwTUtpws4C3OxIxiEW+wsSFqW9+RvpakmIWLQxYsa6Lv+fugF
	LSkuAGygAhisdpjS/xe54ZhUHZWtSVoe3MfGL9AY1yGGrJtBUDjNUXzssGDcy4dgtxybleK3iyt
	Er9xh4tWDdE8AYk48V8lN1Nh25L7wzw==
X-Received: by 2002:a17:907:e8d:b0:c52:3150:1034 with SMTP id a640c23a62f3a-c5231501223mr1431766b.33.1796123399444;
        Tue, 01 Dec 2026 03:09:59 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad00d2asm1290254666b.3.2026.12.01.03.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:09:59 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 12:09:56 +0100
Subject: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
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
Message-Id: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA3MDLaoVxEXmfhXo7aViYpQe
 ndHXX6L92ZyFIPTrpmp4GVu01gRVw3pWcYT2I7VlELqYgqRfdh0bWCVwZ31NunVuYVgmwXrLD3
 V8l7Q2/t33R/+9me+QB/fFS3LB7E5diJ3AAAA
X-Change-ID: 20261201-sm8650-camss-clocks-5eae9bae4baf
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796123398; l=1880;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=6PC5QFS2iWVbeAHj8BVf1vCKvoxgv/329C+ZgJYb85g=;
 b=08NaXdaopSEEr5De2IGLs42L/T4w0zI9j9YZMXamYoLXN2xPkGTob4DK6HZ4P6mZvo7nQzCkc
 yeL2FgcadaTA5wBf7naPfDMFEI+N+T9q8hbBIQI+QniBKSbzd1uOuhX
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Found by manual code review. Since in the current camss driver both
clocks get the same rate set, I don't expect any changes in behavior.

Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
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

---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm8650-camss-clocks-5eae9bae4baf

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

