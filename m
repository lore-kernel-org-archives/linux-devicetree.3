Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399612;
	b=1xR4jankDS1HJmSlCLJLbZN6lxhQZDL0sRHC+zx3CUMDd3CGaLd3KetZEhE37DhkRkdb
	 AizCUc8JqVcK96JgKD8++/sneaRtt+I8Cr8TpUpmh6cOfKCEoI/q0MHAks5m0dy5qAqDT
	 FUKEKq/ot1si0DuesiWCecJ53huLTG3STBliu/vzWsIEKfygiMFTsuc/ePMKU5p+mGsOi
	 Mae7r5PlejgOgRA9xcRwbgWsHexAsvt/cSJ4vT42qLMl4LkBExxtM4IUvJmF8sJ4gCL3T
	 WmTIYyGcuhhwCXzua2M2YfGdr41vXeO8d8FgjVGnnPl0n4zCORn7XTEd208BjVb5NdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4b2lj7LeSQnKMrc53uVKFHrTjjDc4fNnYGcUzqoHzTQ=;
	b=5YP8DB2Xfp7FJ7X5qrCwE2J0Xml2QHYQ8fZjUB5f0xlGJy1Kv7AgZI2xF47uwcBkoT7P
	 aCitCSbcipp2q6LL/SCRaP7yyj6MgUXmhRbWW98Mq1vcKqNTTtT0QZ0vx+IyOpU8Dh7S9
	 E2jhXnxw6s40aGy1RHi+3R2eM8sZggoqGoXdu6pnDsMaG/OsepG1IChRRS9dgt37l79pm
	 nSsRzKgyjR5kW/8oeKJnGuXFH7tWeutSnUx/4tIqOTxuNYDf2K1wxbmac266+KSmBGFwK
	 raJ4m/ylSK7i6bSEj6TH5+IueHyL592bgO1esn+eoiWEbMqNLonlA475puAWgmz/+tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=okeepu1S;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE37D60A380C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE37D60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=okeepu1S
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so1024447f8f.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399610; x=1797004410; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4b2lj7LeSQnKMrc53uVKFHrTjjDc4fNnYGcUzqoHzTQ=;
        b=okeepu1Su++DzhsnoNIsuep0XMfpX9nX7bVivqNcBl1SL0tMMUXGtaug0+GVQPPdbg
         jgH6FiorPI/CpS/InlyHiWOy2jTWSKTZsRaHwWfj3Kj2+cqaXvDBNb78Fh66gCvx3Cfm
         5MAwEDQ6nE3KT40a7A3O7wBp3WLnNCyYBCR1WIWm920HybXWn0u81dqGKedhpbsFrDQK
         Pd3vdoJ5EUZ8G2t2LZKwLmxZgJVIKjh9oHJPnVbP4wwTccW/ZV+NuPjqkGzK/Vh1C9cF
         e+Ghk8x9fikgbRhprfwpyJrmJ+r+SiAIVY8c0lCLAF2FSc3uk11MLTFOx7b4LOEPcuV7
         bfJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399610; x=1797004410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4b2lj7LeSQnKMrc53uVKFHrTjjDc4fNnYGcUzqoHzTQ=;
        b=EInwEcrXE36NpY/WZ3i7Du/4ggH5d5DOcGhuIsyM1vuHAr/IyiUpJsDNN66VHAfDIh
         aon8Q8rIPxmbRqCIyNlKwRy6PCs9sTCC3s4+4cm4Dwv/M9qL5NyOVEzalETeICcsBMcY
         SUaLvUjy5/GHqM/fBqRkPn2LZX408jnMSJ4jmdlWnkJGKpMVp/uY76eQtov7M3wf0nNC
         7CUKKaDVT5EI32NjPI53r7BELNIi6+ZAjOQDSZ2dqfwQ/0uFo6oMsNtSiHAY0BPrn4YP
         aZQs3ZRXN5/qdUFPIpJjfyMlei40xZq7w/7vG8kpL/ODUapn/9WD6VS7Wf81I2/Y+V59
         RHHA==
X-Forwarded-Encrypted: i=1; AL+hErFsTf8dMeRpUUCjn3BWc1I7XKVEJCInyAbPMaaJuaiAplJ2QuxkwKolCYZyweOuPFayCPEykoUh/xPw@vger.kernel.org
X-Gm-Message-State: AB4q+uEolq+TjgHu7bYz405ei1IXwIGET7WxBIl1g9n9foB9rOXGhKmt
	5i4MrwC3GoYORYesYj6s0SX2qr1nlGz1L4ySU6VwawOHBMtYagQRs9gMrWjLXj3e0fasrq4XmQb
	vwuiP
