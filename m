Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056246;
	b=RhS+efC9ZJlfpFB/QwQWEUpy65SFW5+1yxQo/pKlFUfRQ2c6YQEg1iBbjyEhe+MYSqrn
	 jnluDUe60l9jkXysplezeG5T77KGcr1hqwB2aLBmZQ0uLEkOO2Ig1fuRrjYogf+U6aAfg
	 dYlelOKtAXHJhF6um+z9I/tEjsW7dCUVzXXUI0ropBy0767UsnFChKtZVuxHbjuGSjfjT
	 TmN1qNOhpHSJ81UYWTXPUvh542UMNXHZYTElNg4fkqZwlwPJdjIJq7dFmZBdfXvFOwwQ0
	 /Oe+1b6f5K14gntilgJIIV+Vqug2AEcb/yjyltFBFFVG8vnkC1QBr57OUnnJ3oummiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
	b=C/cFqr8L3h+c3dtUmrKxZgNGN0eJ7UFV6litNPq4tihU5DN9T+OGeSVwOBfFxn1OFDUG
	 zVNFkOesXLNBn71gI0a41LdHbbroZx5oA8AgqmOJdg//2xPoxuD3ygzWqRXxOCqw3vK7S
	 sZhxHpHgpeUtw8B0jL9YnUEKxDnsRnLjkYWiOWkTiMbuCu7wjyK6DlzCWhE98X0D7VaY9
	 rHU5Vp6e+zbj1jJ0YfmtFggGZ2IqXB+uNmAyuZNXRWuS+NybIcxChkUqUHH3pKBCW1xdP
	 SNRqmsSqGJ0bnTqtCDwomSDz2HKv8uxbmCk7OANrYPeWTn433oop+Ba+5uuPkkcbNEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ka1A3NvP;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E303C606A684
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E303C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ka1A3NvP
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so136602275e9.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056244; x=1796661044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
        b=ka1A3NvPST4eMUp0X2/pLxEiD0KBaB7u27DMPMig+0fn0eiqyBds6x3SH+LWKgHe/z
         /YrBeCTAjfArAeANFzA06WNMfIfA/CTjdKo0OTEtBpHB+3LDxeXh+3sNJb8b1r+Kclwh
         ZtViFCr0ojgwPBYG1KjnrC8vYk4mnBgvOytDMS0zIGkoS9NrWVrZfHQi+ai3vXL7hN5E
         lUSFmeJumesQzTMCiW1QEPxvhC6Q2VWiSHKXnWspMQl9lpKDPxISreDU29RlPICXsn8O
         oFBpzWH8qbu7kJfGI4zYtlaAoYNLjSSZ2RJ77BD8d13Zra7s2qsYDMrh7KuS+2X2TxTz
         HY7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056244; x=1796661044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EyFKKviFKEdPA1/mTIAZMpdo9jg03KTsm1zg5y/5lIo=;
        b=oOVgL3rs0J3hdFf/mmXq0KzRDpQ5NepgIRCcgvlAqXpME5nobsdzTJ+91L8kzq/sq7
         NFflFXtfcnFgGsvtwq/jVfEJKwYd/IKSUc9rWPuJ7FWZ6cLLDUPFxAuZIPoFE+JIt1/G
         8/M/3z9OhFoJpvM27P9KlxHC+wnPnpNm8yScIWKeAlefIsuwRH4nyeTrT3U8pgJgQwra
         VgPwd4f1AniuyFoaOWZCOl3dR4u9FKVrgLYagmxpcnK5XszUP6RNSU6OPhZlhHUXtccS
         7FIdLEIrOVYFjKr/LFOMaDeiRsqGYUU0RuMxvLe2Ub/XiQQ2OJ0CcSEQxTcSyjBjvVZV
         sqcg==
X-Forwarded-Encrypted: i=1; AL+hErH/kGfUj0QprT3O+AZnfjV+3auAeOe30ETJErBRQkxgq9+EHiuT2Qw9K3bqRuEsVTLubfvBzAT5EDk3@vger.kernel.org
X-Gm-Message-State: APuU4Z/ppuSQi5a79N0xyuF6mMCNPICaBCoUz9lptnIaMICgomExXjY7
	fe6HG0wMx+gqW93f/m3VsrYzrq1cbGFgToWXQRAtNisA+i/54sjavLSORo78/L5A1V4=
