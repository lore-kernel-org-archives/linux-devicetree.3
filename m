Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673111;
	b=Z+BQunZtjhu6XJhXa3qiu3wO+2j+RmJpzc5PKO/NsVIBoDIAjfa0DA7AFtnIERHytPkq
	 oExxCG5/5B6q8a3gjkPyotrJcDVgLdJtUGk2eEM7qIONwZ5h7f66HxICklegA0y1u5L9M
	 a0mhkgRVS4mdt/RY8OFapTWkP1PHYCZEvMsxfutV284Pa5ktPUksT0uIlxZoAV+HNI6gH
	 a7v7f7HXKyIP87/aCeW2w+ULwfIHdxeSMccDlxieoUGbGtFpC1uGEBIyM9sAn++02mCd1
	 cGVv/ScxdfgM4vNmuNWJHl8JkqS6erDpZWqN6QsZl44fLFKzlpCZrc1TAVVS2ucm8Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673111;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8v6H+lmJER7X7wBXX23u1Ahmri/p17AHL2BWdmu3i08=;
	b=vEd35tOzLRSH7m7+iDFZ0yuH4izY45Q/H7wrEv0hrlsYdt87AkqY5uij08/IL5kBJ+0E
	 1nErWAZEpIwPNnHcYeNym2fII8QAu2aVcdA0nwAmrZyBpLvyrD5TK9CXQH21d8LCRY1BQ
	 2KCzVDaleWvHuv5QBaNNQ5xXz3lMNoT0reUf8P1Bt4EpkxB0mZhk8EvKYlGOqjEif/Jrf
	 xgZpd43XqrizjUlBK0sZ77/jNI962wXUhXyRJIHQsB+tNoMv8ouVfzrT3H6+LShLzV0qJ
	 Voe1PO5N3ff4riEyHHL3s9zqOgZxtjyD2dH9eKwD2e6ugWxC1QIQC90aHCIr8LKhQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C85F606A333
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 09:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C85F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd81927addso21793535e9.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 01:38:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673110; x=1798277910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8v6H+lmJER7X7wBXX23u1Ahmri/p17AHL2BWdmu3i08=;
        b=QAU369DfaG8mbHT8zdYtfxlfAMqFZg6iAhhVgiijc4sMkyvTddrEBszNDF7V9HOuux
         6390TCM5pw9D2zGpBZ6oIJF43pgXHJa9Qxt7eOyUwkGKsqKe/eVc8aNe/1iBSFawAATf
         TJTnZ/AEqPjXbT4EJL0BPPaC050m/qZcbkBkO0Y9RC8VR89JxRvF4f32bHYIhi07TL5l
         /psRwevT6Y8GbpRQuHadqmGeevy0dM1qDRD0htKOFgsfyYJCXNAQn3PBEiFLlC/f3Ik6
         FSA9If+AxGrp9WaGIgkxpCilBFF+PTtcU7PIboTleLLZtOXm73v/Xj7fg5wx0P9VZVV/
         w7og==
X-Forwarded-Encrypted: i=1; AL+hErGnjldhb08pRue5HCiw+5nSl5l0KTXgf3nwvG9vynbLFJmunuZx7cqzU9EIjBMvyat6TH4qigkQix6B@vger.kernel.org
X-Gm-Message-State: AB4q+uGHLpLoGhzr7Bi13C/WrHxrrBWoiR4Lo6GW0aalmWLADS0JJrdl
	jNXeGePY2DVR1yHrX4A11eqTwtUvAfWT5xigea/+FRu7ajcE6FnjSTtu
X-Gm-Gg: AZFdTZd5/xvoORSYkAR7/CsHPiLlr723vtnvoNur4L0INDg7dxE3as/YKCvFrs0V1mU
	fCbF/E5bj+0cs9N0FVKVKwZrCJQsyJFAQG4tIWggNrMAu0DaczKexB+koT5Y3AjPY8dpkOrRTuj
	VpBF9Ej8NgXxKH/qMLXXFFoG27tFaPZqIs2U1XODsy+NkWELXE7FtbRWvf00ndgHnbg2dk5Xc35
	OvOQ/CzHCdm9adyINhnhVzV7q0d8KE15U0yQ+A2QjSoFDDRNcYRtMRujw7ZTjQF3WRsk/4LdGUD
	efDG0Ht3vVYdEyqPVUWFLGNEjGDwlh2VPmGcVDax7kABaUNlc4daZOJxdk1J9LMD7IrLRuftrG/
	nH5ccYh+nC6hV9o8heCICQP7lbnG/n4qEF3fQyCDyja/U0FRkWdLW/Etg9JMiazXzaebLT2/38G
	gIKgZAGkxHHPU19G4mgf22kkR4CJuBx5PKG8Fbt3jrdjgQd0T8qRxyRpBu3XEUfNgHwncRKEfv2
	buxqzwn3LXr48NTEBvp5aXvgOimjl3Y3fg6MPlFHyhlt6mMY4zUaqv39vQNZVLjDSjlZRF1oQFr
	B3bJ9TIFYi3h7YVAbqyfOiYA0jXTYY7ryXB/qbG9OB41o0LxQgB1vlFMp4aJ3Xbzq/+0+m0AomO
	7vHacCxJCtejOU3j7K/TCmOh7w2dbvXeke/TOpkXEmAeB4BI=
X-Received: by 2002:a05:600c:4f16:b0:4bd:8751:8a4b with SMTP id 5b1f17b1804b1-4bdb256a457mr17272525e9.22.1797673109800;
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 1/3] dt-bindings: soc: amlogic: clk-measure: add the bus clock
Date: Sat, 19 Dec 2026 09:38:25 +0000
Message-ID: <20261219093827.1038690-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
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

On several Amlogic SoCs, the clock measurer registers sit behind a bus
clock gate. The binding has no clocks property, so the gate cannot be
described, and it is turned off at the end of boot as an unused clock.
After that, every measured clock reads 0 Hz.

The T7 measurer does not work without it, so require the clock there,
and allow it on the other SoCs.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
index 16893f427532..fc5dc5314e65 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
@@ -36,10 +36,24 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: bus clock of the measurer registers
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-clk-measure
+    then:
+      required:
+        - clocks
+
 unevaluatedProperties: false
 
 examples:
-- 
2.56.1

