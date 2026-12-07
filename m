Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634186;
	b=SPGwPQrMlaHyw9266IUPFSYHSL4JimwXIyr/fSsjuoolY0P0nJNxWcZiWYiIEREi2QsZ
	 CluAGC4aavqwX69DM38gAoCSNcFQR4eFWGxoD1sYcdHoFIq941PeIg95vQaXVgrZLIaWg
	 gkPPiyjROwnIPO9M0FwJa/HiOKKVPy91LNI2v7Hk5JY63e46ud5hFG6xaUfoKd9+LYTMv
	 oY/a7UI0Q/2qnFVmRq4DIt1H7G8u4TKAcGN9Qfqk8EoRtfN7pJFoPRSS5ApvMPOKJM0zo
	 Ej3mope1blLbgy2cLwK0VKg97/Z+1atg70u5Hz5Oa71osFyUnKUJCKKnnEnQfS/6Y3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
	b=hmkZl/fSPh4WisOnLcsQM9/Tj3yfxpDPoij519Lbpy5dBsE0KiXj2ic5wHV7o7QnVQmd
	 Phgb4kfpqMsEttsaADikn3QUWayqy7MsmxnGLmfpFZ2chNXw6xCP43/LLTBqURNYm2geU
	 +YKlgIOjppES0iaQJRFkK7wytZqo2cS3cbTLYHL4sRehlkWCB385QGXs8/xQSf+0Ew4nS
	 zuHW467in1/t1glu2WURR8N0Fzebt2XSTPqU9FZNYj9XbkJnZNPtYkljdKz7DMnZGrGhD
	 fpf1qlgyrlA5tn/WpJ6C39Ckb4LoOROR6mG1MdbcXeE8IWeO+6sDcS/H5BnEAvQ0oCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hWxshCwf;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FD5606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:03:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hWxshCwf
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b01deb6c53so8920611fa.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796634184; x=1797238984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
        b=hWxshCwfm4Grmm62Y60E1nRXQ4UzdLf7V6k6VbesPrrl/GZCe6REh42IZ+Z9KmcjvM
         l7ZTqIkksQDSQeoq0ahsA8REnm9BZYBJp/N0NZ62GqbbF4ptMXJY8+cxHggiMh90wVkk
         SfxCnF/Ahw1SkUpS9xAn1cMlvqnUPGSpfrHrx9Ut+eaE8ViCisBasqRsqO4/Iz5w7n4T
         yi/wm1G05BipML8mutvIyVm4in2B7EGIIEix/NJuLUBfghpwBfWuRSdOM9SUg2iiDr6g
         Pjlb+1EsPfbcqPz8y6gp9rM0a0TeASGFufhmt7zlGLm19EkWTKHZbYRhZD0hcRDit/8t
         5XJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634184; x=1797238984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XNR9HVoY4qzcFaE45CIJcnpnMlj13vSafXQNupvMS8c=;
        b=c07M0pmqs5468WyVKYKS1xczf97CClnlsfuQBT9H2fwTmq4vOZ57lkyvOY/cHsbkkJ
         RjkeKjMEsnDj5GEEr/5xsBohGEyZlnTyYiT2N6nfJh6pb/QPC06c4W9EZ4iJ8kXDg2RL
         LwST7R+dRZusmrnVYa/NNU9YI21uhQsbFSdqgtf635c1lJStK+Z5CDxjmX9twpQY7Fgn
         WeMRtsTIzxJUwrGGwtLZ7lQwQ8QKnL5R4Zgf2PHkb9GRNRohaDBA5d55znWKH/C6l9k5
         G87s6yl3k4G1onj8WlTd+IukbgDBWybo7fUuuxhdZqcwEeDgY03sfdonEc2QrSiPf6qN
         mUmA==
X-Forwarded-Encrypted: i=1; AL+hErHC8DZ52pkZAS+hLWYvshOhk5sFiOSqsYHOPaXhVkNB8TSluNpP//lTo93q8dMzWmlgvnNsKm10SGLq@vger.kernel.org
X-Gm-Message-State: AB4q+uEK3UQYOKoSWeIzVM3/xkXx8+PyPKDROZ9qAoPbQPmduCA2hDl4
	2zMAnb4uHG3eO1IHKd5omx4QgDd9o+P6mrVO+4iJcklgw8+bTF1wF6S3Urgeovyb/YleLH//twF
	VnVEMFp0=
X-Gm-Gg: AZFdTZet1l7UwblFqGQSCm+6SJO74gckg9YUrvqPtwvRS98+YvZrgHsLSHOjRtzvOno
	IDVknBickQuNiPslFSvScgUhOg02wlGg6tpQFuZREfxpO+TBZe345RYqXlkrl3Tnm5oH0R7/UTp
	1ULFOODJjiNu1R7fclbEOuf9Jh4f09iVtVzHHQkENnuMEE3mf9+DLNHeFfdlAYCQtlEg6AhaoFo
	XGA+rfmBC7rb6ScR4rXOnA15mwyl630kd9T6XdKAIYV38OmDRjc1QKX6fuxAdJ42PuKvAbD4Kao
	T3S9sFQfCS7wOaHKDsrkAsQlLqqG0te3MVw/QjjXZznqZHLfmceduNYbNcWE8pOTD8qYIxO2LkY
	IwDoAAl0WnFXCKmnuOtPBlUhxEFI8hSdG9XgyoFHChCsJvw2tMNjZjTNW9kB4LWciKwKsd8nlAe
	wsoAviQR7/ECFUsoFy2MgufdpIpSkJUAwAzLPhRyDW+cHXHmKasSunxe8t0z/8FtH8d3XYQDtvr
	4eNaAe2FXGDbCWFZnyA2jofEorkxtld3AVJLjtUuS3HkBWSjLEXI397oG4KVjrUPMcodGJF93ND
	6GcNJNFCUCDFltPEr2aColE84y8wWYmF1ApkgbYANl4PhjBxfYDLzzki7ErXAzI5Jwlx1Il/IOG
	yYM8I099fIw==
X-Received: by 2002:a05:6512:a512:b0:5c3:a0f1:c2d with SMTP id 2adb3069b0e04-5c3a0f10dd4mr311415e87.34.1796634184420;
        Mon, 07 Dec 2026 01:03:04 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm22654124f8f.24.2026.12.07.01.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:03 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 1/2] dt-bindings: display: panel: Add youritech ET050WV05 5" LVDS Panel
Date: Mon,  7 Dec 2026 10:02:41 +0100
Message-ID: <20261207090242.410114-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
References: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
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

Add the compatible string for the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 .../devicetree/bindings/display/panel/panel-simple.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml          | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
index 11d4a8275ecd..c3ba098486c5 100644
--- a/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
+++ b/Documentation/devicetree/bindings/display/panel/panel-simple.yaml
@@ -389,6 +389,8 @@ properties:
       - winstar,wf35ltiacd
         # Yes Optoelectronics YTC700TLAG-05-201C 7" TFT LCD panel
       - yes-optoelectronics,ytc700tlag-05-201c
+        # Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel
+      - youritech,et050wv05
 
 if:
   not:
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a75a0130c4c7..d241b4d4e3bc 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -2007,6 +2007,8 @@ patternProperties:
     description: YSH & ATIL
   "^yones-toptech,.*":
     description: Yones Toptech Co., Ltd.
+  "^youritech,.*":
+    description: Shenzhen Youritech Co., Ltd.
   "^youyeetoo,.*":
     description: Hong Kong Cybodev Tech Limited (youyeetoo)
   "^ys,.*":
-- 
2.47.3

