Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287651;
	b=iProMJkIBEBD288SHyfhcZHVZiqIHQ21o3SpuvdxnSEARsZYsru0FDTyFBie4E243eWY
	 mJPHatWlRi2DgBweV4z7E5iIE+/RC+kx4+TK8PotnBxpdqZsTxvjmkwRoyTtze37YousM
	 FDdc/xDvAj7y8yXz8sMBsjl4Osb42vtbt+d2bpypFVefWycsNcNXjt16Za4ZAfemWmYIM
	 RM6hvsJzGxi55nFwchf+7d5759jKU3uWI6lptJeWKQ/FFL0AolTvnWD0Y4pj3sq+9FLbp
	 Dna2Ho20hGySYALWxu1/o4v14bJN+/JgX6lqtEaPCccBtxviX1CyxS/cahVyua9zGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
	b=fECJgrCwB2lRcrEVHa+ew0767XyAJ5lJQH5Vmbgl+dtWdrpwoC7ZEotTtCRZ4mPsH8H+
	 fp2YeK3MVFe+HYMwcHI4E01pihwn8DTqr/Tsy5TKt6BUuqb3NbIQ7D4F1uEtrsVXpdNV1
	 4ojLeucEtbysPh3LLPApvM+hsgQk541dLzNrRjz5lzmmtjQHrNmSkqgYIlA/Blcj+T0aR
	 fjv4Pv9kiz8OYLDX/HFsRmui2o+xqUayffx3fZPBs8NoWhnhhcjuIVq0nycaIR867xuLL
	 afHV/1ba9XvEPIhqyKTV51/NW8K2Jg7cdFv5orufFoL0mNayrk42VT2wMDrHDkmPT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDgVXAH;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259B3606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:47:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDgVXAH
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso2649831a91.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287650; x=1796892450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
        b=DSDgVXAHryAMlQwGuxRqy2eBkCK/OxC/Pqv/e/r0BUGm6VgMthw/Qfl/V4ZriW0tii
         YamNfbPse8/Ayl44ftYa6L4o5oetEPTP6wu/ErEEuA85n2wUyF/X/W4+g5qfLMNArQCb
         FtMb6rI1v7xK2uqxc2A4IUmHXXgUNI12+yIUF0TXh//+e9ffC8SboNDqMLTLX14q35TQ
         jivejrQbk3QBl9Yc1W/f8mDIw8NE2vPHB2hQ5waZQqRAwtznMrFVP6htuPo4GatntwfE
         bx6LyaZFyHBxup+4If8hC79mUvtBd/SVtcSkH9TFd69AqkWbrW2Ci2KreGBupi/0gLMm
         GNSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287650; x=1796892450;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwyoNkHSRvgiYpAi9FDJ/zsqLpLv1LzN+ODE6vCRfaI=;
        b=SXpcllPkJVSOyWDAoWSAYgQHrGN3ygZ08mvt1u1JBFfYHJ8zRIN3kI5J7v8dmrjPo+
         odWsEwewnbj4sMhSzLEzpjErrVEG85xNI8mSGhrCcQVAvo8LZ6/ofyBKT1PT+875TS7H
         y3Ljuu5vN/pov9QlxN0QMow/OfP4ixYHla0XxXm83NfxgFjpDZ6p9xEA1zxqpLUVswOJ
         TduWdlT3VTaogVFnkZGw4zxiK4TyCf1q2VrFPAl9yghdsXoswSdoJnVPnNVBSXQ3oWjO
         wgW61PNKseOt7smOZ67De5QTMOBU+y+IMdsDqWDHS1NBk0i7vsiwMk1ZbYRleqDgNmRw
         uuUw==
X-Gm-Message-State: APuU4Z/4u4eI3+SLXJ7+tAMQPkAO8+WCHp9mJLTK+N8ISpKZhMMyauW5
	+L3/FXjkBnjRHorVvsxHknzKMp3U5HvKfPd6TzYd8WBPpGIoNvocZLnR
