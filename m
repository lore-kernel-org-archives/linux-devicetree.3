Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912495;
	b=b1ep1mVaL1Eh7mHEdMjug9vx94nEQgtxYe4iPryjZTT2POyDgyL1AObd0vHy5a8gBup+
	 oLT3jmrAHcsfvg4BByP6SYsC55h8HP3dbzq8Tvy+Om5eUt6O1bYsb7ldsZZze3Fr7T9fa
	 safPscdNXdUU5yaufNQ5sueRDMO6u6Kyb8FLYDMIiS6mSiQ3Vr69IVe+SBpckYngYMuVJ
	 8pmyBW91eUYTH/eqv6BzeHsrLxXDrCND9Ktfu+LQZLxoLzsj1C04uWEs7Vo4TK0OO1mG+
	 uRv5FOwSosy47QwMK5ifXACFej1eoy23qWyUrZ6+LOd8qluvkiC8fDIalxcye718jCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
	b=tQSt8K915pO/lOUzA+zLQhi60WARgGnbUePEE4/fP3dtc8RtzDFLslwbCMxOT8gMt0oC
	 9RwWLK+AqTFXmB0aeMBQFD7zbwkJl5ieN7PBVF1ULZh216auEdj/1A0f3HK96LfokVof2
	 VmrnqLGLidy4TauYyJYW3Ak2HeX3x3NbjCF0BXrsjY777ZId49F5vmz2C0QP6yY3Gnm4a
	 2xn4ZlBUjPlTxP2oWIY8tsr3JsVxlVvEd3L1tQYh3eEEyP5biZfGopXcxIOf4JONXzOpf
	 +zOKnr6xZWvgeaVEzvpnttE5FK700NJV9GbAKzgZWRZUimccdyoX3WPQ1ZtMGi5tHQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F204B606A696
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F204B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so1388725e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=X4pIxQPXky2bY7qYF+hjOD78NdL1ELGF8FtxOxS9KyGGUBkY9w7QGQi/99oQTUMz4C
         6CaHUk/1BhGV60cahmyRkthys5fMIy/uJW8ScDhv/SXLWtmb2I/eNDOprwSDg8o4mvUH
         DxaPyH2YFVTecOJqbzoafS9Zkyt5Ggm+Y9ruOvXyexikjA41PRgP8XyPbdPFr/VSDduE
         XbZBk1uNLbMxXmUbZSbnoQV/z8eHaaCQF2mgHJVoRmVWynQx7hSWQzQSvvj9aaEx+WGY
         mLXivvr4LTxQnYhDTn/JmxgT9l1B7gXMT72bY4YOWsHfW76DvlxQLraCioHAI3qH+VUC
         ttNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=E1dsW0Wqvl1h6GVo4t+KYz1XzWOvi9vMBvJyqUQMS8qsDfuayvdXCjHtodz/JUCZ1y
         +Tt8IR2XfLhEWU5z4e8BbF7CZfhJUofxlhurlwsRBW1SKC0enGWAcRjHFRhwyW5EaDFa
         cIYGShbRw+0QV4gOQJ7ME4Yt2wZINU8cV9zDR6v5JL5aE6JSr/9me8pi+NRjkq5zJZ6a
         CA7r8+yY5BcBW+GFKU6VH7IUxfJzUKo4T4V4bdZwxIgVZmxndnun1rJ7tkH8cr7bEcTt
         WDs4dQAlHl+hwzgkd9oJNG9Jiw98CzqxNXP6HlPDCnBZGiovfhUWwKNuZFMJhswOVMxn
         BfvQ==
X-Forwarded-Encrypted: i=1; AL+hErE43mMsUNkjmqXwCJS+NsK7938LdNHoQS+s39+2ns6dpsQsr4ykbRzw93jnUmjfXQjW0wNjiBGE9l9b@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZSD3tWT5LJ4R2tt4PrPzqjC466q5s8GfRCoJYxVQ7p2NUadGf
	AjKGDkU74DnrRDyCRDsA/lnTkiOp6hMomT0waUEzoYW2dblkD4YC3bil
X-Gm-Gg: AZFdTZeLo2jR2CnGJUm0IjdcFlHgyYBK9AMRbi1DTLPC89r0jYzYKwWQbJ42dWixKbt
	OUNLHEt4GS+rdsNF9hMVRq6A1lTVcVCyM2kKcz35KphjXGROlj5g+dkgv/7R7xcLj3Jw0Znlj52
	xtXTEVc89adQWAs3wOaSAjautLHaBEs9t8Zh+0XS5u6BFFFN3991KnBYkQ9gpa2+B8aiYr26/CY
	WOntZVg4u5XYNFi6ynIbIF+U+V96Ru7OLl2YvL5KsbJMmTh30NAclinveUybO2zMkIJ3H5Ofqrt
	XVoErte2iMwc7XeKadn5tYmU8G7X2J1zm/VTtHrcwm16zozHe2lQ6n5C63H1kvYrVPx9EMs4wYN
	tKqt8498ZIxqQ+6ffS8IYwOhLMX5NkmHq3aL/iZPHqfncFJNHp2DTnFhZ8aPVK6/D6iYj4+/uvA
	EcugL8+3mOzHKQgV3OWWhtGyogfCpO/YoIFtu00c4VgjiEfH/naQcZKnjBK3ugEGV61ktGE84m2
	+bwSYyPAnvUNqCsz7ukgqx58xpIs4DKkVMIokg2AS1+9AbrV7TnAru1qYRI4mlz+oCwAssJiSVR
	48Zf9g4rNC8wZZQdL1toNCiNbsVG0dLV9SE9cM+YrEeMULGnB6oQm3dwewWjP+LtS02199iVc/V
	T
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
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
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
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
2.56.1

