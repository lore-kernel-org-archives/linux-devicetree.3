Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399610;
	b=2OQSbuuSfOekQ2nETbTSy9SYeO0MyONvz0s8ZH4ah6pF16Kj7VvV/Tq7s2QnLfVp82fd
	 5sOrqeGw6LAsvFyvmbUzvJm6nT4dL2glIcskgY3tgu0t4GSrdn9I6HrFw3qDB7kUETRDc
	 Dt1svfGdPaSXBDvqBin0VlmQTws8YkgAzYU12WhTlpwypOuPudfmeDLLT9Hvoaj+/MrJp
	 s6+a/WzYlr9mPog3/HjZUpVa0NwBOlOL+btLfNm17hncc2hiFUZ46kz/cERHEYe22+0cU
	 ABNT1HHPZ6PcixHT7zXw7GVqWP8neFoA6/7+h8Dl9/tR9/bK9ISEiNWEdav9TNNM/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
	b=Vamr0mE2gpHAj75AkaeulNRGAOwdMC/TIOrYy/+NYGmjUeL926iqz1iTAHJWwFtffYsE
	 R6d+l0vZN8hf3ngxoLrUNmVmgR4DkuHFdYfuZr+FNUywW85LuqGrCAZ1+rby9apkjfW01
	 HzHWqIvMw9DJq991o+wBz8XDTN29BpRqQLQunKPK4C5mDiNDyLQ2jD1NiEUcr1A5hLIoH
	 lCeeLYxDfV/I2NJuPkrqx64VXda/CPN9jQUEid0O9mAu1erY93YHuJEr6Sy8sB8MdDxRD
	 pX1tI35r7KxhNwjvvRnDFNiIijivasovr+a2sopjkrGDaLNObfs+P3OTMHnIiLNuvZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD91260A2617
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD91260A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1005939f8f.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399608; x=1797004408; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=GmP8+HXXZ7AbK4JaE5rKaOjqC3eDoFk1+1r8KbtxjOJDGmaADt3LnJRD4k9jKMUo8l
         bUjro2KEzyCZekgU7nz/B3GnzT4qr7X8yLPojhC+8afPa3+aWVXK/MnQDqXmsUekbnGo
         8U6ejGk7wrgkQVktuUSEyB5fLvnhZACzzzff+jjQ3394SkO3EjzXshhqhACveqLkGoWI
         JKGIYviku0FssLF7REhKKHa2VsjM4UkFYgWQGf8egVvxwveP9Aw1G27c2Yrh8yqw121x
         OlwcVtVIvMLYQjDDTwltzeXJH8c29Fiy/jPGjmJktAm+j5GisL5JFf8kyepIK9qXmVlZ
         XdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399608; x=1797004408;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=x1nd2fQIwH4QuNA97P00zmlt1fYcs3ERsNC8O1CRVnBhTWjbRFTE9mHzmKc2QmuCqM
         AS/Z+r4FkqBzRn5sfXTWBJNRQSzGzPYMTqUmdCf9QUGqkbPJwn9TKA4ZZRdDqtYN2O7N
         Eq9OqiFyt4FioeGsjU+LkfUaOmIFm8ZNEsG8oYEnh/7Pk+dLnGWcmOgeXIHzeYixZ70h
         lAhr451qG0ZSi0r7GBg4/oQYUX0K1wdrTsBg3OoJ5u7dVT+IuWckSAv81tWRz4OGEetR
         xeivqYXN5OvazpOo2gUpjcO8Ed1weMFROi8MeSow3n9UHbsqWpP37a4PTBG5UGV2p4ov
         6Nhg==
X-Forwarded-Encrypted: i=1; AL+hErEdatb+heaY+3+sgVdmHIUZ4r1NumQfWowiQyBoRTqCoODj8qjXDFDMCQRR9gtw5iO/BK0JMI0z+1a5@vger.kernel.org
X-Gm-Message-State: AB4q+uFqoFUGDTfMbmyRdJcJHcZVniUxGjwyt/eUEYYwsoZDbwjsvatb
	Z7fgG/Q3kTgXS/EG7x2WtArtntKUfD3oqaDzL7FCpheztfcrDpz1mpTlrEIfLjK8z5s8ZubxOb5
	kMd7s
