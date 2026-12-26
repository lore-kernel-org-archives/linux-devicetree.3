Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304337;
	b=2VB8WNgGevZMiwKVsYqwBCmo8EJY6DKB1Bz7AWSBgw6yZAPNT0eKv94TtLxmNiCXzLlL
	 t+S5/pF7Saqfm6MCd2FEPo4VXUcw3LzNf8esFRBCDeZ6OelzkqdJnpXnewwkqy3zT/eeX
	 gsE9kz3drdQkHYVi64SIgqz0/4BUU4rodyXzexK7v3E59cakeGjwPbPVeuTHuhweWBgVU
	 MqANhBWiESregs/GFIzrlwMd2p88VkoSOVIpklP1yotzPzl3K9vhBBONEyEGYc9hEHvnz
	 0ZKImauTJAbwacqrScIjtINL2ylNnPZHyoL/+lFP1xJd+L2RxCFKRlbmjgebRhpPFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
	b=cKY86dd4QXpEM0MwXJ/3EqXU/dtl+yv4+/siVjcqVJpFXa/1AIvudgr+RAvRcW2Hp1Aj
	 5ozK2a3pAdJ1J6XRIWpv24SB8N1neqH/fMB8MoYydkhrUxlsU3822GGIMeHCMIxKel70h
	 gWYD0yMNYqYa0siPcxXox0XtXP9gjcUZABWHPpSIdpg7kWNrrfsCPpsvG/uKFkG4Wt5FV
	 WkGVawCiLfKEjVcrNTPPuOB8h/3DXNok5vNlDYPfs6WLLwqvL9dd7XguDlxYQdUNE8Xg8
	 sTZ0eXS8I0JC48M1AGfV3PlVNzCmmqTsQzyJ4cNitaHzii5nb40uQMtJLkiyB0fq5lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwZ95ySy;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED92F606A680
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 16:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED92F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwZ95ySy
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56226c4b58aso9144951cf.2
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304336; x=1798909136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=GwZ95ySyKGqY8TI58GmWBCAwXyyzttvbdhsVQmBX9IrWkO946tk8SE8RL/0IUVP3dF
         /v1vPw6I7otUk2roMngOQrYR8bYRcVZ4d8bHEFzEzN5JlBcb4/P3E5+V9mMS90Bo5wTr
         p8s8s2IZ2WMlVVh5jimDHaiZhGKlbZG+pyJmIqvMzqIoCYby9zfo6N1V12wXqpVrY1Tc
         p92AUy7moVdvV/a3DqnqXdo4wwArVPbL/YcCIRa/giubRQ6U82SnmQnrIYUnlCUOb0BP
         pOwQhriUs/hKYJXdoxAw/GFgQuZSRrXDB+OzppJXgF+QIPwSx/nwXX4vXH2h+zgA8Coq
         dFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304336; x=1798909136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=2ez0A+T4ShYyUmYoG1oGyUmqfALBPjb6LqP90upK/QGefj3AsjLXVx71Xs1oKE86CV
         jT2z7MXHIHq8qh+8Rvez9tS7nfoqr0HH4LJrB+0yB9tqnrN4QkiSRAhzR5ZWz9qtV5Ou
         dr0tvN4HBEREroGKdvhLYNfcg9qsAW36PwijH2oFxdiNgLU7dAs9h+dCB2Xxidh9YwSj
         YFgFx+fX4jl5F0RXx+wPqlJhxh27X3bIvFQDcgNwGZkPB8JW6e/lW2uasZ9u870HAmz4
         FYRCkZrDHEqHhNvREg5z1IPtayfz8H8OBKx+nvvRrL8LrCgWD6/ZphCHzvEgaD1J7P+O
         oLEQ==
X-Forwarded-Encrypted: i=1; AL+hErEwaweOZhftYDvgkZMKAkjyLjI2PNE00D6emvG83rJ2FptKg99UPOYJGplB9MrfZXH11F/WPSvjtC0v@vger.kernel.org
X-Gm-Message-State: AB4q+uF1tv6MStuSTEsnmQKPfP7dA9pqPR4t6gjm43Mp+KAIDLo+Tny8
	uvhyzDuh33H/AOh3XH4GAAAuueBuT9oQlGV8fn/DnCEhtdjikX8OwkDu
