Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046411;
	b=SB1MF3JdMM3fePA4KsoicQOIz08hSWQZxDIkVW4aLCR1uyPXjUysDKFe86ahLgzTZTqs
	 LdpOnDWv7Z2VUgtjGbwfVp0tqDsoI+jkfzl9HFRQvHxAt68OS+AA8+UN8+RdtRmvzRp+/
	 VphKZgPSWHZm9EPLIP0w2IqYtGpbhibg3M9SBcZbmHVP5920R9rtfVfVjksqqMWmoqvDV
	 kLGqUnoOxxi/c9LpTuCgulwfpmo65b2rgLhNYqYNXFYuAom5DM5w6TT6QKV3gE8OH0x0/
	 FPC5fckxTL2fK6ofYh/B9k7PtA8qbDujlRMifghp4QBdfR3FAohsh06QX22u3XQGtVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
	b=fwTDQTqL3iL0R/1o+jSX2qSE5rC1pMuThXJeIu3YZWj9gbCN0P7pMq4OO7JyUqLDX2v+
	 WJqXyY+T0J+i0Q7uEEeQgrQK4k4hnFKVwLrA/JO3/jc+4/MWJwj4g10Z75yof8vUQN28z
	 dO6CcC6cEr1DAsSfk0fcATktYLtdiMSWqXkqCv/ArLh8U9RFzxNoGuUplUMkmG6Ga4z72
	 FeJFzxlpKWSkZo78yxXpl0CHMF8Q43l8nFJZR7OafEeb4jAenRelzN6/+0kLPKSjANu1z
	 GE4/WTQnIa96BNstdu3kVR5ZTB2xzFed9gElIOFFJl3hJ6ZxR1oZLX71XCMy1baFiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9B0606A32A
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F9B0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb549so376540f8f.1
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=YQfBVZVueFSnsWJBDh8U8ta+qPnR3UvmUEfK5SgyWC1f37jwIncDEaSmnWhy/ZRuJC
         PFJLeigXJGHZEJWjXe6EAhg7+TMFSBxSMVqfuCO3JjGQK4ojc7q4uvkgZFtOZQpNjXqc
         COLnfQM4KOGFN7iz0uSNGnmzRDNRMDW/DIb5hhHgOFhO2aw1NY5QKYjBRhddXsYaJsjK
         CsF0VN5jDvOrJh8rqWlgPZVolPWQxZAcNN930SNDFq83YHQ4GYb1/neW6qxOzKz8td/Q
         IRb0mb3iqOUvUbudnBgaSfD6VyJtuvLECz1rz5806oi7vthewqUsxPgQ0aFrO9cq8kbZ
         ajyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=xjNpfMofmlJ18RqpeyyEZX/jxGh0RQOcmIZYS5wndPyuTPa+JhWAfOUdaDY9uAdSBU
         l0pHqPIuRib9v3Ny6JAMhfW8xzHzNhwagKYdaYvDX+acTsHBIO0XN1kUvgHSPIxKyPAB
         MMrNNsQtq+0ZUbAHrK7buflTjhM7UXeqHQ8+q1ntmJdjXahtyTsvHKjXT8bpWe1+HrsQ
         ucE8i74XpTr+mH/1zsjYf6w48fM8zQnQGyTV4f5RCcItjJArX/rC8/1CbnKc28vMvwSL
         PuGogBQtq7qIVI0TCf/rJMPsxcq1rbsoGDz2gARSXihJZfjBJBSSEwiPzw2WNqOb0wHk
         6Wnw==
X-Forwarded-Encrypted: i=1; AL+hErEbsCeMyv5YNCiwCaK6ac9VPf4ubc7b40k4dD8DuvL0gWfn7go4VuDnEO5Hq1ADWgW2AWz8zklEW1Xf@vger.kernel.org
X-Gm-Message-State: APuU4Z8qG4YT7RqiZ/RCfGdSo7s3+8vW8uW0PxOOsL8fBQQR7PNF+VfE
	17pui66sOPQwss/ZF/DSTOIYdDdKUZgLlhluUuHGRuvsQFVZf3xgSF60
X-Gm-Gg: AZFdTZffSHBkryMtjlTYuaGu1i1TGkkzAE9dfPKujxdeOuNTmVT0b4Xk/wqdQrwm+8x
	HleqXbMsZ4DYeDhREL3x9n1807gsjsiPYEMStWhZsAdP3mJyiN997mJayqZBmfnbZQdoWdUYSOc
	enAOkrcIabEtr0T2TQ0Tq/W2cO1fltJ5TnlD3sHMb1zAzvkSdalg+Aq/2lgkperi+j1EbHpxE5U
	TRhSUXqKymhToW1BWnFqLt/3fi8t3mM8WTN+n5OXDTenR8u3SjOrgxtehmsV6UeemzEBEDVKvlj
	yZSXE4ib2CWE0bg9s5zWEYURke6fMt6FeNmyJSGXRWYmXvTdfWF0weNZteJi/+x8rJinAjWiyLY
	ApghyVw7JXL/qikgl89w4kMNdgcD/d87BaadCiM4A9y+QB0wp/QV0baEQY6hi+YENIdNxGuqsH9
	5Pp41W46zza5VZ6CqcQwpDUNk4cee7+Y2I7uKia4AWj4hCOOieU4wu1rqLTlHoyBZjbxGFJ5EUO
	P9hn9m5bXOtRvvX96KCN78cBIR/zAwtJk2ujY+QQFxLifVX/NGC9QjNogCu+hT3M3tAVHjhd/aC
	jm52fJaNnRK2vUS+TWpcjGwF9RT7tDXUP2kiyw==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0