X-Gm-Gg: AZFdTZeZdvdUeB1LiWK9V5DLGG5UrcS9iN1BK5QUcmsut5TiVnL4CscpwTU3XdguDdC
	EqHUbgQ9A9cs4FTz7ssfuMsO9JXLxn7vTGFT34v5wp6KLsk+IjZZCqY9EEx41WmGSOTJlfeEnVM
	sMLkhITEZpiw1zbX9E5QScXhgm44ZnX5RR9ig3oKMwoChwo9Z0fw58HAPB18TgTzK3j9dySkBMK
	CbBEKQJRwSe8Bi0KBM+IQHHxRDQ2YeyK/noN0wtcO1VO7iBOO0cL6eAYkNUsV/MX5VVIEw50pT9
	u67I3jLnTVdNXLi8VllL875q+1WJdO2LvqVCmQ+WSCIB8TKxWty42qJQqyJEg8fi4Qa5pnCAr71
	EhP5yGRgED0guobVDORzmjfNAhDycUVVSgpq2guGg1A0Ta51znZMKP+NDGLfGUv+dhjOwGmyZir
	8+SkOHSzisirIvdHxZU6wlKU41blMO42wAUausAkBMfvcxPyiQBvEFJsEQ1Dr5vuft3iICnrm00
	xo4oXCtw0QiFtA8zUxEU30Htm+/ZTxaKHdxH8dvjm+reqsqEPlpxdij5uVWbblnN45zwOGaoSXe
	CcVJPGnO1v9HyimO8fGldSR6rS2Ka8xw8w+iC0K63Xrd4gYvVA==
X-Received: by 2002:a5d:5888:0:b0:487:1ac0:32af with SMTP id ffacd0b85a97d-4d1ec91ac4cmr4753423f8f.51.1796399610031;
        Fri, 04 Dec 2026 07:53:30 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:29 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:16 +0100
Subject: [PATCH v3 08/19] ASoC: qcom: lpass-cpu: get the optional
 codec_mem3 clock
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
Message-Id: <20261204-topic-sm8650-el2-v3-8-8384ef0ac751@linaro.org>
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
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1381;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=pXnTVAJqMJDc+ez9ePxnZpJ1MFfUD+R6xCuBW4vIYFQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsTAH4uTz2trKCupvoiMOkayLVTiyauMnWrGiT
 /u9m4sCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0XjyEA
 DLnpXhviUSsACHb4HZinP12XnjHa4htdWvdXcsU5OXfIHsB2Tc2rSHCoEN6/dOTFVtOE7P1pI93wM1
 0osxDfL8+In20SsfJApliHNiHPqxMzK8RnwpecIOjpYUZQgDUMSjJKX1VtaPiofDmGIBVZItYMdkjJ
 izUZY6aYMuj/WWlq8GrnvMBj7O+zvksUptLxaL4hMON/qKuz298WUxoFvny7lHdSd05l3X6QYC18PZ
 KhHG4dSGn+KsEhZW13oweUurC2SL/1QJsajRU6A3sewMMw+TdxsmlQNVTeTbHjVVv1q2QsPx/dZeS7
 84iBqPdzE1CExtg/Pq4IQBRjLlY1WEItGW7Asa95FX3ffc5wWsAszINOh/saKvSqBfl1uU7XEsZB7T
 Q6ZsXUtLJtJCoPSbCymxn2NKAq7NAUqDf/4vkre4DxHSfsHmAjryHwn5+gpRoI6p4z5y+oaqRom7X3
 7dIK5fnzhriVgqHNRZAoEnqCSAM84cfZBzWEOiySaekySeAEmvs1Qw8qUNihUBtF9KuQjs6QKfPk7A
 pyq8EzdjWLLtx6hcWNCXW/Pp1AQWtXU3Hped6KYA2smWXrsfM0zjDqCK4XxL001Z9KBWOC62SgyzrE
 D84yZoClRdMHzBBCd+bZQRoaeMNsbwqZ3A65bbTxx9QBhDilTH9ZCsl71cgA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Some SoCs like SM8650 have a 4th codec LPM block, gated by its own
codec_mem3 clock, which the driver doesn't get.

Get the optional audio_cc_codec_mem3 clock with the other codec DMA clocks.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 4 ++++
 sound/soc/qcom/lpass.h     | 1 +
 2 files changed, 5 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 5fb20e284afe..308910744223 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1072,6 +1072,10 @@ static int of_lpass_cdc_dma_clks_parse(struct device *dev,
 	if (IS_ERR(data->codec_mem2))
 		return PTR_ERR(data->codec_mem2);
 
+	data->codec_mem3 = devm_clk_get_optional(dev, "audio_cc_codec_mem3");
+	if (IS_ERR(data->codec_mem3))
+		return PTR_ERR(data->codec_mem3);
+
 	data->va_mem0 = devm_clk_get(dev, "aon_cc_va_mem0");
 	if (IS_ERR(data->va_mem0))
 		return PTR_ERR(data->va_mem0);
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 68b71039b981..4231466928d4 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -107,6 +107,7 @@ struct lpass_data {
 	struct clk *codec_mem0;
 	struct clk *codec_mem1;
 	struct clk *codec_mem2;
+	struct clk *codec_mem3;
 	struct clk *va_mem0;
 
 	/* MI2S SD lines to use for playback/capture */

-- 
2.34.1

