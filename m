Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469531;
	b=gMq+JHMi9+LEvZclc2mZJGruJLMpzkcab3Jkk7KquZRsoWyrI1yX8W75nCXvc74nivTo
	 zyW1dmQjW5A0fjbF5KeyggbNMV9VzTTAqD+ZKyLVGy7rgiMAwmCb+OIls7ORcRswJ3xUM
	 XlRcklx3qnezacBdebwNS5utn4DreX4q/iz0rYrRncVlrQFp8EleNGZ8vsj7HbTpJzy5d
	 VF+G/QGxdAWW0OnpDR33BOwt6rkobBPD4h6TELcUhzxb0BFiUusd8Ak97nzEU172xTqMw
	 dSr5LxxXZ2IhHCVQYdDDV1XHRtz4yWhzcxdrQ0zEhr6EuSmAUiXZLfQK04BSvgpl7mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=p5Na5jq8zGFcSOpVuDF9/mujcgFAM3fkFykqErNXXlw=;
	b=Ggnm1vWShuYDtUumTjA9YH64su42jRRGtwuiM5Yg3w0t8KFCQHQ1+dSOcT277Lz20AYI
	 TH89JpF8knWq5Ap6VUW2bm8apPfT9k45CIjXSwvBhgkUlFrhn2yRmbfiZ4KUVXxxwPKxr
	 BOUZvvlAFuaKe2rsZ3p+aK/QXe++12BhoGMIE7yFTGL7DCxVZnE6F1R1aTbB3IlVNTem1
	 JsYIFTb7cvBeNPGOcbgVpndjv2d+D++slh4W1RLt/6CMH0Bnd2rAire9pRlBrmGOLMLNZ
	 rfMunz2BepHmP4vtqc/Xhi0mwYp5ONMR+y1qynmelaKjjO6mGxKon6N2ocZfqq7O3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J6H2Le5n;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93104606A690
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93104606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J6H2Le5n
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso5407585e9.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469529; x=1799074329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p5Na5jq8zGFcSOpVuDF9/mujcgFAM3fkFykqErNXXlw=;
        b=J6H2Le5nHxbk7SLCzLPqkZWuSE4+OCBa8h5l0pXblc6ImFvjXXE0J+4HHhKp8OACy4
         I8oYTa70pNQHTNh9FC5QQ/xMZHzdg0lm6nqmR+P+mMWX5/lLCKimtewcH+8FwbTIPJ9Q
         c3W/GovWUThgV5aWKlTxZ4pJlxL3QjWKbqZg5e0thBvmq3LNfer36VhsJn8wgIzrJZ2g
         kJkGSPswGi+Hxv7+e0GJ2RGhWJwT3K6Qf5DkomYthBQxR8FxlWxtTJx0i3hfm+I46x41
         7gKVjMlhW7DPchfxhUkqGWMl6qVcujfKvlF/+Hkgs9iatntgs6qepfNg3VhFrIX1SBG6
         dLxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469529; x=1799074329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p5Na5jq8zGFcSOpVuDF9/mujcgFAM3fkFykqErNXXlw=;
        b=skr+4+7Wtb0LO1yWfSbwO2yloDHlh2bN4EyvsWb5ze4Tp6BeM83JMVzDnGkB8RzHkk
         8Y5O6leAmX29xDGJqWjvsDE2aGDe7RXJdc1UwMUu4603t1xw7J41dHgcrKHT3ULOr1UT
         8VTGjpEV8ZUfX6q2KF0/IeMySBDR9OnhiE1BpCWHlv1IN9II41310DflhEyEER6Yah2U
         Aqy7cYbqJuk9oKpay6egdGUTzC+Vm+ozD06xs4/L0cPi+dqtL4654/4X+pP9jMvekIxs
         Mrv+lhvbEJ8iGtEYm4iRNqI+0Z1FewppW6l+ORCi3ej65WbAtFW28hcAq2c6MZH1qQbV
         bMwg==
