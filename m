Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537724;
	b=N2lHmqatke78a7/Jjt0P6jiE3ez4T70z9+bKZc9R9uqLZTjrrnY3LudNEUsMkFXd7eew
	 tkpNpBlsAkldfoF7pKUJrgKEZjFoDnjnXidNr40k0Eah3Nvi42ytqG6B4EX6fH86qzIJ4
	 aOIS6dhOm9BOXqSX4E3FADrAALBxC0N5+DIMtBjpFJswIPvHqj0ScWwTJjhvh43fuTNGa
	 pbl5oLg8nf97QLwJ3JBVh+mx29j/ExCeFMdbR8EtGqPtdbkbpj8oOg7QF68WH3q4/CGTL
	 6iQPjACLc2YXl21MQaSNN2EmE4SEHreyVCtP3MZSm3j88CuQEVB/XlQaVztz4oMgf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W7eyx/TMXTOlRuxd8mQgPbjYwmYYZth6JGtZsabVx7Q=;
	b=JrRt449tXWjl9nU98qXTrmS1SxyRsMf+gHv3baaqAKsI5iejerJUeHW90XgMwoRDMjzi
	 qF+nrtwV9fz3E4odOMn4QopOfGHYCpZ2bWrQVx5ngwbgGOoft6MQHjdO0KEeDos4D1M1o
	 agcgBh3y2FAn7+79n6RdZCSsflTlov5whAu82/f3cLJ2f3UCHJzv1kH/mBjyoZyCcevue
	 v6VNBiGeNjJwKL3D7wvtI+vGBsa13LGf2Tw5tizQWnuXKhGpyoCCWzBQ4iOKSdYt3kzDM
	 TEC4jk8Fl2SzgkjGNms3JTQL0vi98kFuEbQUQpysa+zvLNcGD1i2lZtGxkwmEbXdnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tewcey6Z;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93CE606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tewcey6Z
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1d46385cc95so3253153c88.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537723; x=1799142523; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W7eyx/TMXTOlRuxd8mQgPbjYwmYYZth6JGtZsabVx7Q=;
        b=Tewcey6ZykZ2R3/QJoQO7MdTQRxGm2aKamQymc+LwIe/QTB1Tr8etz3PBwwXL1R76d
         ++jpqmUg+ugsbNAReIxrp6oUDrx89L2gKNqeGRLRE1SxH/Q5RT/pbCt4aPTJZN9A4cuN
         FKxVzW41D7ARUyPTqQv0sVD/7KDu5mpxmgTHccKIG9HNLVMthPscXqVMvTw7tWtpZsjO
         e8sx/MsVAeH+auURXttWLl+HKgs+AWmn9n7TuyE/sLMPFta6BpJywb0sj6PxXMVdEhfC
         eUTn7dSwakL02MoKbCyPL7E20TUktKWXTxuuzyaCir9LGuumh0musfg2cc4O3QQJK37p
         Cj5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537723; x=1799142523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W7eyx/TMXTOlRuxd8mQgPbjYwmYYZth6JGtZsabVx7Q=;
        b=tQkpY3Fk6bVOWx/G9WAz7zNqPJ9G2ZasHS5ndx6itDhB+aFxFnKjelCFm3wZpmEy97
         yJLqFO6cWcbXwVMrllh8QFqr2lfccXScmxFc/R9al7P2e0oSGtDsDYcwp/CC2szEiRd4
         0X6sCTgOGd3bWprkVKWMq23gvAra96Jxw8FD1z+S4e5rpnasu8Bebg32gLs+QSb5W+ER
         Dx6RMEdZS+e4O2Puky/QJdLqRqd07m9GnZtW0LyRIfGWJEREa3ulTbEztv7U64KSN7P7
         1OCBTNw+Mxb4QiQ43tXrSwam3KB/yy+NiqmA/g1enAoYs9HPjK2oShHYBEs982KRRjFo
         ZT0Q==
X-Forwarded-Encrypted: i=1; AL+hErGnqSTFxRAG4/awr3Zs/nbJHwGggDXrHfTUNTFsJWnofWbutfvz1OUVZkrFhvpenrCn3SLeegg+FQlp@vger.kernel.org
X-Gm-Message-State: AB4q+uE6E5RRNzOxrzbWxpaGhEkN4JPlklvBaxlGQrh4DBawPdCQZ4KF
	+7Jvp3IFXdkqpDTBI956mOkh+m3JYpWcSC562Sr/i2nIcsC/o7Pd7Ncs
X-Gm-Gg: AZFdTZetBsZkuObDBqTz/cHWoIcVAULhnveoTZ1Im5B17afB6Qr8IoKuNKiHzUoscnA
	zDysTXRS9XprtE4NgjLPTYWXGzl9SukIPe281biwJrTHPkCWk3rboVcv7vbdI58kbsk2tIlmqlj
	XPq5KO7qy1mHIkC/F8f2c7x2Q7SWKZTBU7Nzw45ZmXb4MC0wwUIcEXMV+DEKFE8eO4uMp1vK7mJ
	fnkCu+kjqiqA0R3J27ju6n+99iE+4iO7UmeY+SHcHhViyLYofDxNpVfqc4UQ1nF6Eq68ifNShLs
	WWLZDtlttufBGE4XiBuCXFB1RPHgIpL89XhEp481shFhSUz7GgN6EN1VphnauneGWFnz3zIjnI3
	9h+LGLdhkvi78NjrcPq+AwOHKn2Gs0xyLWHdhQ2pEy5kUB3y9t+kjAeEh4ST+qb+fesOHpkBSen
	87/ZtPibX5KqqoCzLcYxuCc+vCdBrKmLGPm8d7ig5isvHWU7zibDauQZhRg0m/SqRUgtWtBYZW+
	zS+Sj8thYQAZNZ+zxJyDqJkgjRbcSI2rrIyJVW8ltHT7tbN4dt+HP/9u1sCJVNzH4awkqOE4NPq
	CDHokEGyZEmZwyFsn64dvbZ+BAwFIRUWKspGXvMoINCog+gJwP0M3kiwnOO0hruv7SlP0ebhg+c
	q2KNQjknN9CW5o/u2XGP4jA==
X-Received: by 2002:a05:701a:6954:20b0:1c4:eeca:e052 with SMTP id a92af1059eb24-1c9b76f9530mr22189049c88.8.1798537722744;
        Tue, 29 Dec 2026 01:48:42 -0800 (PST)
Received: from not-op-Victus-by-HP-Gaming-Laptop-15-fb3xxx ([2409:40d2:54:87a2:b8ce:da1f:a9b0:f8c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm102560134c88.11.2026.12.29.01.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:48:42 -0800 (PST)
From: Akshat Chandra <notmissinge@gmail.com>
To: jic23@kernel.org,
	linux-iio@vger.kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Akshat Chandra <notmissinge@gmail.com>
Subject: [PATCH v3 1/3] dt-bindings: iio: chemical: Add Sensirion SGP41
Date: Tue, 29 Dec 2026 15:17:54 +0530
Message-ID: <20261229094756.105166-2-notmissinge@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229094756.105166-1-notmissinge@gmail.com>
References: <20261229094756.105166-1-notmissinge@gmail.com>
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

Add a Device Tree binding for the Sensirion SGP41 VOC and NOx gas
sensor. Document its compatible string, I2C address, optional VDD
supply, and an example node.

Signed-off-by: Akshat Chandra <notmissinge@gmail.com>
---
 .../iio/chemical/sensirion,sgp41.yaml         | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml

diff --git a/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml b/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
new file mode 100644
index 000000000000..ce1ee75ca566
--- /dev/null
+++ b/Documentation/devicetree/bindings/iio/chemical/sensirion,sgp41.yaml
@@ -0,0 +1,48 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/iio/chemical/sensirion,sgp41.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Sensirion SGP41 VOC and NOx gas sensor
+
+maintainers:
+  - Akshat Chandra <notmissinge@gmail.com>
+
+description:
+  Sensirion SGP41 indoor air quality sensor measuring raw VOC and NOx
+  signals over I2C.
+
+  The VDD and VDDH pins must be connected to the same power supply.
+
+  Datasheet: https://sensirion.com/products/catalog/SGP41
+
+properties:
+  compatible:
+    const: sensirion,sgp41
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: Supply voltage for the sensor.
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        gas-sensor@59 {
+            compatible = "sensirion,sgp41";
+            reg = <0x59>;
+            vdd-supply = <&vdd>;
+        };
+    };
+...
-- 
2.53.0

