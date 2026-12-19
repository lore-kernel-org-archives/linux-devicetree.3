Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674201;
	b=I45teUORkbd/7btAIVfbd4nhCtGeCTQcLYXWYIRLuztizCSQcuyBUoYGSnOlVopYFIN4
	 aAugGLvBn7lBNUyQiTS6lm+S7+IKM7UYdIHjzQWZMvsB2oqwz3ufd8MPP2F1lt/MltD+O
	 UXHEWlP4HB7fFL4UJ/ezymQHQ1kMQ+U7ombmCNfY0Rm3cFw59Ju7+5aBcaAk4VfAQoUv3
	 E7JBkUO1B+6Rhj5lpQmmSZ1dwNMCtd6y6aoXf9s87vsKb3TMZ+6Znn2TMzGHd0QWLzc96
	 YhYoDgSb+Dk/ZEEz3CwfrRqNhM/PPyyk4q4vDOEL8mlnwkldLTRufd1cfrEC6VqbAAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
	b=39XfipxnYoECK7TBsBwUXHSWVlpCaFIbxp9dhWqkqR+9Zo2PciCMR1oBOQfwlywGIrqd
	 BSPghRHE+uNZMJK0DYaKx26j3E+DfI31Lhch1p8jB+jpKVvz8Qlz1pkEI54SUDddkfwxe
	 ze07dMHA4ISjPXKiD9L4AsdnwVKw0rWX/I9dYjfcDHO71mlpioOWsiNtK69Ifqwoh7Sct
	 YYqlHa/iaCX/VEluBbomsEqoRbcv2hnOIKMZL7B3ZEag+Cmb6XXY966Jk90l+nQXIoXTf
	 OqMlDxpaUYJg5aZJVQh42r19ANXR0X6Z9pIfURWYJe7VPkDYzeHdImZMlJ6fgn6WRjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKwsgPU3;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B8F606A337
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B8F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKwsgPU3
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f5a03b2257so111845ad.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674200; x=1798279000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
        b=cKwsgPU3+icTz1LV3tdamMUEEnQufs3X2U86efPLM1nhDT/b3s74K9AHZ1unEEoBDe
         W5NkmJ47xDlmM0wUt9Vb2NdaWLJsMA0is0HRYJhBLVieltJvfVWbdQDtLblyU9GPPQt1
         CClkpwWfG3Io8rdll8cRA6E+IEsGaHvw8+VdyKCLfo0SOFbn0OQwnhPekbn9lqZENk9f
         buBJLEKpkgawHsPm6ibIBHHXEVDpY57BUdp337NrG3rFflcVJ/NOnoWpuR/MHf1txL/3
         wg9/AMYenBUfXhx3sL0ddsHAK+I6GYoudm7IPJVhCToHa0WloRE8xfeopdEC8GqH0OBa
         eQNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674200; x=1798279000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YPWB/dLhfQBR2mdb0mK4z+K0+2/lCTUmakc7p39cE6Y=;
        b=P7Mnbw1kvnYwiRO/bQiSBg6zp5J2Vk/T6PiXJ6OoIkhwLREsSDH4T2QAh+HzxEfTtk
         VTVpw02kMc/KgaNy5DzdwWM2VShveDuZHUdRKpfcpHwaYur0zfqfcVS2V67NcYps/dGW
         S7kzkQp2BcrKq68f8MJgd9IF+WXpS8jhYLk3xcGkZkt6eY6d0LwmZbv1FD4B2u3He1bk
         PCueeXTkU6GiEwV3N8g15wiNh4cOsOyGV9io3xunpSU9lZi3cWJfkTiWk3dgnSP+oOHp
         s7aIt7Jq+p7fZNKFFO67DQDVjRAq2X6cW8Qc6ggzm1yKGIlu4MN16sS0/XWPbzvXS5S+
         2u5A==
X-Forwarded-Encrypted: i=1; AL+hErEyM0IWx6kviFiJbOwbzkEB7biIqoNJEiMVIfeYl4l+/9d61sXfarOeVl1ToH2YnfXvuBMEqUQruiXX@vger.kernel.org
X-Gm-Message-State: AB4q+uHbYW5BqF3kqvcvOt2uYagXB6x9+3AZOdqXR+5sCIH9svAJ/za2
	HjVEHIJ8vZZlpwtBiYwxrkZbVBKDtUAJoeEtFRhZNRLNiv/LIzV5Ce14
