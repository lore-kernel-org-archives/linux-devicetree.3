Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013817;
	b=sF7XC5MRHmelqHECwCBwJcvM/3ZD1v4gLNdPwnSFIierTE7JK4OBUQaowvJO1G3+Gu0n
	 rQGyP3xwRlqjSrcPHidIpod3c0s934+ccx1YY/Ig0pMH8hzgoPIOdht5jLACrxk4a4TNY
	 5W70ksC13oTV8A7Rw7wmCoI63ASgMBSFwT5QDZRCKMwI1vk+yxEtpvrNEmOYY5fqFVt92
	 WOS9OuvkHRPogORJvtAKRZ3hxEZMgYaXDRnxi+cHYTv7QJTTYm/jZxgdfpvoX41xHI2vb
	 uJIUfd2t91ZMrnocSjkc9p6WcRemo5SznGvKpItvqxytHR8OqURCtJudFB6Ke1SJvMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
	b=bFMjBpTkTl6iA6znBeLIMrD0BCxQ6ENtRs5i3T+GKMJL5KezgiFl4JshOIfxGczTUxdn
	 /kyft1YfpPdJeT83ZbTNPSc4XeACwTnCjcgmZwmSjDGKie0SlzVUIA2imotNG27VF3OLX
	 z8Xh9+uxtseu961ae1kIjhXKyoWAn09eDN57DXMXeLdxQnBGTRRcueY/DhPxjW8oSPTdC
	 63h1Ft/824XDGeUIop5pYBAmrnsQ31E/ISF7PJFo35U6c881IEMDHYO79Qoc/LYwn4iRe
	 2mm02DOKr1LiraIfrxc+N1GWk2QhglQSy6LKnzI1P+n57mv6PkiPRl0xjqyf1DsbwRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0F4606A683
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 08:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0F4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIdJA9wj
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so1075367f8f.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 00:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013815; x=1798618615; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=lIdJA9wj4pXnFqeHVJXcp8ebK76kcE5FfOqfuCdVHYyNFhJ9wBxRaMasELGl7IOqab
         xYvdMgEiJfwLNXGpWCqU01TICQiem5K5oJmm9jXe4t4kFLCxHAZfyxpv8EwpNSFC/Ag0
         Kyj9tgDq6jVrc0CXaXH6ZfaEWetXhg0ntNgtUNYC9rlBmw0gNYdI1179DQBhTej9sp/K
         zNFlcGw4LQZmstlLyqX73bq2O1IJinTB3ykjhKsyb04CGzcbm8vIwsAVEu8OQZD4/H1q
         QzVmLvZ4OdzSx/WhAQfYZT2JxHyfZvcVIrzmKQ+675md8ipjCchkPgT5D73tJzbbMbmK
         eRcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013815; x=1798618615;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6z8b09vpq30JRKITUgPunw4KaYl57fS7Anb/HtO5+A=;
        b=1A84Tr1FMo/YP/hCt1Rk1NbvrlLKqMFEYJD+7FsBwQBZ3dN0tYeO68cG6knUUyNt+q
         mf9c4yOKmIS3b+avJn2/mjTmddaTIWVioIGar3oJ7NxWpq10QSjlUr6zRZqfmekZviZ+
         s1Sb65r5rzKfLiCJxk32DJzEscy7byVnoTfCZE2OoSsRGCk5D+wBYErIK/1Ro+zWoM4M
         wsfKKlNaCxCH+mfafHfggDgfQnpCHZFLYqGKVxDz2+wz4tpOXLSrkNVHrAvkkjr+sOkO
         m6j1fCY6zRUixhdgQ850zBQdiKb0gUwEcrEQKznnrTAlqPne5q3HDhuKMCmKvQk/sk8p
         8aMg==