X-Gm-Gg: AZFdTZftA75f0fmX3VndkWrd2T1R5brb4iM9UHxugsoEOBOethBaodZnRrFVQMZMtUL
	Yk3Pu5c4BjA/9mA92dK15qqBkzFvVs3uhWNRx/3/9tfYiYuL29JIrrUen3cq6G/Yl1JOMYqG1ST
	xaEzaDWc6wznn5LS0qfaWjQ2MeX8LpL1f1be88R3o445NbXaLU93bvU1o91unrLiwlbfntTBwb0
	UHoGZU6zRvbNSxcKAarP4JI0h89fYDEy4pUI1cbWc9jIFh5yycEV8ppj9ydXXafsK6IIuroIH+m
	uImNeIqLs6AMqABi/4e5DyDqSAdxwzABQOQdzhHsk9TTuQtNFCZ2dRGV1T+vpwP37b9QbuNWKGA
	DGTxe+9S/tma8GVjQn1sEevX7+j7QINUBMf6mxikADVvxMjJOIScc1oHukf81tBf33x69NHO9eO
	Dv3cSG94QidSvbeV8J9M07jEaVpfMACrqa62P9EPzI1Jm24U7EIenw1W4Sf1ziSdYOJs3YcmVis
	UKrKVcOoL9Aq3SkPz9yfTJjtw+MhtI8jztKbc4ADefmFqaLlxaSGNzSLJrl/Zxgrub04zRxHW6v
	psvNByu36l2VyrcQtoy0eo0Z7RgAALtVJSDHbYNU6ChbiBqEBg==
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr4350055f8f.44.1796399607977;
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:14 +0100
Subject: [PATCH v3 06/19] ASoC: dt-bindings: qcom,lpass-cpu: document the
 SM8650 LPASS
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
Message-Id: <20261204-topic-sm8650-el2-v3-6-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3708;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=bULZy5kNz8tOJ5AClQBv9Ib8hoAuvrQ3kPpn1OA6mWk=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsEbDo57KpPoUnyRGsv2nJJEiJbw86dDTPyisE
 oI7hgT2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0VdOD/
 9COtBM3I4hbW761mfvgQplKHdXlUcKlS+PZ+gb27+DfXQW8XCPmjN+VnnSR50w5yTdtYkyD9IBJSRZ
 YVIPhK1oSRJpNxRElYmhUhpZ4hwTFjs0xCTOnO36k8WK+KcuC5QRAHui1QfUHCEqZqyn3/7r3Nstao
 dRP4/3e8Ssgkoz9X0gWqjV+gpHZdUY995zZjaef2czCGQYMclHHQdN/3EN0TofJj/fon63nJ8copdh
 I35bwAOsqg7QvLTJdRFINdunl/eHpjin64MV7mwrnFPZ9wfHs4yvkkEuICID9ImE7jWk6OXk8qM93k
 wfdrvKbZ7L1OUjj0F8cBfHJhBmimuG9P4EHfzbmt7MPrO8mOTLNNt05plcgHOoFWwPH/G3AIFqke7X
 7iMiRWP/KKTdO/M0ZSTPuIbflC/xa8nUPI8XV+eZp0uNwb7VpMrxXf6YmG906d+YhGOAL0d+1OC51g
 9hO1zNgEVTbZ2lWxMpKeNuuHwWyrm+/tS1/5sejqOhEOdSyFGdqmtc3cSmrsrH+82Es0SorEt4eQO1
 xF54fay1pCaLU463Ag1dvxUUVvUAFqgY87IoTylRkk7LFolQfqILjs8/yog1/mxh6/VkpQr4lS2ke6
 pPYr405C1lcmIpVRWCgTRrBd9xm2jhlcSRJa8xCWstjjDi/GoEpc2fQ5evDw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS can be driven by Linux through lpass-cpu, with extra LPAIF
instances, LPMs and clocks compared to the other SoCs.

Document the SM8650 LPASS CPU registers, clocks and interrupts.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../devicetree/bindings/sound/qcom,lpass-cpu.yaml  | 74 ++++++++++++++++++++--
 1 file changed, 68 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
index 3a559bd07a79..f431173a0e88 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
@@ -23,32 +23,33 @@ properties:
       - qcom,apq8016-lpass-cpu
       - qcom,sc7180-lpass-cpu
       - qcom,sc7280-lpass-cpu
+      - qcom,sm8650-lpass-cpu
 
   reg:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
     description: LPAIF core registers
 
   reg-names:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
 
   clocks:
     minItems: 3
-    maxItems: 10
+    maxItems: 16
 
   clock-names:
     minItems: 1
-    maxItems: 10
+    maxItems: 16
 
   interrupts:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
     description: LPAIF DMA buffer interrupt
 
   interrupt-names:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
   qcom,adsp:
     $ref: /schemas/types.yaml#/definitions/phandle
@@ -59,6 +60,8 @@ properties:
     maxItems: 3
     description: Phandle to apps_smmu node with sid mask
 
+  dma-coherent: true
+
   power-domains:
     maxItems: 1
 
@@ -241,6 +244,65 @@ allOf:
         - iommus
         - power-domains
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpass-cpu
+
+    then:
+      properties:
+        clocks:
+          minItems: 16
+          maxItems: 16
+        clock-names:
+          items:
+            - const: aon_cc_audio_hm_h
+            - const: core_cc_sysnoc_mport_core
+            - const: core_cc_ext_mclk0
+            - const: core_cc_ext_if0_ibit
+            - const: core_cc_ext_if1_ibit
+            - const: aon_cc_ext_if1_ibit
+            - const: audio_cc_ext_if1_ibit
+            - const: audio_cc_ext_if2_ibit
+            - const: audio_cc_ext_if4_ibit
+            - const: audio_cc_ext_if5_ibit
+            - const: audio_cc_codec_mem
+            - const: audio_cc_codec_mem0
+            - const: audio_cc_codec_mem1
+            - const: audio_cc_codec_mem2
+            - const: audio_cc_codec_mem3
+            - const: aon_cc_va_mem0
+        reg:
+          minItems: 8
+          maxItems: 8
+        reg-names:
+          items:
+            - const: lpass-hdmiif
+            - const: lpass-lpaif
+            - const: lpass-rxtx-cdc-dma-lpm
+            - const: lpass-rxtx-lpaif
+            - const: lpass-va-lpaif
+            - const: lpass-va-cdc-dma-lpm
+            - const: lpass-wsa-lpaif
+            - const: lpass-aud-lpaif
+        interrupts:
+          minItems: 6
+          maxItems: 6
+        interrupt-names:
+          items:
+            - const: lpass-irq-lpaif
+            - const: lpass-irq-hdmi
+            - const: lpass-irq-vaif
+            - const: lpass-irq-rxtxif
+            - const: lpass-irq-wsaif
+            - const: lpass-irq-audif
+        power-domain-names: false
+
+      required:
+        - iommus
+        - power-domains
+
 examples:
   - |
     #include <dt-bindings/sound/sc7180-lpass.h>

-- 
2.34.1

