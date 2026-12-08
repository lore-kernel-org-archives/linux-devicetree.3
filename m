Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742124;
	b=yztIeiMwdpv1pYf9iQOC5tigTxPTHVJn8VbbQXl10Sx7gfwZXQ9kzGeIN8qf+4METzP6
	 lKsrzCkX5tn0Ei+GyqMpg5sfRT/ww1JrABP06w+yV97KCetpqv5IbKPvUqfw6S01lW0SY
	 2fQYXgVUwaHd2f9wu32YCnhwK5KXIAme8IhSwFlejJda7x1Tb5lXJznVzw3RUZHnb1bRL
	 qHn4ktOHrCn9tJmHl7BRqRXfU5QUkQDoZaOu7+bt5lI60TMwA+6aY5g8JQy9aC6M+NKmN
	 QyE/cnzPiNCVDUtE7wgvWpmcfWnBSa0ZNbGQNpBc7l4yvwQzL3VClKjHgvHECIvN/vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
	b=rfbaWVNqvKvp+rXimZ4qVsFJD+NsNt0WoamJaZn0QdfmZZVou/7R82I7xEXQOha58XWL
	 rW5GZGrTiSg32jhNIgQ/VyBKkjtuCU6UmPYe/Ds0gevveRhVEWhgMAZPccXHWT+PoIX0V
	 tYarDXWTXKgnDB++sqFNknanhqew7YVb6cCdQ1UJrmUCEC92hgll+qAxTA4joLV0svrv4
	 nIVyjdSKlwb82ChSCjqsa5SsBRNBU7FY4VXwkD/7+4I2mJBpQhwwGrhTRy2By2pfgEDp/
	 /1lhS8BFvmGgqh/a26eol6FznG+dovwgQ8/EVLwlFYuvm8RkQi3WtD4V5d3RmFzY9Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnIrENeo;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69A7606A690
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 15:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A69A7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnIrENeo
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so2824817b3a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 07:02:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742123; x=1797346923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=wnIrENeocjP+M+xcCMDWseaDzHXAc1LeEIV3BdqtTIXfrGZWsJpt6wTRmmmOJ6XQBf
         P/5oxK6KlACJn+b0bmTgF7mOWpT1kMZUjB7CP1osWCGJfG9FNVkSaceBbrd9ZywlHFCY
         73QehGPsX/H1uZqQsbIIuSm8W8qC353YhL9MeHjPjIG4uv/I+WBnEAhrB1nkXQLqr2Jj
         A0Y2oR7ZJViuHLq06kX+S9R/LVAEJqnGb0LfZX6AJQNYg/eTJvRcJnyX7hd4clecGsqf
         KyFOpGrdO9KpUzEFhw6r1fnnSHoVw/26j1FU4kQFmoRkXBHMePvKaOzaOn1q3YSOFPZ6
         hctA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742123; x=1797346923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HhvsUqNaMIHQCyqdXTIjdMBdVvxVZ1AVYtpiV1/OJoE=;
        b=Q48RScCPiXktnGLqBCo+c5SPyQzdat0OnTojy2xoaRT3KZQ3qdsG6Q73k/T1H02+DR
         PxaPtzhxlajFSXQJZK6g09QxoN9xsGlbT/4hdq/KoErsGGdycFmsgKq3xijDoDB/MVW6
         s5skW5tHAxhWfogbgK/V/0q7DFkQ4kvI0M3rTO8GOU+YdMNlwAVJHZtCHSjFYm/OYfhF
         StJ1tkEAix/VJKqrw9ntAdCgXqIdh9ySWNfw3kZioEKIifaW1ykIMIfXyL4z+K4uljRl
         dINAJv5ZQhB/WO33F27HLMbY5nbTqjqK5hVXHcUYndmmCCOaLeJN8ump0PA0sVNAPLx3
         YvvA==
