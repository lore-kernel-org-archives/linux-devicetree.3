Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843941;
	b=Pk6vZK0OqzEZpPWYZrfnxu4QxqQq8NZ3CazPwIEGUaXeUlwiBJVVZty7jgXByHl7PGey
	 OU8asqkePKWe0VxBzQO0YUPig+jqiEqhny1oNeTzeAhtkfgX+6GKybaAlo5SHzqtPbSai
	 CLZoNure0+ZSh4IIkw+XxPomNoFo4tyqQPwTISis7NW5+wwT7l4Iwy1fXTQCilD7VB3cf
	 qp+A9Hz8ez4VHSiIXlTwj1T77MpP00wMBEGnX7HzwF72SR6j0e92G2MMjRJh757cVv1px
	 t2zfki5GUylA88YdvyC8AsGSZwap1UuDs+6o+1CaENFwesSMW3sRGEeRdvh0vGksgDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
	b=z/NHL8dDCwQDiRd1/EFl8fEmz5O+5HKK4vNRV38l02eS5Dsc1ya/Q89gui9A9pdBuEet
	 94kZ8m58HNYQzJRMKOIVEIKrdM2AU2lWLoZChcKttVDYqE5uCHkaOH9n9yZh/pZdOrE1t
	 uoPbZnAW+PYt13N5uzyq47qOB6GOHVZ/9NCpxPX+bkyeHtGWn8mytDgmF+ubIkjb+GjUW
	 wXvfppIH0HjehgRyBuE4rGGbqhgXRi3m6qHjBtDn+OMbUdU34afjiG7alQvDpjo0nRn3r
	 c0XG+cbmTN2DP74n1EaNLF1Ai6rAQ7IJ9HgCGGFVEl0/biKnMQEo10sfRQN4SyA8LoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HA/NrYcD";
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0301B60A260B
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0301B60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HA/NrYcD
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39f9b64c2so242768e87.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843939; x=1797448739; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=HA/NrYcDHH2JpMF7rF5UeMj4VxIwU9bJWNvnRB6F4Fqq1TQvXblsGv4cUgYMOjpEuS
         zfL95YwtPl1SZ6XG/WrApBqaDf13pUecDGDLzFO0WwqP8kKxm3xIx4vJJUTBM2zvdb9O
         87D/3lTIpSRgsuKYA/meBN+ttA+aakGlTtRkZioDTdch+6IYKfCTqCYRhQAvPY8vbTVg
         D9Rh50JYs22ukPoqNx2WhMgPlDfb9AWCV2lKODCrvk3dJYxA0IaXzdnC33cfO40MKPrI
         FoPTGbnIVALFCkupE8aHoXYeGxMTBpcpYd7ZjzBLaIv6aiXzM3TLIcEaIm7gnUhuwPWi
         aodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843939; x=1797448739;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPdXSsZPu2GJyKGW5Oulsi1SFPtWXt7r0XX9ZALhdss=;
        b=Gvocw7ItGHfOypAScwGv/XjmY0nNSabMwI/Y10GTdPXNRDtB0VMcjCPhFUAUVSrkZI
         J2ZR56hP2LYjqUSYOnJlevWXgaUOwxtFR+EvBTE649hYq4+2tOkkMIXUEMs2MFNU+ujT
         19UXHkbpyJdT3pjzCCPm37n/Vv3WuYo92SbX4puXtrGJ5dFFPpsLeHsgQTsiW63PB9fS
         LGZF6/EZOLf5fuGZjI6rIf1blucgDqHitf+GLajbKKXWGgwy7zlOmex47i86G8sXTYFh
         SwUZh3bltNduES+lf7cLIcvY++sW4hLSq5cEze5mCM2Ca/J1H+oVDiGjLKZFeh+8bBwH
         yzxA==
