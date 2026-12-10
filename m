Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912488;
	b=jicP39fXF5PCXsrbA/klcPw1KlSjQesXelPYNKLKdThNF8tAzyuknfy9Wq+PUHzlvH9p
	 EER6XCJYaX6osu3hpmYQkSZcSFmZYs3M1NnbockN4iUt0/baQhkCOiWEMm6lq/b5Sgnv2
	 nSRqxZnFc4Br6X1fjsSQgaJrt5Rag/k17L728f8o2nKDczvDdeYIsyeLivmz0DE7cl/f0
	 vEVzAkIYWdLY4kEACbNeogwk32JK9yH5rv+923DCmEXqmP/nvcX1iDRc4n7JNHJiOvUEM
	 G9ZywKSAcfEIyhhmOQBFXbCZ5TWVtVY5NpcUxudiVmV4TfZUJslH46E8ULdxKFyB5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
	b=p42BTdYQ+FO9xMlBKbMv6dZnJTe+RkMip07PsSlzCBLkrAYgoJpxVJ9WLePv2RpMA+0Q
	 nSkYeaYqb7gnHBlrs3QhoW1W5FrGWnOhmeFmzDiAO6+sW6yM1GHkvOHDruVGROThdtxUn
	 YsmnN+svSOuXOPVXNAnDcKFEkbN4oEzTMPEf2oisu9raOcliyjjea9+v9FFFSgENvAEem
	 q4TA1a8AvJm38M8rykXMlUm9tcPVcqR8INE3gB3bxhec9+1toVqp+thn2yf8pAlMH8lvV
	 CBo938lW4dNWPfDUL2botLpohwnXYktK+wmfBsqU3Erz5YVRdFzjA3H7y/hnWOg7OIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC812606A330
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC812606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT3F78KU
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so8000615e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=CT3F78KUN7w54BC1FkFOL9rNrRflEsce3f1t6ZkkNkLdUM60MEpm5+0YNMSt4rxqX/
         CDVW5QxysHhdHf4YVAIO3382u7LxzrUO04TU7UQ2D7VBg7CvQUVpExYwyFzlOqom9Wdl
         /hWws1z8+xuK4wMJ/UdgPMM1Y03SK6FWW62ARf7XzOxzuvdHGkPB6KL0NrVe3uq8QJV+
         2oZ8R9p+ziRhDGcHHMrUubbbfnktoJDLxPzHL3QKJ72uvNc/+Mz4D92q3hB3ZaqzEJeA
         0d+kxLZJOSS4WXGE1WCOC2Gr7/Mv4epaLXhr3ile8xSUaQQ61aeJbeCgGnXy6MHfR+RZ
         u5eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=nRBHjIsEO50e8C+08YQ99iKrBBidAzChgdK+VGdyRz14E4gfqV0CLM80BygcInOGrN
         0FV7uOucCOJMkF4mbPTDNHEzZ4qazai1TVgwDRFIFMF+6cbl2aKyrIWEBKjGlKGQml0T
         T3dq6VbujWxSjkFqOfCoeJ/ZBVwHjKrkdsydho1Yonlx/S/BbkMKqwwjANKLuWhdfck5
         rDUqzRkeXUnY2A+C0wJ1FNRE9/pVpfIDtd8mPAYfa59nTTf8TMCcYykI5DNWLFlcS3I8
         gwvchwasIa4C7bVZKwMIHqtTvjbGD/LGJ2quk57P/u42KKb7Tp2EAIZaLVxHYlVAalE1
         VYPw==
X-Forwarded-Encrypted: i=1; AL+hErELP/s87kntcuKXrmsZ6q0+tsKGDreRttAkYE1lF4yVNsNSfopKmeNfHBGU9xbQBGlViRJka6IyoFFI@vger.kernel.org
X-Gm-Message-State: APuU4Z+hOt09Ysupm0qRZJy/z+laofEtlQV/nV8VereWy/ZPDvWF3iZE
	ZBv2VrggNAxhnWJzebwxDHWes38eyxoClppEYljUrVD7+fCVHaEXT2aj
X-Gm-Gg: AZFdTZd0XO4hhYDMk9MftAep+GIGSBC7s4wPiPBpyaFMDcFQrLxN4w2RGzIug9+yJ2/
	Qj+1whkHjPJbCtUjuXAc6SaxjJ39M8CTnqLzy3w3zQj4RGjU9td8tkU/b+F5tQpdIRdvqOAuDcp
	yakOPFDbrqnLCVwg+Lc0yz6A0Hu8Mwsx9NOkAxUwEjFEDzzuATkGyqAtoU2RcuolNObAUIr1wgV
	5hLp8quiPGFJ7OS+iVRGKR3MK4AMIjxbWq7U4bLXHcTvLhCNhgtsDVWp16PekYjp4S6CF03m/mq
	8gkvgjzTmcrOb/rX96Q0zgbfxZnaPLsAlKkX9dwgMt6mm6g8yRxfGffTZeWPm8Zt1o2cjR2a2aM
	V8xHhrQi9lJKgt2sONn/8LLbkddLWdT9VhnxI0avzlXi6DO+NrOBQeeB4iAFXAZSQ3lJ22EUCPB
	Ux1fnCZvOLjOFOYMiY7sR4//UrVTZ6BFGa+ctIFFa1QzOkYCXtOxLgdLbgX4nBnsMRSGnYvB3Bw
	QSbNeOUdA2HFUKdQNgUcAtjPSIqJ3034sVmXkFKsVfMMUlJaXbbd6Sh4cL1UUGLbdAK6Zc62ZvK
	c/446GMk/RyyTrCDsuWvUJYLPkfCm8sGWdv2F5NGP0VoKxENk0WxwhPGfih23ed9oWwUYq1ltbA
	K
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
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
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1

