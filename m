Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046403;
	b=YO1scY2j1CRd7ss6vwlbR5cXIwqM24jXPvGP8J7jVRJXBrUPClwPlICw66VPIj+/Nq00
	 QRbAKqonuFehX+KmdE8ZSRHK3QWwQtmRyWeWnO6B6eH6MrY0iASBkysJwWO1lmpSX1+6J
	 WEIxkyjBhGp+00oqQ+y+ZpWNoXUbWvugkaZiU+OEcBxXBs1tkR9c4if1VyycdFbFIuY3c
	 X7bo7WdIXvjeJWcoRQOQo/mYPamlQoN9pY7N1MLIjtKi3tWrLqmCfQ4XVXNonZxih6iZS
	 4fw8LPpdlNNrnd/CSi/0dvS5OELFmqFxIv10PyR10g5djJMT+pE0/ZgNzAzGDtn2Hqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
	b=WCxFxzl7lF6IrVrat8aqZ7+sNDXgVvwPVSS5KcXlInqDGXLFXLLk6ngRIw0RNZPwCyTJ
	 7ESl+Am2cDZZrlsdONTa6EYodXEGaRm58IGOoEsphxeppxKbZsRAYuBt2Ky8CgCGqFOAv
	 uAab9c1d1BiVkxORof8uiuoBU7NsJL7C+gGJl+k8BmHEeXwnyhLo9sbiWjH9H8aURJbpZ
	 t85oAXRCNgQAwC8lElqHVgjNUIQB+Dpk8Xh7SE8JprAehjf9xOnReZPW3R1X+iTgcLpu7
	 A4Y6IbuRlpEvsyFMPoNlNxL5rUBaWLz5wNhNSrQAIzFNO64uUfjl8Lb4B6ZzZSc9lOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz4SDoM6;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D774B606A331
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D774B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lz4SDoM6
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso9258831f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046401; x=1796651201; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=lz4SDoM6TAZPemjof6PfvgzSM1pMNaKQVvesoh5c19H8Ak1LwofwHmv52HypPthC5L
         qt6a/uiPcT86jOY8Zs64CBzyfVI7IISrOeZU8WdoyrtkRDPvsSCyXeFBmq6ZC15oV/AA
         4gtdGNHlkAr3C6mu1+3wwyVBTMztnMxyXmV9e4Xu+nLeohzge8NK5zkfGsrko8iOepZp
         gWp739BzABdmHhMIp2ZeX31WOMKQyxI6XjwyTat54hahZ9FFvu+y5r4Loy9DUah5Dsl/
         o3a57lupAaIxP6JOYmVZNAc2zavHAmvlFVBBmJli2xxRclfBNtyGB9i2SE6yfDm1qZr6
         aGNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046401; x=1796651201;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXtG7unj8KPVo5ZHcswWaKsEJQuS7Y5YiwYYtQMu/f4=;
        b=TLtvuRXDbkJwgUAVznQqTSHI3bHP9J4D6TrTewVuiaHN1JihSga2W+9COhHZgpaath
         lwcfkgDYjy7fBowdpFL326kmBvJ+wTpG8ghVqSZPd0sZJlw1fZN1rTedvKd5//vegd2j
         b3zdYdQstrXBUw9s6KEjcHHmHfEKMX9k7kGNliRRJA6HZkNaQpRlYBjLnORe5fgXIpO9
         ZzLiQm+KI5/O24FTNUtODc80TQ1mna2OmwRb3nj6s1tjKctlBP0oYabcFn1sS4DLea5O
         N9wEPVxrjOSQyQc6f6ddpxFBJAbqBsOKPEI+MYHPuWBntyKHQ5sC0HqsJgOD5ITsVMtd
         dzKw==
X-Forwarded-Encrypted: i=1; AL+hErELxnR0ovnlp1MzDKoZaS/kYoQDYnF7+MWxPWUSN4M1FvGr6aBJ9lDYUn5vJC5Nrp8QUT6YGduxYdot@vger.kernel.org
X-Gm-Message-State: APuU4Z/C1Stan5y6bv2nBhMRr+IrPAhSlzC4U+FdpX2qqQO5JqFrQtyB
	VhhzlpOVo4Zedy1do6YuH8WYr7o3J/6x7XzhNS6caUhhbGKiXc+UyY7i
X-Gm-Gg: AZFdTZdV3qHgLclQtgD1EObOewLgJec5Yx2oGBRDMtRVqwU+lEqFfxWL+pbWjdDr/RI
	vhu/LQKgt+ouXV7f2rgkaGFBdSt0tKY4ouRK59RvFoJbjnFbwmbTvape0NFVT7n6e5iUN6xjPao
	EroZX60NVdFHHlODPIcJzW3Lpt3iri8uKdp9+0rMfs9gUBWFT9D+D3uczamBHfPGjV5zxFgA6j2
	s02RkVecLO+DfLkIf1k3e/YyfDaX22G7hWtD07i3WaO0DFPrxcyMau6IaIMu7ERfUThvlwanMbI
	rzqp6IEHjL3lhhjlMxWPAbyN5nYrEjmONjF1ZYoDEzVOtRau6XZh18cEW0qq+P6n2HKTcrpsGGJ
	0y+FVUWQSNa4nmcKMfuT8UFCV72VaX65g+jJl+WcRq8o5A9GwqyvVsMsEpNmb++NWxl2Z8DJPNa
	9yYx0WL0T99a+1YNE2kTl2WnMNYHiZybDuuqISO5480yoKuTSpE4s56TJCbQT1fc0g45Y+VxQho
	icI1EgBo33t4D52+EguCc6mzdsPY4PEJdY6vL3s5UuC+BZ6JvXVdIYVgDQ30/pyz8mKIoBWXEw1
	wett8zP5J7VkrWErZ+L34nponKU3IOYhyy3szg==
X-Received: by 2002:a05:6000:2313:b0:490:50c1:f359 with SMTP id ffacd0b85a97d-4abb4d70071mr67707506f8f.39.1796046401129;
        Mon, 30 Nov 2026 05:46:41 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:40 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:18 +0000
Subject: [PATCH v4 04/12] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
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
Message-Id: <20261130-halliday-dts-v4-4-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=vc+yCVm63yJiTEyLJCU/ghFkRJa2TidHkMEEWzw/3Gc=;
 b=gWwu75RZh5tSMl+LYVXf2TolDngGBrpAoHM/xsVJ48w29n5sjrD73YTwLIcKgcOqmjyH7MKQX
 QbDOtEB2EWbA0hESSqCpNj6Bc8a89ixeBkxzWBxGFhFJRa9aDL0kdOb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index 661759b25064..8ff1db4a1d79 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -22,6 +22,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.55.0