X-Forwarded-Encrypted: i=1; AL+hErE5aTz74TZvCt3pK0poJsTjVmBQCyzvd5080aTKqi2yJ2tu7IGMb/ptl8OtScYrAVxnfEprKk0m3wTT@vger.kernel.org
X-Gm-Message-State: AB4q+uEXZ/CcZXYYM+u8+XqSOOyE+TNt37IiMiY5mhzmHKS8r9jWZNEU
	8rV/QflouRYf0AwxOWoAi6raqnrkjv5llvtsP+N6Dsy90E4OhznvEjY2Dwv+PqsmnTE=
X-Gm-Gg: AZFdTZfoSt7SsUB0ZSO4G8Y5so8IHyAGXvL6V9lRzU8/0Sb0oS/085L6gWVw158put0
	hkfOEbL1zJ/zyHlut7qr0We8uDMeRFUT1Z9JqOxSnC4HpWYDm8mPxBF+58Bx3t7f3ZXZaPRofff
	3HQ63M8y5QHh7V4JCmiiF2+G5d5nCT0MBTCwg2HEkhhSklu+yYtzR5viKL15vKV8Hhe4kLxlHvk
	NCfloKmn4Syt2cfekPfK2e/5pNwaSEwZehY33Q5iveaCf54TKEXl1FMbKRgsHGjynaWd1PXgI2z
	MQNtuwFUI8plOrcd/3+rV1j/iRPCoo60TwaxfmJeF2akoKhqLWkSzNtQEQp/ZzYbL0ZYel/w6PY
	cAKbLyS820F5dhchRmiLTMGhPS10ZPMeB4do3BKMjcsXwXmmiLEshBXNoRWR1vh6zizdXzpjNAX
	QDlV4FFuR/wAQ/9gqA3fpI5oKaESs3dhh9q3sDAHBMKSADsVHR6moZnZJTm9bK8IK6FLzttAXpV
	0NyrjP3+bC1L2aMO09ealrPzT5rW8RAp13dIxrNRz3c1wUmTGLl2i506oCWJyTQ7gGZaiMGxXHJ
	2kF2sfb+zCBEGsIjfZ9cBNsZh8x9reY+i29fa/QzxGgNBB7XNTGILNVy2f1x
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr336146975e9.20.1798469528592;
        Mon, 28 Dec 2026 06:52:08 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:08 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:50 +0100
Subject: [PATCH 2/7] ASoC: qcom: qdsp6: q6afe: Add support for PCM ports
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
Message-Id: <20261228-qdsp6-pcm-v1-2-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

MDM9607 supports PCM ports for connecting external audio codecs. The DSP
exposes these as dedicated AFE ports configured through
AFE_PARAM_ID_PCM_CONFIG. This is similar to TDM ports, but with slightly
different configuration options. Some firmware versions support both (with
the same physical pins).

Add support for the primary through senary PCM ports with short frame sync
and 16-bit linear PCM samples. Long frame sync, A-law/mu-law companding and
padding are left for future work.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/common.h      |   2 +-
 sound/soc/qcom/qdsp6/q6afe.c | 149 +++++++++++++++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/q6afe.h |  15 +++++
 3 files changed, 165 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 4d489db39356..76b101ecec6d 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -7,7 +7,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <sound/soc.h>
 
