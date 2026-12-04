Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399618;
	b=4W8VrNeY3pDSW32di6PTyCqcFU8WOk+01NplNLpeSG/6pVw37qs6/DL4D+4Ip7ppu3no
	 U4aIH6GkIJrkyrrJZRQnx+58C0QCDPSj40aeqfFwpz2ibsgOfy3OqjhVpOzZRqroSuVUQ
	 Frqc5L3U9Mvq400tDcfUqcFvA+FoP/ljGF8t/HA5F+6qFYWIi2vjRkNYC/bFB6Md+VCUX
	 u7N8xPnw1Ey0qk52KsatH4ENLxj82x8oRkeBsAwLwxovfUDSGYzgYE+FOgZWy/XJNr84D
	 6F03ZTmlI1ELznqwtR2cp7qqP06I2pIEel+KX2D+E1wSFlcYfCulnYufAPXDg2jvPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
	b=YnGZKekkczOA63QghNesfzcMAMKBh7Lq0ikj7ECVXHtj6qBLooRqPBZWVtlVN4XDu3l6
	 Vlnz0ZYAPzlsqmaduj8YCM0h7CHYeH5agqt+mepsxpQjMC/7CZE6BKH9T8qOm+ROCScfa
	 YzoHjxqBz33cxbMVAMS+NJ6HTPbHTd+Omds1f4xiBGuJ5O2OSZQFWC3DjozX6rav+O4mu
	 tJKpkE+WWBrGW2cKB6xUW3h1boIvv8ZiyVorD8MVVnThNEP5uEw2DKg9G9e3mCAqS+e4B
	 vU5Nrd4YllcSC7A3DS7UxXPCH6u0qqtYElX8xox0CC0Zr9r6E8QethECeCQ39Ugm8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGIWm96H;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD4D606A690
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD4D606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JGIWm96H
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso10482625e9.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 07:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399615; x=1797004415; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
        b=JGIWm96Hk7aTFXT0LiVbWLwZx6FMvFFoNaS7riN77R1lfqrK2WMMPQZGTCksFTEvEu
         AfK8JX2S69Z/knBaOk8spHfOkk/+xhLLLvnjZ28aQ/Q/k8qKnSXfSlOOm40dJfLJHC7E
         w4mAuZ6DhaQ9Y767xL73NwbEnAY5K86Ui/kl/9tlR0gdSpDcToItIlTcbyuCKnsmEQlv
         8JOhxKPf46zc2Cae8KGmvLSevCnkKCMN+Q9ltB3AWS5cYHOmVI/VZya+6GhctRDIlUbo
         kxv0xUgdpa2ejSSoshaffcAjQt/pXj9ZAcX8cNrs595De475R8gOttXbg5T7T6OiRGip
         CRPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399615; x=1797004415;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TbewVFmdsysxKcuCrQdCyj2xstkq/s7NHCPBGmFBVI0=;
        b=EE/uKfBb0Ugr3HBSQDlKtadbD8BuWcFYzuv22jQsSMfWYFjCLKKAy76LGXl39Nhq3g
         cu5COGhuOJ93RNNV74oSP+E1PWTNl40qZTuuSTIjyHpH6j59/wbx5ASKBRVgPwYo6rDz
         Gu3Cv106W5W6JD0/nyqma0YiV0h4G47sfdJf5hK/aev61O4CZo5oZrTYoIW4lrSk8SyW
         W2yfIFU3aEnnw+waSgMQQt2Gt1ESyBIEYHA6VRUlsEzFG10nAdDYG66UnFhCCISaOl2y
         GKqJmknjRRjCixMWlvxUHCL0OtgcFtrDDhvTaqyIrW0E7P6L5DVjPmKL8K8AIBnnLsHT
         atfg==
X-Forwarded-Encrypted: i=1; AL+hErHLrPPnLIfQdgOIyE6ivMJ9SmcLKCjejYQ8Z8ZnzjkwOfGrXzltYITb09F0jx/3BMC8tu0Ip/Pjy4eL@vger.kernel.org
X-Gm-Message-State: APuU4Z8Cii1nNOpaMf9NrNBcSxu8RW/x7NyCkO7FvgHl0MImyl/qB3UD
	eQRSl3My/dj5nHC1UBifExxSqUksTgzHZsxvrygW9vzv5MF+iJwzewvyHjWjTsL3YKy16p7LlJA
	zf0U6
X-Gm-Gg: AZFdTZen+a6rFGRV2bkQrw7NeIdix1SzwsIk7yShPw2kdRcmGNAAmGtHaNz6/oIIuf4
	49eLjBwdhq90ZJCUF7UmBFEevcEXbxx03/Q9TRw2xHPoN9lYtSEHwESI4EWrZvBsABKk81AASME
	0hw06pFpBj6Oa9NQOkobHRccDpNDagJ/Lqb0RMlSO0rZUSOD2vrn+10qrg2KemIA9FUf1dUNom6
	IRAhA36nlqQVHpR8GtWVWbb/xOngi2AsuB2TJcH0kh+SSQbV89xTBppmXhHrbQI633nWGgWqAD2
	Okk7kF6ir8Q/OYuYeIQFuNIxgrTsVbJf40rRlfTYp914jdyeSQerTh8Dsm81OXHlYmMWYtWLH0f
	MYaLJujU1shjvy9y7ZMHx/cXgA2cpn91Fo07iBAhPUu0/FRFvaGtorEFazAfMCi7KU1BRJuUpHx
	75KWk0Mn1L8YBYohCdA1b1Fvp55M+KHt5vOnZz0jBSRNrCCT5o/d0EKjvxX5i/Rr53aYWTZX03N
	EgSKKfHJTS1+4/cf6JD9/HxviNuldk+/7RjLLI5aF7aoYIctUuQ9pahF+5FLDevLaUSLM8g7kzY
	9WAATf/Ptcx4TJg41WsbiWgpips6UeUIy7Jif4sYpsKm0fv2nqM=
