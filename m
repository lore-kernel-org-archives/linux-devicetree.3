Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499300;
	b=lfkpjxV/8/PXbHwNxaoi5YvO94SZ8n2u2cvf3iDzPh8iWFlAJTyWueEq2LvhXvSYqiNa
	 uWQLCeEsV/7FlWXnHVbwZtDEPLFPUQnRvjzA4jG9/5xWpTOWLI8LboGxoeSInYaOSat0v
	 sBFWybl6NzA2W7+s5zebinJGcE/csA3vbdtPlqE0jkR+/WQ2xHdW+KX0Ab+4SvGnELoLz
	 hf2UiWNJGbYnfecxqedxvnD/+aTCYp1Dp+U3ecx47NZG5ckXkPRf3G+D/NMrgCxS+lq3T
	 AV6/Bfz2Aq1sVH0PBG3c4KxkZzNjSKaTHkh0N++h8TdbW2fAoRgqASw1psPK9VhcKJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
	b=U9H6k+l8ZG8mjMYlhGgLginWjhikTbZgHUhsOOz/gkuXW+crzaHWm1bEjFFRQLoZDazK
	 K7zVLgJ8l6Y8FTTojhnP32vvsuwW8WPlAM0yYPeFcgTinTDdVD9Vu1mRcl65jMGJrkWJy
	 jRqfIsIUEHFj30bvMegWTbwFSImh/rTdx6fLBwPaTLQU7z9EEEgPRacWKM3hnyIvlex8U
	 1wxpnRrdgeMbqKVrzNImmOsxNbNs58F9M8N34/O+y40mEUvhcU9y99Qo6gbmoTxBWUiiY
	 lGewmsJWZIEka+XhWDBuzbfxNZm/ywLT4OaR28OPNAtWgL0U4A1k9lwao7sc0DRzHyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zwyFzKZ0;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3C3606A682
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C3C3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zwyFzKZ0
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so7686405e9.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499299; x=1798104099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
        b=zwyFzKZ0EGHV4rJwelDB3vdqGSIwqnBr1nIF8WRKmYPFZDfMQJQo0E+K5V3bA0475h
         kt0yntIeL5iKno7scGXd+rVTcsn05ROULgvtyjNv1/hxfCe0Mx/KOEey48bIINNf/1Rs
         36Z9KBjySPXfIRkHLACXm+N6XgYgCYw8AkkoaMdD86RYVf+eDHX0k7dTAWtVKJrvhfo9
         vMirjRr++POx1P6cZkl9k54ZYGOomx70MflBbAewPTRqy1HOw3wdxT7YSTNlKFNCi30t
         bvXkArVJGJNUvCj6Qg+TqlhIjx7+nGyfZ82CcNPZYgPsbSfXylejXFB1SCBq/3B8mLfk
         eooQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499299; x=1798104099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6SAY1lVl8aIAOZb5/6XBel12I3yiSWSrmBIwFheWSP8=;
        b=OiEo2JlXQC03bCeXrGn4yUU8azW8obKWakWqLs+CCgjeLAHwPzUlRSA2ycwnPi28Yr
         RTsD5usUSEEYJ2qPwZ+NWCvz9w5tVhS+KJufOJzHcnRFo33/t64MjT1M4QbKtDl+H9BE
         huvUN3+2EyRxgGb3qOLCy+y2H9tlSj0c+ijch8sKPprtjCE8rGnh1WGHvs7VYNAA2WWc
         UV/XAnZhwd4N2LTA/gksbVMVXteTDXsmExMdd20M5INqxYVeyJZqUMpSi8pFuXvxVRqo
         5ExAf/Pr5h8GnBsVXdppnuLDCihwR7gt8mvsj08vdlT/Sem6umsZZaemLOVc98uDHhTJ
         Kj9A==
X-Forwarded-Encrypted: i=1; AL+hErEA7S9xgdrcPdJeuHW4Y3G92i3XjivFfjCyFsboUDVLfCx9/RKT5zG9WPEkfjNqa1bOPvE9qhkFe92T@vger.kernel.org
X-Gm-Message-State: AB4q+uGYcZi9u0P9SH9OTxPMQJ7/PeRCJBnFQ3/XR/14ponnZiXktriz
	A8Bk8tzcTCbNCudyomkQRrF7xt342srPgTJZz3gmtk2Qbf3otCkSgS9Oq/KAkgsrGf8=
