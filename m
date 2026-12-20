Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743162;
	b=0x22dIgfnRbP5W8bGCq+k4yY+pDULKP3BzoGuEFTVSoBmqU7j8x84mgC5WSPw1Ye2OIg
	 5TzajHW65GvRGkbY7B7JtOWLZiYkt7U0DtnMxVoU+EEUlCbh9xJLXwvsh3tuRpN2ZBFGT
	 oPWXtJgy7m8JyWy79ZRRLCYvoofA7SJl36S3Nxt0mx0reNK/dlTLgS1zoH7lTk3Bqs8iV
	 nPR/eO5mjNJos7dcvyOlCwl59VyZatGctu33ejP0ZaKyi3mHvvVfSKyqFpNqWMW8lFFSe
	 0YlLQueu29lf4FWden8G6/nbuWPAR5py8uHb9vjtzL75es54dqcENg+LWGsHojNXAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
	b=PZYmnlBBmyXAo2MmDJQlnbdF9UEanuf9xuXegfj7NCvEoF7p3xpMTEs3IOwzkptT+ml8
	 vT5KMSKBIxAeP81a2XuyGKbutl/ztkyETs+qL1yAm1I2Khvf7GJEm6eok79z+7R5jC+JP
	 L+sQM/BYamvu7P0cGnZPiZJTfSQsMdqdbAOsEX8pwM9WU3h6RRRZcsSG8rxX0QUuPEP8D
	 qdAGJXziPn46ScR9KxU3v4vQtZtW6toDWT4pnpjSXEwm4uNhU/XCD5WUZNs6QSpsBYI4t
	 sRlDRGhKrt6LQB52Zv8qCLuN7iwE3ucHsx45tYKr6Ywk5GuCcitq9JNFBCjRFloh7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/K3lrb7";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90A3606A332
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90A3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/K3lrb7
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f59c999af7so4006665ad.2
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 21:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743161; x=1798347961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=K/K3lrb7ZbqMajQLxDbYPqrJ/tpriXAxereehEkm1g84t0zsJhiZSO7593VkUsS7Zf
         DantRqRJ440v+km27j1/28SZbynOB06Hvirde3LyEn31WDEk403A49qLbmgCYZr1kYiK
         32NEd6Qk8WzzWJbOQDAY4C4Yfx/5LP8cAP8f6cG5tN0U5NF7q3ZQmRzDK8G9lzPNo4II
         BJ0NBbKaO9uN25atq+U7cqz2RFRtRsf+BDLOZ+lniBX400n3K+uZYnDO881SD45kC0sE
         59gNlUuIvLMi5r+FOuYytv5OJSVroKkA5OGN3Yw7RiWy6y2Fzj+D2IaAsYfmRoYKky2u
         pBZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743161; x=1798347961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MjHOqTrdAnASJEku1nlndrQGoKa8Ygw6l5gFHyv4/8U=;
        b=qbDLmmXiTpaMGOCLv/l6fMKHXnm39Dsbfrq61yehfh13T8UVl1CFmtO7Qr54HAin/K
         Lf/PAhL771/Hqget9oBHAfQnPEyQqSprrTvndcyqXha8PQzOwg/+OpQRjrSKKngCjvlR
         8YCn9za3sYuPs2gECMhpNH4dquu4EKuugDqSyStiZJGBm5e0l363B9h+mkf2TtRkKz8J
         y6ewWjmB/MX6xE5pCHuzL6PjqWVHbGukEM1CDzaw38cvhYO4CHr0Wzv4GdgL1S3Z2UzD
         7nGu3+PciRc/NDvM92oLDuPUeIMybEuH1M1ID4II/f6EQRDYnkLQKcI8DwUkTu0UoYpu
         sPcQ==
X-Forwarded-Encrypted: i=1; AL+hErH7TVbJLlEQszW9EAfItoDmOl+3shMQcVsZOSIoCA6SDvTy1Zo86gXP55tEkYrXG+WbTZZANwClg+Md@vger.kernel.org
X-Gm-Message-State: AB4q+uH5vgP7iuwKB5RCYbCG2gMM/72lGK8e2+vwBEU447By+lWSvofK
	J+KVXeSQfKKnQk6MuFozmL6e+z83gOLAS7LQ+5mANEBHM0coKTTogfpz