X-Gm-Gg: AZFdTZeTyYWhbdXiS85QXxS6mHcVJyw+N6pUg7QeDgPrbcZf9t0jQHo19dMBX1JMN09
	ifH3KqGrpyjeVI30TjfWoA29TCY79qtaw9ps63H6KdzKTalV586YZK/yAbaPdhc5dPV+IED93CM
	Uxi9F1tR91SzgB0pISVDV8qHs70pth9vIo+P7Sg9VL+eoRaGT/XIVu6kduwg2FBTQUvIthKLg7k
	bXZ9bA95QNK786wiiaworld8fSmSBa1Pb1bGqx+SttfIBV/ZoSoQFYshpPTp92VebkX7Y6peG3D
	kYhWze2E6qfr1GlAXNV4oaNMryUjvX1DYni93SmHQ25/jQezRVmVoL6yNKEEVFaBjRM+i2amwcU
	e5hxmaaWchU/MBfcfwG7aclRVHD/3pNf/UVuG8Sy7K9lcB/gPO9IpOCwj7PFSmeLhAJLH7J48Ze
	VjORt012RvpoFkJ0I3CbGeHSn5OZV5ijd66obvAUeF0YlY5jdCd3+AnQqRPsC7MZh2sM7se97NT
	mvAhhq7uG2NCJeeqGsR6DJXM1+uzl9MoAK8S5RY4tm9obMEoyQfgsTlG7I5xltWeZ2WRZGDDgBk
	w/sPmSlcfBgDzJuVn8sOuV04fPdrrbxUTHx4zaNE7oHSOn6LUP8=
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr229206385e9.8.1796056244077;
        Mon, 30 Nov 2026 08:30:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:43 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:36 +0100
Subject: [PATCH v8 2/5] unaligned: introduce be56 unaligned accessors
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-2-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org, Marius Cristea <marius.cristea@microchip.com>, 
 Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1503;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VWjXeVXU6bySoahX+1zByOy26x+PcpghUtYIOiReO0U=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSuVl75N6tT03S7nqsWCRUY7N1DoGS04XalZLc5
 RKF1R/WJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2krgAKCRB33NvayMhJ0dPtEA
 DIf8dR6ur/q6H3/IRQeWLo4XqBsdHYo6GI/NjHdiLQ7JSUX/zQGFCPKy8oVOeIR4wRpiFA+1jsrifG
 uY9uu3ftD0rXBAEAyL9EZukhKieXbIwLEXC+yhsfoLfwdvOOapPcc3hmvbXlGB/a6JO06jF8ywURjD
 OWe+BKOmO5CgBXFHbgsoYQcuxXmiGVQ+cKeYNwzWamBEQgP+ni1D5VWHetXN6t6TQ4/o9LtOZ1bW6I
 spN7lnQWp4on5My1E0uLIJeI18zqz7wZ/enknPcUTT5mQ3LFl55nrUKiPvXqwSNCHvF6xLzJ8QfQ2k
 OrkdUMo/GyupUiIkO3oGWYiZ7fIstw7FWyBzbwK0d9fkvQyNQ9oq+239ljh/4Xa9TCNxLB4HBAkQx5
 xdF8wFB6lN/rj0ZQfsA5Ke7oTpQNkCyA6PCOcWlbo4KVaVDr4EzP3Xo06gNbl9XOyEtOKJI+3NFup+
 /YlZC4Gl+l1ZCnJs5ig2zRlxOC/mpfOhnFLvR/35h77mB0k/wvKKJaIrRLZbfa3Sap19LaPdQenlXX
 SAGTsXMCBDr5kiEd2ik5ZMAi5cTQGvL//tHNaE5lfOazEM5uGT1/IOeREMokHtAM8xXWZ6MXgOsjOF
 pkRFboGGP97ShaiOk9CjPBCVb9BywXoVigcPLmjNI34w4Nre/2mGAbgfMNJA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

From: Marius Cristea <marius.cristea@microchip.com>

The MAX34417, IIO driver, is using some unaligned 56-bit registers.
Provide some helper accessors in preparation for the new driver.

Signed-off-by: Marius Cristea <marius.cristea@microchip.com>
[narmstrong: update commit message and move to include/linux/unaligned.h]
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/linux/unaligned.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/include/linux/unaligned.h b/include/linux/unaligned.h
index 18c4b0c00e2a..d7937088b2af 100644
--- a/include/linux/unaligned.h
+++ b/include/linux/unaligned.h
@@ -142,4 +142,31 @@ static inline u64 get_unaligned_be48(const void *p)
 	return __get_unaligned_be48(p);
 }
 
+static inline void __put_unaligned_be56(const u64 val, u8 *p)
+{
+	*p++ = (val >> 48) & 0xff;
+	*p++ = (val >> 40) & 0xff;
+	*p++ = (val >> 32) & 0xff;
+	*p++ = (val >> 24) & 0xff;
+	*p++ = (val >> 16) & 0xff;
+	*p++ = (val >> 8) & 0xff;
+	*p++ = val & 0xff;
+}
+
+static inline void put_unaligned_be56(const u64 val, void *p)
+{
+	__put_unaligned_be56(val, p);
+}
+
+static inline u64 __get_unaligned_be56(const u8 *p)
+{
+	return (u64)p[0] << 48 | (u64)p[1] << 40 | (u64)p[2] << 32 |
+		(u64)p[3] << 24 | p[4] << 16 | p[5] << 8 | p[6];
+}
+
+static inline u64 get_unaligned_be56(const void *p)
+{
+	return __get_unaligned_be56(p);
+}
+
 #endif /* __LINUX_UNALIGNED_H */

-- 
2.34.1

