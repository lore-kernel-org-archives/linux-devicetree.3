Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619066;
	b=XL7l7f5cyCJQ6XtdWfc3SjBnKP5D83frpsIHXXvM6SSJLPc78SzS4u+iqPvk833Xdc63
	 cAJC56YekIQR3vimsAWCrQqVfJxf2OzNb5FhGu4C4nfXk3kTKX+eW9z3xgI1cuuEJVsis
	 WDgv9PvXjty1bJD9HuU0m6kdEjNunZ/A2jf/KwSRd5ZHnsdjnI8rPucOTkBAK0to2yBQW
	 0x9KwRTOIWyD4aQH3RdPcNA/5W+z4OZ6eVI6kpxtPxbHe/zZloyUi/sBU+JgjKLPKfsO8
	 6Wyd+2fjJAN5md/ApnSHNqWQYkxjeA1QMBmCzpROjOkTYdNEDOT7rNmWzzmCmqmUdNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
	b=GM63HtMnPxTYDtLqBtDE4xRR9c5qk977o9dPG8UUhOqxMnDSOdw9R3VylsdvSzjDrWEe
	 UZJFWdhrxYnHhkIFYYUjPoykbmNYd9eRJRyFRIlkwgiHbQUkFquTJWHCbQconohzlM8r7
	 +5osCwKmN+lxmdKZkmPvrmdK+wrZmCVX9jbci1oXY84xmfcgrVICplHO5nfj2pjVZ5YEk
	 4VPTskHKj7sdnhJRe7dy7lX2CG71x0zBcfVuzNMtB2Nlfq0CMqluq9chzq53D538xkI+7
	 9XkH+qc4p0qCBD2P6RKb37m1c8smkeeiQkVewcDvt9M/Lg2Rjj9Vp+kGv6qcAixAp3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6N8Rf2y;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A17606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A17606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6N8Rf2y
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f738ca2b60so37120785ad.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619066; x=1799223866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
        b=p6N8Rf2yAGU/6Y0QTycTY0b9x313A0ydJx6mZl94AWr9MS9NdVWll1sXUSepM1rEMv
         qIqpg7TsPgdhOAWCwJ7IqOqi3moeA5XESpHZyvoegKdFr1cgKFqKfgGa0JFGzsomwOCT
         LKgofHmG7q1UtusmPEyI093BZgTwXlA7Jk1FDQBakGRLtBCWratzRKHut6a3fP6IX3n2
         ENE2XinReomQy0gDL0jrniVlXlWVCiRAuTLHfXtSPKnYx+WGk1geAYJRtPO+3XCXvRqD
         ZsW4eil9nnDPpt/zE5IGkJAX5/h7gy/6IXjGdWLzU9ihQfyP9/i2DgA8gIQgq26IOw1J
         I1eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619066; x=1799223866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+odnqc675EpIMMWE3yhViD85J5kJtNdMR90LVBlMMl8=;
        b=004/LdoU2w2ZSt9U9o5JYVI7cuXOiBd73EyL9jbhZeYNBoq7b/gUpQxACmUZ2reRay
         k+q80G1OvVwQ4e9oG49nZ221qcPVpPUqU+/zP8XDiVVzAhfnsrWAQoVwRpTNiNt9Orbr
         4EzRHzeyAeFnEiDrjEP0VV8hEuhJ9+6hbfSxrJVsXNA+clUcwQWTZVrZn5L/AqNDcPfr
         qg9b6XvgoLdJeZapgKEG+7EU6MbGFBFWF6c1NtH3TW473CBzEfY/Y1/piPFgEzsrGA/5
         T4f3Fvh1trPOEcNEzYe8k5h1fpg8bMDRBkdPCi0FCp7MXLA/c45fN/U0EOV2nUIi0dC5
         +EDQ==
X-Forwarded-Encrypted: i=1; AL+hErH+AF9p3uBZuapwN5ZPcvNhKQRxGjexUPA45GxDBjSew9biCgDFn1feNUYHegMzZOGj4pZYy2cqWm98@vger.kernel.org
X-Gm-Message-State: AB4q+uHd163/MDBTy/XZx+ilW+5k6UJjwec7ZffGaDtB/IlcKdPXV1eL
	Bnnwga3O4wCnaCICHYELOAxCSWmEJ0JX7Ks3JSiJMruaz1ACvgbIdOFB
X-Gm-Gg: AZFdTZdLHYDgReFzHrzLxQCPbuH3xtyNbAsEyYd6ruzlJeaS7iF45VkiU9RZVGHW7fl
	vbmWok+Dn9OYW3sN0pDjxXRBze6C6rzjs47yzdKTKsoM9nOPYV2VVJ1coxN8yEqx4CD/Ca2Vlr+
	b5ywc+a+h2v4DlMz6vH4dtu813T97XAauKciZeAv8JGcVFNhB++aTD5SC0YLeZPwR2WfvhNZZxa
	vW8i+zePe0BGJJMcJ7j0fvgzu9ueXI/HfIftulVBVkfnPsuDzHvqcjCXNiH1o7xzRFlrlLLd7wY
	AngmhyOll1zxzidUUQI5Fcd5kNfWub7bT6LkfumXX4WoOaa7eAqzjgqhB0YW/1R0b6tkBJv+D5l
	JHhYjqPk9ywq0HhID6mLTjIjx93KbrW7FlV0/futkMfslW2MiPJ9EmzKesiDLitsSEoGdSXnvaC
	kUG+nEnOgnn0sMlJmgT1NWyaTp7Gjv/S7KI0v6uadMgG/fXRf3bYfl5LE8WjtBmykzw0a4lb+bp
	iY4Y+Sm5Fgi0hBYLFx+poGkRH57ViXthSL22Lgv7ohL+34Myja8IELbFr8G2U9sF/wVYg0o5Scm
	RLR/Dp7BUJ4jbeY4Fnd4o4/Z8nN7XMPvRp45RUqOXxl2iiWKZiILg8toK/w7UnxV5nyS+FQgAZD
	aG645TcUL2NeJA7WShVI+GOz2ex00CxxUQOSzQbFWZO0=
X-Received: by 2002:a17:902:d4c3:b0:2dd:ad73:5b68 with SMTP id d9443c01a7336-2f77237ab3dmr205768835ad.24.1798619065874;
        Wed, 30 Dec 2026 00:24:25 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:25 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 02/12] dt-bindings: iio: accel: bosch,bmi088: document drive-open-drain
Date: Wed, 30 Dec 2026 16:23:23 +0800
Message-ID: <20261230082334.1664618-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMI088 accelerometer interrupt pins can be configured as open-drain
outputs through the OD bits in the INT1/INT2_IO_CONF registers.  Boards
that use open-drain interrupt lines need a way to describe this in the
device tree, so document the drive-open-drain property.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/accel/bosch,bmi088.yaml         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
index 13f6e3a08073..27f950dccf0a 100644
--- a/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
+++ b/Documentation/devicetree/bindings/iio/accel/bosch,bmi088.yaml
@@ -47,6 +47,12 @@ properties:
     minItems: 1
     maxItems: 2
 
+  drive-open-drain:
+    type: boolean
+    description:
+      Set if the interrupt pin should be configured as open drain.
+      If not set, defaults to push-pull.
+
 required:
   - compatible
   - reg
-- 
2.56.1

