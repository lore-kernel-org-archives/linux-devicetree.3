Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575049;
	b=RVO7zfkeDxmu9kzYIFm245eQjY54zlNf7w6SD8CkxvvsgmjXx4THXFV4wb/L2ekq4eAZ
	 PC8vNt2Z3S0laYyQqyIyRkr+Qg0jFk5ZpUfclAicqURaOjaDrWSj8nobBqBt+ZE0rJJpw
	 fYgWgFWgb/11IkRjjSxYKrbR1XRR/F+5iHdNOLx8OxT4Tbcxuy/SPczTG8y49hCd2tnEu
	 TzMYLyhNiLkDFuwovlTkHNja+ugIOkfCzDXa9QLnOiRhnsjiVNkhZ8Ud2G+/r6Crd1tE4
	 Ucwk992jOb/dkekoFzL59S+VceIeAGBsfPODeDSWss/qMtS5t4MObBlwSIlb4bmJJSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d0YYAtaWl5dMm1bF3k5/J8PqNzhq2fHsa10nmZGUYAQ=;
	b=er2rlYwWKCCDDZoyMuKwohLgqsWlEyGwQvb5qngbmt2D0uL3UQwjZaX3bkz5YQ0rYnGg
	 MVa968RT4fFfxMg33uOqwHIOH7iGcvAXPrsv5tyZFD+PCLwtLq/ZzhkBElPTgGBOzUf+3
	 /HhUI2jnPSXJGPFd8JWcbv1Bf7j5YrL+m/FIl1xgxUDnj6NYQiR6lyxyI+OLYZM+iME4n
	 WJHRnuIkNUF2cH+A+O2I5l3Dq01TNdgefk5bodKtKla+AygN1cYVe3Ho333LAZocIeX8S
	 wjDBMegM9Alw+LcHRVQrxne3IUie8kOrn7A0A/yDemUaKoJ4De3NuDM6zzoxdCkksXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1tSL9sQ;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF4C606A321
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 16:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF4C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w1tSL9sQ
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so401863566b.0
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 08:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575047; x=1797179847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0YYAtaWl5dMm1bF3k5/J8PqNzhq2fHsa10nmZGUYAQ=;
        b=w1tSL9sQI8Cr2HeCJLI7FiIQUJ03i9i4DGSKIzaa3atqN+15VXovyZu/QN4loSoB7s
         xT5SAN80sVlHK+oKM8ogqyzKqel3dQVBH1DVm9mH6bxaMXnuSfKK7eQUKuqzRvWw8EJv
         E+XdOaUrFsmUVl431C/iFFSnuEUruPfmTH/WdKnHomPPRpXoO8h5ymSWaSxJaJviN0Uv
         a5kaWChW1uZkoPyy+z9V+u9ro38WyE6cEGPAj6Ly+xWDmABBq714kDb4wwP5yHQwYMcL
         eJMKK9V+MHIyR61VTzZrrk6OheCY6smnQEwkZ6awjoKIfnvRdyWMp+lc96xFX9LJTTbg
         N5Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575047; x=1797179847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0YYAtaWl5dMm1bF3k5/J8PqNzhq2fHsa10nmZGUYAQ=;
        b=Hqa2AQJuHaW9ZOIjZlZ0v7M5VTOsLksJ2eiGKkYFtWRflPSoy3niUdXRmGnhMnkd6/
         w/Ew+U4wFHDV9YfsBrxS6gZWr7YHSj3Ir1xqyja+TBH2SQ0ny9gtB6clgIN+thQRd2JE
         tao+JuRw4rox1uSjaOyleYf9bfvzraniLKwV/q2yHhkE7HN+AmDH0E5eqqmFcEA2EJwO
         45mVibJRUIAhHJFeGt01botIh7k5LDymr4v2sFDYVd6KYXSj8NYOqP4PZcmkqyaKyKdC
         d/o63xdWNlf2uBQGfi4Y8pj02dqzaYSQK29N1Q19+RX/bgG2rfmj60lZi5/OTLLq0qjg
         5MEA==
X-Forwarded-Encrypted: i=1; AL+hErHK4ZKwnt7qIzy40sQolG5Ax9yGK5a+xGUbip64fs0EFjgHR33OmlClEDbAtl0HKXSmSTXkselPZMOk@vger.kernel.org
X-Gm-Message-State: APuU4Z+h7zxWw5pdex2bGr+LcrbvIUOmJjhX06S/wcqsHPo1z/FFsONV
	NN6RtqtUTXkbVuuot7fhhIQu5xt5/2V57Gmb9rHos8Wx4Pbu3R1hf71r
