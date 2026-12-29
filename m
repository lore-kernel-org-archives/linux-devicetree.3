Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587488;
	b=fNyEXl+Zgkhv+PBQhaXl2wX7d767trgkp9yST/ENlorQ2hPHmoiUb8mNt1caZcPlFIsy
	 7fW8naQ0r6UX6TqKMWA3/pXD286GSsGWA7WhaGV5KR83ciMUf3AR65dRBf9Plw25jsQ2A
	 LIEjogkllOoJzvMQ+zcbT0pg8JD31kNf5Cel/yEPBA7MEeRnpCoUrpArcwC1s0Y+olTKi
	 kP55Q3d0jQ9XXVI0WwrMHpnLGQMymyM3ucL568IF4BGN0dkC4LLtJCO+84YW64o8ZYbJT
	 I5EFYJayuAmsannIiftNozSrCyFq8+gBYuDPTX0tm11obpDh2J4Axg/h/od8eyY2jSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=HXTrcVGVA1uL5MgNIklLynaBj3jyW7ZrLg0yjvgwFI0dP6k3oNFkgbYNl0VR68AiuudY
	 1228AusNhcY5baQZDUQqPp9QSxcIoY8otPZ24OQu6tmneItfE0RwhaBc8dYgfqOVHgmXn
	 X780ppmbYHa7sUpX8/hnSVXCrR0MISj0bzRPkBNTen6oJt2jJjRzNYIm+a3rg/dloTaoL
	 PqWWPFe+Bn6m48vyDqat8ZrKJlQ8O6F9DGrJ/dzJ0TCk8bzkHtFtnJU3mwprLi6u9u7Qy
	 dDPFeRQnh+ffXUcX+tUwCEwrP7zTPUeN6q8pGXJgaRlq91iXpw7QmHJQoG9N4Ld0k4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DE6606A686
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 23:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DE6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryvxUbkQ
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c344338b16so60943071fa.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 15:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587486; x=1799192286; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=ryvxUbkQQ9epIGXI8NEgGt2Qnr8pemkNRSxEQ43255JQwtGnABseNOIdvJkCtn17Jh
         EtWoAWM960m56WUHn+qP3YoS2U3mNX826ghCPTBWW9mUcHb3HV46pT3FrokdaUaOlFUi
         puiKPDYOTs3jbIw/XG88u6uIstHNdSrlyX9SMhDI5ctGWysOiqkEtfj7rtLZecPeThkM
         Vw10D1/SdZFSejyzY0n9nlpjZ8typcqCxrhrjmCUCVyUHX3UVUP8f1w69BmlfIg9idDL
         Ly7m5qpdA0p5P9Yk6yjO1Zm8QvlmIeUGnxPo1bNld6APHQY7XiJrr+oQ8Ydaw+NU0v5d
         ia7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587486; x=1799192286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=e8fshYCN2/WAEy21F9sYThcHXC6CcYHd9QZKT9MloDgC5/PLB5gWxahcCWSPVWuiUR
         jMM0bitD+ekHW4zw2K4IRPnwtxofzIg8hG7w3SsJWe2rnnJzxoQZooO2kjcvjBeWDkFi
         c3ZB/3Cm+228DBxYg7m9Z/lcz5gQj3/ECHWKtGK9D78N4QpKwAmnQvUlr6k2eYzel3Cv
         lJOjXqvGsKHMVkNytxYOqHAGmHcwgtJL0IfoGiWLzgN2aR+amhfPr9yvvIJbG3OEMonY
         c8VNzRs4j2ZhTdydIZ8uPRDRBQebX0A+B5bhM4LQyLtnLXj7Tiy91tXEEPG9urZURjbD
         Kh9A==
X-Forwarded-Encrypted: i=1; AL+hErHPMxfZmkP4WJak07NCExdxVJkw8u9uewBhnoFUEcXdKzBTpjOOIllyTQFALLtpbWfHD2HLs3hmuLdx@vger.kernel.org
X-Gm-Message-State: AB4q+uGML6t+P7qBIxTnlSkakd1x9HAm85U1H4iRl57hI9MoUIkhGTPx
	DXsnNcDq42PyLuml5wdJsxDSb1FWMGANmW0eHuMkmHKn6BxaOxqNVxA=
X-Gm-Gg: AZFdTZd/4+YZTgcwfC+AaiZRc+R1Ysu7Bgd8eXYW8lvPp1YuV4o27V/L5vpMmQBtECD
	ezwYisxkGn4fY/pN+16TKKXtE3a1HYT0+pb0clSJS7czisHlCUclwkVvDsmL6ywJ7jMUaylMXw4
	leHYReXc77H3SHwfIRHKbTani+4HMMw4FqISYN6W2lXK+pR8OsPu4CQEsgJgcJk++2rgpmXIqrR
	hu40tySxJ5RZKKus5C4PBmkaun5ddZ7AG9XWHogPPHqcUZE7KazwNnuqFIwaMOLiI1wa48BfRvk
	c07tGuEVxxGMUOzuXOYjloi52D8lnvwqqrKNJygQOwKUnXo6MxbZL9YZUixV4tLy4NF3P6RtPH9
	ItEU/wzqVNuDLBnbsKdz5NuYuxKba1zh/aNWu7l5eWKDQDocIrYG5bfOTL6AhUl+qAzMdMQFeOh
	sBx7uOTypO9hXYM3mXPwa5puNKaHYvo5UhUF7j6DWt2pMarpoVVyHwq2S5jZiIMC6FImrAdNvgB
	UvFYl4+MV+5N5UTsZPl8EQrp0M3DpBxiXp3uJdN0CGSioLesL2xAT3slovVxJuf9QhL8e79kDZ0
	hXG4VIj8zs+0n1ceR0v5a51t580Ki9C+R5gMe7OM3IF8DEB3dBT3AQ==
X-Received: by 2002:a2e:9a09:0:b0:3ab:40b1:c4a4 with SMTP id 38308e7fff4ca-3c1eff08f1bmr47833191fa.14.1798587486147;
        Tue, 29 Dec 2026 15:38:06 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c1e531bf5dsm54758591fa.4.2026.12.29.15.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:38:04 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Wed, 30 Dec 2026 01:37:00 +0200
Subject: [PATCH v4 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261230-m52xq-dts-v4-1-2ed9f7066ec3@gmail.com>
References: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
In-Reply-To: <20261230-m52xq-dts-v4-0-2ed9f7066ec3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: Asdlerto Korry <korryasdlerto@gmail.com>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0

Document the Samsung Galaxy M52 5G (samsung,m52xq) smartphone, which is
based on the Qualcomm SM7325 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000..dc2852bde 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1167,6 +1167,7 @@ properties:
           - enum:
               - motorola,dubai
               - nothing,spacewar
+              - samsung,m52xq
               - xiaomi,lisa
               - xiaomi,taoyao
           - const: qcom,sm7325

-- 
2.53.0

