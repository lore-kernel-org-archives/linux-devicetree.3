Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790131;
	b=Zzm+ZxsO0vvMxaWSn50eH7gK2OAmXzKEgFfqUgLvTFFFSoy3lZviLPZXcDyqcIBsAC3U
	 bfvlQqh0itt+Lqkg12hPuTE1Fkqxw1/+6XUNNt3GrWDC8GERpdQpz4NUXyhaEPDQeylmf
	 ujgg568Dc2UwlEAjoiDTZqpr9x7Z36o4Nkxsxy4Spxhqow2WFAtrtfqQNXwDyGMIUGsWw
	 UN1jLoM5b5/DCJqeAyQoTJVOGNtHaya1EiFwVbZIBzu2d/gXEkLEUxj/+eDwQmyBfWVKk
	 qz21ipiV8rpBYMfl9FBzOf3PQqWJ3g6oYJ9YDO8Fk+8k94k3ZBn3Cl02PT+5hNzcrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
	b=CxpVDybvTNm6QS/eYoOZkrTq3/cEh3Ai/ZeiMyfAtVbbIMVc4bhWLhRWgDdOrrC4vRSf
	 8u6SQrgz07x+0qI0yB3C7cpdz18vNqY6qaqwof7SnJlzWWLnvlWE5Xwd8y8HUMDnp1WyH
	 aK1y/fb3amaIQ00ckcYLqL+WLFFtDrY940Ly5SoRdHUO201sPXwmj5lLx7JOOJZ7iwyMg
	 qptWfrcXwNtE0Qh7EMP0CNfGzvpuHIyLtrWSVvrfvmXk9p/ZQ2iLCcJRtnP2/fJYsxSsp
	 9J005Yy24binmAxsmgL7L3PFChdEYzMj+WKCU7rOJ7U17U0bhv3PdvpHQm8JbZsQSNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnoLnE5I;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BD3606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 18:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnoLnE5I
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so7330561eec.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 10:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790130; x=1798394930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
        b=BnoLnE5ISXmK4tZ4L3StMQzG6bZaUwdcggxD3A/LhjZ3HvpBTpwnHF1hUao5dcZB0E
         rNpjPg0xSxjpfXt5C5Yq+tddbGk/IMawS1narvu3YWdnZ4YIhEetFmRFJsfhwsCoUJQg
         jOtYW/npcKPTgWT5K4h45vstQnTBwbt2+AxKA7ADb0dO/Jky9TMNjK4Zsj4jQBx6ogdP
         AKsxAzUfWPDvic7Nhm1J9IBPY/x+juI0hlpXDN5ABl1Zw8zgVm9tGXaF87C7joPIw4vP
         thZY+te3bL/qRlDR02mJSU4BXFbGthq7lZ7HKsWc9Anx1TIJgAUQPQA9kx1OWwrtsODj
         Uj6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790130; x=1798394930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
        b=Iz73/+CotEmW+2B7dbHNrCz9Pt8wczpNi6beRt8U0uatso10/sL3UJ9ZemqwXWkP0g
         TqGqJZ4LX4jOuE3onCxN52Z6MXrsvH8qJwYqmb2hsR4L1TEyivvuUXXYPdzw5lnLHsSr
         Y1JDTLxFE8+EVOsomge0gV6GrMxAAzmEv/RIVmpP2MRns4mucuomeuHcCR+LPFJq43Nk
         P6scO4kEEwkf00BOU8CwixkNXh6f5NC/0X4cGJGmxlDbjhIYMfwzkMom9qwDM6Dfy8Vz
         HHlTw/WRyY2X6/ScDAKZ658o7gNm8uJ0f4hQNc+E5wN81spYaALIK6YdoLtNvNIn4N2L
         GGfA==
X-Forwarded-Encrypted: i=1; AL+hErE2JnzR3gZhstWNvpp9oyZrcSilFdl3nxnhIZAxQcWNMejrOl6YDENndp8D7t9U2PJAFZQaRlT6k9JV@vger.kernel.org
X-Gm-Message-State: AB4q+uEguBczmu26+UA+hUvmMdWEqM6h/DFhPZJQpHGDhx16Uq1Wy5UQ
	8irzDs4puT673toy04cH8c2HMJjkjJLdYZyTD2adgWBziz0+yj6/3fiY
X-Gm-Gg: AZFdTZf4kKtRrIcORp81UShhKjWRpWkW2qjMigwU6lyYPDlvvRp3gdMWYhPMvI+yFF8
	xABS+NEUxDykqqBpEFd2EwXKxGaF6vpv1c5rqQ1xYzjxm9hQeWEijYqIdoHeuVm2JfVkRELDS1J
	aVuIAz9aIth/Cb20+0CDOuvudjrWrbQQMZTmg9ws0Kj8dReHq3P8yOtBAIuvF7kKRewerdJ2lo2
	rQ5n9yrT6k/he5m0BMdcOB2bqKcj4JB7v9DV8hOGkZVeDSWQa0zo52+aYYS5KlhvE8fhBAC+sfh
	ZAHMbnHbW6NNogw6+v2AevuSc2qNviFvJ1CiVFXdM26vSg04ohAcGrJzCCVgvxyE78ekhEzKPhD
	/XJ4KeFjRh4zAKefkcqfKhaCN/SHoSI+zq9Sv/fQArmKI3oAnpkn9muVWuINlQbvCbSvfHzOzfo
	MT7WW3lMRNAR7jOWoe5A+auJMIXvc+SkxHjOp5HNHScHC0fJrAj2YZzyIjB+WdtcoeL5kRyQamp
	XSP3+lHwTM/SIa7WAt3CIyr3Tmah/xMsP6FN6nrMmtH9yizcX/Zoo/P8wxs2Bd+9L7caDiUlvI/
	lrocrk20Nj1EltKffaLUOMWwThQwu+Y9Ld4nHbZtDC7rwOdzKX1dgqq2DRy1
X-Received: by 2002:a05:7300:1826:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a9a4c16f2mr7570663eec.27.1797790130185;
        Sun, 20 Dec 2026 10:08:50 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:49 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 20 Dec 2026 15:08:39 -0300
Subject: [PATCH v2 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the
 SDM630's controller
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
Message-Id: <20261220-sdm630-slimbus-v2-1-66f04d7a98c5@gmail.com>
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=1123;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=SgOcXxSj1xesp6oz3Y2YQig0i1Tkqu+85CEnIgHiE7g=;
 b=ZqYKfGwOoQ3/hIDC7Au+S3pOFMpyb1sC0/8HUjtAh5o5UHt1JzUrvjxIkpQ7w7bCLoGO2g32b
 q7jMUpXKw2qANMZoHutW+DOlSJAiTbXeO/c/xTv4A5INXr89L30FUHd
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

Add a compatible for the SLIMbus controller of the SDM630, with
qcom,slim-ngd-v1.5.0 as the fallback: the driver handles it as it does
that one.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
index 27a92b79c724..fdfd83792830 100644
--- a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
+++ b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
@@ -18,9 +18,13 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,slim-ngd-v1.5.0        # for MSM8996
-      - qcom,slim-ngd-v2.1.0        # for SDM845
+    oneOf:
+      - enum:
+          - qcom,slim-ngd-v1.5.0        # for MSM8996
+          - qcom,slim-ngd-v2.1.0        # for SDM845
+      - items:
+          - const: qcom,sdm630-slim-ngd
+          - const: qcom,slim-ngd-v1.5.0
 
   reg:
     maxItems: 1

-- 
2.56.1

