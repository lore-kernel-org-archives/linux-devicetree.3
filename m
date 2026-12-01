Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140898;
	b=OZm3+kqPFFJvBzO6WF87OKnCuv4AHFBw01wUM6LBHMMltQdnVJVrH9uJZLRGdcuCvPdc
	 ldETpTkd1v0ihNR7I9UGUSrSgDJ8aHKVlVxbFs/dwt0SMdv01FJro33R3d1ce3ymyc4Wj
	 L6vd2BHlGyxYBPY5AGRhYlxAkSMKKGPsXcsrcfoC7voi55EDD0Pv2yRGLJtZLvf6NO7Rh
	 gYTNkmzYd4BM4pac7KGvYeE7QjLzFWAFH2a8aG7iRnsKjA3It+68sCzwHeKNjVffgs8/a
	 hWFFHH+hZd8eRnX5mSLALzIjT6zwTIYiO7efIkRCkRl8qUqBC9NPopAmicwD00MWgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
	b=21OCkUROQRZ6cPXkO6sxW2lpGaxp5J9CzagkA1rfax9U4AFvZsgnhuchTWdDYywPktIN
	 kGzDSy9hOdrh20jh4BceiFrrJAcyqrTEv2vNkXFSsALpfrfJBgC3Uuffpai49XlBzN64C
	 ysQRhFQEKy0bYJHyBt9kyeaJEH8CBDlrpC9Nx4Wf7vBJ+u0E+4Ni8NLUF6Qn9U2f3/I4N
	 ddZsXb7Mm+4wlxWsGjRopxeXiSckn5c5VZN/xApWOWKoFX/yVYVw2w+ZM8v7f0PEpEgyL
	 Q+KO46med4vjminBejPXPO04qjdlHsl7LXSc7vd66+DnZaaYWLyt1vDXGpec+Osa5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA01606A32D
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA01606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=1S8NK+3n
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8a52db5f9so14369255a12.3
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:01:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140896; x=1796745696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=1S8NK+3nhzA97rs7xeRQFaFl6HRfnmQyhqHRWo+UyVkUzzvgjSLxbWGfxsiTbOWpNz
         LOXX7oIQXcKygG6O/qyHXB6FiRuQHqPA2nsvmmtX/aKpv0JegcDnayq6h3ZHfVyirsaH
         RCnoLZ6nQzuXq1F620VsyU9PemKZvo3Sdye7hEXJjqLGmS5oKdktBCWxwYyOEY12wvB+
         tXmwxq30p7efZDgIZkrYOwcqHo3DmfJ1WqqjBRFvgjdZtTQklXhZweiy5M1htEAAzN0l
         NmdkAzcw1GfocqhBKMXs2rK62s0E4doKlqe2TYXvY1yewF0D7TVky7gkvL3vZoCVXlvB
         FYnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140896; x=1796745696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMl5IXbGHa83E06NU1k/TONKS+5EE6baG36YERm3uw0=;
        b=kCvtlEiXVUNH11BZD8yd68ZSXXZs8DbyB8CCcqM2jx4joHhAkiHbK3QEUmdnj8+ukH
         00zn1rEyb6zFn7x6qv8iYoizeXvevaOEEF745xyEk4+s2HW1oKVwc7OIjmusB4VL6jgU
         y+j5IcLidg5+VeHxnIJ/EA3oMROXw5u5fguC4Tdq8PJfnyF8svYEgRz6urPhC1kfDIyM
         /s5WUQRO/sap51ftDiaacag+WKJOvSTt2ocNkqhPdyF3dAbO+4bKbT0YrXkmUnUN1PIS
         JmP9+IOOUJMiE0IElz8dOxNJT5IffnUiu10V05Q7ihoLHucmAV6A7oyubnKZtKomlhB+
         G4/w==
X-Forwarded-Encrypted: i=1; AL+hErGdfuzDHDU5jxtAjunsNRqasI2GzHDpWYHGvBVe7q6MTjvEe7c4/+gepyeMW3lOAFSuLafEitrdZ63l@vger.kernel.org
X-Gm-Message-State: APuU4Z/ftf4GgvMrdCu/97VbL5C/VybvrLDmolJ+5ILjQHxJbaLPr3z5
	B4e9mJqGsLa0BBB45YQAVNCQndJr0MxtfAQ5eEgGboYFPj7Cb22+dZ1XpQkiVbiQ+ek=
X-Gm-Gg: AZFdTZdKm8mwT2gejAUVCgROQ/KOVDDB5+fVS7Sj0qHfEGE1701pAKRHWHQHHLyH6t6
	k1a6+BXT0A38L9vq6YaNGDBWFiz2Hnv9/cd57Hz9sZocQyuoJ3HuJSwDl8E9g21SplRiKSTNWVt
	HJF7Iks6KUVVKJx4iWcMYDsU/9Vwv59EMWl7MWgvtXbjOlHxiEnERiwkJTyfmWdg4xgUcfxFWpR
	+xEPjVMpvWEE4CqTaQobVKKhCehz9g594MP47B4KJ3B7dquFwomd42bJZ2BZPrtU6OspuYBHkIa
	G4P/CCMsc5/gsfcoo/9y0fTLhQYTFL3iagxaG3EJQAebl6B2FwVFoYmjXXaIlogjDTiAya+f9pB
	0ctTGG13cnfQHwpFNS49rQghtaS2tu1D6x6WBXonndoQ5son1g9OR03Y++8b9bza73OFvz11QXg
	zccs8btgzZIWeE9RMluqiTcd2xyBwf6V2+2xyNlSlrp3XJtTqOiP4XQ5AkBCvH2htQknHTRfMS3
	IZTrHx8AVye23pF91uzH9ntc40RqEhdr+q03CA6IlNJDAHZmMcDmQaENPbNFqM2x6tmPtJR71a6
	tnpju4VYGmGtfvjKcMWxX9TsrXOR5SvNNst2ZQUHz5+di5LoVLUuuiNujDKNnpfHpFBumaP3NOv
	HsaFR1L0=
X-Received: by 2002:a05:6402:1813:b0:6bc:4863:5704 with SMTP id 4fb4d7f45d1cf-6bc48635b62mr1293522a12.31.1796140895917;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:18 +0100
Subject: [PATCH v2 1/2] dt-bindings: media: qcom,sm8650-camss: Fix swapped
 clocks in example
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
Message-Id: <20261201-sm8650-camss-clocks-v2-1-aa78a823751b@fairphone.com>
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
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1920;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=H4QjsnvIbg9JkMc4Cz5Mkrg1qyb1fGwXrk0DnzQSSLo=;
 b=4DB6+6Crf8BDzdh7NkSNARwlXJsc5hP1z32Rpo2at30+4oxuFYgrzH/l96upJAv9zKltWTEnN
 B/xZarxqKCnCejgB6QCHyhu22CExxGd3WD0N2Kxp10jmaPGyh7UKKzd
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
index 9c8de722601e..4d9f37915196 100644
--- a/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml
@@ -254,16 +254,16 @@ examples:
                      <&camcc CAM_CC_CSID_CLK>,
                      <&camcc CAM_CC_CSIPHY0_CLK>,
                      <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY1_CLK>,
-                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY2_CLK>,
-                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY3_CLK>,
-                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY4_CLK>,
-                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+                     <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSIPHY5_CLK>,
+                     <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
                      <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
                      <&gcc GCC_CAMERA_HF_AXI_CLK>,
                      <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

-- 
2.56.1

