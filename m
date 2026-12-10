Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913578;
	b=ewzQvmFpzJNoDcxvEUFKBcSGZkp1l96gnWcgoEoP9r74uN4Q+Gn+HllE72ZbgCvhcaLF
	 HSJ0Q1hYrQrXwd8xdUsE/OXcDEq/2lpHqg9WlZ9bPqfSUAKbodrhgWO/2NSLPQ0ux5Ap5
	 usrT9slbtI66sW2Ru9Mnj1+z6S87Nm+04iL/2p4dg1+b49JCtFHMRMI+qkq9xn9ZOwRt4
	 PFQKEupMUM6o1iu5DU/Du6BNE4XV7yojkXsm4FLKMOkJrtT58YJ5d+IzPsPWt4LsjaMta
	 NM+PumaNRwHMTq/nbpYKlftu9CzuhYqha0Id9b2uHsWm3N5Fb9DuUls1ji5Oo3r4y2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JiQ4JdknILBbgaTi/rg1WkxtX0mjwylWoKhyifxDpHA=;
	b=qgR0x3kDeJLIvvMASyGHnPwDbFUqo7AdZJy4bIaHqtdjtl73cEHiGc4UJKlJ72pCDHbb
	 XBq3Be9IHVo9kPCFewp6NA1UIA/OLJPg0ehjFGL6F4WJ8taKAUsGwI36/KD/OXo9uiiKX
	 IlF7DUzElBYQkGkmcP/rEMgabHAYnIruEJIE+GZe1mjTyI+xuiP5KkmhGLa7/9u/swfOm
	 NUB3GiZ9O3mBRNfFqc7wWE7t5dgi60Vbs2Bgtb6ZTwiwY+GBdfufbJ5QF9fBTT0V4sSfD
	 JHPKnuW9avZvKoFIyP69XceQdwmKsDOHKMzdHbj+brxyd754I53AHX9foNccaDxgpcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Id7gZ+if;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C31F606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C31F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Id7gZ+if
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so1574275f8f.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913577; x=1797518377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiQ4JdknILBbgaTi/rg1WkxtX0mjwylWoKhyifxDpHA=;
        b=Id7gZ+if/Lsc+/dLTRCWWfqbZ+8QLdhWy1yyQTemh92XTOJOITXpdABJa99OEnuVF6
         Z/Ft/YQ1e3x14UTncX6Q1YsxwFoPY827XOQ97UEbOcdgjWv5NlzEsuO5vhmIcqH3MUXY
         zl1IZuF5ptAGHyGeo01v4kihzQdVPx5fvj9x4wTipfmng69nZKG0uIOfch+haaGqWjHS
         K85Y//EdsBKYC/wNmA9jtyNYDwirtGluH1ysYuVu+VNYDrcDFQ1YFH541y/8IsgOXeoc
         mAMnP2crLoiyyX2qgQu5HCSVfE37FNm2pIUAJtlbTeFbvOftYn61UQQc66j2al0QUmbr
         MBVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913577; x=1797518377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JiQ4JdknILBbgaTi/rg1WkxtX0mjwylWoKhyifxDpHA=;
        b=NKSlurefqx48xu/ZyqnwJeJ2qfLSaEg7CsR4OveOuCqiYh70pz60Wz1lX2aaRb1S/k
         M/WMDE5iuOkiBLudENgyjkBFncRoytTP0zTUMIPhEH+VSQypqPaZWTDijlvcRuDLOg9G
         TjGyYZejJXyksfzLtiJQeKZqkanQ6s0NjMHoMmsVIjpsUy1ONkr4HqeUL0H0dtl2bpUb
         uZK24G4+QhXNpKGx6IEBEpmlbe9rwPWcTjdE1/obUTRpNMeZvwMwqMVXXmU1+hHs4FdJ
         DtEroNKgNArXUS+0Apx9IO/OadGxhu/7THN+TalB+SWPwIPjRggEPEw6dWeU+byhBD85
         BUEQ==
X-Forwarded-Encrypted: i=1; AL+hErEvafbI+ftblfWlg5PfOoU5VHdW9J95Z6f7nVLzmyjcf5Hmqh1ujso+5jbxqWgZzG8fa8cKyai6hWm1@vger.kernel.org
X-Gm-Message-State: AB4q+uH0iuoHU2qeNVmhBWELwsUTWc+KawYOxUd4a8RfpSN13JlGhktE
	0rNkuhauWFFneN7B7KZHplAx8/AfvRn/ACtgieJEUMHa38jrg2iiqbfVN4EtWpgmUMQ=
X-Gm-Gg: AZFdTZcpdayQ4XxXq13Sb16sp43r0E/xaonL8H45CQ4Bt6dm9k0Ju0GKeyPXWCQVxKg
	SY+fx1of7P1QdKcOPNSxxN88r/tVOZT6aFc1V6CrwK5cQK1nP4bxRN4PZJQhi6zMZDfqi60vkcD
	YnOaJXHVV0AnyAW7+ep/MIer8KPRGaESi18agKqwynXGlJRXlVH5gvQgnkkl2xe6Q1gr6HoukSe
	wrFS5girfUHlpnMPWfb+ScCo35qY+5UDagKwKhwir9R4XQ3T9a3kWU2wlmsWeeAZ1iBJUKhliN4
	1mp8yHPsNToAcHHBqk7rRKNSwLd2e0Rzo0/eOjVsshIhsYXJWiskSeGK8oL7T/l8KTBz0F5L+JW
	iFSy6EnbpI1buI3uO8Ptehx9TSdZlIl9ofb7P4kTc4G5IaXglbvCCZuW62W+wULX9wDXW7o3kVn
	diGTePPAjzZwH7Uz9XmeTcqghriCfyOYXVomXhSD28LWgR3eBPz3xx0oGxix6+Wu5M7Z6IG/Qks
	B92+rHhfE1KtPg2b+rjjJk9WyD1tDOJvDiLj5snEMnTseVrCOWaoMzqgLeak147dVdORtxTKuLO
	LQz+irlnlQnFXaONXgXGZJaA4vXC0XZikyIxbmpT+PpWJQlBWQ==
