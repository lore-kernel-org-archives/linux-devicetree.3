Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496836;
	b=CA1TNacR54tYyb+sSaYhm18FmlC0v0WPlnoaS5IhxoAqSX0uSglJn4SSgFoF7RUM9hof
	 fX4kofuuwuKnG2AAolDMrCKGKfhZIyXbg+eQt7kVqyOjZDkncb4PDFSogXzj91okroLN4
	 V/luoDfYSwNvy2Jxe7taiJEWIRbjq+Ro+bWB+L1PQjqyhVPIs/obzuUspeXr8H0jLoQxb
	 5GcOf160tHdQ4jhqFZYPz3AZMGUHrbn09HgXbFpxaHVtN7HpXgw/sok5wmDlNkMKPnbaw
	 5iqHJ5cXEPmHAg1m3fCWegBijTGMUG2OkSs996svSRHKFD7VMqA/EhyBoftVXdbfd+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
	b=vxsoOH6aB20QFdrgBn+2mvetq1y3I7ODhCpUJrEVM/d34v/Io/Mdk45Vf5+I46+w1WZH
	 lcaE5IIgaE+UiPEFBE99CVwDjcEWlJTVLAGGy90vCYvkzOp3rW6dw8FUjN7KxNY5f+/d1
	 X96gjNEn1dFH4DLJLKZkBUMqGMdO5LJF4CrIhMWsm5LZhLjUCn8sS2zpJmQIn19jDsjtu
	 HoJGEdjWdqvnm4/0oTHGfll0G8EybsliiBUx4btqFJ+gSBuw+pJ9vpD4Mnm4msHdMTjQ5
	 CCDb00/Hyg4jEdA9/qyESC5NZCUOt0RuI7TeEQd1qIMnyjDyJ6nlp1hSfWQQSsWeLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQu2lFd;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19696606A69C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19696606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOQu2lFd
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so4177925e9.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496828; x=1798101628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=IOQu2lFdF0CAruywXlrJ6X2GKSpzeblR/YCI3DDBPp70ER+FT696vi+xtAp/a/6mt1
         0Mtoy5Jx9paLJ6ZVwbB4T27g1yhFlvAyjZZtn07BdsKufHeJ5HSBTlGJdqRG1hxXc2OJ
         +QiYUs4R34vTgjroPiwHj5dJgXswIDhNGCLoFXA7HRjaG4SEcIv7w4fyiqyVVqIOYeMQ
         9bg+3RADNjrbHTeCBhw9GlBCXnfLV+TOW9BQPrfWZt3J5d8OqwxFSxAuCejx39MdkicL
         1TfSiO9ANBH/wm91p/TkZGZmVBNVFaDSce140c+Zm5TjhUoLsiY3gc+d9imjKsvJY5JM
         U6VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496828; x=1798101628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZLB88nlSmAuK9n4lAP2c+CPWQhHnh4A1ql/w0yJIO0=;
        b=a2CC5j5EjU+p1s+tvlf559sNUPN3eEuRVzJYt/3iqUyiY1cXlhKra16O7DSGrngzLp
         y7IlNQLKBp9t/Cl7xlr0ydyuea01qHWt9xMFBRW2IF52YxXeKZTUX2OWzHQ+w8xF/Di1
         wi2o1q+beJ3obJFOMTQ4y3g5c6kwzLu+LRMpNp8j1Vx+Yfhe+fOV1A+Y/x04wxWWKjtY
         23l2gzXE7s/pXDVxx8io6Wm/t0mtfLQD1ruvbt9QpeJyaeb3WP9sVBe/vglsTh4TybDi
         5Jb/aHro8x8ohurR++J4MwiUNPs7i3V2rKsEFZpHjh5hvwrgB3VSyUE0TDWJhZrDTAFa
         cI2A==
X-Forwarded-Encrypted: i=1; AL+hErGWs4XxAxnPWbW9dQpWxnMGu216GOhWR+t4AeBAMTtpCMknS50C4mJPYGBqnW6PQo8QeIhTKWzSXOa6@vger.kernel.org
X-Gm-Message-State: AB4q+uGNQHM+igE2A1T5vFNYz6KKCbNkZdBdRPksfR/za5V5ERXHZ5nl
	h5EfcR6Lo3fb2Jy6FOqa/KU4RR8TUxUZtxwyAfwWbvWq1i7VBYBQ3oWM
X-Gm-Gg: AZFdTZc/X9IhheXKtHIgyso+JKMonCTeH7pgt/0HbpEqdiKWqfXmEIfmXf9s5PRU1Q4
	3Lpu+aVlS+sz8ApNmXTCywTH1H98glenaoFHkSAOVFNHgYcx6i/ucW53vB3pz/c9yc6Z6ikBh5B
	dmYyn+4StHehPoQ98YLsBeoYbJ1pjHx1ZKYcQ4a44AIv007XhFvMWwO85mohJ26xPL6gxLmBFi4
	25bXfAB0q1v1Efp6JaGSqt+s2woI2Ibq2Es54H+vXn2fJ450y5xFBR57It7lnNOB+11kGQ+arli
	pKx/3xG00MVAWUUC18x0PunCss6gADDJDUrMXKdNwZYVUMDY2QYPweZ4CmakGBGyguwBiy/D+eo
	bGj2224C/kzxqqI2jvBkXfCvjNQa8nHnnHgKNoqRwB70MPIN6NmzJfDWAk3SLDHZDAvZ38Bt3eo
	Ow/r12AdUivXpQjnFtrzfA3Glqk73tAJbRHUYCiUqO7+LNFQtR8XljEYMqP2enMq+817x6ER+2+
	doj/vaOfXrE6JSlSt09EbQpP1VVskhY1ravKBT2ZJcq/RdCBmjMr3YRR5ZdrO0BD5zxO6XO0dk0
	qig8oMXwjR09BcPDckKBZ6uNgiOxgxXvxHyN1TKOvSfUnku+XtlPoIei2lZWWUVVWATIFC6h+w=
	=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr20249415e9.15.1797496828245;
        Thu, 17 Dec 2026 00:40:28 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:27 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/3] dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
Date: Thu, 17 Dec 2026 09:40:21 +0100
Message-ID: <20261217084023.1714215-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register: it reads 0. The driver
can't find the FIFO size and the features of these UARTs.

Add a compatible for them, so the driver can use fixed values. Keep
"snps,dw-apb-uart" as the fallback.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a96..417f55bc0ecab 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
-- 
2.53.0

