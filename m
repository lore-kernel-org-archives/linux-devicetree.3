Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310006;
	b=lk3/SfDxrHNnmu3BGM6B0er+80PLW1CO1Fi6Y/eR/1++rSzQcbxBeRMasNi8HwYKPuMN
	 wnunDOFheo0+QGCZOxhRHxkD3aRYebb7BkJy0gdSX79RFg8hqA4CADvRCnjKdwQfKsTXU
	 VC9S60nv6Dl9WPA9aInoK4Rx9bm8ltJ1aDVhs9wpLwlyXBnq3L0d/ROrLieN6NCUMXhtV
	 dngANcYaoj9dAB8Lse/lwyxdtIDqwqyMxJ4qic1mmxOpxfUf/NQwu/lsYEym4U5i4WDfm
	 3pF/b8zUCgYmdAqBHht42F58K2EtK9e5R0B73W5WgXSn4NEqC+GiOFXgybufV+Jtksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
	b=xF9ogfxy01tVwoK+7V+PFPk5AiZxhlWWruqgjdPn53GE4tcMzny7br+wVm/5fKdViVwM
	 NBh+NuTZiOKnq+UXfRO7mqzlo53qP6FKq8D+Dgc/N+K0yHYF1aIn0UatpXBCU6oaE5wk8
	 bapk/xPGOm2ZqMhhzoA9ZWalnaD9XydWfqg6Tx0z2mghgqYOe1x5pzbhciejBSpu4ntgA
	 5wjbN+8u+Xe132AAgRtQqzG8n+AjqgOpk4xewPrUxJHGRBHjs/c7pxuy/0cMXIi2iUPRd
	 IV4O/OimFc5BaOnoOoIP/q10/Wow4IUkxyds1kwGkA+/KSqI5djcaBiZqVKnMsc5qqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Gubp2z;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F976070A8A
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 15:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F976070A8A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3Gubp2z
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so4429803a91.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310006; x=1796914806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=q3Gubp2zyryIb+gbAFVx9rg9Fnm7n3seuSf39x2qpidWEjRg+UFw0dGpbWppf+jv0/
         2dmiDTto1Ye9zqeUDcxoKL0LeLKpVHlGrVb0KojqXHOtmQt+S4oCyvpWDvc8jiZ08xpI
         5kGb3EHCVX7aMR0XDsUDFZTgBBHGZIjppsZEXx3pIPDvrNPTqcskrCJTVU+nJk3LMCix
         ONfu/RWjdY0Ewz9jlS6zF5LdX69tFRkbLjWmHwpbHyedkyDye5Ky5+DVBIMkvv/9HFQu
         FEC7SUMYfzLDlueozKN6HuXb4WF5MX+IKS9bXiRxTu8YT2Woe0hVbwzKIYSbvk/gMwNP
         kdYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310006; x=1796914806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NL/Ep5KI7UG56kKA/JnbqRU8tbkh6S34qETNMKDF40Q=;
        b=WotSHFngL18OXqqBccEo9nPU/j+dVi81JmPzH2NNVBMVPT9FZ4ot+jSlkCNvBV/QDZ
         KHnY5dOCpAOCXx46EsXJYGvSRle3O5zRiU8Lft7SZkhWCz+WPkexLRWVPDbFVoIDinIk
         XXqy8acSjB1fnWY6XORxubCY1elDk9cJ3LIIQlkrRMCj/OtEx5EYKI2rVkjfSmQIgNbz
         XoxFLRt5uQeMFq3w/XNj2uDO2aqYMpOHoO8IOdSbooUvvGefJOs2/FiwKJ9ZyZwCNpR+
         e5PLpsWgM/zrKxGG4OOsNx6kDe0ZaRVHqoiAJD8W38Z8Lx4UARmhjXLmdbrsrPlewwjb
         /UzQ==
X-Forwarded-Encrypted: i=1; AL+hErEHAg8Q/ICXWXg/U8UxlXV7SvcBkbuBB2vPx3GxqxdUJaXdvgAxSNefvoJRQUn2qb7ZUy1nASmVAM4s@vger.kernel.org
X-Gm-Message-State: APuU4Z8RXydA2w6cEBUSSKB5PejAgqqh6V7MgIttwAQXNIYiyXVRGRY4
	cf3xy4CZz6Urry/4eUbrkPR9juyDQ4qj2jWVsZKvysTCf9cSNJGuPJ/L
X-Gm-Gg: AZFdTZfGb1TW55cXdnYQe1U4RQzttnKnyBn6Pe86jjsA+UqVpqlAtihSp1MBK52boUz
	+M4Uh+3JX+E+g6I1h6lx60yFhRaAV9YaRvTc198bi5melGiJ9kO1QpMSs+FOxVVQGnEbXJyyfeR
	u8hQpwbzmcR3yjZFtBixsHmIAQFcV2RRDiAk6OksNp6xATqGvYhFJioENqCjpkQYaGjclTUTtsM
	NZbZsj27HOd2v0smP7Lsa+HnnHABwmFeLirOG4hji8a7as5ZOosOe6mVMj07TDw0IKRd83Xll61
	PlMgOXF0yI3aSafLWQJPeSD2qYDQEElqsnJRa25pDz3jZTe9usEgwvF3Psyzr+wJzbt/TveImLy
	hfC1NY/ZPDGk3WRchYRhNig55EWQ4/n1Wb0zjY0zP/FH/n3efpF0R6/n+NB2jlk8c+Nd5qvcj+A
	HS8KCHcNtqIbD5VeExuUbTRJL+vc7Cosc7oB686toEO7/yYQh5miHJk4KmjHTfs/mPsE6DnaY+S
	nYH88qwoO6xZoEYmuuTR+nV3Nvy0Iasbmo37nmoCFkvcGfDdGRdBKmit33ON9UFcXkXjkCRwIrw
	gcqu7HPTjz8cUNtF6lbylaX33sEOx4StpYyT
X-Received: by 2002:a17:90b:2c84:b0:3b4:a90:7f2e with SMTP id 98e67ed59e1d1-3b41c7c4e5cmr46517890a91.5.1796310005558;
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:9548:cb42:810d:3937:188:4f69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm4713721a91.5.2026.12.03.07.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:00:05 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	leo.yan@arm.com,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm: qcom,coresight-tpdm: Allow arm,primecell-periphid
Date: Thu,  3 Dec 2026 23:59:52 +0900
Message-ID: <20261203145953.1889-2-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261203145953.1889-1-26rote@gmail.com>
References: <20261203145953.1889-1-26rote@gmail.com>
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

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the Kaanapali DCC TPDM hangs the bus. The AMBA
bus reads them to match a driver unless arm,primecell-periphid gives
the ID.

Allow the property. primecell.yaml is not referenced because this
binding also covers qcom,coresight-static-tpdm, which is not an AMBA
device; primecell.yaml still sets the property type for AMBA nodes.

Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
 .../devicetree/bindings/arm/qcom,coresight-tpdm.yaml          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
index c7301f1b28c13..7eb49815c26c6 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-tpdm.yaml
@@ -83,6 +83,10 @@ properties:
     description:
       Description of a coresight device.
 
+  arm,primecell-periphid:
+    description:
+      Fixed peripheral ID, for a TPDM whose ID registers cannot be read.
+
   clocks:
     maxItems: 1
 
-- 
2.53.0

