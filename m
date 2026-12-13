Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196850;
	b=wg1LbVLiJrgHC2KmknXzxQHrh+UGL0ZXCBJQClIKmBuKKSJ1vLM4ql/kAMb3uKrfpvUu
	 mBBqUrvMcWTt4f6aZErkoxjwy2MxKGjtYDU7cY6se8c7cUQtd1y2LEiHC+DrvRPf5Fy7G
	 /zXwCqRe8VAw16e9OFBfNtQXxkKXSYlC1IetX5a4G8wTGzFP2RN0a/v9PwkmGXvYFT8e4
	 NZ2ndvNko0N1Qs4leDh3C6IuyIewBhJ4WWeaOCEB7BfytVdrFWmHpPk51cSonEo9wC4gY
	 ZmP2bayYSi1HhKPmMj/whi7UPyN+yii25C69i1Ft+GltitQdWLoFuLHVKmOXZmSu4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
	b=DLK3kDq475ujlrALYXtU2Smz0xUdbvjEl6K2TwRsqIZcQBEKIYiiOKZs52mIU/QjQqGo
	 TI0ryYMdotIvK9WOqxQBakk/Wd+azpTcT2LcMEZS5NjmiudTSvau/PSGVLZLfkcDsylNq
	 eC6Hh1Uj5GGL5cQUVWYFHeX/xfxjBQBOZi5bJf/6ULyVj8HcM4YOb+/vopfT7ksnHycPz
	 OSVfSG/0Dev13kMrnJfxYwEsYPVwTxk666603R6rrzB6nBXVlLHMJytTOY7vWGB+n+lPR
	 sfi7VqWtc1mA4Jt90G7vCZM1P3RYqQyRPhGSPdgQjwQ4E+aJ7IzvSE8w/cobBEXb64g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcegcNvY;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18AF606A327
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 21:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B18AF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcegcNvY
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c50aaad19fbso254614066b.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 13:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196848; x=1797801648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
        b=JcegcNvYmo9XJJmK7KFonz0JOkZdG1RACa/dERfO2s2o9w4WO13BNc866iEXV+EYIU
         8dx6DooJNk+z7kvZ7+xoNqZW0LBh4P7UQ3eGBxdE4HK/2cDbnaUaDAPL8Nzhb4LisfMC
         R24jFfxy8dJQN3/iQBsxMt2fv6jH1sIT063OHN/KAkkC06cfD3zxCks/GoCn5vERMK9B
         np+Fb+khKd4Dn70IWWn5dYeFoZZKMg+ge0A+ahi74HGzCgtiU5chxSOn01PXXtWslErp
         PSAZmamT3XL0Hg84Sd31t2FuQd8ty37JZc+nDAvlHErRob+VRdT0kBzXzEp9pebuewqE
         JFig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196848; x=1797801648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6+Jo2o3MejdQbdL+DeVk4uaT+q8QjIsH0Rj0VeI3UE=;
        b=0XJWOZDEhJzAKPpyamOI970UjeGxuIDOx8iqHFb+tRqXZGDnHQzeX18H1hhhgRGnLL
         CuI4H+UBxvKfoSwdEK7pibaRnY1jLnQ5aGPbpI9UVH1loWPHzaqzcbC8Y+tsw0b97/vw
         4eRt7HMX6ki86K/L1zpDCRiokNhGu7il6b71m3SJFC3CjiaefAdQ8kxzgevVxPbnV6wq
         +R5JUqlJ2seN+KXnRnTi7lHNLHQkQq14GH1/Nd7hPDX/CcCcRyIj0Yc2btsyhdE/Fbe8
         m//oSgshHJ3w7IhZgkzyRt/rustZX+Q5vF0ifa0Z88KUmp7exlINCwaSTCMXaD0b6pxd
         rCIQ==
X-Forwarded-Encrypted: i=1; AL+hErGmtBoKfVuuHQpxo4lVLBSb4UrDV2wRS/+be3lFLDaarj9CbphQXPEjOhHWJ6FllSVpZ4YnZ0kA85tn@vger.kernel.org
X-Gm-Message-State: AB4q+uE1xtf4RCK3Q0T7xnr4to4WJqa8szRlE+JyivZq+SZ9LsG2wY89
	gMJXmUIS7Ou5Ux//Z0loBZKc/eoV2r7Zv5ZXSIiDs44epTLPm4rMrZ+SIglxo7Ki
X-Gm-Gg: AZFdTZddhjcgo8wi+DTZHIBTRM8C0QaOL7kcFsI+Czb2bn/KQejZvqj/wR49BKp5tax
	Zp/PgphZwOM+5zJS1g1kTkhcb2+zeWzZGcFcLg/IpGLCt/SpXxI224f+dEUeV1hJTTHqZI1B2SZ
	eSKBauVoJ/NWlmZl5At7ioCRHBhvjNpH2bZuTGu068EOD3x0DivogTJMCZY+A7k8THi2uf26rHl
	emU1xU/4sScwfQg1YtvKjEPI298r+bDJnlsdtrUIRCOgZLJTU2GDBhVKs60ZEQO9RCqWjbuHLvi
	XXYYeZ/73qYqmRDe9X2kC4fTxLOxo7rJ+wMMk9k31BNiqHDp+0cr26qhNDngL2Iqd9H1+XrwMXT
	908u9xGtoUMMFZ4oel1TJ6Df5hiNoId7GmJsRS+niMsF+c66RaixGCnRbovUrqu7206gZUXTYC1
	aNEz1sbLEwa+/zYaa/kqmdRRdKIlF8ptfYhOuktIVDe6XM+Fa3aaaXkOmXHUKEZJ0BVa5RilF26
	hqh1/Cv4tCE1Q9sZfscsFFuAiMupGhUWrdWxFMibC7lAYP8Aqtn4Hmi0G3oX0HePz0nG50Shxv5
	VOtzrld9xFZkeFg5LPYmTg6NydflzIau2/M2nPKYhJX1UbS9cI2aS0Iy
