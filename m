Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469534;
	b=EDXRBbWJZf0ky48dfpFxM2x0nhn7E7jlBd/E8QQ3PDlnGMADfa602OhCdDH8CQaZkttP
	 a+7+Hl9FIIKH7qg3XDGGd0PxSKurGm+eHxY77+ih+3j9pUlt/LSW4OfKr16dPgCUQDfyw
	 Y80Wtz6zTU5l+zDiS49WGuB/1APjGog5Z0JwUkKi+RukeXX2XaOsCB8XOdlfuDL2zTOFY
	 nmSk+tyTiYHK6k4qvN6EIOWaUFrs6QgaVd8u7ygyRpNCwbtmna+qdbwwjUnfrbNM1eDL7
	 IYqGPHfaDHfWvp/kx5If4AQb/05xKIbAeS8w/SkyhlgIUo0WSov0jzNx0MBGKmQpE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MkekQqd98/ZnNZyWzf2lzcDjbgF4GYnZ+Om88Oq66x0=;
	b=KauXMLxHRpGKYqYJrT30OaO9mChP8tBDXJv/CifMK8Lk2f2wJKXXXmxDQMmE4/6l6CbP
	 u4+AsarF7QMpDWxAlzrCL/mjTqeKi6qGfgvpWZefgE/EBPdlV4v2UV75U6J1BSeucFF+K
	 f7u7iIlNgtb6lnBwf0qa/S8DnyEeGaMKQwnzqGK4Q5BlpFcLvygNU1TBxblBQYdMKq/ai
	 9zyQWZaOFibcT1VKskIN+ltNhwL4YeY96cIXwCBBEeg5LF6kgWBkJtdqYJ5oYlDc5qanV
	 /ROAMqHwICCAmzHOuXOqoLkfoTeIqWY3bRx2HOTSvVg22mXX+zQ5GSpfz/FK9I9AftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=td3MrD9n;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034D3606A68C
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034D3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=td3MrD9n
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so39541765e9.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469531; x=1799074331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MkekQqd98/ZnNZyWzf2lzcDjbgF4GYnZ+Om88Oq66x0=;
        b=td3MrD9n4pOqcuAVwPXYXDs5VGJYmZLQCRrhoAUbI1BZsV8/dg8M0+DvCulDx+wKXg
         CY+9y9pAZUzXQUIUpgG8gmPUJbObqBmnslsMgrSHYNwOCf5ARUEhhX30IZLD+EKoQXvZ
         JEigA3g7YYCsU+M0P0vxfo25gje2oXgq6rD1xQZ1k9NisAwUhzRlOYNdYmxAE+U1YQ+m
         +cBDjLnF5plmZufmUbV8fj4H0oe3Hm3iX7op6jrttjAmxvNgfDWJVsq/2gjTuDtdXEYv
         ULLCgDcSH3WN9i6NwFm3D7gxbiVogYWyyKjz9G94NqB1przru6zDiJ5MFtkuJ6SBZ98A
         exZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469531; x=1799074331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MkekQqd98/ZnNZyWzf2lzcDjbgF4GYnZ+Om88Oq66x0=;
        b=SCPn03uEZo4J/J8akP0yIgUed/NAv7n9klbvSEuPtdKLsxgXBCk8VklzMTgIAsL+7I
         zc5NOezakQtiDC9/Z9yPFy9aiU1SOmiRDkG10eTVDg/kTaqloqsjR41uyrIHAT3pxZcK
         dX387hQVH67FSTbutEk86Q5ETfLrlv3eIpDjZFgv9oxQQAGQOkfD//K7iX7/+GwTyAhL
         vXb5x8z6MuR5+hPJkoUEO1/gSrJzOPFUHVGiJGwoa09AgKh07fnbmbNG4fBm9/2xHoMx
         NIgbPRs0AIXjBRIM3ZCxBYdKsoupXegCAzwfN5X1EXN0lJd7usf+Hrjxajw9n0kI4//9
         IDSg==
