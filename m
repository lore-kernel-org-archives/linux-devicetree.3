Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916489;
	b=x9OD+/SBhaqPSqS8x1jKEOSHm417B+Qop91ipiiCkwbByPKZc/UZFyUH/OJ236MvWOIx
	 m82QKJpY7UcEqJ0whwhly0JkwH9XhbeVfo+H5Rm+HTfXzdf/+R6SDkB4/BynihcTpus7W
	 BGMqM7s0bDvjra5VvgcheRFwaAzmFus47a7+4JXDrM12Jo8osmBodeILZw2+JsLQV/p68
	 qmfIj2rEKeBhNrPjvtoTVzYIWx23dH8L3nsEntttPQcWADZX2+dpTpxMj+xs4+/Y53tzD
	 xUXTYHAoV1wIsrN+ySLjQLi0aSzBd3fojO6nmsDeC3aAzP2NiVO8FpIa7aRC5DRx1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
	b=JttFUbuJJS6shoWQhJVA/PhSwjdo693QqTjIfPtMKBsvQ5d0Ipv5nVeqH3UfN42p2YLK
	 txEkKD19lX3bi/wwqDkZp4ClQgCECzHgzrtZY5+z7EJ07a9Qb6qxidpTtwQMN7ya78cmF
	 d311Dd9vbbuTZdXovQXeg6gejCY9eXaLVkQP7lUFu9Y8R00VYKj5iexwnc2vHfib6+nub
	 uURHBrLMZpDTo5CHS23O5Z82jLbH2mcRQyFuVg82LGJLQ5GTpX7E7fgb16F7ERehdS0I3
	 LWdSmF9Y6nucZn9Bep7V4UJA4jjdIsEukX/pyJSeX1wgMqn/KnWJ0RowvQuybc8EcBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2gQ2Rlk;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DB7606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DB7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2gQ2Rlk
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03eeda984so4757735ad.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916489; x=1797521289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=a2gQ2RlkeJvhKA5rEFVfyIqq3B9++e4Yw70+uk/UdA+5PWGwaqYECUpFNeHmwsbWpk
         dEzN7qzea1s803PO4pHRFGpAAHOqAUuXm2dkdidgQKoNE5gcY84UI7eud4kRGkGnZPRH
         AkSUhWgjE54UKNIWE45FSKI3Nhmebo+mE2pdtFgXx7LjXGl25f9pwykOp3sbpoCSvLY5
         C/wdFnXSvD2e6jWeAV3V2vrbWA0WIydcJ5qrWzQQcrMuH1G85smPzs+BVrmKvMPz3j6L
         siG0vqEDrpE4iBDRm9s+H7gbJqkKbT6Wfh/D3N7SvOjA7GjJaWzs7twQki/XzNdj+yn4
         k0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916489; x=1797521289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=uQd2uGmnL9Y4+chm5ZSWoCfVm+WWw4r25X4D7ftvMLC63r1EFRgKV2BjMct/2EBiP3
         xYuxQN9VXZ3K9z8q0n95ajurNrO7VTWlYMOU+McpEm4VZtvJeIUONGklzPElXiNoSbbJ
         Rm1pGBCXLjejnrn375gvTM4L1HOv3qQi7SZUv1C0OWfq7erAQGPAKylpDFoaHJBYHZqM
         SpU73Hem2mCQkWvIQ1bDoYqtwcBGebPGlbdAjOWog1MS47A05mj9ZLmYD/VDrI4A3dU0
         TigfZlJCSUs/K1tZ/ZnfHHlrj5roewUUhc5ydFM4DTtGv3S7BQjq4CK9qV4PvY/REMUe
         Iedg==
X-Forwarded-Encrypted: i=1; AL+hErGlwhCd+I8vWqlpaRoK81//3QDh9OA1vxUQtXfAqRf0zLP/YPtbzD70qS34NwcjftISv0b1Ot75ucm6@vger.kernel.org
X-Gm-Message-State: AB4q+uGVlos3qLhNehot6UkoD6QJFhC9OsXXPTeszerT7xl0MhJljrui
	nUCdvaWY4kEipnuvYX6NcSZ3YqE/Fa6ZXZAZl/iHoLzLdxzK7hBcS9vz
X-Gm-Gg: AZFdTZdRRdYgKZG/QT0lSy4sIKz1quOLt2dBE9iTIQz/Y5Mq7L2CN39OdcUGZPQMIuF
	5zkAOdXUqqonjvtc4CUUrCeov9Tk9dGh6xd1ES+0XmirdCR+SchO2/jAsoglB1k3xktdQySgxHi
	vXx6i5uVf4314wc3H3bzPO8X2X983503bZ1FOOHZ6YoZ9Zxv3RQeCDPbsSArjNXagl7DqwSlyPV
	EeW7wu6o/JAlGaq1BOkodDJHHf9UZqVOlkm5qHuV679XT8TxbDfiD7Ku1YbBWlc/kPUDHP2e8nV
	Oc0EIFZA6jwops7UvKMvIz3/71SeYqmgnaOQrC1A4QhOcPvXVZW6FXmZHvlXoQnCOX+cMPJGLz0
	ZnccHXoamiu/AAIRNNHYK1D7bg1s2o/ymkJWITuBa5w0FbVceck0Pd7kskPYaB8DsEiP2vpIS1D
	4EGkKD81No34hM2tC/x0Chs96bHJkkrQnSlXPWiz2bG0HELpRBAAYWht4RaV29n5b5fEnlqYbbr
	GdlT9AQE2aixSgY0ZrdbPolybci7bzQoox3h2xGlK680lEPhoOunU2YwXG0mJTBz8J93fKmz8r9
	ZMMaoXlcbqQpwuWehO16zDs=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id d9443c01a7336-2f42c43a86bmr71624265ad.31.1796916488609;
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Thu, 10 Dec 2026 23:27:26 +0800
Message-ID: <20261210152731.95070-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000000..a66b9b52c5c30
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3

