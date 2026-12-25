Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219666;
	b=4NJ0SPol0PaYjyzLdKSRjnAQ2FDeoUulxdhxj2NZVlbVrxUICT8gjkXYCIrM/RWoZnCA
	 gi0ufcbE8jnIeddg4/k4ombMbijmbsmsBMSlsdvL2sZXT5f05Tpw6/T1zZeDGcnFWD9MV
	 vLmbJWltcVKJmDkP3uVl2bxFAEiOQbpM684a/EoikTzD1GS6iLkxDSaVm+vCOKN14P2G4
	 W5g4Rb1NdY3PC2lasjwIdpZ/drBMgIi2v27q1yZYNZEK3JtiMF58wxD1DDC5aefSOj/sa
	 oRmTEywvcN8jtVhjKSWScYyePIRDVmwXZORIHXaXp2fUiTYiPcKqlNdaVGFf5c/xNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
	b=wTZZQD10/n5tw0T/BAPe0hPOljaRUhTorlnJEyTQKnGvxuRq5aqUpwnJLum3oVQthKjl
	 +DYCwP+j18jgesRihroe6HL3lOtL2bmw0F0hxYApJyhsdlp6MdZ/9xY7xy7IbBITYv6AX
	 czj7BJnmIT1ZdS0IsLO3JBepqFJFuWkN1L1qqmV+CY02LNGFG8G8sJfhCCTLW8ZqDoPKr
	 tAwPM9cCjD/c5yuTaxpsOnRcobrTaFyFQVPsv1IELEAnR483ABGWb0INWt1aB2MDuXqgV
	 baOJr2oRBlmENWI0XxNcmZA5fx50dobH2Pm1conQeghGo5Dq/c/yYnxBIvNVERaCovg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFD9606A334
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFD9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhFKKmaE
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c5ed6aeaso1975375e87.2
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798219664; x=1798824464; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=WhFKKmaEeNumgcL3YWqY70/d0Il+UPVUZc2QXROwUzdDfzfnuD4w2l7lAnJSgwvBF7
         UvmlFNbylAr7hjYTqq/pHucujKiGdgWy7w2hFhufLSCjUbQTRSGX2uYyBoXrJRcT6MVh
         IERNH2w19gXHIhlmMZgxizgrZGfHLbT322V5oZdW30vennKvNFhO0fYJmoZfnTPQBDQE
         8MUmMp6KYepaBfSoXum+9XLebpyTgmT54SA4Mt1uEIzHltnzVZ2HL4nKrifpFzGp6TQe
         g9C7VaoVSuKcfhu9/htGIeUaRgIlX4dS3114rkpSfWB/4iBk0/x3ccW3ajxcAS68d474
         WJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798219664; x=1798824464;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sB2u3+NWNp/edciw9rUkvT0ltT2U9LFCJITnhuCfE8=;
        b=UJim+PcoYMNobJ7meDCPwasm4WMaTC2taDZ948aBvzcch3hf4kTEatdYqUT7sfJDV1
         hP1bI+Ush23cKA/QUtT90roBie643cPDP/UWg56NTR3pk65jtwBUg1PWC8qZ17BHsdF7
         Q3NeiiTAohq3NjQIi0x1Jvi1JqS8LIxn6zD+N5Mq2C8sVylIgapSpni0lGM4YPWJcVkp
         bk5HHk8Ajey6WCpu4EIx/7u66z6ibqGUUfik1CioXZ8RlLAqRPtNpt1E7pEG4/lwFwwz
         autuxawFtXzJkdwJmSa7PdncQzb8B/q3h1eYnoGImcwTi5Nrex9609ORRcsMP/5h2BeX
         PvGg==
X-Forwarded-Encrypted: i=1; AL+hErEnFIbYg+fRS1qJZQk9DNeZDbKKV4WAwx4T+U44fCjMpgz6Q36d+KdGIUkK/c8J5rZRinI+CGibkQ2R@vger.kernel.org
X-Gm-Message-State: AB4q+uGyqlTrLPuhoqBeEnzqie3C2uQ7agkb+0faOldNjbK2S0AENyWC
	mnDKNLVIa5RnHGkHRyhTt09GWfvFCS2ZFUoixadPDM2bU+Zn/oBRPNw=
X-Gm-Gg: AZFdTZdrlXBbVh0B2+Qp5cQsIknjlvJ7fxjGGSEgguzPOY6wze1/GBNNQzwaErb/pKp
	av4e72B2l96G7mpk1HyyDkOCvV03Na36x+oAJI8uGwAs+0JhMNeDmsEwWIi5ojDBwFamF1cj0/q
	RuTu69WzYbRsbm5KTUb6rO/TS6Yo0TR9Q32J3iMfMP+6FNK4diG9QBzf9aPqGxyrL0tDnaMI8jr
	lh7V1vT5tc+Bc4aOl3upG2ytYgy3DnPcunmOJGeDcllt+jB2pK+l8SVtXZk1FkW/aqWkgWsUbQm
	XP84MhTQjByBafVb9DKShVUCglMcqAeHrg4IKv+xzj3NPaEegAj8G5XCZ2e3LUlxyke81vegQJg
	FP/xCKss1QQALZEbANR32RivTZJRHFFFGWpk9P4sQngl+CvnDj8DHGtP3SmciqXuog9ByGjL0nX
	uFbvfaYYOsxMgGCqBx/yCuzlylen4pfZI6fCCItaS+maPLYdEPouP58GSFe51h4GyWAZ8TNA5j1
	olXUFQUXJHRO9ZLmn1B1yH4HESrW0boxwpfhBZBauM8yXJ8ZF6lzIvZJY9U6+jUr9R39sEcorPB
	LsROYz+vLGr8a033MdE4Z5QJmEPW5K1IC0lFqiGfC58giOuGv5qdEA==
X-Received: by 2002:a05:6512:108b:b0:5c5:d919:96a0 with SMTP id 2adb3069b0e04-5c5d91998d3mr904640e87.35.1798219664508;
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm5198371fa.25.2026.12.25.09.27.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:27:44 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Fri, 25 Dec 2026 19:26:38 +0200
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom: Add Samsung Galaxy M52 5G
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
Message-Id: <20261225-m52xq-dts-v3-1-5adde9c96384@gmail.com>
References: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
In-Reply-To: <20261225-m52xq-dts-v3-0-5adde9c96384@gmail.com>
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