X-Gm-Gg: AZFdTZfeCsrgkvwWY78IDhTgand9ui+EidP8Oa0Sf7N4XiUXTJRp3tCCIb825YmDjk6
	JXogj3OBuMX0S7Yb/0v+i064gmDXJVn/Wfblq9H4iJz7BtiQ6/wmIxrjW/5SBMHAcd43caXTNO8
	KeUJmOjb9/n0SWTIxBGeVj7AdjumxBiBUrHVKc3mvYBrtx9O8EJ+9CAhwOaQ6rJTHOM3c0bWlzv
	26u73S+Q6MoS3DuW71TltENWHChgMIodtWNhucUU+innK3EvETCITeUw1Twk5wEXYWPogB+AAeO
	aD+imek7A82WjsbeCFA8Jq0w+hoeFb+Q1WEIV3uo45piOoGktW5LM9Y0H/yW5+5lNYO7OLxQEfU
	zvT1yMqb4QympIwH2mlv9AIANPtZiTZq/7mf65HlNNhJV6xoJXKzEX3X3zWRBBwRgF/Wa7en3Nl
	G+vxHTSyOVnP5RT8SatM7ncjIEkqyUrxGQwHhuoDlcE4fb48/sxFF0veavT7/3viExYRVeo1geu
	vHMuOrQKLz6f4oy9ytstjFKV9sbwtLu/yUMwUR9IJiC/vg3Uy3FLzTdRqoUjgaC9K4q9oaWzFXS
	GXchp/DzEe1aD4loW/8ZKS+czcGMjRp1NvQSfGhBy9OEEhBjLYX27bpn1VYKaTymFH0YMXyv/RQ
	paokK7sk1taa0TojnX+GUKiPEBd3pB49GOAcr6/oru5ljROt8zmgf8ID1CsDcSq/FVuKDqVQFfT
	w=
X-Received: by 2002:a17:902:d511:b0:2f5:3ada:3bab with SMTP id d9443c01a7336-2f58d001dd6mr10308795ad.40.1797674199948;
        Sat, 19 Dec 2026 01:56:39 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21245fsm8357745ad.26.2026.12.19.01.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:56:39 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: [PATCH 2/2] dt-bindings: leds: issi,is31fl32xx: add support for is31fl3236a
Date: Sat, 19 Dec 2026 17:56:22 +0800
Message-ID: <20261219095622.112833-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219095622.112833-1-jerrysteve1101@gmail.com>
References: <20261219095622.112833-1-jerrysteve1101@gmail.com>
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

Add the compatible string and datasheet link for the IS31FL3236A, along
with the optional issi,22khz-pwm property for setting the output PWM
frequency to 22kHz instead of the default 3kHz. The property is supported
only by the IS31FL3236A.

The driver already supports the chip and the property since commit
758e743362cd ("leds: leds-is31fl32xx: Add support for is31fl3236a").

Co-developed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../bindings/leds/issi,is31fl32xx.yaml        | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
index 79b3f73c84e1..e02c284af7dc 100644
--- a/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
+++ b/Documentation/devicetree/bindings/leds/issi,is31fl32xx.yaml
@@ -24,6 +24,7 @@ description: |
     https://www.lumissil.com/assets/pdf/core/IS31FL3218_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3235_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3236_DS.pdf
+    https://www.lumissil.com/assets/pdf/core/IS31FL3236A_DS.pdf
     https://www.lumissil.com/assets/pdf/core/IS31FL3293_DS.pdf
 
 properties:
@@ -34,6 +35,7 @@ properties:
       - issi,is31fl3218
       - issi,is31fl3235
       - issi,is31fl3236
+      - issi,is31fl3236a
       - issi,is31fl3293
       - si-en,sn3216
       - si-en,sn3218
@@ -41,6 +43,12 @@ properties:
   reg:
     maxItems: 1
 
+  issi,22khz-pwm:
+    type: boolean
+    description:
+      When present, the chip's PWM will operate at ~22kHz as opposed
+      to ~3kHz to move the operating frequency out of the audible range.
+
   "#address-cells":
     const: 1
 
@@ -64,6 +72,17 @@ patternProperties:
       - reg
 
 allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - issi,is31fl3236a
+    then:
+      properties:
+        issi,22khz-pwm: false
+
   - if:
       properties:
         compatible:
-- 
2.56.1