X-Received: by 2002:a05:600c:8b34:b0:4bb:8143:e182 with SMTP id 5b1f17b1804b1-4bbeb8512c9mr46783805e9.5.1796399615377;
        Fri, 04 Dec 2026 07:53:35 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:35 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:22 +0100
Subject: [PATCH v3 14/19] ASoC: qcom: lpass: support LPM memory type for
 I2S LPAIFs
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
Message-Id: <20261204-topic-sm8650-el2-v3-14-8384ef0ac751@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2400;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UX1Tne2tKvwx98oB7eZ/uqM9X8LAabEMp74ho5pRl64=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHvxTfG/8nqmVeZJVJGwveZgP5Mt2r/KTBajdu3
 MOXcYIaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7wAKCRB33NvayMhJ0ZxzEA
 CzDa7hlRp5SbtGhO/Bx2KXZY+G/ig+U+TvZdXofkof1V9r+FI7DoF/cnGjZzrFauPyOT63s781m7Jc
 1t82hveLGKtfWnRo5tgDi+kFs0fC4yTeblr1MIKuKHlmCNxjJe5CHmQPST33WM+T1v0JSg8rZoegJI
 ZVVhUTnFW+YBwk556ZoUOYI/51xcqyFzkZutx3zXK4c7iwI2A5gd0Hzjn4PWCkVoelLU3wuhqcLhRU
 Ic9D/wopBp2tPYvMy1+iQYMiJdh85hikBVImsmQfAR+bHEZhrDvHhxr1RqCAhpb9e/sul4x0p9tSBL
 4AToeTVNnmMPtD3mHQEge6EYAjciWI49FgzlrMMd7tekawqhBRzC8sbF49/6M6FpS7n066d8gveuGl
 jnwh5GNmsU0Lx0uTgBCvjt5BPOlVBmrBrqCBPq2w2YRRB0JgV84nwpG4TlnoNniH9SboVJ2o3iZ+Q3
 4ZSYkEQBALH62z/D4XYCb86D8kquKEgZ97gxXfjNNmwHIpIekwyi0TOGL/XF4oLXqbqezpWIh7jgUK
 YYM18YrNV6RZVpEROojXWO4pUnjxEaSqoUoXssTQm7OHJXKA2V9FdJ0I48+yVZjOUaYWiVg2WtrFrf
 Cfqxh3/6eQZzif92IQn9uMF2hfHKbN39EaeMasJMApRedgwtO0F2VfvgILUQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When using MI2S on non-core LPAIFs, the hardware can only
fetch data from the LPM buffers and not from DDR memory,
like the RXTX/VA/WSA codec handlers, so add a way to describe
which LPM memory is used for each LPAIF in the MI2S
descriptor.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c |  1 +
 sound/soc/qcom/lpass.h     | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 902ad6554510..a83507c2cd55 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1437,6 +1437,7 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 						&drvdata->lpaif[lpaif_idx];
 					drvdata->mi2s_intf[port_id] =
 						desc->port_desc[lpaif_port].intf;
+					drvdata->mi2s_lpm[port_id] = desc->lpm_type;
 				}
 			}
 		} else {
diff --git a/sound/soc/qcom/lpass.h b/sound/soc/qcom/lpass.h
index 70d64bf3f073..71f1274dfa89 100644
--- a/sound/soc/qcom/lpass.h
+++ b/sound/soc/qcom/lpass.h
@@ -153,10 +153,17 @@ struct mi2s_port_desc {
 	unsigned int id;	/* DAI ID */
 };
 
+enum lpass_lpm {
+	LPASS_LPM_NONE = 0,	/* DMA buffer in DDR */
+	LPASS_RXTX_CDC_LPM,	/* CODEC LPM */
+	LPASS_VA_CDC_LPM,	/* VA LPM */
+};
+
 /* Extended LPAIF MI2S layout */
 struct lpaif_mi2s_desc {
 	const char *reg_name;
 	const char *irq_name;
+	enum lpass_lpm lpm_type;
 	struct mi2s_port_desc *port_desc;
 	unsigned int port_desc_count;
 };
@@ -197,6 +204,7 @@ struct lpass_data {
 	/* LPAIF instance and interface index of each MI2S port */
 	struct lpass_lpaif *mi2s_lpaif[LPASS_MAX_MI2S_PORTS];
 	unsigned int mi2s_intf[LPASS_MAX_MI2S_PORTS];
+	enum lpass_lpm mi2s_lpm[LPASS_MAX_MI2S_PORTS];
 	unsigned long lpaif_port_enable;
 
 	/* low-power audio interface (LPAIF) registers */
@@ -261,6 +269,19 @@ struct lpass_data {
 	struct lpass_sstream_ctl *sstream_ctl;
 };
 
+static inline bool is_lpm_mi2s_port(struct lpass_data *drvdata, unsigned int dai_id)
+{
+	unsigned int port_id;
+
+	switch (dai_id) {
+	case MI2S_PRIMARY ... MI2S_QUINARY:
+	case MI2S_SENARY ... MI2S_SEPTENARY:
+		port_id = mi2s_port_id(dai_id);
+		return drvdata->mi2s_lpm[port_id] != LPASS_LPM_NONE;
+	}
+	return false;
+}
+
 /* Vairant data per each SOC */
 struct lpass_variant {
 	u32	irq_reg_base;

-- 
2.34.1