X-Gm-Gg: AZFdTZfiHhvg7oDlsEYsLzIp4uKf+ikyiaVj582H31Ud7T7AKJIJXdScM4DiwYgYMF9
	NJECxwlfjnaedG3t1xCaMRyYy2zmgvl6ci/f2SjCB+SnYnmqrHnQ9d2MrpsRFt47+/OA//oUJ9Z
	5L+yl/wcXO5s/E4pvzWrSoJTBfE0tJrIFxg+/zGsnGxTy8IIuAa1Pcfkx5sMKNubYAbAu39XG/j
	IYzDqA78orRN5JXDXNOzMiF8L2TKOkumU7NQJo8BcQ5l+nI3oiZWYsdGYottLHFxOADHKDCkg8Y
	HzTXoueAftLGVOKcbONjxeDnlTfHGTb6ICodSGwVHu4Ndopjh73Hwrj/XC8YGJGYJwlK+BVqid5
	ZPJ7vK+R0Qds6vrstHUG0IPYXNNu8aBcAACKdYso+CtZh4P+5ffh1SwzdJ19vHoBQyyKxfVDiLM
	5Ek+tUEFzL7Hv1dXJwXXHIhj77ge/Mba2QKoh0CEZdB/qHMxiKfTvS5D4bND38aBEFvt4GlHBvz
	7zxCcMBmXBTNUewV9vMD0KCOCLgvoMA0hIJ7u3wtrKCeqKyIWKqY90+UzuIeIGG6pYlKrR3Rn2j
	2xScCOTPOMG8mfE4n4V6yTYqc03Zdk/+v06Y3HppIP3GK01vcR5MBq36poB5yE78rSwOhAW9wNP
	sZVE2a4Ep9+dMDAAahWwo0kVBKls3mPvI
X-Received: by 2002:a17:90b:17cd:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b41c8fe346mr41701242a91.27.1796287650416;
        Thu, 03 Dec 2026 00:47:30 -0800 (PST)
Received: from cs00-MS-7C09.. (2001-b400-e350-ead7-f2f8-9ae3-fb38-7c5e.emome-ip6.hinet.net. [2001:b400:e350:ead7:f2f8:9ae3:fb38:7c5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm3237475a91.9.2026.12.03.00.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:29 -0800 (PST)
From: hsyemail2@gmail.com
X-Google-Original-From: syhuang3@nuvoton.com
To: Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
Date: Thu,  3 Dec 2026 16:46:34 +0800
Message-ID: <20261203084635.5694-2-syhuang3@nuvoton.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203084635.5694-1-syhuang3@nuvoton.com>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Sheng-Yuan Huang <syhuang3@nuvoton.com>

Add the Nuvoton NCT7719W compatible to the TMP401 hwmon binding.
Disallow TI-specific properties for this device.

Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
---
 .../devicetree/bindings/hwmon/ti,tmp401.yaml  | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
index f283b567d5b6..46f916c3a078 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/hwmon/ti,tmp401.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: TMP401, TPM411 and TMP43x temperature sensor
+title: TMP401, TMP411, TMP43x, and NCT7719W temperature sensor
 
 maintainers:
   - Guenter Roeck <linux@roeck-us.net>
@@ -12,7 +12,7 @@ maintainers:
 description: |
   ±1°C Remote and Local temperature sensor
 
-  Datasheets:
+  Texas Instruments datasheets:
   https://www.ti.com/lit/ds/symlink/tmp401.pdf
   https://www.ti.com/lit/ds/symlink/tmp411.pdf
   https://www.ti.com/lit/ds/symlink/tmp431.pdf
@@ -26,6 +26,7 @@ properties:
       - ti,tmp431
       - ti,tmp432
       - ti,tmp435
+      - nuvoton,nct7719w
 
   reg:
     maxItems: 1
@@ -75,6 +76,18 @@ allOf:
       properties:
         ti,beta-compensation: false
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - nuvoton,nct7719w
+    then:
+      properties:
+        ti,extended-range-enable: false
+        ti,n-factor: false
+        ti,beta-compensation: false
+
 required:
   - compatible
   - reg
@@ -105,3 +118,13 @@ examples:
         ti,beta-compensation = <0x7>;
       };
     };
+  - |
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      sensor@4d {
+        compatible = "nuvoton,nct7719w";
+        reg = <0x4d>;
+      };
+    };
-- 
2.43.0