X-Gm-Gg: AZFdTZdBkRXVFqBZpL3RUlM4AU3xa1xujm4RaircuVolBXF34ikqJyI0gpsDQYfXQDb
	WPXNIsgyi4mZSG2h52z1OQbPLapBrBVs5xvU0L27hnTtlCMb3b+NLyz4QKI4wGyNvSHPuDNlKee
	ZFc3qky+qoL2SwKMAiJq/aZqDF+Rsef9BJnPx65yOCuCr6P8fy4FYb0bzD0DQAas8wuy6u0FlLM
	Tm9YuLFbD8FAwK9Agd48vMt2w00IaJceDtykmcmXRQzS85YqxnluE0EttSK00504JX0IX+npztI
	OaeNiO0foO1vWEEKlzv3y+cCgMgQM6N1YMwdpmOI5Rw6eI5ON9MJ802VaH08TKRundi4OfveAJb
	olnfB770FwD6wTGTGZQ/eWlIY/0K6DzuSCSLs09EuBP6SOy2+Y9WXvKyi1c32wup4Ut6QOdagRf
	A6JfklccD7HovDgQkcOVJPCyw3nOUraZnLDaUXDmxAQ23R6OztMiQhsiIV1Bj4PLTdgcBT91tAk
	GJq5QIZbcIj380z3uA3R7yKSvRsP6i/RIGIeBB/M2/X9FP7dna1tF+9+J0FEOAJ2mSfKQhWBWth
	gCtdyS39V+KyG1iRcGgMlkW6nCDY6TEtjfhfaf3bFYzDvIZfyqIgMib+P4300uXwedvhJaDccbC
	Aqm9IoFG7QnGJF0pIBitY5P0IBATF9+12Yvtyb1x8MAXOVsYdkixnq/qhoSlc1+IuKxepMTJLAo
	CUDhoiI1R/RT/uxrLEfU2sF6hf91o8qTgViOcV8gfkOvTG4CEBSkwtIQ==
X-Received: by 2002:a05:622a:8d0e:b0:560:7de8:3364 with SMTP id d75a77b69052e-5608f54489emr206333411cf.75.1798304335908;
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 3/5] pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
Date: Sat, 26 Dec 2026 11:58:39 -0500
Message-ID: <20261226165841.95848-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

The number of a wakeup interrupt selects its bit in the wakeup mask
registers of the PMU. The driver gets the numbers by counting the pins of
all banks with wakeup interrupts, in the order in which the pin controllers
probe. This is right for gs101, whose two controllers with wakeup
interrupts are numbered in this order.

On zumapro (Google Tensor G4) the numbers have gaps and do not follow the
order of the controllers. Counted numbers select the wrong mask bits there,
so pins like the wakeup request of the modem cannot wake up the system. Add
a flag to struct exynos_irq_chip that makes the driver take the numbers
from the bank data, and use the so far unused eint_num field for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c  | 7 +++++--
 drivers/pinctrl/samsung/pinctrl-samsung.c | 1 +
 drivers/pinctrl/samsung/pinctrl-samsung.h | 4 ++--
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 6b8ee7c3905d..5e75564861f4 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -41,6 +41,7 @@ struct exynos_irq_chip {
 	u32 eint_pend;
 	u32 eint_num_wakeup_reg;
 	u32 eint_wake_mask_reg;
+	bool eint_fixed_num;
 	void (*set_eint_wakeup_mask)(struct samsung_pinctrl_drv_data *drvdata,
 				     struct exynos_irq_chip *irq_chip);
 };
@@ -728,8 +729,10 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			return -ENXIO;
 		}
 
-		bank->eint_num = eint_num;
-		eint_num = eint_num + bank->nr_pins;
+		if (!irq_chip->eint_fixed_num) {
+			bank->eint_num = eint_num;
+			eint_num = eint_num + bank->nr_pins;
+		}
 
 		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
 			bank->eint_type = EINT_TYPE_WKUP_MUX;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 0094b7350b98..05d7abd75af2 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -1165,6 +1165,7 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 		bank->eint_type = bdata->eint_type;
 		bank->eint_mask = bdata->eint_mask;
 		bank->eint_offset = bdata->eint_offset;
+		bank->eint_num = bdata->eint_num;
 		bank->eint_con_offset = bdata->eint_con_offset;
 		bank->eint_mask_offset = bdata->eint_mask_offset;
 		bank->eint_pend_offset = bdata->eint_pend_offset;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 5390c6d1d7a5..0a8c51c3ff8f 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -141,7 +141,7 @@ struct samsung_pin_bank_type {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT control register offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
@@ -176,7 +176,7 @@ struct samsung_pin_bank_data {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT register or interrupt offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
-- 
2.98.0

