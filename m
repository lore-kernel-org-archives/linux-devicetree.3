Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417176;
	b=U8thlv3gP6zrWsG5zJTqbITX7wdRo/swJ45YgnHkuvp5kKmXfn3kimIPzSgr26GUSfG7
	 hn99rBqMrnjoiA6kxRNvpuks0rkecVmdRZ4MT1tRgZPHJnGeG6c9tS5p4/cZRvK6Fjmd0
	 UM654P2c5B/HdG01+DNGG5lztsktUjCQTxPU6YkWw01biCkj6QptqpRXt7v9lgEE8kMWr
	 O4IWktsEYPg2wb1wJrsS+oBO9ZZBelSpoqP63BadUfbmLMoFjhoosHYmocADDZeBYszEW
	 lgaBprIGXr1kcSjtzh3nSthr9k1YQ4Tr/TvRcVtqLroCGr+goZQ46gG2Zty0gX9fBcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
	b=sYNVPgUPp5uQqgU8uTEt0vdaE+Lh9swsvf5PH9Cb9uhMzLCEvexFQslcRraHhBsefpDP
	 J/450anUnM91evHUcHvGEess5mheeGjM4hC9Y98PFiGHU22fQKXVJaF1ZYiORKY3kjeVr
	 h8LwnW3FCvsxldfHHXAjmINWxAIdUyooTm52LSrln9Qp0Vd4kGVUGlpNtYmU/WLACm4To
	 TOi6Mr08VZcoCJxEENrS9OSauCtof7XTAiZ2q4PRbf9mb/iCkOXe1mkQXiZWTRPAK6cxY
	 7OQlRAyWayCGAMMEqXTHcZdhcarqut6rykX8J+tamu5aYXyZXq5214o8aabJ+1mqrdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=REQjpOxz;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22BD606A683
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22BD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=REQjpOxz
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5588e01920so378284666b.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 02:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417174; x=1798021974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=REQjpOxzXQ6DbddLcmK5qn1OZ/hteuPAdsIZc28qBHnAwu3UZNHkKlkt4YsVZgHGEp
         A4Qf+ASA+Wthcy90itrD3DbyTxoEHAn96MHJA+2hbtUbs/FHBO5fJ/T8VNGWQxi+LTDH
         QBk5RQk9V51eX2D6eDnG42HhZDxi7B3SBxePjJjtq0c2Y2ijxWGE/6ADzXQw+1JnsrhZ
         xdFxkcGXKGgWZieA2Qn+ruPtuiny/cVq+URRHlNEin3f9MOKEaxOQj+iHbyeXKB8vGOb
         65EgZ0E7dOopP0EiEsV+voI2Z5CTqOUuKBzy9FeTHkJVIZvYhmH0GadUXs4/zV0GhmkK
         kw1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417174; x=1798021974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=BE50d6KXH8d//uXkhaLEuZ6yG560t+UU9MDLJEeIAuxGNmr0oK0ibXUpQGtxMcLhfH
         Ph6iLEhdQ7qKTq7Wc1peaZ+EUsRNgmFmh5tNk1MgTkhLxgjrHeVzdPyZHYpHKTuVnWIJ
         D2msZfTnTF7BE6cDkTrIXzeQ/B9oBzyBFX1Xwyx4VpYk/CRJVvHTEV9y7qe49sxScia9
         jvalcqVnm4I8oDfvp03NQX2N/nI+SWGTbEdO84QW6bBitwIm/ft7ZHpAeTUq74jatBBn
         ioZbyFSzI1hVWjYqR7C6S6E+dOSwzxGHqUyGkvLpWGKij69hZa9RbI6Z5C/k/FyV21cY
         DvnA==
X-Forwarded-Encrypted: i=1; AL+hErF3XeAX6Xm+DcojaQdobS9liIB7XI4I+vb3fKujeZ512nP/Jk8QltFzC0Y13yHdTd3omnAAfLgn8Dcr@vger.kernel.org
X-Gm-Message-State: AB4q+uEGW4ZMMXSRIrAtlbL11xL/rvs8Y4NDM4UL/omvpua4X5FAXiTI
	bWiHcxDfBTqm+MyfD+fWEP2x+6d8zaw6NhHFvcXbxAOCY8/DjU7dcL6EAC35t96my5U=
X-Gm-Gg: AZFdTZcnzMSlmbH6UQHcplrFEpSJtYNI/bIVIDMAVYJQmxCaFwTVq6u6bS51b/JnMoL
	gyOS2rP99Z+lWCdW6UETWEKzRcLTx3c0CazTZr4OPEXm9AMUdBa9vSK/YMLrJMfFAsr30dfZZKE
	PLnxk1QQvcMDWQc5AAIumkM92ydJS8rB12VatXQiSR/ZBcHg0mUPxFvp5k22Mz8vlG5GRspcMaN
	UL4Q2nBgZ9YoXJfyyNDe0MYthXCTtksRhiUkmgFNvMRZNHuP9kWxQb51mUxNYy5CVJSb3TC6EBQ
	bl7JqjlyTsRdFB00k/gP8lpKwUuiJassVuQ0l52NfwtJOqEgZ9RGOU4rugdG+ELQl0rmObkYrcM
	oFxzYyg03bvgUxGV5Ixc4VA2Xdn2BVmUierpv1hyubf37oXsHOM9Frt2JxFkFm+bH0a3tmh+w2k
	FN28UgevEUi9/wrUg+XX0id5YxW5f5VRa73o9GajGdSZ4RVIy670QvG/qM/5eVWEYhPSL6wx2uR
	cmLSvPtb3yC7a57/u/l83/dy6FavsJ2R2ed5jYsTq8EMD0w7RpGzakqQzwW03l0OBhqEX+0FOEI
	x11kugZyEBJGDDz59/Zb6yQZ46VmQzoezW0OpgY=
X-Received: by 2002:a17:907:7287:b0:c56:752e:9229 with SMTP id a640c23a62f3a-c56752e949dmr126108166b.20.1797417174364;
        Wed, 16 Dec 2026 02:32:54 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:53 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v3 2/3] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Wed, 16 Dec 2026 13:32:42 +0300
Message-ID: <20261216103243.345527-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

The SC8180X MDSS binding requires qcom,dsi-phy-7nm, which selects
v4.1 PLL and lane settings. Both PHYs are v4.0. With the v4.1 settings
the Huawei MateBook E Go LTE displays noise instead of a readable
image. Neither in-tree SC8180X board enables DSI: Qualcomm Primus and
Lenovo Flex 5G both use eDP.

Require the SC8180X PHY compatible and update both examples. The PHY
binding specifies the SM8150 fallback.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Require the SoC-specific compatible instead of retaining the old
    value as deprecated. Explain the impact on existing boards.

An OpenAI coding assistant checked the in-tree users, prepared this
patch and message, and ran the host checks.

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
index 00e82bdb..d4645c59 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,8 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        contains:
+          const: qcom,sc8180x-dsi-phy-7nm
 
 unevaluatedProperties: false
 
@@ -267,7 +268,8 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +341,8 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