X-Received: by 2002:adf:f4c7:0:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e04b4a1208mr8785719f8f.52.1796913576488;
        Thu, 10 Dec 2026 06:39:36 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:36 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:24 +0100
Subject: [PATCH 01/14] ASoC: qcom: identify lpass-cpu links by their cpu
 dai component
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-1-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3089;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=Ij+M6W7sue3IMWdXaxJh2/ALLZHs7rzXPL6WTGNBJ5o=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmgiwYnFtP3FRRszvacvzhSZYP8IhzjYbbhlNfF
 SR+EuJGJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0dcmD/
 9ePDlZP2p6qPAkwSCJDyo6EQ9dpYyihsM7yTdl2EEldto49JRV+b56GQg/WvZ0xYQhrgB9tbO3uKMX
 sRTBMUVpIVnu+nT89SH+fMLgl3VUasqtjHnXzSrcTt6r42C2fjwz352ylXDhkI+KxRKs1O+AwxvQOC
 v4QTC3A9tQ8qX8+wfr4UxS3OPw/ufND8S5ry2kJYGrgd119n59er4J1OWdOp+rd90tNw556oLTOr0W
 K/ICfvcSjdrt/0TKGHb8lZU1Bqx+mGEDRRnYCH0BNfvyZJh/ECzrfH9YxHlFgjbocHxndg2CgbtURs
 kKU9n51y7quL8SW4PhXYVPeW8pcyxfqshNXw5D6/OVcrwNoSSEkvj2f13JkTmNlXGmzbF2pmOYPm8F
 A2S/J8cMc08QT2VAsay2gsoOF4DmEIKg8ZObSxGvRFBTeO5ooNQlgbxWW9EPILTjtCqcQiozR7Mk9/
 RHWRQNLdWwgU+b8PS+Kk/qQJxdfyoWn0/DmN2azkevC1JGzugKJyjswvWyiCebGHHr91wG67qardjN
 JcF2kqejZ+9iwltlAntvyync1L9oUxhZRABHN56YUeXlIZ9HZlyghT8Y2izDsVuAFZbdXWUY7Y8AF/
 C0P31JRTWG9kmOslIwhlQJOH/fbK2xCOAltSddp4JxSGvAqOXbQ8pVMJ/vTQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

qcom_snd_is_dsp_bypass_link() assumes that every link which is neither
a DPCM frontend nor a backend is an lpass-cpu link, but the QAIF links
used by the Shikra sound cards are plain CPU <-> codec links too and
use the DSP dai ids from qcom,q6dsp-lpass-ports.h.

This makes qcom_snd_is_sdw_dai() return false for the QAIF SoundWire
dais, leaving the SoundWire stream unallocated, and
qcom_snd_wcd_jack_setup() skips attaching the WCD headset jack.

Replace it with qcom_snd_is_lpass_cpu_link() which checks the cpu dai
component is the lpass-cpu one.

Fixes: 4bb8e8eb1f3c ("ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai")
Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250349@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c |  2 +-
 sound/soc/qcom/common.h | 10 ++++++----
 sound/soc/qcom/sdw.c    |  3 +--
 3 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index f8da1bd5473b..9116297429ec 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -487,7 +487,7 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 	if (rval)
 		return rval;
 
-	if (qcom_snd_is_dsp_bypass_link(rtd)) {
+	if (qcom_snd_is_lpass_cpu_link(rtd)) {
 		switch (cpu_dai->id) {
 		case LPASS_CDC_DMA_TX0 ... LPASS_CDC_DMA_TX3:
 			break;
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 4d489db39356..dce66a9e5f70 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -34,12 +34,14 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 int qcom_snd_chmap_to_q6(unsigned int pos);
 
 /*
- * DSP Bypass links (lpass-cpu) are neither DPCM frontends nor backends,
- * their cpu dai ids overlap with the DSP dai ids.
+ * lpass-cpu links drive the LPASS interfaces without the DSP, their cpu dai
+ * ids come from qcom,lpass.h and overlap with the DSP dai ids.
  */
-static inline bool qcom_snd_is_dsp_bypass_link(struct snd_soc_pcm_runtime *rtd)
+static inline bool qcom_snd_is_lpass_cpu_link(struct snd_soc_pcm_runtime *rtd)
 {
-	return !rtd->dai_link->no_pcm && !rtd->dai_link->dynamic;
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+
+	return !strcmp(cpu_dai->component->driver->name, "lpass-cpu");
 }
 
 
diff --git a/sound/soc/qcom/sdw.c b/sound/soc/qcom/sdw.c
index b071d2a79788..c61dd9195175 100644
--- a/sound/soc/qcom/sdw.c
+++ b/sound/soc/qcom/sdw.c
@@ -13,8 +13,7 @@ static bool qcom_snd_is_sdw_dai(struct snd_soc_pcm_runtime *rtd)
 {
 	int id = snd_soc_rtd_to_cpu(rtd, 0)->id;
 
-	/* DSP Bypass usecase, cpu dai ids overlap with DSP dai ids */
-	if (qcom_snd_is_dsp_bypass_link(rtd)) {
+	if (qcom_snd_is_lpass_cpu_link(rtd)) {
 		switch (id) {
 		case LPASS_CDC_DMA_TX3:
 		case LPASS_CDC_DMA_RX0:

-- 
2.34.1