X-Forwarded-Encrypted: i=1; AL+hErHjVw6dEGC4wVyYA3TTAkETyjqPeG6htNV48HAVA58MaJih2n0fc9rmF9QjcLX8nXA/sj5rEEuSYqHe@vger.kernel.org
X-Gm-Message-State: AB4q+uEsndyjFGa9svXCXr17fdXut7V66YKGtAxMGtRyrGWoDNTYvSPX
	TwBWESfJqHgJJL9IlzOoq26lQK4JZJUaHeOe2RpRHXQEDRnM899OSV/U
X-Gm-Gg: AZFdTZe1zSiGxVvgmPfA40TzuFoUDD6C35FVodorL47lc1oEWfh69Jy+V5ACQ1DWOu8
	bnbr6Qx9diAYkp96OoDO0AEqFXfo7bOtNA+HKAsUDIJu8OIsCxV3LeLJkvRzxwNRhIARz0jQly5
	eBhglZF2spdrR0rHdAYZGgAd9+bfZiDCN6qk/I4/tLsEeWy2nRsh9Qp86abvlVTH96dsYi9ium1
	5DJh/kMDkP7fhfY1LvhqR7bGt+poxM8FSVaC7bZ4G0o5tOJ7mUea2IyglbbSF0LfU1fGEvuDdD2
	abxuCFMKpF40oKtYZEBzDxks9oxl/clieyIhEJTFExQXhIwzskd9/EgajZHnNVtFQ+wCByzKaU0
	7CtPRK/g5vmk0jaJs4qQ7WLKDZhWbY4WVdzO9bvnOs7fj+zrZF9h4u+RJrCk6HjefppG79V3zaV
	aK6E+NDMhWlx/fM5ByOBx+B2Lmb+EgBiz43qjK+S/MITs3yDQct681Ly6MkwC7R1xuQZm3mCAUz
	FI7uhHkfvYAFxn2bLT8dE1FhZrsS1nyWL8lGoTbzqRsQlAmK0UgBH2p4BJdtS0s084AeK4qKAs+
	wnIpmGtlsdUWrUOuxVh7C0esC7H8vPVlEc68j+k6LEr5Y/88XWSZdbRymcIKasBbmF+KKtsPllp
	v98cEoL8SJyyBabyO2wXgb38E4D+7Ox9GKeOicrxDFoGyJ24d6iJNauFzKMAaRB6gDcVXnT+4d+
	2ZpUpEz5sXJWhwuxqH4bAYdXWWQUQwDoiPcNmYDnt90AMTnQ==
X-Received: by 2002:a5d:5f86:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4eff7a22829mr12201920f8f.6.1798013814931;
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
Received: from [127.0.1.1] ([2a0c:5a82:c806:b800:c90e:9aeb:21de:585b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm31498746f8f.53.2026.12.23.00.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:16:54 -0800 (PST)
From: Coldboot48 <fpestudios48@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Sebastian Reichel <sre@kernel.org>
Cc: Aditya Choudhury <mail@inferno0230.in>, Abel Vesa <abelvesa@kernel.org>,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] dt-bindings: soc: qcom: pmic-glink: add OnePlus salami
 compatible
Date: Wed, 23 Dec 2026 09:16:52 +0100
In-Reply-To: <179801381206.356402.17576132083309258900@gmail.com>
References: <179801381206.356402.17576132083309258900@gmail.com>
Message-ID: <179801381206.356402.14745574346755810526@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Document the board-specific PMIC GLINK compatible for the OnePlus 11
(SM8550, salami). It selects the OPLUS OTG VBUS quirk in qcom_battmgr.

Signed-off-by: Coldboot48 <fpestudios48@gmail.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
index 8ca057c..6e17c48 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
@@ -46,6 +46,7 @@ properties:
           - const: qcom,pmic-glink
       - items:
           - enum:
+              - oneplus,salami-pmic-glink
               - qcom,eliza-pmic-glink
               - qcom,milos-pmic-glink
               - qcom,sm8650-pmic-glink
-- 
2.56.1
