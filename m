Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544822;
	b=kknNKV+6vOTj4Z70agW8rWLgA08Qxlue/r3YGos/P67WtetVPu3YcCAjTO8sxip7Ugf/
	 /dzPO4H2ARjURWyCVwjmQx7bflC+qAmFNhmK9bRKkAkUetq6uH8nQZfxPt/RghUoBb7zh
	 NuuejToLP44/YjRc1b2/+E3l9cz1Yz5xwk+XzH1MH1agWHtolU/atEM3XC8FStAY6yxHI
	 88UppQhbahuOxwGAU6FwNMXMDLAamVuFIiretOljP8WkYjDeQ9SpyR8xt7xMuGDSADW60
	 Dz3x3r3QVoBfSg3T9qi2yaD/QMh1XpOwirMVS/+MQJCT6//s8ca7EgBeHxsrSByYw2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
	b=Pg3fbF6oRnDnRsVhmfKMnVkZeSs1gPpoROCSEzofs9TyHdD+zaYnO8Q+Coy2W9kFTnCu
	 LYjYgCpLNCo3RrLMY+o4EH13IRP2qYYcqfPFc5J97lpPBBXRGfTVk+N0Z9KeglvdjzVDQ
	 lhjS5HyD79can6ZvHUKYUDKfZfQ++3Sq2UBbzHIUCpPfuJ7QTGoCORbB0KAbh5EjjvdYf
	 klenk5gSAorGfhWoHrijjCt/h60xvvoS/pVJuSyyn2T1wI4a8hbSvep2rgFwQZVV2xka4
	 yJ0C25pC2ikIpart88++CPpqL63XjINg9fl1R3FzadbV5sBl29pCppE9d/27VMRFhQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lOmR6rCs;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A1C606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lOmR6rCs
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f16819c856so1491047f8f.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544821; x=1799149621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=lOmR6rCsRzwv21xZ2N7QZTLB66/Z+6+LLmg1CbR4+Ncjx3k+qVUyYa6+OiVR1KK+ad
         NS/qW66X1YMB+NKwVH5ckPF1N9FrZ3sWoQasx8LpcTtNbEXxduUoP9Yc0ETdBtM5FtpY
         +mXVGmbCToJ4U6oy5+lKaH32tHZyUV4RkUvnMxTo+gnW16WctaYrDW/Go9dKWCejpRtu
         V8qDXAj9wMXDE37NNEskFgDPUFiCU2AQrs0VyB3NEc3IHM+USGGZ+4CJyTyxmTSkkct9
         7Nh6ioYnfwe8X1AQNBqjqLw+afYY7uvxrq/HsAB6mgUpEdXjDLLtczmmjZ42CQxHH3Is
         p4Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544821; x=1799149621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=ibw36waKeH7JAQZucl/PL0HNpAL7mcG76gIEbTzzQACsRjrsw4GHaPMH90wmsQOkGi
         BXQ/6fRyREjv5NmaHpplbOS70ic0hkckH3IW5dcIxgkkBcv1Okl/LoNhIbBUyiEo355Z
         XC0etfi/EeboxUq4kqBMhNk4q06KyLvCtCvBUxKnr7RFQ8g64scDQEkonAhhQClG4N9x
         rSIK0f35S/ow1P4WtJjBC+MSMiS1nlJzc0vF7Q9pNILUZ+WqNd8jkpSzC6ZzbXV8hBLt
         pw58OqMyn+Z8Dqv6ojkNPJm44HfF+UH2UXdjz6J0g6Mle1u3YRu8Cl1ZVUQMyQJDUjCh
         vcpg==
X-Forwarded-Encrypted: i=1; AL+hErGaM/cMWdg7uRAgkINiT5UCvAUzSbgMsXbcRveqgmFOznHir1uc6StGbiCjg0RZsVudE2mFT2cUNBnn@vger.kernel.org
X-Gm-Message-State: AB4q+uEpwTzt8E7rSYH7tNyw+61gjO9GscngKk9D2RKdVb/OEsfJmRYL
	E231maF+L34s8yms+OuZnO6+cYCNrhbyxTfBXGL1QVMzQ1jz59kGxu5A10+BHIkz9lg=
X-Gm-Gg: AZFdTZfHfCA3bGwf/iBbQVtKXpKAD2Gf9S52vu6edcllVeMj9RjenZmYi5VQ3IemJGI
	QBlzo5HVc9ycJU4b/msY6Pt6BW05d63daUiJatxsi5s8A6iEWbLs9dbpn1J4C+DvTvYccBJzNUA
	SW+6s6tKVlDfSIR6OhLqRY9iuxvqe4x/Mm05boUkjFyk1wGPr7lR46N/5n1sh8fxsCszMLlvOpM
	WWFWKQF8U5d23hJACiA73GT9k8J8irXeNTG3a+d1LAfkE2yhM8Xhrw3eYmcTVmWeOnQI0sTXgim
	gQj6xDuZ824glFhbKXy1H0dKCaTKYAB5N+ZBxc/Fh2hLppTfSQeh/3hP9wvUrDh+jpqauFAAF0f
	n1Ncc0JbcZfdLSy0QmsE1LBjauur7Edxs6QDb9v9cMivZESp6zUCrLfrhES14YxdbveYDU6YvXE
	HUHS4xdkHapYKY/FoDWW6htYsta+RQ1bp33K28ilkzoY9xsLUQXDC+VdYgF/xXmythpMnegT3VZ
	d4QFvIQydSX9Qsh6qsmGJM/DqY8FOUV9ALLDVqqL/LuN7ayfwnVcDP8+3DETYDOlIYlDVCU544k
	xB5Hm0zOrbbBTLuCPgTDDjyzOlTAF5Fhg856nSWyx4MNmfiFXI2JRB6W9Jq2evyQjYY16jbImiK
	JnU7WER/QUTvCBfjJgC5zLUQPlhefogGgAi2dELsijkrHNVdEELqZESPxUA0SYJOyLo2c8ALf+8
	XLeYs=
X-Received: by 2002:a5d:5d0d:0:b0:4f1:3c58:4a6a with SMTP id ffacd0b85a97d-4f13c584b0cmr32807488f8f.28.1798544820674;
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:49 +0100
Subject: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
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
Message-Id: <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 capture FIFO (TODDR) selects its input in a different field than
the SM1 one, so it can't use the SM1 compatible.

Add a compatible for it. Like on SM1, it keeps the AXG fallback, which
the AXG sound card uses to find the capture FIFOs, and takes the
arbiter and FIFO resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
index b1b48d683101..638b823fdfb0 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
           - const: amlogic,axg-toddr
       - items:
@@ -68,6 +69,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
               - amlogic,g12a-frddr
               - amlogic,sm1-frddr

-- 
2.56.1

