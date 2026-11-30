Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046394;
	b=ZBvPXxlKk5S4+bedIt1t4OH0vOcWh884oV7ns4V2+kwObPfVW3ENaTQXMR7HwXWqNy4z
	 ErkpUKzQrLQayMg4OJxR2eC8+T7XTj7+Gq8+Kh2ToGy+GKJUs7eTNzj0H9w6CGABR2va9
	 Gew2RJrA4UybNbs1t/R2v4zY/PyX7F9jHWNbsULdKvU/VhE72j0afRrv7oX4NYAOHEPPy
	 7GxDr2wJXFmmdj5GALgy5y9pmT3VbgoIo+Hl+p8ONqHcFl8BnKbDmFsYU5rmUi2uMXMG9
	 N0R2dKvLVB2f/DIRmQoCmX34sftI2SQj9C9/gxNA1IooT0kGuCdZnYhRHt5h/LwmtiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
	b=2sKDy5T4ZhDnAehf9Y5l7dVU+h3jTdUG/3fInGoOae60x4+hEFzvnMOEfUs19DSuKvuT
	 p8s2AzadcCX3woJ1sxMr0fDQUpBpOMs0quNe9ecgV98AFUrGO+/I8QoE7wCmFy6h4RJd/
	 iQivBFZi2a7i0ckvsG54C8tFXyWRqyUz5MU7t2pDNUsENpVOghU85Jq46sI73t4SS1lfB
	 85A0zaWe41Yxt1gURImPf3pZaKnbLX55BeJ3J/dgmrdV/8iFa7vPfrWKdOhR7awv5uSt0
	 zqaIkpp2wMrUSt6B6hjuaBKjOQygx/p0iMaIvgxz/7HcOBVnyaPZB3l3mtLPWPDYaqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F20EF606A33D
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F20EF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CkXwieL2
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8874753f8f.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046392; x=1796651192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=CkXwieL2zToU2w9ntxi7r19jOGgeuGQZOEHeYMBNki88MRBnJGl5onW0BLJE+CqPzL
         mMaBg6vcB96q1rxcqrsnBl7WYw9/UkWT0KD6Bsr4xHh27FX1oUsCA9CIh/mws+ZoIzWr
         qrEABDNGXU4eRtZ/thnuYRYpffkvkm8Llwad2vP4HEHW3Cb6j7jvkEa3uLlYo+itUqfZ
         lE5/Z7QXx8yoOVvxpcBjSQfq3yEh69sTPwl5mYi0T08OcJO6bSpIJZSX2ynXsH/+XJei
         R40O8JSfC2egCo0NnXaOh4G5iTHbyG0iYmW3ACeF/IZsA3jgeXVGo9gHVp6w67deZtxy
         LbTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046392; x=1796651192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LnAQsJm0J9tjLLptwYNMgJxavVvbhamVp2XrX/3IRso=;
        b=v4o+k+eenMp9N5MiI3/VzR0W+abH3v/36ZtRszshqzIyD+Imr+loHlQSTnC6Q13TUP
         q6RV8FyQ4OiGBH2sfkyax/4flvDDff0r5aZR7LK5I9/QlgmEz1eKTeq/LZEPBTD5oLtX
         i8yfN9fXbGO1L9cHr3bHhNrdzzBQEE7OQKL2XAlfNhtxgQVndk3d5zGRcgV+Ivsm/KG7
         D1ufa7SoAGanpA6eatyyJHnW+9MZYHBjzbVHc6IArheZ5sF8xJjUwrE9RYxbff+V8Xev
         +eP+cj0HGGdUu9Lkke8Ul+knPZcUn03X5mPjIGfyns1Plp7KZWolYhfILYXPszpaQdZy
         gSDQ==
X-Forwarded-Encrypted: i=1; AL+hErEyW4QSCVVCRTmX5dzTQHcwIaeV362voLP5R8h7NJt3XgTVAv1Vi9DW3MX7jOjTrvSDL/VuX0cIyDSO@vger.kernel.org
X-Gm-Message-State: APuU4Z8V4+BcXI5BJ7pp30pbrw71qyP3xGv9VkqGF2xe2yIUZT9/mbOc
	4iPBKBnUVIGIDEkdBKRyqQQXTrAM20jTHij6tdipno5j2q2z0nS70qEk
X-Gm-Gg: AZFdTZcP4xT1pB6Djo8f5j2VW/YtDaGFP+wL1yshQs5lnvenpP/qVkUSJBgfYwb7dcr
	ygI85gWcN7XT+bf5MJ04Es51nM7NtrRL2bdpTSkGkPcZgugV7f0+AHDXSqNqVadQRyrATf69MoY
	ZtY4xmraDlkOiv4pFec5GQT+PF+EjI2ooTa5FMgDrFTX2OuAA/o2bSyohRhfaBKOmX3JjCI72EK
	LSlKF7HvXQ9bypAvaXo2cChGIHSJjvYXZRaFgwAaFDcTKL4wu6Wnalpo+kaeJnzezByZqV3sraS
	WoCCiwPzqnGyWSj+8wM7smS0orL2DwQX+FmxzIGNjdL98rbeZA0jPEDnOavialDwTakJdeTNTc8
	i5yRHVpCQnPJDoA3cthXvIprRk8u/LuM3T1YsQ0mBe30f0HxnfSdOMyiSUu06E99m+9LMR4MF0X
	4MATJ5Y/yIfV4r7P0ESan29sYAHaPCyjRuI97fwyRw5c1r12wVNARx5OmFTJfBQcoqBk1XzhfEL
	5ygBQvsAD7vsPviHNpKhJqJGexwWSW/YGeyN8qGZOeGJ7x1u6+WvLMFggogwcNRfB7HshsZyR9O
	nj1q26l7E5YB7tOMIZ/4hyTuRlJU4Hi4+VdbaA==
X-Received: by 2002:adf:e886:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4abb2dda339mr49983942f8f.37.1796046392237;
        Mon, 30 Nov 2026 05:46:32 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:16 +0000
Subject: [PATCH v4 02/12] dt-bindings: arm-smmu: Add Halliday SMMU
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
Message-Id: <20261130-halliday-dts-v4-2-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1185;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=48k8tRM2Ds8B2KdX/k6MNHyKgJdAqOSEc8lLmnEqak0=;
 b=EmHAEYk0tLIuRp1WX1kdJqjZVydT4dKf2RLVskIX1tOYogdvwrKF/yvtlyDYKR11gA4oxvCJI
 aZTabI/lkBbDBy6yvDkvEangKCHG6/6wsOA6I9vTVItDLXdhbZMw7A/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SMMU-500 on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/iommu/arm,smmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..925afa8cca8d 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -37,6 +37,7 @@ properties:
           - enum:
               - qcom,eliza-smmu-500
               - qcom,glymur-smmu-500
+              - qcom,halliday-smmu-500
               - qcom,hawi-smmu-500
               - qcom,ipq9650-smmu-500
               - qcom,kaanapali-smmu-500
@@ -629,6 +630,7 @@ allOf:
             - enum:
                 - qcom,eliza-smmu-500
                 - qcom,glymur-smmu-500
+                - qcom,halliday-smmu-500
                 - qcom,hawi-smmu-500
                 - qcom,ipq9650-smmu-500
                 - qcom,kaanapali-smmu-500

-- 
2.55.0