X-Gm-Gg: AZFdTZeYbg+JLVl5lvtDoACruXwpgNuR6gVilqXt7/ZZJkBfHF8S/aUmSK9Dep6K+Or
	CX4SDXRlElE9HAbJ0241mJiQ9ndCt/TFG1bBkV2TxX20nYEsbWQaUdO61RA/I1xmX5T0PUtc3hk
	b/To3LtySgKZ/oMMtFwkTKat104FASNiZoZl0gB52k6dRt2csx/qQpeO3k5OZZBEqKVBfwiMB74
	xnbNg/01ZtvZOV5auvoKJi3wA2Ra1QA4r5qM6zvMqhTot02ypnqjwBZj5Y9JRl+vW6qqH7z1yDy
	Y32mtYtG5IISBca5QQFQcLWKvBNna060uFf7NqK+6Q08Ur/K5AAOG+rxLdFYgEDNL0ELiZAf5Mb
	mxhiCapFvX8y3Sy2iaPmJVsWcg1y+sD2pG0H4JHrSKHSjMeWwLal92qBMSMA6MEQbD+NQZLBhZQ
	EGlpNfdL2bPdN94Pg37ujFN4qjUx3i7x8YU1UWnR1bLjs5QMXEd8A0zFWDUw+pwc0VQJR25ch74
	E+iwsDZ3IQK1D7+sAf79/iPn+776FR1Lxc5vhUAB1luWdAE6v1YCkox+MRbHXnwspCbq/JhQFtm
	9q/IKPHWt7SNrPbRUlc6C0X5LfadUDYE/Ll09jDqyj1Q391SaQmSFb9KWxpfK8iZkBbO02qNTOB
	SRA==
X-Received: by 2002:a05:600c:4193:b0:4bd:8462:77e6 with SMTP id 5b1f17b1804b1-4bd98febcedmr38947475e9.6.1797499298451;
        Thu, 17 Dec 2026 01:21:38 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:38 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:27 +0100
Subject: [PATCH v2 03/15] ASoC: qcom: sc8280xp: detach the DP jacks on exit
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-3-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2843;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VnO12VjE+QNIof+WJ/E9+PPK3UqXFZW8gZq3spP0Uis=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mZrCr6B3PwtqAqKYCNWCJ5laQ3Q2RklffU62mf
 oQWf2YOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmQAKCRB33NvayMhJ0SwUEA
 CHA2TKh95Q75fcxoQDRQRG/J8Z5GuFAoSSr+ctTQZabhc2q5ObVLgZ1oqY//BgcDEMG4OhZswKGwDg
 QIhU/7Yn5w8jUgt4SZgL6eE9aYqR/i9ihXOO2liw6E5axVFAGfnID9nhGTyT9pbN71tfNp515JwV8L
 ZsCvw5GSyHH34JShkYjIGO4CZIR6LnyFDF8qjH8adXjx9sx8nCR7tMAHmS8QZmCDJKvLWpNeLHPSqO
 uZ6q7kl6Ef6XwXFmeHw8eNKodw2IR2MFAwbQ/VTs9Mnsj+0jNRqRq6x/9Kuz61z66MyyOZNMmkCDzk
 5zPSTAmKA6SGRW3Q5dcoPQp+glxNoun5di8dm/M8Y1ubeL5T9JGrfaadV1NykPFrznrnNYqCAlICmX
 oYYnceM3C/xs6iWYF5J7kis+XF84CNjGNeviZMu39+ZdFH/AmcVWKYej6szSXJVHwxcz7uaM2Fjubb
 mLA8lNA/2J0IW4ucJ2bHUBFdRh/93PNmsVMwTGeemObPlM5qbUCzKyDD7rnB1Ti/wbcCM6Me/VaU4I
 T94vGGlXiZGr+NdkBoYyGAOocWsy7GeLYjB8Y3WRgF+FE3/nG28+APREiNwxjFfBDI3pGQbi/1Mbca
 KtEc9b6jtmCeIWQjgt83yfuHDMM5cMdaFmMOqXvdGQx6MSC05aiXH150ZVlw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The DP links init attaches the card DP jacks to the hdmi-codec
component, but nothing detaches them on exit. hdmi-codec keeps the
jack pointer when the card is unbound while the jack is freed with the
sound card, so a plug state change reported when the codec is probed
again on rebind, before the links init runs, dereferences the freed
jack.

Add qcom_snd_dp_jack_cleanup() to detach the jack from the codec
components and call it on the DP links exit.

Fixes: 7e815bb9abd1 ("ASoC: qcom: sc8280xp: add Display port Jack")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-261468@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   | 10 ++++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 10 ++++++++++
 3 files changed, 21 insertions(+)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 79f5f34e87e6..aafe12981cce 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -563,5 +563,15 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_setup);
 
+void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd)
+{
+	struct snd_soc_dai *codec_dai;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai)
+		snd_soc_component_set_jack(codec_dai->component, NULL, NULL);
+}
+EXPORT_SYMBOL_GPL(qcom_snd_dp_jack_cleanup);
+
 MODULE_DESCRIPTION("ASoC Qualcomm helper functions");
 MODULE_LICENSE("GPL");
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 6ce8aeeb9ab8..927aa7c5b5e8 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -32,6 +32,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup);
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
+void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_chmap_to_q6(unsigned int pos);
 
 /*
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e6c95ff3e829..1095312509f3 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -566,6 +566,16 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	const struct sc8280xp_dai_data *dai_data;
 
+	switch (cpu_dai->id) {
+	case DISPLAY_PORT_RX_0:
+	case DISPLAY_PORT_RX_1 ... DISPLAY_PORT_RX_7:
+		/* The codec keeps the jack, which is freed with the card */
+		qcom_snd_dp_jack_cleanup(rtd);
+		return;
+	default:
+		break;
+	}
+
 	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
 	if (!dai_data) {
 		if (data->priv->wcd_jack)

-- 
2.34.1

