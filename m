Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912498;
	b=kEhloJ8GCLsajJuLmCuBZk8cFz05B22IqlEUXPWOF+Z93bbCuNLstQzQ2A32YbcnslIS
	 GborNr8oRJ9+Y6lh0D/tMATWwpHaRT8gWDhM2yvy5fAX6EL88hIExEuiLvheTEhyQhRnP
	 gcF53qgoflNumwkUfmWI4KF44hp3IqP1WfLqdclSm0v8g97kMRyMHopOgep40k5qvht/i
	 gqmBJuob7wzP7K0la0n1ePQJWJVEwQuajQV5Y0Yo7C0pXdjGqZl/Q13zgAHkG/E7jtWhT
	 CElWMVe5naLh4kfT6bHHP6dx1642U66wsMwa4X8u2NWsxAxCdUbFEBRIoY0xveMkJ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
	b=uO9X0r68UB36inaqlPRxl52Tl15EoUTXKt8TnyE/F7DNRxZPBXNeUVt0quw57hoXcGyL
	 KiHxMaNkXuvzgDO3f6WWLsKdvN5jxCHhFRrSkHeadLRo4g0+NlmKAuFspMmJ1S0nRpUOj
	 YnondyxxANN8AxT5FWou1EYGnGQjcQxOUxtMKxpS+sv659702x79YKFy0BB06mDhcB6qu
	 jk6tV9ZirF/UHCv292DJeau3zgRuEZKBpnnmwg7mMcUfRNVyUYzRAQv7FfEtnw+wIJ8w1
	 PQx9sSitDuRxniFR+D4R2rIMhCLqsVGC8LJwXKxexrTWmDzVr1lOJrWBqzALZNnKCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E58E606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E58E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+QjHNyo
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7064125e9.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=C+QjHNyoXam4LYs0FO2Zz+LZircCytaTaE2eqRtWcWWDe6UGePyWLmrjiZIutbP4/Q
         95gaxWcDIAFJa+o62GGMlHPlhUYtKZfpvPUghUvBsR0RC81s2lP2M0DBIDdK6hzsYf94
         QEt9ffc5qhkV6A2rsuZO4mu8KXf3+lqMEhGHeaj0u1nnFzlNfLqJP2VrE0OZZ2L9Xs+z
         3hRDnEVgrazomrMzF9EN8SzrVtRxlZDWb7Y5oAJeaEOiUj3FOwJmF4z6S6kXxlGuys5R
         hj1z6afLZFJG7wulFd46CjhuCQEdxWcAN2TZ3TP4y6jf1SOsVC9Yf6fInokeSfQL3aa3
         zEHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=KH9u3e0roGCHrJiN+n3W26cGV2mqYbvX2YlC2OmhyA/xWYtJ4AxtZwLZhPOFx8RSod
         IsE/pMgz/R7npYpeV5VO4UU+kb55PF2gkosuGfldIVW6wcQUKLHLByUKdD9zTZhfNiVH
         MPi1u76NufemH3H2bYCfFuWeJkmiXJOrI26JaJEya8bwpydBpVlVbXSJZ364+xd6zRbq
         KPFWeLnbfAOZEuNfnea5/wLhclSxD9ezoQWH5ryDEf7nvWZwwvrzLreQ4aCt2xuDltfA
         WCmEValQGlNgzBYR5KmIEnu9GXNERuB37HshiFYZ4i88XVvfm199P8lF6rh/YnPEm4Wt
         kSlA==
X-Forwarded-Encrypted: i=1; AL+hErG4fDOzPJkDFXGiG8ReONTd7RqeqKj99scvoBxfZ39ejU2WR1VZQRPDm7gke1J1yNSH5uUvyavSkfdN@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fsgsa+goGAwyD7IJEjhYJvwnmB69iT9xtkZUMd6tXGBoz4dF2
	iLBR5pQU1SiksXpW5Qt6EOQ27npwW5BQPbVXZREyYxksZPT63gJqWKiO
X-Gm-Gg: AZFdTZfV2+VsmIrTkFK8WLQ1mSje8u0kfUJTaoKoOOHyZ8dRsOUNMD6BJz4H9Sg6/mV
	biJeD/Um6g0bzYF1wbvF6u+nrSPDHCr6Xttc/VtVEEke2Xg2DSTFeUbCFkrlZjfQ2x1ubao5jMO
	ugYbWCL+qr4n/reC0kI5GsNKFQtz0wMp4FRSXLRdqBSx6XlTX4sZ2jAxoWq5RG/f6RRJHL5kphr
	v19sEBd4cK9n35ym3avosEGkKSBAQGhAspvmVakbHcy7Qx8wwcEMdOZooEcnFM7pVlkVmTCktmR
	Irwuk5rK9M4pau7ucEaQQSsU16c8p1rY9TF5quaBVjk12Dt1NvERg7ZeUjTSrzE7pBrKp33yNDt
	E2WVIUUH4E9o46AaiETCYSqFrNxbnZHAETcWWcQ9Dg/dUWnw5wwCblplFo6hgeN4P4AywgtkoUv
	JWpl6ZWlH5ITOvE8SPumsZaHWxG2ixMmUtI7GfhSkJHVoPwzVpS1YXNNxBBAgBMCFADvVxEz57K
	M3P94JnO1r8BifsUNb6UmG0KEcz/NGHTmVQdD/sfloheYltZoX5RxIxDBgPuRWtbvaUZeky7Rx6
	rHr0fNCSm0XzIQPMZi3sEPXKUkvEmVq7iauHyoaUTw4iAl8EnAYP+LMC+/QqDTnVtbF11aCZqhk
	2YKDTVnlymoQsuwYoJDZFXQ==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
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
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1