X-Gm-Gg: AZFdTZecJNvMCj8vjxvD+GHM6TO/kiNLCU4tPbtvAAakwOFVmgBgxzLGxMvwpB/uCRx
	NXUjKw1BIdrllerzavoDpSjm7PzW4Z/9DoHf84ZIaV4idTEWuNGokcwgy2w62oKl16c6H/4Q7rn
	rTfT5jAtuHz/IcJQW42GyxVtk2/RaGVUuQlCekQ4Te/6yTQA74u0zgdIKRYHBANuVN7okNwbqIQ
	60YOpoXSDBa91kA1iHlq+AqzSiHThoB7a29tx/Dc58HcUwHdwJbdZPAdmo7SXKxGTkkIKqg4Oh6
	Zt/Marx2+BvmAKKVGNqLSyMFKfGPDqvRoqcAsfR6ZyevMarsh6ikbllL4f6e+RaWUFXZrY7SlSJ
	QzpmyKVE6py323NuEFE1qgUsI80m8OC+yPlh9DJrv5PPc/bFK1WVIBTqR6aOlIBY6vUvijhHpaJ
	om2wPT17fegFtUCTaNuElIqQPvVsZZSGj1TcdxVCWNu9SO6LW54zEPXZ8NrVQs2Ls2us07OXLT3
	Hl2uWwHrPQPTjjjg+EhZDYkPLywTezlzz8QORrj7AUy9zW/W4jCDqke9wCEITsu3mA77srM5TXG
	ul6KZupZLs3HXVSpNDncxpth0rYl5bwjonsCOne0ESZ7rApi2RACL59WvHCZUMaDvuq8Nq8t7AQ
	W/mbUnjIHewk=
X-Received: by 2002:a17:907:c08:b0:c2d:bd87:7fa7 with SMTP id a640c23a62f3a-c5262212472mr458801966b.24.1796575047202;
        Sun, 06 Dec 2026 08:37:27 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm351042866b.1.2026.12.06.08.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:37:26 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: [PATCH v3 1/2] dt-bindings: hwmon: ti,tmp401: Add channel nodes with label property
Date: Sun,  6 Dec 2026 17:37:16 +0100
Message-ID: <20261206163717.13924-1-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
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

TMP401, TMP411, TMP431 and TMP435 have one local and one remote
temperature channel; TMP432 has two remote channels. The local channel
measures the board where the chip sits and a remote channel measures
whatever diode is wired to it, so only the board design says what each
channel is.

kam,am335x-emperor-mini fits a TMP431 in place of the NXP SA56004 on
kam,am335x-emperor, at the same I2C address. On both boards the local
channel measures the baseboard and the remote channel the FPGA's
thermal diode. national,lm90.yaml already lets the SA56004 name its
channels through channel nodes with a label property; add the same
nodes to ti,tmp401 so the TMP431 channels get the same names.

Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
---
v2: https://lore.kernel.org/linux-hwmon/20261118174334.18759-1-bruno.thomsen@gmail.com/
v1: https://lore.kernel.org/linux-hwmon/20260730133058.14731-1-bruno.thomsen@gmail.com/

Changes in v3:
- Drop the needless group parentheses in the channel node name
  pattern. (Rob)
- Drop 'items' from the channel reg property, so it describes a single
  value. (Rob)

Changes in v2:
- Rewrite commit message around the board that needs per-channel
  labels, rather than referring to other bindings. (Krzysztof)
- Quote '#address-cells' and '#size-cells' consistently with the
  patternProperties key. (Krzysztof)
- Drop the new example and extend the existing ti,tmp431 example with
  the channel nodes instead. (Krzysztof)
- Reword subject: the patch adds channel nodes, not just a property.
- Rebase on the new "#thermal-sensor-cells" property, which moved
  the patternProperties context.

The "kam,am335x-emperor" and "kam,am335x-emperor-mini" device tree v2 series
that uses this change is at:
https://lore.kernel.org/linux-devicetree/20261118175209.20829-1-bruno.thomsen@gmail.com/
---
 .../devicetree/bindings/hwmon/ti,tmp401.yaml  | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
index f283b567d5b6..e23fb3904221 100644
--- a/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
+++ b/Documentation/devicetree/bindings/hwmon/ti,tmp401.yaml
@@ -30,6 +30,12 @@ properties:
   reg:
     maxItems: 1
 
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
   ti,extended-range-enable:
     description:
       When set, this sensor measures over extended temperature range.
@@ -53,6 +59,25 @@ properties:
   "#thermal-sensor-cells":
     const: 1
 
+patternProperties:
+  "^channel@[0-2]$":
+    type: object
+    description: Represents channels of the device and their specific configuration.
+
+    properties:
+      reg:
+        description: The channel number. 0 is local channel, 1-2 are remote channels.
+        minimum: 0
+        maximum: 2
+
+      label:
+        description: A descriptive name for this channel, like "ambient" or "psu".
+
+    required:
+      - reg
+
+    additionalProperties: false
+
 allOf:
   - if:
       properties:
@@ -75,6 +100,16 @@ allOf:
       properties:
         ti,beta-compensation: false
 
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: ti,tmp432
+    then:
+      properties:
+        channel@2: false
+
 required:
   - compatible
   - reg
@@ -103,5 +138,17 @@ examples:
         ti,extended-range-enable;
         ti,n-factor = <0x3b>;
         ti,beta-compensation = <0x7>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        channel@0 {
+          reg = <0x0>;
+          label = "mainboard";
+        };
+
+        channel@1 {
+          reg = <0x1>;
+          label = "fpga";
+        };
       };
     };

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