X-Forwarded-Encrypted: i=1; AL+hErGg9cvqF2y3rFFRJJnRsN75IFMhv8l6aO7qCZ3upU8KSlrf76AEGAHXwaVsueE0zOdemAVbyw/DFFAU@vger.kernel.org
X-Gm-Message-State: AB4q+uH3SIzN1NpY7QRMP/97BYt1HYeOEIOr1P5RrxdX7/mWq4gL+26B
	XDDspneymsZhmQDrM6SI0IlHAjPkE3vvzidSPNQkWVUT23LjsGwM1uHSyuymyUWxmZ4=
X-Gm-Gg: AZFdTZcTre/TFiZn9EnREo0F/n8KCoqzav1pW6jJFsr6+R9g7FSasA4bn+jBBsnU0Ac
	hDQ8Tlw0aqTyX+CngrOZoVq6yqgXQ9V8HCiRwlXsfogm0FolOJ2df28yznmllgtSa4jp5yrFcO6
	h7zhgWAapuAcoVMb94WWdqaMbZtb5t/freLbIU6j123owpe4q5Xd00Z4O2xGr3Ft9uSDf1G9GHK
	Cc0DgvFeW7Ax/ANpNSrE7mHfEGDJ1gWs4zOVO69ZPGr7iPTQG5hrn2SZ7lAZJQhsszFMGBQ6lkR
	JocfhHTvxMiLIAzHZh9atR2vRMC8DnOcQFjVU+KwO6eJIT2rqkTyqXCDMoVz//8C+q1kwb+816H
	Msc+asnvavcO0eoKEvRpt5oYJx98BKfAH62K7EgNZAXtfJfow9VtNR6lHD3VNxwE6nJg/k8HVT8
	D9AcrOT0O/FsGS3g6+n5SLu+qWRAKfMo2omSIGDmEw2K38x4CoI6jbPpR+PXQp5kgFNABH9IdaN
	eEdQmJf1tC1ZvOTwlf0Nni9m8muwKbIm6CNc1ymzO1IGngixfh/PN91Uoc6o0pt6gJeOwVXnEzQ
	LsCGrKDR7LpEWlDbxvKQewyXYMBuxVF7FDPCh7ScVXpPoghhd7POUHKih0YQ
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr324557715e9.16.1798469531207;
        Mon, 28 Dec 2026 06:52:11 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:10 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:52 +0100
Subject: [PATCH 4/7] ASoC: qcom: qdsp6: q6afe-dai: Add PCM port DAIs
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
Message-Id: <20261228-qdsp6-pcm-v1-4-27884c52e380@linaro.org>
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

Expose the PCM ports as DAIs. Use set_fmt() to select the clock provider,
set_tdm_slot() to configure the frame size/slot mapping and hw_params()
for the sample rate and channels.

PCM and TDM share the same bit clock IDs. However, the inverted clock
attribute used for TDM prevents the bit clock from starting on MDM9607.
Use a separate set_sysclk() callback for PCM ports to request normal clock
polarity.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6afe-dai.c         | 161 +++++++++++++++++++++++++++++++
 sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c |  47 +++++++++
 sound/soc/qcom/qdsp6/q6dsp-lpass-ports.h |   1 +
 3 files changed, 209 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..479b4466965f 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -3,8 +3,10 @@
 // Copyright (c) 2018, Linaro Limited
 
 #include <dt-bindings/sound/qcom,q6afe.h>
+#include <linux/bitops.h>
 #include <linux/err.h>
 #include <linux/init.h>
