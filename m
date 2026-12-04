Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397062;
	b=xxbgyMGAs7fTneG40xJhHeegNPuTKgSlblj5l7D1TQQhg94Nt7n71METXU34DDnVFTAA
	 7xE4iOToR0YoFHWDSAFmcAmlzYrqj12TxRAqZWNX36O3kSgMpPAnqreiWoOp04ONHhnl1
	 j/OBGg2Otm4P3W/k0Sg1JIjXdoxjiNZLRrT5Fy38E3sDp1J6SGy78P6WLy5ycNiSIRqTf
	 TbJzutGyY8xZlb6InALZ9DtGY7kSvPHUaLCIybN3dqTFRDxbYJH4B28yn5D9CeZ7kZIW9
	 6lv4cnV/sWugqrURuqqB9p/8fYVcKAhdIFSrY9b4RBl1mET9M0E5Vcd3ho2/v2whnsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
	b=Zs7upRLZk/ztEQ8/680nAU6raCmSFtD/sX4HYj+Iz68iFE66uot9bKJLwIzvY2wnYyJg
	 um17XFGLoqRBmLM6NFZynZghWswLY3ReB9+GyXduSGmHDfXy1x2oIaelaHpTO9cxMIvaH
	 6mSH/TrP7E/kdNkYMurUyfgq4yZErJQ1FZWDrgRwrwrO5swWpzdqYSYLaULYZYpinU8Hh
	 rMQIvYruE7uLKX/kc7r9BhZIe/FhygrxvHXapnqtWGP596pokB0QQFe+06t87Fw/8pcmk
	 YHyubFYB/ImbGvAzlyhFDZNosO/ue/gedylPmh5/iz5S1niVIS+X7dcEOuvcBZKgM5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s8/bhoGc";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6660606A337
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6660606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8/bhoGc
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so182451866b.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397060; x=1797001860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=s8/bhoGcGB+6ys8aRbETYRXNijO35dCVN8S0g7d1FUzSoOMpyETw14QzS57cIPz7ws
         WfR5kxvO6P9LSf6Yav5JEPwjo4gE+dLLiwk/cMRxNHnAtcBoeFnfLf/BJFQs/g/MbzFO
         xWgGXQCup/VTNyXBrWmwqCnI2hZ+0O92qAMpXgQl/B4LoGAcuys0zYBAVlMf3xzadU6y
         ZdY9UhsMxfqRruecFNZ6U1o9rysHvTkDHZ5BM1XcgDe6fuFvfR+bUIXIbM462tfKtoJI
         TpVivKoeIgUlYA8NtRxNijojxOflc+yGijtyPK4TPqq9zJWrVHMcCuyPk/+YI70Ou8a1
         LViA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397060; x=1797001860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=An7pEFDLsckykWfwg5hzn2mXfvacQk3GVRpPDYN0neg=;
        b=kVyXiK7VWVaHYgocNH0MfBLKqcrKqY87JXubp6ey6AWgW40QGOC34LnySZpkJHcUrr
         ZboMJuw6QLLS+KfoctX/H6jljODiafbA24DRRebmxW0EQ+w0hj4ozPem2fcCNnFx9liW
         CdkKNBCzozuqvnM3vUlEfujwUvS0PAdDUoSIyMU2pxMZOAiRhuXo6l/23Ln0M0l1MMww
         YuESwHkMePO7mX+QmJ0FyxzgKYZbanxwdFWUa/ooheWlfSlvbK1AYB9jzW2gsx8zU6kP
         /OqnNp5VOFQPHqt9q2z9kB6G6oqKExOTEhIgdJWHVnRFPe4TP7SJND06iUD+75t5bVlg
         PynQ==
X-Forwarded-Encrypted: i=1; AL+hErF1yZzo+XDTejSZLWJct/0YckSjUNwH+vCC3E1R8rCcLiF9RDZKG/LpIySDr5BIlaVk8oBcpj8rlu7F@vger.kernel.org
X-Gm-Message-State: APuU4Z9V1odhEdYayOW3V8xdWRbEnKAR2NQGFnGq3qnuSYoOFyDkqEn9
	tf66voQActvyHw9UY1G/P4U5UpZJNnBVCtSIt5jrZmA6+28f+7SRiMF7
X-Gm-Gg: AZFdTZek9CivlyTNrlMEFoYx4m9i4mYliLa4uWvTTYkVQfGuygPhWYBpzE53sJu0TJk
	VQ2Rc8Yjv+X51RN3bLqenH2E/x4fup8ep5AetrRw0PmfTmrWWzL2ts2rcmtloynx8wkF7z/Zaur
	orLYogbS6j7mGxMTbbheZoeyTOR8NE3gzVV+fz778HsQ8M5IMS1S0wT4e6fti8Cm83w/3aXo/hI
	QaGj2AxRgaSoDRhNiFxDHlYizZP+A2e+PwJRDBqnZedycklBrPyynj0vqGreZ35tTFLRfMISqNM
	wTdWpCYKUvcabYjioLvtOxitJVxutOU3kyJ6+S+Oiy3tQuAkmvx3XZqoF7ACd+OQuZr8oJZIry7
	WHPKCmt/iu+/Tv2i2BXDCorExnGKZJ1922aMPFF62qr9t4TjAgfnAM9G+dEvPR/hDZXrQ/cXgIN
	e0pzDoGN9pXzaquKGV85UC17TGuOI4zsBcGHhXzgNAOsEkndJQGK+jlKa+rPVFgQ+M7fwcnzrRY
	+whJ7he6HAOTr3uEfdQwFVQhXJxP9b1dyF4/aZFfRT2PDsBrqBswtlCmGHUmFV2jWQFvuy5csuE
	jJ6o+WGVAZp8w+kkt/mWGXacoJZUBx6gGwfZaBuf05lfgZkM
X-Received: by 2002:a17:906:ba97:b0:c24:4128:c19f with SMTP id a640c23a62f3a-c5262489860mr172850066b.11.1796397060030;
        Fri, 04 Dec 2026 07:11:00 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b438430sm128254266b.70.2026.12.04.07.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:10:59 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 1/6] dt-bindings: arm: cpus: Add brcm,bca-smp enable-method
Date: Fri,  4 Dec 2026 16:10:47 +0100
Message-ID: <20261204151052.393800-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

CFE on BCMBCA Cortex-A7 SoCs (e.g. BCM47622) has no PSCI. Add the
enable-method used by the Broadcom device trees for these SoCs.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70d..53cea935e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -263,6 +263,7 @@ properties:
           - amlogic,meson8b-smp
           - arm,realview-smp
           - aspeed,ast2600-smp
+          - brcm,bca-smp
           - brcm,bcm11351-cpu-method
           - brcm,bcm23550
           - brcm,bcm2836-smp
-- 
2.56.1

