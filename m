Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157569;
	b=u1wSBdq+A+yvucYpmCcKB5Nru5y0UyMAoH/3wwK67K/OLVWLNOCzJg0kdgOPCI2xr5xi
	 FE24901AwUk70B40eWlrY3OTqv05Lm+ZdgFBU3f6LRcjAf3mvR5i2bM9GLkvDEGlY3mSZ
	 9+Yffk5mFHVBPE5Pwgx7by64iEWv4kf/OkxWWe09A5TO0FkH5/LLkS29pYpGdcEoMdgOX
	 KLAhDpAKfAhYoHkDPioawCB20DVH0TuR2K9oSc5VqY1tiuA7Xv0upxZEYf1Q8ytb5wDks
	 VNpTBP4KQq9naU2MslL8jlTjLDGkB8KXJ1WVr90HIOZwtl4xGSuRlB+EJxSHwaQANHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
	b=HfP0UxVRQW00au5qn5HHktszKFQlZUaHMeF3cJoKxf117bC3wqU1XBWGdMyC9ZO5Sj1q
	 RCeOXuW0ZKOglGVvq8lw0ugYVI3HixLm/N91p35DLhTUl9PoZSSlDZk8Mhc+PcHl1+2tm
	 qkeabm7KoZbnto07kCHo0sj9T9kL3LroXyyK+8/X4y1o2OaOknsNwQCZwesYag/jRTIN0
	 BEL9o13NC9GELsUNbCZlBkmqW9dcmj62Q5MT6e3T883mzbUnKcJCBd8LnKBz4d2KTRGYS
	 S2vVWmf0genXvyu/Y1Bs4SpOyLUPp+80sLOTnln49Wnbh6jpsXIjLa4VejvbOsvSxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SI99MaGg;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5122B606A329
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 10:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5122B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SI99MaGg
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5336a723adso296754866b.2
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 02:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157568; x=1797762368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
        b=SI99MaGgOBqy33XDvS6B1wdc4MfkQrkLQRW9t3XEXH8qiMPUKFwZ3Y0jvVR9KCGtyg
         cnWC5gyMXEbps18OyrlPsKxcw6fqlz9aD4CeuCv1S3l1R1i0tZTSq6oKOgRPWefbLnW+
         U2GsMjMCpyuWbYicXg1XcipCnUPortGUinWeN52y01pza0YtWl8UBmV3A2vEuEHg0+K2
         1v2FIMEOSjClvEwxn4GTsWIAxbBU00Q3ObmcxK2gdd8fg5FTXJtVcKSwHlkjp8BZ9mZZ
         46qd3j+vpkHp5jpKYd0ZB3eei2co6Gh7rTreF/DaA7wePiM4mUeP78GaExMq4EMZ9Bgh
         SAyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157568; x=1797762368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JBGlUp1rQePubXTpOqn7AqrgbMZvjo76W2CYUYqxg8g=;
        b=0Es/Y158YghLTM6q8N794UkCSO7adwqk2Hh5zs4hK/xmWkx6ZJiuwfo3CNUuj17eAr
         OzOokK1a9QlaywJ0X4Bj77PDwEiI1yFTOIarMzu0A4CRx8j9i4Ehvde/fCpvETWXTISg
         6pItXgbB9jhBZUIm8Ilg84RgmeV1uTpKClzhwxi43aO768+nH8vnyJWic9kexyJldSiC
         2xMX/qKj7hj+/nNpJ5PPF37ogaBDmbDDiCaQYzbA5V1s43GZKRyfRfYJYE/f7dT0dhxo
         xEGhg3BY8gO/ygFUeBikf5mztI1a566XtA+a7L1qwbpDQUrh5n9w0XmzD63b1yqAkiVS
         2n0g==
X-Forwarded-Encrypted: i=1; AL+hErEN3I07I3tdmL1hwkliKTapj55+QoWepvU/F+bU24wl3Y+wb7RM8GnVVz0RMSnrhSGjqTiCJ01hbESK@vger.kernel.org
X-Gm-Message-State: AB4q+uFFeOFmni4x13ll1NWvjDTu7JMLjZIOvZusw8hLyfpIdKkHPbSK
	D0TzgxqgKPlNHsWMggXOwTISWAMhxq1mRxT9s2BOSgXKA0MCSvtkOcaASrDOXb9j3zA=
X-Gm-Gg: AZFdTZdJ0WlnO7I2d7yPg4iB+GAXLizL8infIe4GOW0KTSOKmUBr3P0+RvOMXuSOgX1
	WsVghARogNM4LuVTj58tRMoybLuOZ0PrAdIrB2js2UsD3ABv2E1upf6evhprdc7Zt21lNy2rkPq
	ooywsTBiuhR+9LHe8mOtE/69yxTWby1fpKapbXTvMkZ9mkGB6nT1h31K0xR1+MLKJ9sc4rQ8l30
	CkFUhQu+5vV6bFQeuewqRvtdqJ0X3WQKoXEwwZ8pjlP5iCzH3lvjdHTo06pEAVPYn3ZuVqL5bbi
	t/EUCOOlh14UdjQ9eQ3Bbkz/FprbCI7ktIzOthDh1vGa0x0+0aMuaPA8ouZkrLgFwksOLaJchUK
	tokXZhoCnLQmXLdMkTnKYdzl/eSBVtN6+mOL2ddDI3gjDHUANXQNT6/N4dKUIJzj6SbEJqj8XlQ
	2h+YfWiJXPEIMjAWnEhcK/yS4TpHM7Y+hfwsUms3Hgvl080B1FizKboXuap+PNn4KGe1Q0rTSdw
	ALbZ57+UCDXSbg6Ih4MRwHoEQ/E7Uce2GPm2MRux0ynJthjANnBZB8TGoRv402bacOfWeRrU4ra
	nGEXLKXluU2idRkSku005+7n1w==
X-Received: by 2002:a17:907:d0b:b0:c51:e671:1263 with SMTP id a640c23a62f3a-c55edd67c20mr229386666b.14.1797157567587;
        Sun, 13 Dec 2026 02:26:07 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:06 -0800 (PST)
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
	lumag@kernel.org,
	jonathan@marek.ca,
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
Subject: [PATCH 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Sun, 13 Dec 2026 13:25:48 +0300
Message-ID: <20261213102549.870390-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

The SC8180X MDSS binding requires the generic 7 nm DSI PHY compatible,
which selects the v4.1 configuration. The downstream SDMshrike display
description identifies both PHYs as v4.0. Using the v4.0 configuration
restored readable scanout on the Huawei MateBook E Go LTE.

Allow the existing SM8150 v4.0 PHY compatible and use it in both
examples. Keep the old value as deprecated for existing device trees.
The generic 7 nm PHY schema already describes both compatibles.

An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
 Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,10 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        oneOf:
+          - const: qcom,dsi-phy-7nm-8150
+          - const: qcom,dsi-phy-7nm
+            deprecated: true
 
 unevaluatedProperties: false
 
@@ -267,7 +270,7 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +342,7 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