-#define LPASS_MAX_PORT			(AIF_TDM_TX_12 + 1)
+#define LPASS_MAX_PORT			(SENARY_PCM_TX + 1)
 
 struct qcom_snd_tdm_slot_cfg {
 	unsigned int tx_mask;
diff --git a/sound/soc/qcom/qdsp6/q6afe.c b/sound/soc/qcom/qdsp6/q6afe.c
index 4b2620cb9c4a..b597575f5f72 100644
--- a/sound/soc/qcom/qdsp6/q6afe.c
+++ b/sound/soc/qcom/qdsp6/q6afe.c
@@ -43,6 +43,7 @@
 
 #define AFE_PARAM_ID_SLIMBUS_CONFIG    0x00010212
 #define AFE_PARAM_ID_I2S_CONFIG	0x0001020D
+#define AFE_PARAM_ID_PCM_CONFIG	0x0001020E
 #define AFE_PARAM_ID_TDM_CONFIG	0x0001029D
 #define AFE_PARAM_ID_PORT_SLOT_MAPPING_CONFIG	0x00010297
 #define AFE_PARAM_ID_CODEC_DMA_CONFIG	0x000102B8
@@ -128,6 +129,14 @@
 #define AFE_PORT_ID_TERTIARY_MI2S_TX        0x1005
 #define AFE_PORT_ID_QUATERNARY_MI2S_RX      0x1006
 #define AFE_PORT_ID_QUATERNARY_MI2S_TX      0x1007
+#define AFE_PORT_ID_PRIMARY_PCM_RX          0x100a
+#define AFE_PORT_ID_PRIMARY_PCM_TX          0x100b
+#define AFE_PORT_ID_SECONDARY_PCM_RX        0x100c
+#define AFE_PORT_ID_SECONDARY_PCM_TX        0x100d
+#define AFE_PORT_ID_TERTIARY_PCM_RX         0x1012
+#define AFE_PORT_ID_TERTIARY_PCM_TX         0x1013
+#define AFE_PORT_ID_QUATERNARY_PCM_RX       0x1014
+#define AFE_PORT_ID_QUATERNARY_PCM_TX       0x1015
 #define AFE_PORT_ID_QUINARY_MI2S_RX	    0x1016
 #define AFE_PORT_ID_QUINARY_MI2S_TX	    0x1017
 #define AFE_PORT_ID_SENARY_MI2S_RX          0x1018
@@ -146,6 +155,10 @@
 #define AFE_PORT_ID_INT5_MI2S_TX	    0x1039
 #define AFE_PORT_ID_INT6_MI2S_RX	    0x103a
 #define AFE_PORT_ID_INT6_MI2S_TX	    0x103b
+#define AFE_PORT_ID_QUINARY_PCM_RX          0x103c
+#define AFE_PORT_ID_QUINARY_PCM_TX          0x103d
+#define AFE_PORT_ID_SENARY_PCM_RX           0x103e
+#define AFE_PORT_ID_SENARY_PCM_TX           0x103f
 
 /* Start of the range of port IDs for TDM devices. */
 #define AFE_PORT_ID_TDM_PORT_RANGE_START	0x9000
@@ -512,6 +525,56 @@ struct afe_param_id_i2s_cfg {
 	u16	reserved;
 } __packed;
 
+#define AFE_API_VERSION_PCM_CONFIG	0x1
+
+/* afe_param_id_pcm_cfg.aux_mode: short sync (PCM) or long sync (AUX) */
+#define AFE_PORT_PCM_AUX_MODE_PCM	0x0
+#define AFE_PORT_PCM_AUX_MODE_AUX	0x1
+
+/* afe_param_id_pcm_cfg.sync_src: frame sync from outside or generated */
+#define AFE_PORT_PCM_SYNC_SRC_EXTERNAL	0x0
+#define AFE_PORT_PCM_SYNC_SRC_INTERNAL	0x1
+
+/* afe_param_id_pcm_cfg.frame_setting: number of bits per frame */
+#define AFE_PORT_PCM_BITS_PER_FRAME_8	0x0
+#define AFE_PORT_PCM_BITS_PER_FRAME_16	0x1
+#define AFE_PORT_PCM_BITS_PER_FRAME_32	0x2
+#define AFE_PORT_PCM_BITS_PER_FRAME_64	0x3
+#define AFE_PORT_PCM_BITS_PER_FRAME_128	0x4
+#define AFE_PORT_PCM_BITS_PER_FRAME_256	0x5
+
+/*
+ * afe_param_id_pcm_cfg.quantype: encoding of the samples on the PCM interface
+ * (A-law, mu-law or linear), each with or without padding.
+ */
+#define AFE_PORT_PCM_ALAW_NOPADDING	0x0
+#define AFE_PORT_PCM_MULAW_NOPADDING	0x1
+#define AFE_PORT_PCM_LINEAR_NOPADDING	0x2
+#define AFE_PORT_PCM_ALAW_PADDING	0x3
+#define AFE_PORT_PCM_MULAW_PADDING	0x4
+#define AFE_PORT_PCM_LINEAR_PADDING	0x5
+
+/*
+ * afe_param_id_pcm_cfg.ctrl_data_out_enable: whether the PCM block shares
+ * the data-out signal with other masters.
+ */
+#define AFE_PORT_PCM_CTRL_DATA_OE_DISABLE	0x0
+#define AFE_PORT_PCM_CTRL_DATA_OE_ENABLE	0x1
+
+struct afe_param_id_pcm_cfg {
+	u32	pcm_cfg_minor_version;
+	u16	aux_mode;		/* AFE_PORT_PCM_AUX_MODE_* */
+	u16	sync_src;		/* AFE_PORT_PCM_SYNC_SRC_* */
+	u16	frame_setting;		/* AFE_PORT_PCM_BITS_PER_FRAME_* */
+	u16	quantype;		/* AFE_PORT_PCM_*_{NO,}PADDING */
+	u16	ctrl_data_out_enable;	/* AFE_PORT_PCM_CTRL_DATA_OE_* */
+	u16	reserved;
+	u32	sample_rate;
+	u16	bit_width;		/* only 16 is supported */
+	u16	num_channels;		/* 1 to 4 */
+	u16	slot_number_mapping[4];	/* 1-based slot of each channel */
+} __packed;
+
 struct afe_param_id_tdm_cfg {
 	u32	tdm_cfg_minor_version;
 	u32	num_channels;
@@ -624,6 +687,7 @@ union afe_port_config {
 	struct afe_param_id_hdmi_multi_chan_audio_cfg hdmi_multi_ch;
 	struct afe_param_id_slimbus_cfg           slim_cfg;
 	struct afe_param_id_i2s_cfg	i2s_cfg;
+	struct afe_param_id_pcm_cfg	pcm_cfg;
 	struct afe_param_id_tdm_cfg	tdm_cfg;
 	struct afe_param_id_cdc_dma_cfg	dma_cfg;
 	struct afe_param_id_usb_cfg usb_cfg;
@@ -739,6 +803,30 @@ static struct afe_port_map port_maps[AFE_PORT_MAX] = {
 				SENARY_MI2S_RX, 1, 1},
 	[SENARY_MI2S_TX] =   { AFE_PORT_ID_SENARY_MI2S_TX,
 				SENARY_MI2S_TX, 0, 1},
+	[PRIMARY_PCM_RX] =	{ AFE_PORT_ID_PRIMARY_PCM_RX,
+				  PRIMARY_PCM_RX, 1, 1},
+	[PRIMARY_PCM_TX] =	{ AFE_PORT_ID_PRIMARY_PCM_TX,
+				  PRIMARY_PCM_TX, 0, 1},
+	[SECONDARY_PCM_RX] =	{ AFE_PORT_ID_SECONDARY_PCM_RX,
+				  SECONDARY_PCM_RX, 1, 1},
+	[SECONDARY_PCM_TX] =	{ AFE_PORT_ID_SECONDARY_PCM_TX,
+				  SECONDARY_PCM_TX, 0, 1},
+	[TERTIARY_PCM_RX] =	{ AFE_PORT_ID_TERTIARY_PCM_RX,
+				  TERTIARY_PCM_RX, 1, 1},
+	[TERTIARY_PCM_TX] =	{ AFE_PORT_ID_TERTIARY_PCM_TX,
+				  TERTIARY_PCM_TX, 0, 1},
+	[QUATERNARY_PCM_RX] =	{ AFE_PORT_ID_QUATERNARY_PCM_RX,
+				  QUATERNARY_PCM_RX, 1, 1},
+	[QUATERNARY_PCM_TX] =	{ AFE_PORT_ID_QUATERNARY_PCM_TX,
+				  QUATERNARY_PCM_TX, 0, 1},
+	[QUINARY_PCM_RX] =	{ AFE_PORT_ID_QUINARY_PCM_RX,
+				  QUINARY_PCM_RX, 1, 1},
+	[QUINARY_PCM_TX] =	{ AFE_PORT_ID_QUINARY_PCM_TX,
+				  QUINARY_PCM_TX, 0, 1},
+	[SENARY_PCM_RX] =	{ AFE_PORT_ID_SENARY_PCM_RX,
+				  SENARY_PCM_RX, 1, 1},
+	[SENARY_PCM_TX] =	{ AFE_PORT_ID_SENARY_PCM_TX,
+				  SENARY_PCM_TX, 0, 1},
 	[PRIMARY_TDM_RX_0] =  { AFE_PORT_ID_PRIMARY_TDM_RX,
 				PRIMARY_TDM_RX_0, 1, 1},
 	[PRIMARY_TDM_TX_0] =  { AFE_PORT_ID_PRIMARY_TDM_TX,
@@ -1298,7 +1386,9 @@ int q6afe_port_set_sysclk(struct q6afe_port *port, int clk_id,
 		break;
 	case Q6AFE_LPASS_CLK_ID_PRI_MI2S_IBIT ... Q6AFE_LPASS_CLK_ID_QUI_MI2S_OSR:
 	case Q6AFE_LPASS_CLK_ID_MCLK_1 ... Q6AFE_LPASS_CLK_ID_INT_MCLK_1:
+	/* PCM and TDM share the same bit clock IDs */
 	case Q6AFE_LPASS_CLK_ID_PRI_TDM_IBIT ... Q6AFE_LPASS_CLK_ID_QUIN_TDM_EBIT:
+	case Q6AFE_LPASS_CLK_ID_SEN_PCM_IBIT ... Q6AFE_LPASS_CLK_ID_SEN_PCM_EBIT:
 	case Q6AFE_LPASS_CLK_ID_WSA_CORE_MCLK ... Q6AFE_LPASS_CLK_ID_VA_CORE_2X_MCLK:
 		cset.clk_set_minor_version = AFE_API_VERSION_CLOCK_SET;
 		cset.clk_id = clk_id;
@@ -1684,6 +1774,60 @@ int q6afe_i2s_port_prepare(struct q6afe_port *port, struct q6afe_i2s_cfg *cfg)
 }
 EXPORT_SYMBOL_GPL(q6afe_i2s_port_prepare);
 
+/**
+ * q6afe_pcm_port_prepare() - Prepare pcm afe port.
+ *
+ * @port: Instance of afe port
+ * @cfg: PCM configuration for the afe port
+ * Return: 0 on success, negative errno on failure.
+ */
+int q6afe_pcm_port_prepare(struct q6afe_port *port, struct q6afe_pcm_cfg *cfg)
+{
+	struct afe_param_id_pcm_cfg *pcm = &port->port_cfg.pcm_cfg;
+	int i;
+
+	switch (cfg->frame_bits) {
+	case 8:
+		pcm->frame_setting = AFE_PORT_PCM_BITS_PER_FRAME_8;
+		break;
+	case 16:
+		pcm->frame_setting = AFE_PORT_PCM_BITS_PER_FRAME_16;
+		break;
+	case 32:
+		pcm->frame_setting = AFE_PORT_PCM_BITS_PER_FRAME_32;
+		break;
+	case 64:
+		pcm->frame_setting = AFE_PORT_PCM_BITS_PER_FRAME_64;
+		break;
+	case 128:
+		pcm->frame_setting = AFE_PORT_PCM_BITS_PER_FRAME_128;
+		break;
+	case 256:
+		pcm->frame_setting = AFE_PORT_PCM_BITS_PER_FRAME_256;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	pcm->pcm_cfg_minor_version = AFE_API_VERSION_PCM_CONFIG;
+	pcm->aux_mode = AFE_PORT_PCM_AUX_MODE_PCM;
+	if (cfg->sync_internal)
+		pcm->sync_src = AFE_PORT_PCM_SYNC_SRC_INTERNAL;
+	else
+		pcm->sync_src = AFE_PORT_PCM_SYNC_SRC_EXTERNAL;
+	pcm->quantype = AFE_PORT_PCM_LINEAR_NOPADDING;
+	pcm->ctrl_data_out_enable = AFE_PORT_PCM_CTRL_DATA_OE_DISABLE;
+	pcm->reserved = 0;
+	pcm->sample_rate = cfg->sample_rate;
+	pcm->bit_width = cfg->bit_width;
+	pcm->num_channels = cfg->num_channels;
+	for (i = 0; i < ARRAY_SIZE(pcm->slot_number_mapping); i++)
+		pcm->slot_number_mapping[i] = cfg->slot_mapping[i];
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(q6afe_pcm_port_prepare);
+
 /**
  * q6afe_cdc_dma_port_prepare() - Prepare dma afe port.
  *
@@ -1850,6 +1994,11 @@ struct q6afe_port *q6afe_port_get_from_id(struct device *dev, int id)
 	case AFE_PORT_ID_INT6_MI2S_TX:
 		cfg_type = AFE_PARAM_ID_I2S_CONFIG;
 		break;
+	case AFE_PORT_ID_PRIMARY_PCM_RX ... AFE_PORT_ID_SECONDARY_PCM_TX:
+	case AFE_PORT_ID_TERTIARY_PCM_RX ... AFE_PORT_ID_QUATERNARY_PCM_TX:
+	case AFE_PORT_ID_QUINARY_PCM_RX ... AFE_PORT_ID_SENARY_PCM_TX:
+		cfg_type = AFE_PARAM_ID_PCM_CONFIG;
+		break;
 	case AFE_PORT_ID_PRIMARY_TDM_RX ... AFE_PORT_ID_QUINARY_TDM_TX_7:
 		cfg_type = AFE_PARAM_ID_TDM_CONFIG;
 		break;
diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
index 1ac70eb62857..846bbbd1635b 100644
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -93,6 +93,10 @@
 #define Q6AFE_LPASS_CLK_ID_QUIN_PCM_EBIT                          0x209
 /* Clock ID for QUINARY PCM OSR  */
 #define Q6AFE_LPASS_CLK_ID_QUI_PCM_OSR                            0x20A
+/* Clock ID for Senary PCM IBIT */
+#define Q6AFE_LPASS_CLK_ID_SEN_PCM_IBIT                           0x20B
+/* Clock ID for Senary PCM EBIT */
+#define Q6AFE_LPASS_CLK_ID_SEN_PCM_EBIT                           0x20C
 
 /** Clock ID for Primary TDM IBIT */
 #define Q6AFE_LPASS_CLK_ID_PRI_TDM_IBIT                           0x200
@@ -182,6 +186,15 @@ struct q6afe_i2s_cfg {
 	int fmt;
 };
 
+struct q6afe_pcm_cfg {
+	u16	num_channels;
+	u16	bit_width;
+	u32	sample_rate;
+	bool	sync_internal;	/* generate frame sync (and bit clock) */
+	u16	frame_bits;	/* bits per frame: 8, 16, 32, 64, 128 or 256 */
+	u16	slot_mapping[4];	/* 1-based slot of each channel */
+};
+
 struct q6afe_tdm_cfg {
 	u16	num_channels;
 	u32	sample_rate;
@@ -239,6 +252,7 @@ struct q6afe_port_config {
 	struct q6afe_hdmi_cfg hdmi;
 	struct q6afe_slim_cfg slim;
 	struct q6afe_i2s_cfg i2s_cfg;
+	struct q6afe_pcm_cfg pcm_cfg;
 	struct q6afe_tdm_cfg tdm;
 	struct q6afe_cdc_dma_cfg dma_cfg;
 	struct q6afe_usb_cfg usb_audio;
@@ -258,6 +272,7 @@ void q6afe_hdmi_port_prepare(struct q6afe_port *port,
 void q6afe_slim_port_prepare(struct q6afe_port *port,
 			  struct q6afe_slim_cfg *cfg);
 int q6afe_i2s_port_prepare(struct q6afe_port *port, struct q6afe_i2s_cfg *cfg);
+int q6afe_pcm_port_prepare(struct q6afe_port *port, struct q6afe_pcm_cfg *cfg);
 void q6afe_tdm_port_prepare(struct q6afe_port *port, struct q6afe_tdm_cfg *cfg);
 void q6afe_cdc_dma_port_prepare(struct q6afe_port *port,
 				struct q6afe_cdc_dma_cfg *cfg);

-- 
2.56.1

