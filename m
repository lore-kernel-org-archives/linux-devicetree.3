Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206047;
	b=wX2QBRT8OVCDk9qzDdvq1nicWZsrULJA5XnB0crhP+G8nkwISvqI2w3NRvancrgk0E9T
	 cv+3YarzyT6A5+sYd/NFZUxLvZWRPNI6fdyE6aKJ7csSj62vT7SZhRGi7WPEj2YBCpS5H
	 UT+8bd1FX/SKJ0x1cz5XgEa+Eb4RFaM1QT9piGsI4qX3RikA7hcOLS0wkoLUegnSENnHF
	 7Zyx2q3zCk82mkSIgZGHN6y7lNiGWZGyNUH3APrso2xr8zd3aaJkSkSUq+3gawobWKGg8
	 t/RUHEEyXc5D+cMG4GJydpGMo2LFB9bNJELn9lptmHzNlM0Z/KuqfKG2PFjr/NwPuAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
	b=ktXMLnAdPkfCNYkny7/r2Fo7z4hwpwyaU2GVvw2z3BeU4KqVXPyqq8cUJRI/4i8j/Wy2
	 XjkQzghmMtqHqIzyNXOsB7jjbdUaUu1Eje/50BazG65bU1OoyaSjz/xP32LEIcHOGTJBA
	 3KzjP33kwAoHZdMAlDy5Ao+mVk+6nM1ToxdtRHKVwRD4/ocixA7rXRcRiorX/yJt3Rf6a
	 EMyfnZ2MrS4b74p6ZynpHd3hJ/8awOiq1/d3XLV4Njt2Y/bLS58JHqcmcsb7TEp6aBO/+
	 skreio7goJtbWgkJchZRX+Ol/5cR9fUImPrBL9gTKvVZpDEpH45CcKKMH5hOsoYTBXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+rtnOpO;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBD6606A33C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBD6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+rtnOpO
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c40e30c26a4so2379862566b.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206045; x=1796810845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=X+rtnOpOGstzqZA1WzxCWkSJ340hjcm1b4zoIUMXHpU76NQy8qoHBMMDIt5L6sIeBU
         BIdTvqoNLNUhxao/60e/QZ7OFk4WpWV7cAAuI158pFQRhjIe4npNjjd/fo0KVYOstdir
         qQMuSOqTgKH3gm0XBxXzgPH2U+HM1t7rZ46Q/kP1khY1itoIjPPjySqKsNjV9/HrkPMJ
         6jgnunb6d06JQ18ZsSqu7spJG/w0ntjcFDPXWlvBgynuCnb4tS5EmQsXtqiNLw9oLw6F
         Q8+WFiUKoGj0uM2pLkvGBoLNird65LhFCBQVT9PMBPJIbKZu62CcDalgEJ56MdC9I/Dj
         IIBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206045; x=1796810845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=vqcSKDj7My+WI+CHb5O4SnDgNz3cq7WTHlVHX9MrJZ8mJIf30ofE7o49e4wrEA0RWR
         IQxrQyRbM79wXHR9rg2zV+Ms1WF1JN2yoIalUARPMY0wRTcA5BNCTpY9EONxA/q4YbIU
         v6VWqZ8sR1P8zs/qdQMzPdcWPUrOWvfAOjkApk2hquEEHEhDbQPbg3Ht6gWq7/OhG1WP
         TjoL9FoGa1lxBbWboNhcgJCX5Ya0I0O3t18d0Mm9nzp40wCbGI/CDWmOrLpNw/5Stv2F
         uVnmoa07jD4RQ3GdNMydtdPuwV5ii7xajrKhXdkR7/jhsQi3/SHuRdcvS7sKqkHCvRS6
         CZAA==
X-Forwarded-Encrypted: i=1; AL+hErG0dk6/Gd3hL+gd719p/V4H7cRLAgtyNMwOrgcE5V7IFejqQ67t1mAC+ZGWOvEmU78b74cv7ZMWjaAv@vger.kernel.org
X-Gm-Message-State: APuU4Z+NgQFrzF+IFxzB3Q7B6v5red3/6hnovgOMZF70mIHitpRsjl8t
	J6CpHuDrqwjftMwAs8+dO5wBg1AbEvuO+12MRd7ecqbjuNbnWFIyRuSi
X-Gm-Gg: AZFdTZfpfkMWFm27tnvooqyrBgb5+hd1YD191eD5tKQ8iUBMu+Rdw2e9ZGGsP3c/Kc8
	+fCO75S7qNs/kY/UDotPC5NJdOAkiH3JDrn8lwrS0VKAclA7y6XCy0cD6iID4synYy5svE/ea7+
	mrUHoSDWJOKlBaYQGro6aEaAAw9uwe2SidDFPmx3LpA/BCFRuWy4sY0lTcDJEOHS9EuipDe2gqP
	DaeqUW4bEv40vt5pM1gwLPHiN9iiC+exc6vIEiSXvc5vM+543VVbjtP++Gip2k1qZ0/vuMICJyq
	STgc1e9HYLy0hTxRScHUaD1WaRCDJ1DmHnxjaB2H/wM4Y5AoSQRPUR7c1kRw0zPViF2K/LW27eV
	RnygngB6oOiF0ppRxUU01OjFaHEUIQckxBuHGHFsxfr+45jpLMR9aTzRwvvQPoxaakGwzDdwlXS
	VU1vQ7m8oygZv+7hN4jBzCI/6amoAerxcTyP4XAbN8ktC9mzKCyWukAJ9OLLYcPYAhEdDxFrzDm
	7Ew+B5+1gAfmwZfgQVkYL2tofajXA49sSt4NSMwvzCvn2U/4k7oBzlneFqujFVyrX0RxAGC7Unk
	5gTuH6U0dXAB7kq7z6mULpZX0JMycAlkRwaIrKl6jf6jsPnK+ukku1QffPinkJtsiBc=
X-Received: by 2002:a17:907:7b8c:b0:c42:4557:4532 with SMTP id a640c23a62f3a-c51317e487bmr3186028466b.5.1796206045011;
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:24 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 01/35] dt-bindings: crypto: amlogic,gxl-crypto: correct clk and interrupt lines
Date: Wed,  2 Dec 2026 11:06:40 +0100
Message-ID: <20261202100714.115460-2-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard-wired to a clk81 (CLKID_CLK81). Drop clock-names
field from schema: name "blkmv" is invalid and "clk81" is confusing
and sounds like something global.

Also, GXL crypto IP isn't connected to the second interrupt line.
This binding is useless, there are no users of this line.
We must remove it from dt-bindings.

Fixes: 7f7d115dfb51 ("dt-bindings: crypto: Add DT bindings documentation for amlogic-crypto")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../devicetree/bindings/crypto/amlogic,gxl-crypto.yaml | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index 948e11ebe4ee..fdc39797a2a9 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -20,20 +20,15 @@ properties:
   interrupts:
     items:
       - description: Interrupt for flow 0
-      - description: Interrupt for flow 1
 
   clocks:
     maxItems: 1
 
-  clock-names:
-    const: blkmv
-
 required:
   - compatible
   - reg
   - interrupts
   - clocks
-  - clock-names
 
 additionalProperties: false
 
@@ -46,7 +41,6 @@ examples:
     crypto: crypto-engine@c883e000 {
         compatible = "amlogic,gxl-crypto";
         reg = <0xc883e000 0x36>;
-        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>, <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-        clocks = <&clkc CLKID_BLKMV>;
-        clock-names = "blkmv";
+        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc CLKID_CLK81>;
     };
-- 
2.47.3