X-Received: by 2002:a17:907:c388:b0:c50:521f:13de with SMTP id a640c23a62f3a-c55edda7365mr294316366b.35.1797196847825;
        Sun, 13 Dec 2026 13:20:47 -0800 (PST)
Received: from [127.0.1.1] ([195.155.168.196])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a5a71sm99071066b.47.2026.12.13.13.20.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:20:45 -0800 (PST)
From: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Date: Mon, 14 Dec 2026 00:20:39 +0300
Subject: [PATCH v6 1/2] dt-bindings: display: panel: novatek,nt36672a: Add
 NT36525 CSOT panel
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-nt36525-v6-1-3f77e955d590@gmail.com>
References: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
In-Reply-To: <20261214-nt36525-v6-0-3f77e955d590@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Michael McAllister <me@michaelmcallister.org>, phone-devel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
X-Mailer: b4 0.16.0

The Samsung Galaxy XCover5 (SM-G525F) has a 720x1480 video mode DSI panel
made by CSOT that is built around the Novatek NT36525. It is a single
link panel with the same three supplies as the NT36672A panel described
here, so add it to this binding. Its reset line is active low.

The panel has no OF graph connection: it is only a child node of the DSI
host, whose binding does not require an output port. So "port" is not
required for this panel. The requirement is kept for the existing
NT36672A panel so that its schema does not change.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adil Hüsrev Tepe <tadilhusrev@gmail.com>
---
Changes in v5:
- drop the new file novatek,nt36525.yaml and add the panel to
  novatek,nt36672a.yaml
- rename the compatible from novatek,nt36525-xcover5 to
  samsung,xcover5-csot-nt36525
- supplies follow this file: vddio, vddpos, vddneg (were vdd, vpos, vneg)
- port is not required for this panel
---
 .../bindings/display/panel/novatek,nt36672a.yaml   | 70 ++++++++++++++++------
 1 file changed, 52 insertions(+), 18 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index 5d16d851172..b7e077e0f48 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -4,30 +4,34 @@
 $id: http://devicetree.org/schemas/display/panel/novatek,nt36672a.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Novatek NT36672A based DSI display Panels
+title: Novatek NT36672A and NT36525 based DSI display Panels
 
 maintainers:
   - Sumit Semwal <sumit.semwal@linaro.org>
 
 description: |
-  The nt36672a IC from Novatek is a generic DSI Panel IC used to drive dsi
-  panels.
-  Right now, support is added only for a Tianma FHD+ LCD display panel with a
-  resolution of 1080x2246. It is a video mode DSI panel.
-
-allOf:
-  - $ref: panel-common.yaml#
+  The nt36672a and nt36525 ICs from Novatek are generic DSI Panel ICs used to
+  drive dsi panels. The following video mode DSI panels are described here:
+    - Tianma FHD+ LCD display panel with a resolution of 1080x2246, based on
+      the nt36672a
+    - CSOT HD+ LCD display panel with a resolution of 720x1480, based on the
+      nt36525, used in the Samsung Galaxy XCover5
 
 properties:
   compatible:
-    items:
-      - enum:
-          - tianma,fhd-video
-      - const: novatek,nt36672a
-    description: This indicates the panel manufacturer of the panel that is
-      in turn using the NT36672A panel driver. This compatible string
-      determines how the NT36672A panel driver is configured for the indicated
-      panel. The novatek,nt36672a compatible shall always be provided as a fallback.
+    oneOf:
+      - items:
+          - enum:
+              - tianma,fhd-video
+          - const: novatek,nt36672a
+      - items:
+          - enum:
+              - samsung,xcover5-csot-nt36525
+          - const: novatek,nt36525
+    description: The first compatible string identifies the panel, which
+      determines how the display controller has to be configured. The
+      compatible string of the Novatek IC that the panel is built around shall
+      always be provided as a fallback.
 
   reg:
     maxItems: 1
@@ -35,7 +39,8 @@ properties:
   reset-gpios:
     maxItems: 1
     description: phandle of gpio for reset line - This should be 8mA, gpio
-      can be configured using mux, pinctrl, pinctrl-names (active high)
+      can be configured using mux, pinctrl, pinctrl-names. Active high for the
+      Tianma panel, active low for the Samsung Galaxy XCover5 panel.
 
   vddio-supply:
     description: phandle of the regulator that provides the supply voltage
@@ -54,7 +59,17 @@ required:
   - vddpos-supply
   - vddneg-supply
   - reset-gpios
-  - port
+
+allOf:
+  - $ref: panel-common.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: novatek,nt36672a
+    then:
+      required:
+        - port
 
 unevaluatedProperties: false
 
@@ -84,4 +99,23 @@ examples:
         };
     };
 
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "samsung,xcover5-csot-nt36525", "novatek,nt36525";
+            reg = <0>;
+            vddio-supply = <&vdd_ldo28>;
+            vddpos-supply = <&lcd_vpos>;
+            vddneg-supply = <&lcd_vneg>;
+
+            backlight = <&lcd_backlight>;
+            reset-gpios = <&gpg2 4 GPIO_ACTIVE_LOW>;
+        };
+    };
+
 ...

-- 
2.53.0

