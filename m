Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601216;
	b=F5ofgZ6/l+6etG64eyIqz33yJil67rUdl4OpD28d5QBb+mxmXxr/ul+fs1cs8HrTNKMC
	 pcEBQQNsKJrZT8I5faJ/mDLcrFB6gRRxzX7+1P3NCh5UBqZ+tk964rr8Xx0YNpgeJo5cc
	 BVgAZltOiGRX1Xa2I3yHCrAab1KOn4o7ORd2R+NVcIRAjki+ln5Fxs9fvWaldxYLXVr8e
	 BdM2NSBS/eYKnBPaqQlp2/Cxx26AOTaifTUbK6NrhQx2EO6t5nr5nDd95jKAeKbim+kSz
	 24S8qHo2jwqcmAr4KAmOwAxzvfx839ouAGyJfe1uciR8nI8j9oCsQPIwlKMwz3DRSgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
	b=HJ26jHV9+XV3yR2nqlmeSOdzdth60t65xsXOslxXMEHKIupoCLUKAMv5XO/9GfnoXjGS
	 mkZyfiVONH0GhyETD0zFe0bmwMgdoocN5wd0D/BdRRpfwclkBdowSrlMlv8z75nlHNLWT
	 sDYR4MBBqsvpOcdGpayEQ+I/SQhjcIlvLTyjsAZROgJ9gkLU0Kb4UFxORxSe+K9Jz4S1c
	 ZcPVMnKkuMvDsEm4+eYb8ce5Dbmn12pb8+0Mx/+6o5kUAW/E7VPRFMWVL7a8aNB505QTT
	 iuU9YF+T8iVye7Vy3wLJdusYyHlbtzb/eDBodg46b33W1Y1bYSTn2iS/uAwpKNZQ3Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E37A606A333
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 13:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E37A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5678b92ac1so288044766b.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 05:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601215; x=1798206015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=IdXycqPpKuYKEK2l0Jiqgqc56mkc5O/H14mnqY0Ayf6S2h4nBAA+pe+9MZhiBzl/8G
         639lSKeGiJ6miENBi6grKwgnvprjFsntVXaz/iVJSJAnRM4RbMaa38bRLSqQ3t7mkCIV
         1Dyq6OM50vUvjZ++WBq485EGZ/zmUTVK+5V/RYajalqlemEvveRyscomT00UL//VwK9k
         YUBf3Xbta1HQ2gIMa1/JQcueFMFP9zLaIPELaYWqisin9W9bbHyZT6c0yc5FHTtNod6A
         ImhL5ReD0LdV28wTl5WyduyGgO7q7vM0VjSsut8rz+/Ou4kdmUjNeObcHiBJb60UOH/M
         mWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601215; x=1798206015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=faAZSdit8rUIA3vKi6nj4BDcaH8s41C6TyxXj3PX2KTbxWEHJ0c8Bvd2I0B3WmhY8g
         LUaBIQfWeO7eZUotRT52IvSqntcSjBINd67f7Ml5O2647g+xYWCtlSjoocaSARhvwWEj
         gmoVr5g6WNGKVsErj5QPjpiOG9IzNlFIZ1WfVLN2Odbp4j6z7kjHpIyvi0rJWl8TH2i+
         DmUOip/vHivUjlPRaBQRxlS3CrrCkO7TQ+O8mEW+45mZJp9S4kgigP0qvSyLXut5v+Ly
         bl/IQXJmiieBYF80mYYvJCzZy14pea2xS0jyFxe8sGAJ4BFDHNK7UIdyCklY8QrQ76Yo
         piWQ==
X-Forwarded-Encrypted: i=1; AL+hErHRzAAjAzXAmGAU8QtrzqhW58kSASV1aRdj7p14DjTXmy2I/OHZWwpStUQYnxVV7aMIUElCnUURcxQZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHibGPCWj+9UU5fGD3ZryhlXIlOVGZAu/UhfkoxcCVZKU2X6weo
	jiCkRrq2MvDdFipHL/Xx4rEFUyyJxexrPZsvuNXtV2YmjhDxQJMVsYeTvVzoRQ==
X-Gm-Gg: AZFdTZeRRpASB92aPC0vnfeSFkWlQDWvA5kfvtrxgjoIKh1+uOFeibltsCmEKrsxcuS
	3qIAsJQ4Xl97vKt29bZ7uTlLzKHcV6qoISiBVqMx/5NS+Vs2seG2vb3GsGWuq3sxR6J0wqTsTzT
	z2bcSuSAgjveoldryKfVOPB9AAG7e5GtcHQ0m2xGeeItCdmAP7ujrMh2ELYASpQYikHJOJTH5jl
	84ogdTeEF1S3npBkFfT10Gyi1BI/olflOzl77SKUu5EDW7XSlckXrwXtTgNm/dpkDfy2cHpvRvH
	cDU5kj0uzhNpZth7lxTffn6LnyElAZB8O1KyToqQWft1JXf7rGoizacWHubtPJk88FP8K1fUky2
	X9Nk858fC91zsHMmWEiQtvB/yCtQ6OU8QA6ZWrWM/XW/83Tb3tY00scK5OwyjvA/iByOd7gfI52
	iva0cTAa9VLYvESPiKRBiW2+xjHOs0a0i/VIhh1A76gdbv6dyDcOkafw7RzSIoG8fTymmKsThO7
	0bJWKV+INPzTWuAM95cy4b1AnAc0sir93BLHb9eUHuXR5g7E4SGtucQokWzRnO1wrV5yDKY1vXy
	rf777qgcjA7SoQD0syhJCyTmxcw/pQPrfuKHULzGi9VmxZqNRT7p1LGnCzjLQeKm
X-Received: by 2002:a17:907:968d:b0:c59:8ea9:91ec with SMTP id a640c23a62f3a-c598ea9926amr30766166b.29.1797601214631;
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 18 Dec 2026 15:40:06 +0200
Subject: [PATCH v2 1/2] dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA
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
Message-Id: <20261218-sc7180-gpi-dma-v2-1-60700ae295c5@gmail.com>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Erikas Bitovtas <xerikasxx@gmail.com>

Document the device tree compatible for the SC7180 GPI DMA controller.

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c4201..01766475d1b5 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -36,6 +36,7 @@ properties:
               - qcom,qdu1000-gpi-dma
               - qcom,sa8775p-gpi-dma
               - qcom,sar2130p-gpi-dma
+              - qcom,sc7180-gpi-dma
               - qcom,sc7280-gpi-dma
               - qcom,sc8280xp-gpi-dma
               - qcom,sdx75-gpi-dma

-- 
2.56.1

