Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335916;
	b=HXCrY5j56Gj1cAyQB5tUI3+qo/4SQ0/XgJxlQpIEc1ExRtNbu7d9YPLG01f+uDTMhTsU
	 sqYYUboRQQxAt3FGjngjhrpfGbNR/XcRioJBfpg/50KRQHBOCYJjscRKhQrELsS7a5L7x
	 MLn/FXOvoHO5x1OYRnrf00IBkggZWIjuW2+r7Uj1oJL1krG2FF3p55IgSRC6TIki+eSt4
	 7xL2+BxpCRMmr2UthNeI5QIEj0g7tFgt+9jxSjdmYF5bZ566YVjWJVcDHd/VyPjoA39Pl
	 5S2VYyXPEg4nRVzXt+5xM0jTm6R04u/ECfJaQ0Le6X+THOjiZMtBkHNM1Yb3qzcNvdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
	b=fbmB3KmLqsApCFDwXIZV6/o0jtM6/Z3gmNe6u1zzr3a5/J4PRSuEbyNoR3uiRRSbXvM/
	 NXb6iMSrHY166gfF31nnGqzqKKpLUeX7XXQ1Uv3XE62H6Ep5eYieMaBj1dS3TQo1reiJH
	 qL5WqZLz0NffcMp377e5dsftKbJ6hWJ+xHSBt1J41cTPhw5/Tyf6FGrQdNgJAieaigVdM
	 H6jdpTqJMQD+bO1hWZvwdPZxdkRnCnhLIlKFq6E/92195mBnAqPXq2M0eIg5Why98GyWG
	 aDaUb4brfSqSe1mbNqxfMLRE96IRPG/sP8RX99oL6uF5x0BgIbaAABFA+0tuiFZR+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1reZlOV;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29D8606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29D8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1reZlOV
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559e9bf774so91441766b.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335914; x=1797940714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
        b=f1reZlOVXJrUSFlqlmwpf/0qIb2vPZ2fvlmbbgRj5ThQIg8C40+X7Xrq6/o5el7AyT
         kOqhLC/Fg8ewbAJEuv6Sl3rtY5U45Jp+ViQgoqtmyyU3uwyiobcflm65dpsHHNihtyeY
         olCdnaSpuLMYtOl4yXVMTBvZ59nl7ms5PCk+jeOOM5ZyR2ZUJqZ7zYOGGVjjWmUoIhmt
         QHw3ybUnsSa9RH8aaFC5BY8uZrqJccqgOv45cH0H+nYDLTjf6A9Fwtc1wS+8XZUWUy0o
         eqHxjco0BmggprVGWO468ODeQQWqSkLGNpMdDAvrXZ1Z87Vm/3b7T47Vl7zl1u8Y0791
         kj5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335914; x=1797940714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Da+JSzXFu3Oiezv3Ea36QIb4khVHHo4R85+WIQ24pr4=;
        b=F6ELIT3Z/PSvysXCzJhbHkT2U3XLG5VbujIY/8c/YloXqaar6z6zRu9z1of+WOyZ+c
         yIHl8uAZewsrnPhvQdSCQuEvrmk2/fAvcO7FzqdRCDHVb3pc2Rh+1BymoYKf+HDKc5i/
         6iTu0ECMZOhbo2lKca3R1wYkVc/4QvO7v/+nsp0J9m81iki9H5iF4S90Ew8vGBNbgcjt
         VDJaRstIKIMVWT4wcEVj07e5FS+nEylm9lv/ZbdRU/Z2K2p/lkoQ571LnX+Tj6/W/4N0
         XiiJ9XPDSVZhJkOjz/KBSfBkxeUy7mzWTrrGwSHjZe/NHkZUOjwla8XmeSvcaZUAcBeR
         lTyw==
X-Forwarded-Encrypted: i=1; AL+hErE69/dEXpx4km2KiQdA3qtBTi6S2JTNnLIMv+RMzxAJWpmbF2+H+p01N2TJz5qgPRCx0tNBWAIcpwZH@vger.kernel.org
X-Gm-Message-State: AB4q+uFhhQJUQCqT0SJeH+Lr23jAy4jTGUgz6NVdkszJSVUI9ojblCBn
	eDdojA9DIpOjYbJLnmqLtGWZa+7aIGG1toRE7SvkUEDbW/WygXqMDrpLVFMnLIIdALg=
X-Gm-Gg: AZFdTZdQyhMfCIXlu50+vSOwhVVB0VqToCAPLcDYcmQfRC//QXh2Uebah1WOIQjiHVN
	pEDYwTetxZ/uJnpNYmwUZ4pUDB3bvpaKQxg9Rsp6YCvQWcOHHRC6Z77J+X+xnFRhVPNDcBQWb1u
	hEwC7c5cgUxyTjbfQfkXQxA1vKS16hyin+IJe65EcAjXH1xg9Y6xOuZtp11R+VytjfuUJT2sipV
	rQzRcEdrsd3i/vu3nADCl4qtUXlS72bU+QhdwhJiqXX9uJDTFsPDRkng7aTnl6btjrQvmSp+/jF
	SUc6wAluhpKHMQSRx9Wc1VKswrFr38hq8DrMXRlGNGHj7hj/7TlK5R1cdumTCc2BAPd9DTEBcXa
	AIBJyIbCeBhhJxAkYvNjofrNfZIz+7k9flFMg8rzk9W4CKl1Ab8ODXaXkGDQGrv97NxxmRx2t8/
	RQMz36+BBb3nbmcw3hZBWPH2cmn2yy0Cdsz34mgpFB1j9Qatf+QSuMqKWXjHNXA0d/Z2Rb2oTpa
	5qFfkTLhzqyxaNwvwQIVKDFByzwNvarhnyXvlGGGkm6xGglBfqMoTDIGAaKcfr4zcaA0ptfTgaO
	DAujhFlp+BMJGqIU
X-Received: by 2002:a17:907:1a88:b0:c51:f6:216a with SMTP id a640c23a62f3a-c55f39b0810mr603486066b.37.1797335913366;
        Tue, 15 Dec 2026 03:58:33 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:33 -0800 (PST)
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
Subject: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Tue, 15 Dec 2026 14:58:26 +0300
Message-ID: <20261215115827.1302369-2-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215115827.1302369-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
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

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
An OpenAI coding assistant compared the sources and prepared this
change after checking the DTS correction against the parent schema.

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