X-Gm-Gg: AZFdTZcXUjTJMfGjv/HRyIomzQdPRn7SJzw9+4b/paNEthmEmID9FU3TEBjyRb353o1
	8BNV5osNV1BfhtT6wUUca518G2zDCKEInfVDLRxrbVttTSBCgL8W7tzfvKbEtvdsueRMUyAsmtE
	hFPm2NJM8C8+bul60pjjRagADavKzcJXHe0+9UD8naa7CWAEMTGG5Z14aOz33kGFDnptUIvD7Fq
	oCxzF5i7Rb90MIG6GHg0OwCokJy1dQt8PNzf+R7FirwVNg6AQxVhYI2x+eOm2UgU9obERR9EyCD
	3ZaUdplTwP5pW5JCMB1Phi5+vTK/tLupQneKeTd14itFDdCjlFjBMNZAxpHc4szFAG1h8jKE8Fi
	KVuGaZtIwWHDcHuFuZsVIxejFxYmXGXtSDAewmamAxQMxuagZZojVnDTdZkx32Yriy51aDdKwa8
	a1gGccPfN7Ur/KrEWOxvO5NzdvAg2kJa+GH8z33uLHR9Wzz750iXcF548F9Amw0E9lyngXsP2FO
	b8nSUIZfBMnRT6WNWOWeIm6BCeCltl73RIgSg1A1/OJWEiKPN5bGADR3Bwa9e5W7fNg0BFBMiE+
	MlTbNMZ5PNwrp+orE7YA6Y/JG5vj7SrjqVYjfDOHwX1EWjdu/Z0ZKIHOI92X38fZlRELTzVS8om
	+jaXTTayAEkOARA==
X-Received: by 2002:a17:903:37cd:b0:2f7:12e6:2dd5 with SMTP id d9443c01a7336-2f712e63074mr11416285ad.44.1797743160983;
        Sat, 19 Dec 2026 21:06:00 -0800 (PST)
Received: from [127.0.1.1] ([2405:201:201e:8863:97bb:12c1:1453:27a7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f720de1eb5sm1635655ad.40.2026.12.19.21.05.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:06:00 -0800 (PST)
From: Viral Patel <viral8854@gmail.com>
Date: Sun, 20 Dec 2026 10:35:39 +0530
Subject: [PATCH v4 1/2] dt-bindings: iio: magnetometer:
 infineon,tlv493d-a1b6: add TLE493D-W2B6
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-tle493d-v4-1-c46c96b0d14d@gmail.com>
References: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
In-Reply-To: <20261220-tle493d-v4-0-c46c96b0d14d@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dixit Parmar <dixitparmar19@gmail.com>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Viral Patel <viral8854@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797743149; l=1913;
 i=viral8854@gmail.com; s=20261014; h=from:subject:message-id;
 bh=G3DOmLo6CeQyb1UGLN4bpicfXWj6QH+XApIWVhYRdDg=;
 b=h3t5aSc9ZxsEe9L0TgPz1TGc6806FSyNxL2L0/a73pclvtDxSeESdVAMN0PfCn4Zl1Pio0e4W
 PEp8LqrS+XgCY7ms9Y3V1WUkRUF9L1EMo1aEfM5Lwj/p8hFmiEHBb93
X-Developer-Key: i=viral8854@gmail.com; a=ed25519;
 pk=UC+UDB53t70pTK4wncXf3tfh0hsYMCqpxYnTaKX3MYA=

Add the Infineon TLE493D-W2B6, a 3D Hall effect magnetic sensor with
12-bit resolution per axis and an integrated temperature sensor,
accessed over I2C. It is a second-generation sibling of the
TLV493D-A1B6 with a different register interface, so it gets its own
compatible, but it has the same supply range and the same /INT output
sharing the SCL pin, so it fits the existing binding.

The A0 to A3 variants of the part only differ in their default I2C
address, so a single compatible covers all of them.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Viral Patel <viral8854@gmail.com>
---
 .../bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
index dd23a9370a71..fc1163a94910 100644
--- a/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
+++ b/Documentation/devicetree/bindings/iio/magnetometer/infineon,tlv493d-a1b6.yaml
@@ -4,17 +4,24 @@
 $id: http://devicetree.org/schemas/iio/magnetometer/infineon,tlv493d-a1b6.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Infineon Technologies TLV493D Low-Power 3D Magnetic Sensor
+title: Infineon Technologies TLV493D and TLE493D 3D Magnetic Sensors
 
 maintainers:
   - Dixit Parmar <dixitparmar19@gmail.com>
+  - Viral Patel <viral8854@gmail.com>
+
+description: >
+  3D Hall effect magnetic sensors with an I2C interface. The /INT output
+  shares a pin with SCL.
 
 properties:
   $nodename:
     pattern: '^magnetometer@[0-9a-f]+$'
 
   compatible:
-    const: infineon,tlv493d-a1b6
+    enum:
+      - infineon,tle493d-w2b6
+      - infineon,tlv493d-a1b6
 
   reg:
     maxItems: 1

-- 
2.43.0

