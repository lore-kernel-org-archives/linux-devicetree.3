Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912491;
	b=cbx71mj/CrzL0NmFw3CD28BUp+tMT4+QV4zW1lRbXprvmITj8ri060XI9mIF6i/WGppo
	 ZGQVYBF2bHFkM0fcGrO2EpnmllQSFr8qgy80smqqWJxEFbjINCRmI1t1qmmu2k9wknSOB
	 Px+Wk4R8w9HGTUU92t7DvlMxiRS71jpPPu5OZFfmRKJJ1gFDxB3Qq3+XWHQ15zZaTNSn2
	 g1OTKUXixFTzmoJzJQxxv5ExEsvHgOGy7ko95JHe7gS857v1ulw0EjEePNBkn0Y6zsJjH
	 rXnWABk+n4sxbkdxmS7L3aveW550NN7r5m0VnDOmCmw5m/lKELgQhSN0yHSqQ/td4WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
	b=IuBXsk1VFFhHsu1JqiFrZpOO0FdTvFN9dAHGq//qyNF8Zfs3QtGdxkdlPgjyaNobCbTc
	 092ayuQ/UQZ+Q4QtzfVg++qvCcRPwuTE2huaGggcJ8b0KWc1sIpVEEfOLp5cM9oexav91
	 xG4gmrEcBdSpvxfxU1TnuVjkXmC9oDqrFBjPH+IyjuiYH6+269jmtaHQeHdNxQJoNua84
	 MM0Lpr3Sh5hQ61pQqXXOuImPlM3fMUoxA2qCXebT0/oZWCgMSoK+5pjiBI/nyljPk+GlD
	 MtmieB0Eiek8Lsimzt6cS5+eP6msWRvqY9z3vJ6jLheL8tkL7hZUo0QQv3u8kIJwRpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B62B606A6A5
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B62B606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16468735e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=ujUDTfA69pdC0wCqswyi4PrsZ3dXV6jb3r40eiyDbeYQcAiRyeYaj95Vt4fv9sBdb+
         mZ5OT/LL2ZWcQ+5r8oUzys3AJu4R0erKyjRbdk7BLh9xFn0qzI5AsOSdLLGLJ1i4FL0h
         aiCVFUJOb8oAkRPhIs0Zve+/NcwBRqZfdjHM0y2DpsRdcODzLdG+VyKndUFCfZwOCBms
         tNO8sNRV/C5sZAKV6Rsc5u3JMTVLvryMpjRty4jCSPiEQrmViqK0Os3JY/QUd440vgrE
         bfC0A8AnJvSrP6H5UKOYTcWS5uL9lW2yR6em42eBgEgqsO4jaw5nxx0VDqmz1MVzila5
         Df7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=GHGZtdxDlb0mK7SGhpznsV36REn3/QvoVZp7XlBdHH0KWxM3TIebhOq9gs8RJMjbuA
         nDzrnibCX2TAT4obwX/2i5Hs1eWM5QvSxHaWl6G2TBUz6IN5ktw3eFgpdQhaz6zWmgqe
         RL27tp+j1BdDCvqUfJ8A0IhrRn53Ybw7OfmUW+g+6PEXC0H8/Kze0oysJNEbpldpPxH5
         2zLpI9l6B54EsfsNDt5JCgHFZbtO5Ux5b6exyfoJraiqsuKawgQDPDWYb9TuQh7Ndnyp
         oGm7Ip+1e/hX4atyiluzE41vufclFDAtTxwBVBJwCRa+WBSbi9JgD57OWHkqpUBhZFVF
         2IKA==
X-Forwarded-Encrypted: i=1; AL+hErHVJwkP7n6jVxbzxJaJQXDAH99FnbCEp+CoeoItNZ8g1H0N6w1+QoY+yTlE9ZDOVLCllH4vetn8KpO6@vger.kernel.org
X-Gm-Message-State: APuU4Z8m8ZC2y9zCJdc4kQEHrsYF7TOT5A0MyY+h1iyNGFExs9KfOZFb
	i/UoLi54sNxZy0Zsc39pV6dh+UhSokl5sY4EDFVdNYivT583LHgj8fgD
X-Gm-Gg: AZFdTZeSPucJgZ/dPbKCTWwdqybB9kz8QQ+AMhQswvfdDV+hWPaVLZYykRdHI6tCxi1
	RaJ7/KOxvTbd7Toq5atJnfBxE0vObja4LJqXIN9Ci6x5olbdibSPyfZEwT5YYcJkp0kd0bJt/JO
	kX8irib6933UfzCMtk80dz4v5Upz0LO0VWaxIs0inUbw37tv0BQxGpIlMJ4FQw/zyasA2kbuP3o
	SSnxLCgPwY9F5UAbYLrdGYHyXEXxagRGx9dH/lB25syIOgDv+NrULxcDz6mifSIuMma658Enkdj
	29a3XdMSO6Doq6H88VrgzgYIFB/i5MIsHPRlDkEFIdM8QP8p9Z3e3yvzsLJuQo7oZcHKN8M1a1w
	EgRLTxb0M8ZUmnd8Iq9F58vLruNi/3TZAZU6mw9KW6AA19QVjTuD8nZE96prLW7Gf1thV7c6v6f
	WAjkoRPPIXz0QS+X+DQmg0WaAFg0NzRjO4wQibo2ecuMLHk1gakYXt/esVg5YHbf+zuUpJDJ3jo
	ptf9SC5pAD+yrj1wpR9sqU58TSKpMZRrH5amidr4Qemi7+1F9fHK8Cb28rLxQAG+OxTIArXO5Up
	UtIGKsdcQOk3VAmlZQ+T5v63+Mhk+fR/lvGfQjJTZPGqnlzfspRiZeCdzRIfvWrKTYJiijCE+GH
	G
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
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
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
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
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1

