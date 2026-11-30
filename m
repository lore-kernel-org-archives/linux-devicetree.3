Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046390;
	b=KXXWKohqzWNyktl8Pjyn2MnYxBmezYzIyL7xvyLFakorOT+74OaN1yH0WQeX76q0LLJr
	 Cn5Z7p9D+yLM0YuNLg0GjKdsfIteGgk0U8EW3XWekJKtGTYe6SdziUF4YP1jYRPKrKSgI
	 Rpf4qHR3qvJtCeybZcx6vLuthuqwS2F/I5lCO0HUka5T2DwgYT4/wvUXpd7IvSrAQndbA
	 /0WGqEwYkMSCx7cW3nw1uicS6VIVojIvVQkVXy/fxo+tj/+0ezZCwT8Zq9AWEPJL3D76b
	 Nx/hVNudmTTdBNpFfIJBtdEB/4eTesMLBh4jmYWeJtX6oWFagx52bkK5OAt4nmN2O9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
	b=sQ0epOgj76Wgq1xpGwaPvPb/6HQmZojq6LKKvNlnHPlgSpUJDfoa/J8Sdy2bAEa8IA2+
	 uZc/L29mXAo2Er7LYKRhMURaLiTycQjwDIdQ4cxI9YMpPqPQc/vTmZwkFPchMfhMWp67h
	 QGThX0dS83/zLpofCWaMeEhdLRMSQuNN3R4o6MMmEF5NmnOX+Wcoxdip/gOVj1BsgupgP
	 LbFRuYsUjXEqa3EkAmLy8u3kM0IzIOefyKBrrTVZVDCQVeztw7ph4+l6wQMJmJMFLe4vZ
	 irmLe42fu5SahEUN7ZAtmQo76425brG4cCXg6kPWljkkfpIbr1tXCNYSa5lXfTWejsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QyYs7/zJ";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6A7606A68B
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A6A7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyYs7/zJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so82198155e9.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=QyYs7/zJHMyLQMp+LKAWIUiqwqm7YpQ3szrCbqcWdUeM3yMhQtrUQdGTIq1ys/QXlv
         xD5Wf41LHexgOtzDS0ty870ih8FRUFMGqmElqdXgRzhUq0TzCqo37UWPtLsnSTINibFz
         q4jbTEKqHXM6tPKN3Pm+M4Kg/yUTPwYnhdi6o1QzxL42SYMrJDAddYoyPJWbfgW2+yDX
         G4yREFcd0UruEPBX3T5gdDKijDbigNEYjW0LUDUfzaScJ6ZBEbREQfJ8GYEi/3MpICvb
         eJNlkgpdKrMEgcGHBMyhvxGnx0pFc6uv+F9jX55S3zraCX+lnU9pdvRPOkDpo9CETKsz
         DHJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=kWcr4CI1mO1OBx8oFJUyiDseVpAFMYG/zLo1nESBmFOnm6qbR0xzg++QiyF9IsIBxr
         ROM6T3VZm8s1WA2zLbuxirAgbthJWAC+KWrwwpUw3/Wm6SjF/v9yxNCR5cBMXZjC3fzH
         iYZQu7dD4r3Pt2gZv0vMoWjvNhxWfJ+63d7MD2OlNqwTJZbnqnCq6PNGhxkjpKhUV4zg
         K8Z9M3q4V/wwy5Tuh0oOEk7ljd67svW4Yx2mA2jJQB0w153cPuL9nkGey/5k+n2z4BP8
         THHTZcFzKQ0jdYpSk87iVz3cC2VJ6TZJ83wdkx0AI7z9NS01VCIJj1o+j8pMTFoZZyXg
         tXTQ==
X-Forwarded-Encrypted: i=1; AL+hErHEUSgs2t+R93AyvccCRm+S2XsyZVqjb6/eQyMetdYzXNvVnlRFbfEsdIoCOncMZZlU0TzRrsJyBrYS@vger.kernel.org
X-Gm-Message-State: APuU4Z9cm3rm1s/+Lb3s8SsKTtYvdvORXyrsvZTZpfhJbq3AHnIaTQ61
	V1DuoepXig7Y3ibkdSKJcYQoM6pelPY1dQdX/e6AbE9+nNM5WRRgvMM0
X-Gm-Gg: AZFdTZd5HDW01TqoQU3v7MbHeq32sxOuBXvUJQ2ud/pUDr6F3cKiCdVoLL/ZLRTc/7z
	lgGJ0Y8Nk6bT5uh4N3T9GUKnVfA7O2lFzTWpSWldql41gqQylY+O8RIWCvL7eUpDm8fwkiROlnZ
	Iigday7uaaU7OyPmjUV5Kp9w/b6ViAxJe/bmRMwrR79DE1Vu5KP0ZhMhismvCq/y3NCFUzitFE1
	HdUJR+G90rf8J0RAJhNVZ0uozA329Cy80HkxKMQNmUwwnIBOq5+7ajG1d8BqCVOvftCV+fWAnb7
	mC86rdlOgGNcApv15w7TrDUJuM88pn/YrM+9H73wbdK7V35E1Kn6NIryhR56JxoBWTb0iIVoziC
	lMxIsEv6OIl2sBNyZYLuXfjP7SwHtZeAKj6givn2jIau9eUV0YbYjoyDMwBk6JtFGq19LvbzS70
	oBzoS3rPGzvZeujjCtXdIWCCgo+b0ND7AWB6aPiQxKj46SLJbmXyahC7LVERdwH68IY6zS88JYe
	alKJ8knNHQRilPdCzCUZQyMQmKAhA3y/LCPmFTiT6KNqJC4mBIMQoh3Feur3YikUb+dkMQqc90/
	4t4SASUr8oIaDqVmGWkZWst3uuciNUY2lN9R5Q==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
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
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.55.0