X-Forwarded-Encrypted: i=1; AL+hErG7Q2vEhzE1RXDFSdX1vVAkNM4/8aQFrTYzPE4Bl+PN4NAzOvZlmcM+sOQmSilWsACE/ldg4TRxyb+v@vger.kernel.org
X-Gm-Message-State: AB4q+uGs09IttmgF22UTbiTKdO52gy02BzHLRFyFAEicurunYPiACaFU
	ZYAJkfDolspaeuv89GR5TMmKajweGFtxT+feC333wRil1LvPlrVrivDp
X-Gm-Gg: AZFdTZeZ6Eq0FCV8fnw9c6RXQPPe5bKTmDgwIydoO6jjRw6pJVnxqRORXnWP8x9IdWe
	kn9PFF+C+6Jm3OkySOz4EOw3A9rRGPZ14N+3QxzoheyZmICzrJ45gxdsdVO3xfAh5aC/qsr4L1Z
	oIBnYrX5NVbVc2ipusJHdwcE1MIX2/JdQHeZd49c8aHSqeRJ58JYBXmG5IUI5DGtlWEjRTPGzgL
	AA4sbNSA9pwTwgdQIvPwaNEiPe53BDCQF7eDpIO+rZzmMn0W2u9+M6tta0zBi+8hiRW5PjrZpqG
	TTXmI1+WDYyclwAPQM8XP33uuziQ/mMSVMZjLEDbReOUjkudwBAXR1ry9kPCi7uATts6qMSmyxO
	+esXiv0iZutPzrfGfN9Alp09ZfbVGgGnvHFE0pav7Z6rb0DcNB5ipsgT2bEBAuNNmq0T6bSWrGc
	KNyNLWxUMQB9XheVT5EEUVwN8g2fFnjf7b2yF00tPU4FXiE1280BFanIWT/fV9MDoBoIgU/dmOm
	qFVVAsVKgbZ+zuURd6a0+JfeBZzrK2euwLUry+drmBH1E6MVsO2YI7Q5yF8IMeb9WsSnLd4Q52F
	VEK1bL220gDYnX/tsUECItLzkk4dbke3HWEtpWceBczA3I4EP7HY4cM=
X-Received: by 2002:a05:6512:2526:b0:5c3:a5d9:de6b with SMTP id 2adb3069b0e04-5c4218d25f5mr83671e87.10.1796843939132;
        Wed, 09 Dec 2026 11:18:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b46192f9sm734435e87.65.2026.12.09.11.18.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:58 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Olivia Mackall <olivia@selenic.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v3 1/3] dt-bindings: rng: Add Cortina Systems CS7542 TRNG
Message-ID: <20261209-cs75xx-trng-v3-1-e53888ee6ed0@gmail.com>
In-Reply-To: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
References: <20261209-cs75xx-trng-v3-0-e53888ee6ed0@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Describe the Elliptic TRNG register block and its reference to the
shared global control syscon.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
 .../bindings/rng/cortina,cs7542-trng.yaml     | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml

diff --git a/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
new file mode 100644
index 000000000000..2a3890650eab
--- /dev/null
+++ b/Documentation/devicetree/bindings/rng/cortina,cs7542-trng.yaml
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/rng/cortina,cs7542-trng.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS7542 true random number generator
+
+description: |
+  The CS7542 A0 revision is affected by reseeding erratum 28891.
+  Hardware entropy reseeding requires the CS7542 A1 revision.
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+properties:
+  compatible:
+    const: cortina,cs7542-trng
+
+  reg:
+    maxItems: 1
+
+  cortina,syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Global control syscon containing the SoC identification register at
+      offset 0x00 and the scratch register at offset 0xc0.
+      Bit 5 is set before initializing the random number generator.
+
+required:
+  - compatible
+  - reg
+  - cortina,syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    rng@f0600000 {
+        compatible = "cortina,cs7542-trng";
+        reg = <0xf0600000 0x20>;
+        cortina,syscon = <&global_control>;
+    };