+#include <linux/log2.h>
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/platform_device.h>
@@ -282,6 +284,97 @@ static int q6tdm_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int q6pcm_set_fmt(struct snd_soc_dai *dai, unsigned int fmt)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	struct q6afe_pcm_cfg *pcm = &dai_data->port_config[dai->id].pcm_cfg;
+
+	if ((fmt & SND_SOC_DAIFMT_FORMAT_MASK) != SND_SOC_DAIFMT_DSP_A)
+		return -EINVAL;
+
+	if ((fmt & SND_SOC_DAIFMT_INV_MASK) != SND_SOC_DAIFMT_NB_NF)
+		return -EINVAL;
+
+	switch (fmt & SND_SOC_DAIFMT_CLOCK_PROVIDER_MASK) {
+	case SND_SOC_DAIFMT_BP_FP:
+		pcm->sync_internal = true;
+		break;
+	case SND_SOC_DAIFMT_BC_FC:
+		pcm->sync_internal = false;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+static int q6pcm_set_tdm_slot(struct snd_soc_dai *dai, unsigned int tx_mask,
+			      unsigned int rx_mask, int slots, int slot_width)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	struct q6afe_pcm_cfg *pcm = &dai_data->port_config[dai->id].pcm_cfg;
+
+	if (!slots) {
+		pcm->frame_bits = 0;
+		return 0;
+	}
+
+	/* 16, 32, 64, 128 or 256 bits per frame with 16-bit slots */
+	if (slot_width != 16 || !is_power_of_2(slots) || slots > 16) {
+		dev_err(dai->dev, "invalid slots %d with width %d\n",
+			slots, slot_width);
+		return -EINVAL;
+	}
+
+	if ((tx_mask | rx_mask) & ~GENMASK(slots - 1, 0)) {
+		dev_err(dai->dev, "invalid masks %#x/%#x for %d slots\n",
+			tx_mask, rx_mask, slots);
+		return -EINVAL;
+	}
+
+	pcm->frame_bits = slots * slot_width;
+
+	return 0;
+}
+
+static int q6pcm_hw_params(struct snd_pcm_substream *substream,
+			   struct snd_pcm_hw_params *params,
+			   struct snd_soc_dai *dai)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	struct q6afe_pcm_cfg *pcm = &dai_data->port_config[dai->id].pcm_cfg;
+	unsigned int channels = params_channels(params);
+	unsigned int mask, i;
+
+	if (params_width(params) != 16 || !pcm->frame_bits)
+		return -EINVAL;
+
+	mask = snd_soc_dai_stream_tdm_mask_get(dai, substream->stream);
+	if (!channels || channels > ARRAY_SIZE(pcm->slot_mapping) ||
+	    channels > hweight32(mask)) {
+		dev_err(dai->dev, "invalid slot mask %#x for %u channels\n",
+			mask, channels);
+		return -EINVAL;
+	}
+
+	/*
+	 * ASoC defaults to all slots when no masks are specified. Use the
+	 * first active slots in ascending order, one per channel.
+	 */
+	memset(pcm->slot_mapping, 0, sizeof(pcm->slot_mapping));
+	for (i = 0; i < channels; i++) {
+		pcm->slot_mapping[i] = __ffs(mask) + 1;
+		mask &= mask - 1;
+	}
+
+	pcm->bit_width = 16;
+	pcm->sample_rate = params_rate(params);
+	pcm->num_channels = channels;
+
+	return 0;
+}
+
 static int q6dma_set_channel_map(struct snd_soc_dai *dai,
 				 unsigned int tx_num,
 				 const unsigned int *tx_ch_mask,
@@ -422,6 +515,15 @@ static int q6afe_dai_prepare(struct snd_pcm_substream *substream,
 			return rc;
 		}
 		break;
+	case PRIMARY_PCM_RX ... SENARY_PCM_TX:
+		rc = q6afe_pcm_port_prepare(dai_data->port[dai->id],
+					    &dai_data->port_config[dai->id].pcm_cfg);
+		if (rc < 0) {
+			dev_err(dai->dev, "fail to prepare AFE port %x\n",
+				dai->id);
+			return rc;
+		}
+		break;
 	case PRIMARY_TDM_RX_0 ... QUINARY_TDM_TX_7:
 		q6afe_tdm_port_prepare(dai_data->port[dai->id],
 					&dai_data->port_config[dai->id].tdm);
@@ -487,6 +589,26 @@ static int q6slim_set_channel_map(struct snd_soc_dai *dai,
 	return 0;
 }
 
+static int q6afe_pcm_set_sysclk(struct snd_soc_dai *dai,
+				int clk_id, unsigned int freq, int dir)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	struct q6afe_port *port = dai_data->port[dai->id];
+
+	switch (clk_id) {
+	case Q6AFE_LPASS_CLK_ID_PRI_PCM_IBIT ... Q6AFE_LPASS_CLK_ID_QUIN_PCM_EBIT:
+	case Q6AFE_LPASS_CLK_ID_SEN_PCM_IBIT ... Q6AFE_LPASS_CLK_ID_SEN_PCM_EBIT:
+	case Q6AFE_LPASS_CLK_ID_MCLK_1 ... Q6AFE_LPASS_CLK_ID_INT_MCLK_1:
+	case Q6AFE_LPASS_CLK_ID_WSA_CORE_MCLK ... Q6AFE_LPASS_CLK_ID_VA_CORE_2X_MCLK:
+		return q6afe_port_set_sysclk(port, clk_id,
+					     Q6AFE_LPASS_CLK_ATTRIBUTE_COUPLE_NO,
+					     Q6AFE_LPASS_CLK_ROOT_DEFAULT,
+					     freq, dir);
+	}
+
+	return -EINVAL;
+}
+
 static int q6afe_mi2s_set_sysclk(struct snd_soc_dai *dai,
 		int clk_id, unsigned int freq, int dir)
 {
@@ -545,6 +667,13 @@ static const struct snd_soc_dapm_route q6afe_dapm_routes[] = {
 	{"Quinary MI2S Playback", NULL, "QUIN_MI2S_RX"},
 	{"Senary MI2S Playback", NULL, "SEN_MI2S_RX"},
 
+	{"Primary PCM Playback", NULL, "PRI_PCM_RX"},
+	{"Secondary PCM Playback", NULL, "SEC_PCM_RX"},
+	{"Tertiary PCM Playback", NULL, "TERT_PCM_RX"},
+	{"Quaternary PCM Playback", NULL, "QUAT_PCM_RX"},
+	{"Quinary PCM Playback", NULL, "QUIN_PCM_RX"},
+	{"Senary PCM Playback", NULL, "SEN_PCM_RX"},
+
 	{"Primary TDM0 Playback", NULL, "PRIMARY_TDM_RX_0"},
 	{"Primary TDM1 Playback", NULL, "PRIMARY_TDM_RX_1"},
 	{"Primary TDM2 Playback", NULL, "PRIMARY_TDM_RX_2"},
@@ -642,6 +771,13 @@ static const struct snd_soc_dapm_route q6afe_dapm_routes[] = {
 	{"QUIN_MI2S_TX", NULL, "Quinary MI2S Capture"},
 	{"SEN_MI2S_TX", NULL, "Senary MI2S Capture"},
 
+	{"PRI_PCM_TX", NULL, "Primary PCM Capture"},
+	{"SEC_PCM_TX", NULL, "Secondary PCM Capture"},
+	{"TERT_PCM_TX", NULL, "Tertiary PCM Capture"},
+	{"QUAT_PCM_TX", NULL, "Quaternary PCM Capture"},
+	{"QUIN_PCM_TX", NULL, "Quinary PCM Capture"},
+	{"SEN_PCM_TX", NULL, "Senary PCM Capture"},
+
 	{"WSA_CODEC_DMA_RX_0 Playback", NULL, "WSA_CODEC_DMA_RX_0"},
 	{"WSA_CODEC_DMA_TX_0", NULL, "WSA_CODEC_DMA_TX_0 Capture"},
 	{"WSA_CODEC_DMA_RX_1 Playback", NULL, "WSA_CODEC_DMA_RX_1"},
@@ -744,6 +880,17 @@ static const struct snd_soc_dai_ops q6i2s_ops = {
 	.set_sysclk		= q6afe_mi2s_set_sysclk,
 };
 
+static const struct snd_soc_dai_ops q6pcm_ops = {
+	.probe			= msm_dai_q6_dai_probe,
+	.remove			= msm_dai_q6_dai_remove,
+	.prepare		= q6afe_dai_prepare,
+	.hw_params		= q6pcm_hw_params,
+	.set_fmt		= q6pcm_set_fmt,
+	.set_tdm_slot		= q6pcm_set_tdm_slot,
+	.shutdown		= q6afe_dai_shutdown,
+	.set_sysclk		= q6afe_pcm_set_sysclk,
+};
+
 static const struct snd_soc_dai_ops q6slim_ops = {
 	.probe			= msm_dai_q6_dai_probe,
 	.remove			= msm_dai_q6_dai_remove,
@@ -816,6 +963,19 @@ static const struct snd_soc_dapm_widget q6afe_dai_widgets[] = {
 	SND_SOC_DAPM_AIF_OUT("PRI_MI2S_TX", NULL,
 						0, SND_SOC_NOPM, 0, 0),
 
+	SND_SOC_DAPM_AIF_IN("PRI_PCM_RX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_OUT("PRI_PCM_TX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("SEC_PCM_RX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_OUT("SEC_PCM_TX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("TERT_PCM_RX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_OUT("TERT_PCM_TX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("QUAT_PCM_RX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_OUT("QUAT_PCM_TX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("QUIN_PCM_RX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_OUT("QUIN_PCM_TX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_IN("SEN_PCM_RX", NULL, 0, SND_SOC_NOPM, 0, 0),
+	SND_SOC_DAPM_AIF_OUT("SEN_PCM_TX", NULL, 0, SND_SOC_NOPM, 0, 0),
+
 	SND_SOC_DAPM_AIF_IN("PRIMARY_TDM_RX_0", NULL,
 			     0, SND_SOC_NOPM, 0, 0),
 	SND_SOC_DAPM_AIF_IN("PRIMARY_TDM_RX_1", NULL,
@@ -1172,6 +1332,7 @@ static int q6afe_dai_dev_probe(struct platform_device *pdev)
 	cfg.q6hdmi_ops = &q6hdmi_ops;
 	cfg.q6slim_ops = &q6slim_ops;
 	cfg.q6i2s_ops = &q6i2s_ops;
+	cfg.q6pcm_ops = &q6pcm_ops;
 	cfg.q6tdm_ops = &q6tdm_ops;
 	cfg.q6dma_ops = &q6dma_ops;
 	cfg.q6usb_ops = &q6afe_usb_ops;
diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c b/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c
index 49902abf8d2d..60eb42231ade 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.c
@@ -132,6 +132,38 @@
 		.id = did,						\
 	}
 
+#define Q6AFE_PCM_RX_DAI(pre, did, dname) {				\
+		.playback = {						\
+			.stream_name = pre" PCM Playback",	\
+			.rates = SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
+				SNDRV_PCM_RATE_24000 | SNDRV_PCM_RATE_32000 |\
+				SNDRV_PCM_RATE_48000,			\
+			.formats = SNDRV_PCM_FMTBIT_S16_LE,		\
+			.channels_min = 1,				\
+			.channels_max = 4,				\
+			.rate_min = 8000,				\
+			.rate_max = 48000,				\
+		},							\
+		.name = dname,						\
+		.id = did,						\
+	}
+
+#define Q6AFE_PCM_TX_DAI(pre, did, dname) {				\
+		.capture = {						\
+			.stream_name = pre" PCM Capture",	\
+			.rates = SNDRV_PCM_RATE_8000 | SNDRV_PCM_RATE_16000 |\
+				SNDRV_PCM_RATE_24000 | SNDRV_PCM_RATE_32000 |\
+				SNDRV_PCM_RATE_48000,			\
+			.formats = SNDRV_PCM_FMTBIT_S16_LE,		\
+			.channels_min = 1,				\
+			.channels_max = 4,				\
+			.rate_min = 8000,				\
+			.rate_max = 48000,				\
+		},							\
+		.name = dname,						\
+		.id = did,						\
+	}
+
 static struct snd_soc_dai_driver q6dsp_audio_fe_dais[] = {
 	{
 		.playback = {
@@ -623,6 +655,18 @@ static struct snd_soc_dai_driver q6dsp_audio_fe_dais[] = {
 	Q6AFE_TDM_CAP_DAI("AIF TX10", 10, AIF_TDM_TX_10),
 	Q6AFE_TDM_CAP_DAI("AIF TX11", 11, AIF_TDM_TX_11),
 	Q6AFE_TDM_CAP_DAI("AIF TX12", 12, AIF_TDM_TX_12),
+	Q6AFE_PCM_RX_DAI("Primary", PRIMARY_PCM_RX, "PRI_PCM_RX"),
+	Q6AFE_PCM_RX_DAI("Secondary", SECONDARY_PCM_RX, "SEC_PCM_RX"),
+	Q6AFE_PCM_RX_DAI("Tertiary", TERTIARY_PCM_RX, "TERT_PCM_RX"),
+	Q6AFE_PCM_RX_DAI("Quaternary", QUATERNARY_PCM_RX, "QUAT_PCM_RX"),
+	Q6AFE_PCM_RX_DAI("Quinary", QUINARY_PCM_RX, "QUIN_PCM_RX"),
+	Q6AFE_PCM_RX_DAI("Senary", SENARY_PCM_RX, "SEN_PCM_RX"),
+	Q6AFE_PCM_TX_DAI("Primary", PRIMARY_PCM_TX, "PRI_PCM_TX"),
+	Q6AFE_PCM_TX_DAI("Secondary", SECONDARY_PCM_TX, "SEC_PCM_TX"),
+	Q6AFE_PCM_TX_DAI("Tertiary", TERTIARY_PCM_TX, "TERT_PCM_TX"),
+	Q6AFE_PCM_TX_DAI("Quaternary", QUATERNARY_PCM_TX, "QUAT_PCM_TX"),
+	Q6AFE_PCM_TX_DAI("Quinary", QUINARY_PCM_TX, "QUIN_PCM_TX"),
+	Q6AFE_PCM_TX_DAI("Senary", SENARY_PCM_TX, "SEN_PCM_TX"),
 	Q6AFE_TDM_PB_DAI("Primary", 0, PRIMARY_TDM_RX_0),
 	Q6AFE_TDM_PB_DAI("Primary", 1, PRIMARY_TDM_RX_1),
 	Q6AFE_TDM_PB_DAI("Primary", 2, PRIMARY_TDM_RX_2),
@@ -781,6 +825,9 @@ struct snd_soc_dai_driver *q6dsp_audio_ports_set_config(struct device *dev,
 		case AIF_MI2S_RX_0 ... AIF_MI2S_TX_12:
 			q6dsp_audio_fe_dais[i].ops = cfg->q6i2s_ops;
 			break;
+		case PRIMARY_PCM_RX ... SENARY_PCM_TX:
+			q6dsp_audio_fe_dais[i].ops = cfg->q6pcm_ops;
+			break;
 		case PRIMARY_TDM_RX_0 ... QUINARY_TDM_TX_7:
 		case AIF_TDM_RX_0 ... AIF_TDM_TX_12:
 			q6dsp_audio_fe_dais[i].ops = cfg->q6tdm_ops;
diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.h b/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.h
index d8dde6dd0aca..a20779c115db 100644
--- a/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.h
+++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-ports.h
@@ -9,6 +9,7 @@ struct q6dsp_audio_port_dai_driver_config {
 	const struct snd_soc_dai_ops *q6hdmi_ops;
 	const struct snd_soc_dai_ops *q6slim_ops;
 	const struct snd_soc_dai_ops *q6i2s_ops;
+	const struct snd_soc_dai_ops *q6pcm_ops;
 	const struct snd_soc_dai_ops *q6tdm_ops;
 	const struct snd_soc_dai_ops *q6dma_ops;
 	const struct snd_soc_dai_ops *q6usb_ops;

-- 
2.56.1