X-Forwarded-Encrypted: i=1; AL+hErH5d3IXgoIXnplJiwAM5zEfYo6AJSV+9vMhp5uZhjjQVdYhoyGYX+bHdmlifWrYjm65xUnuTfvWG8zt@vger.kernel.org
X-Gm-Message-State: APuU4Z99zWVrbj8+f1SllKjhHg8tQ4hqkU/CAMwn1AQUB/ELzZb7oznF
	5iHbPR/APQm7lUsSVfp15Hdy9WPlQ0D8TkMnrP7MVOV4i926rpMnHeI8
X-Gm-Gg: AZFdTZenzJPkX1D5p9HmE9MW445ZWg9U/UiWHyl2WBrVs4lF4xneD/NSvSu3RwVfhpX
	gazNgH1t2mmcfSfMBc8azRtU5zhLw1pKz8ff6Ifo1mHTuWEZvTenCfwkny1wEiKSWyQZUlR305Z
	gkLZ93Kg9LjMCAn943t6wHxNvPyOsAohV1BwGkeOF8+/Ou/80erkmDFaTC8x5RM6Xma6vhoylbq
	1ethTZA++RuvkLJYfF9EDDwP3jmurOqpto0F+Rlwic41W6bkyyZEKlUwBp1ezPlIzi15Edvdk3D
	o0nlopebZTcyJxeUY7qRJCSZY6SiUvNsIvaIAYPyeu+1SBNf9fcMMSDy/99kyu+sChPnjZPGPx1
	0CsdNxi9FoGsv7l0jLtDT8yuwqCO1eyUUkoOPsDjslGaVT6HB+kArUe5D3tvvEUq3FU/hMIBjvn
	Qs+24NY5v4ZxGjEubErzEwDWeorjPDVPttzasHQRC1+BsQ/OTkQ/ulzRIMvlVWoL8G+PKwEtok3
	BoW4KVC4+A1KKTzFNP58iwH0N7bA5t9SH2FHCzIotnendG6Ks3aQzPfkwJl4DE0SGvwL0Pw0RN/
	qCEtxrs8dHDFmvsbd+dbkxL+W6b+U6SrbpiiI70hrrnfb8U5Vq6NfLL5Mw796pt60wgr+ntAjyq
	L3h2f3u7GcM5i0Ue1dN+f6yjhUMKw0eReFhGwAWM=
X-Received: by 2002:a05:6a00:44ce:b0:8bb:b7c1:aaf6 with SMTP id d2e1a72fcca58-8de2cb4c036mr14161382b3a.12.1796742122933;
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:02 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Date: Tue,  8 Dec 2026 23:01:40 +0800
Message-ID: <20261208150146.591931-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its
southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
range, which is wider than the BQ25703A's, with a separate const
condition so each part constrains its own properties.

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
index 607873e270b4..2324cbe81040 100644
--- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
+++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - southchip,sc8886s
           - ti,bq25703a
           - ti,bq25792
       - items:
@@ -61,10 +62,10 @@ properties:
             maximum: 6350000
           regulator-min-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           regulator-max-microvolt:
             minimum: 2800000
-            maximum: 22000000
+            maximum: 24000000
           enable-gpios:
             description:
               The BQ25703 may require both a register write and a GPIO
@@ -79,6 +80,32 @@ properties:
 
 allOf:
   - $ref: /schemas/power/supply/power-supply.yaml#
+  - if:
+      properties:
+        compatible:
+          const: southchip,sc8886s
+    then:
+      properties:
+        input-current-limit-microamp:
+          minimum: 50000
+          maximum: 6400000
+          default: 3300000
+        regulators:
+          properties:
+            vbus:
+              properties:
+                regulator-min-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-max-microamp:
+                  minimum: 0
+                  maximum: 6350000
+                regulator-min-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
+                regulator-max-microvolt:
+                  minimum: 3000000
+                  maximum: 24000000
   - if:
       properties:
         compatible:
