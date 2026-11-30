Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046408;
	b=FUG36cNuEghIzGGMt16sEkC9WzU/wg4ZDZYmlX0RQe7nWBh1zxAXYA7wNb8D4tFstUcz
	 +H92VtrxGdjdusgnou7I3JyGKUA/j/qWz1ZYjRNH8+PdFBOST5rkF5bpXf9lKmVzwTqWg
	 jNUpraW1V96tzh4W6UXRCZQyLQL2zX9vGcqd0MWHMGWOqUCX8ub3KCZiRGxg8Ig2B58gA
	 vO2C1aXkd3RN2xonNH4bM2MlElm5V+k8FJHdFWA4so7+mA9gfQxN7U4aDoO7UPwBmndYL
	 y0uxv1YRJwNmHqLsltB1lC1dTkwOOquwbXGmPeYafyQEWMK/r+KDp4eInOV0Wyggy5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
	b=DTGoay67Sz+YXOyXoJcS7Vayq9SNZQ3IDT1vYoqO3W/jGoOau+Z+/n+mBHod2IScSekj
	 5OIIaBCGnL/z8ClcMNzhZNU6p5RrKPmzo91ePSJYqIqYRrzKKjQUCt+tMy4xzhGXLzmA1
	 C0BRVAFiTrZr0Ei7f//ovfInco7Ow3Qm53UhJc/GSJRg4TwQPoYYsGFzefApEs1iXkxrH
	 tc36vA8yBTaIPUD24MEeBRBUZJhWj6ygS+ci06wuipLg8C8nQhCI3B0X66C+9QWnV9+5b
	 R8ZjbN2XO86tRAOGuqD77b41ILpCvehyQd05Lmed2RNmnZJmQIa66CC1DBrDFkhVCqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F9A606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F9A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+SfiUuM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso9258909f8f.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046405; x=1796651205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=h+SfiUuMZk8BbwUI2IWl9bsVvC9czHUgrjF7JOo/xI1ol4y0SHbSC/6kNggts4ejGB
         rj5E2xgj2FpvHrgkV3AYhW6cf7HsX2jsS2Qyrwz5MtPzlm0UOcIr1wWWJwt0NneP+JeM
         BRz6wiEG075+Cpehm4IMop+iFTKaVINDa+92z9b+RCGrLzRjkxHtlTcsojPHDrS0Kclf
         odn5/V9IE3UiraFfOrU9sjiM5LrFcd1mX9met3dpWLUHM1CWoehS99Q+tFvHi0AZxfSL
         pgnF19JleNzu4lrN5KmSK9fxlW0+hm8rjoIzg0GuNVj9wz3J95rcKNz+7tfDUJfZojW7
         AOkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046405; x=1796651205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qj41oco+fV9s3p+rSbInvqyHiLCYdw0nt/lz84zuf3M=;
        b=oO3Z8oNTcDfq66mctQXdoPfRUUqbgFG0KV6hr4Fn6XZTpv7gy06bxr9xZUepOwgEzV
         lT7vBiUWTW/K+VfqIk4Krwvb6I8hWVDjcDqz5D3NFIyCdvBpg4etVLjfipNyyzHgXjgh
         b20fJhz0B75l3uw7TMPcMXeIRkOO/QwKx5WFf/fxx//6Whurm16RGDTPjk4bzt77ny5s
         4YUCryRCLDOsQ4t1ZDPD4k2md/CrGUWUjwkvkFHUK8eNkZaAhiAlEkDTyuh8YIXfSFwy
         SHjxrwNOse4kC5Q+qW9kwNTyPX8Mr9cpmQuLbJDcQKJv3hA5mmdN+PqAVxKpfGOgLAtu
         a1Cg==
X-Forwarded-Encrypted: i=1; AL+hErH2TFYli+mbCo+RWAjq8YgAGVimBQ9iqWRUlO0X4bqsBHdW/3sYUcHvI46jeNxmUunl/Jd18bHONBmK@vger.kernel.org
X-Gm-Message-State: APuU4Z9R+Sc6Y0B0HYZWgpXhzLILVOzA2fdWyd8RhaHsHW3V4RlFGOi5
	rjargVBKFZTI8nGlu68iuc/4F6G6IrHfhdmSwAUXCSEQc8v2ihD8QZpT
X-Gm-Gg: AZFdTZdXhPWjjv+n803uVn2NV6dpOwJGNHr4nLN8pSxNrNqeIfiZp/B52gvZrj+Mk0E
	I9UoURNS5LCngKZPSYF4MaABJpERKIGyjbKa7CMR7lA+ICV1YfRIn8J1OWDqu108ap5nPvtNUQO
	IOmDtXnHAojZWO9B7BxYK5VzJbvF9g60g8g2ryV6DqshiEiTTFR7f9qxLtsGuPFYC6ry0ZKoWZZ
	ClmRNh1b1GVKneWBYLTBUAig7Fg+1ixydTARjghdYqx6CbU4btTrfZoir9rOCY5CKgQo3InR7n2
	OE6CcvLkbpY9DzvZAKGO96vjSl59/9Sm9d8p4NDEAxdukxy9lCYOE+w+7WD6SoiXipMr2wPjfFY
	9Q/BLn0cIqrA9sEEGhNzh9v+yrdLIFxXuqrNt7Rb1LIoP/eFjO+UJxFnrwuvqD0GHdOZlxyMAVC
	0E3Qh8f+BcLGepSIbDsJNQZZ3M2JhxoZpAMxZX4tSj+/GFdEO77O6bb4IcWaUkNNppcIc9Ayqto
	ZF0Q7IQcur3qdGC4JCKfk4IKg65guoDwY5M9wWG1p+iV8NXaQxA7uYx75pqZZ53J8JpxX+1G7FN
	r4RIkEXg2J9+MxfiH2D/1Ci15vUgsy00Bg7h5g==
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr690779085e9.20.1796046405488;
        Mon, 30 Nov 2026 05:46:45 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:44 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:19 +0000
Subject: [PATCH v4 05/12] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261130-halliday-dts-v4-5-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=LnBBJKb9fDjzFgKcPxLWG+G1ECrWNheGC13yLk2PP7U=;
 b=c6tUuELqcxoOegptaENauhi8EkPTQw59VHmF2UXlGQ5nr8g3xZFJZd4li8Vxmq/VjhOAL66CR
 MdchfyHGduACh+Pa83YitVwInYpaLuYqAqAQef1ZD3OCkrA7GRsbgSh
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.55.0

