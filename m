Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773596;
	b=wn9js/f075TFkhf1ThkSATRshzlmlmI/Oq6Zlj8YMRpJYumCEnnhszPzZApgJwC8T+yy
	 1z8J1A2YCAtj392wYOHxPAQ/wMG33izZ+vNssgF2JAkaTVc+q0zDGD7PxZLTFQPRuNLgt
	 X1WJ2w6EbMvJDfXnB5qVEIXHblnQ5zOPFaLG1akYn+mMiOWa82yF96cMp+Pvsdbp1brBn
	 CVAZ2B1E5k3TbloHcj0zqfjII8yQIW4Smm+zyJ+JqsDDNuEBphcAnq74Va5E1+0RYU+D+
	 l/Xrn4mEnOCWRyv1LjTTpw7V8zQW6JuyMhXjzKPiRw/kPNK7uqTmESupbbwYDPjVBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
	b=GEtsQ5TkerVCr31BnV7xYx8pXBnrSI+zph9shLzfppLQJEYTcGsH0GNqJeiZARkvgmlB
	 mM2SMefYRMNXl0pon01Ye8lektNgLqKT3IzYu26Rh3yNRgUYFNZnp7RTvZadrFbIV3EQH
	 9PmeacJSBXqRIu/8JqHdSK5zkST3+LHv/NFReNpmo2hmQeBdL3wyxLRPaunDUEUB15pzX
	 qQH8XuSeQ+BvwkqG3oqNsMja9q6LI+0qnxYrY9kPKK5ttWit5l016l4WqOl/+AbBQuwZK
	 LAhRBcc/lbjqW8XsEobzesCUWY9qi20NuC5bemkrraeAaWxy7lu6l0f8c0Ptzux8f+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqQHWPP6;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A4F606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 03:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A4F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqQHWPP6
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd69954c755so6477234a12.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 19:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773596; x=1799378396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=TqQHWPP6ZYbN+nqlPvWZnvHxGfFaoGkbkCtzoyI5RONJSaIxdFisAbjF4H4tvNe+zz
         CfQWQCE6m/11SYMcLMnkdtNILxXNG1mLL7RkK7i+qdWlcISN1NoKGvQbnVfVBlBRizwV
         Q5Jsvmm1UkLJqHqLFjH2GewoLvVH6TG7KvGTWmoQp5DcbcyBakDWMh5eLGp+BKOauSsO
         sKMrlHkRxF7T18SFUvZ0+BaQ85wOgkoZuQw4YEZmJpmrQTgB02X7C//o5iNh1a/9gFdv
         /b7oRfqgb5rxND6X2AFPi6+THvuUNN0h0FNPBtawLcPKeWZg8RTd+ABLUZh5x7h6crr5
         YNNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773596; x=1799378396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=CVVYmwUO0kv2ot0LAHpfIwgcG3e1sAmVPAnVRuuxkwCNl6gN78GRkJxzNOHh275VPO
         NEz3EvUEun2UFDPSzn2oglv1P3ftVEFd0M1tXutGVJGmAQqex4+Ie9oBVhbCw/eXPy4Y
         X/jmxVbfm8wfgW8tqNKpeVdw+ykSw2eK6N8g38WJDSJnWbj6WSXRSuVowEgCbPJxl6Gz
         NwLertpIenl9zHlfuvG50V4WU/dVXsTdmpUDW86fHHigiT0lrSBIWQ1YoWKjGX4WDF6X
         L1B9PY6rATvCnw0ObRg6jgtACHNtwz22owEre86tFwFj5D/D7n9Kbq6VwLUY/xeJVHwT
         H2Tw==
X-Forwarded-Encrypted: i=1; AL+hErFx5nJN7XEiPTbxDLPQaSvK3JOoDoqjNSrNQDI7QFP2bFk16rIx5E5Oo1GUujQX6kQ5eViHvy5drQln@vger.kernel.org
X-Gm-Message-State: AB4q+uFrKZ0a/CQiU5P3oQLIlbQrI7PVRXutcXJbUQpfEnApA56vJrmL
	+hfV9PRDE8JAz4F2Ldj1rTrD9pO7Vm7B9KOwjqXDjo8bj8xbSUKh2K6X
X-Gm-Gg: AZFdTZfZ+FiT3anK2wRHDZgeoJnLaDmmPS4IlbgKQzxLHUU3HjJRwm7wghL7jDvvXoi
	18IMUNu98zghWQv3naXKOU1WRwvMQQyRgOLHXu4toLg3HIvse3//aUtz8EtS/pC/mj33jAULSGs
	kZEUpz4x2J6cO5xtjHc2ZBfCFyV/dYiMi0gO9jCR/i/0jCIBCsfch6ZQ4u9fZkP+vMahzZDn3Sd
	hwiEWb+lDKcmJrEcgBeEKyLczystG+Kf6rb+yEPlCqdLH93zs04NvVLBV07u7xhjgbT9GkT+R3/
	u2vkrSu19t54A70PDgVaO4euNQ/os/Lft1XSXz22MAYMVC2JxJX7XBFrq6B+EG7kSmADie4zdJL
	jvSi9UenJGYFsS2sK4fjsI1q7ZtEdH+5uiYhic5bX653lZqnTzR8fHe8GmLO6b0gQlYP75ueQfm
	QpOLC09bMtN9jmhk/VHsyYpMn2CL+EzjbY4jger7m+1Xqr/1tHnS0XdD4UBPw2z7x9neO1BhycO
	ays2960iVpsXDYH7ay57hMxqjwVJ2UUaiI3KI9QXfzpJmSW0P2JEPwZAqIrPICM9Q2V4AIroPw4
	E7E8Xue4YlpU415vcuZThJ6qFrZGb8U0yoexZs5NxhFZ9lPZjJKxBrDtE4jslzooqFDz1iBxdbI
	seyxYHcpUng4PtaN1Ni1R7XQl5u7nfJE13ySfuT3K4BMZaYC3GPBop1HAd7k58KZTbe9pkxYVwt
	d9oh/mXmutjs2lrwIo
X-Received: by 2002:a17:90b:51c3:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3bbbb44e525mr24692952a91.22.1798773595832;
        Thu, 31 Dec 2026 19:19:55 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm68360175a91.0.2026.12.31.19.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:19:54 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	crofts@kernel.org
Subject: [PATCH v3 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
Date: Fri,  1 Jan 2027 11:19:20 +0800
Message-Id: <20270101031921.26689-2-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101031921.26689-1-zichun.zhang.dev@gmail.com>
References: <20270101031921.26689-1-zichun.zhang.dev@gmail.com>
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

The BMI423 shares the same power supplies and interrupt pin configuration
as the BMI323. However, the two devices have different register layouts and
are not register-compatible.

Add a separate compatible string for the BMI423.

Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
index 7bf8294a8f2e..468c4880313d 100644
--- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
+++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
@@ -17,7 +17,9 @@ description:
 
 properties:
   compatible:
-    const: bosch,bmi323
+    enum:
+      - bosch,bmi323
+      - bosch,bmi423
 
   reg:
     maxItems: 1
-- 
2.34.1

