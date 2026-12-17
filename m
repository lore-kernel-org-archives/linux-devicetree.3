Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499300;
	b=y9b0mCFykdElQz6Dy38ROmJTZU9nvAHsyYbqdgElfNsldRHHedhXLn7+1sFWA70ylze/
	 U1Q6XwZSpHVPiIgqSIddmHPMGh8g11FKsxf211qr6pMPbCiW3RWOyEmWT19QxlTYBhE2M
	 w8ff1pLrbV7nVI59e5w5ADsYM2G/lJUZPyivASfZyMiia9L/enTKG2b1c37rLyYXZx3f/
	 ygIfWMAT4WfJo85VXkp9ih+h0UNZYNfqy8pzKxE6ikeOJ87QG1XQKKTc35DP+kH+rtJx6
	 mRRz61bT+gn73XMckMAf2cK74TLc+CV6x7QWPt2EY2NU8BneOETEoUKsRRHr3EBBFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ej0to/osjesHrKVu1KnFbPqGPzF1krWOyAYAzdfgBjM=;
	b=j6e67M7MJEDOGYGrjjeesWn5gsBKYelBGDAw3D4VT1Y50LVICnsW+eAmz9BQpqC9Aob2
	 0NCM/ulPzTRGYoPzAYberzoxP/ZGuE87OXc/3rRmdHQPHKgXh8LccOrgl9WRYifVG+iQX
	 sbmpZcdwU/Y4mIXQ5YIU7mdLZgydmDKV0hti5QPmKWCLSdIbVnmittGeN0yKLSP0V/FrZ
	 adpPYYZ9AOExBRhi8PbpUNPErrd1wYw+aWzALU7FjdoWh/bo0RdVt/PPvNbAw5P1k4RQR
	 7EgIwL5ijSma2hAPMStS1Uude+QySH7H7nuYveGUDUfCiBEOV7rHQxKNN4G3z4Sm/Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wk7XQKVd;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADCF606A33F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADCF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Wk7XQKVd
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec2361c706so224835f8f.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499298; x=1798104098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ej0to/osjesHrKVu1KnFbPqGPzF1krWOyAYAzdfgBjM=;
        b=Wk7XQKVddypSZuxkEzptKmHAmVXakfhJwAQ9hybGf097m4KlQwXsxcXVYrkeLLT5ZL
         Y98bIHgvqyxDG/QE7th+mSdKt/jYWLqRl/AophokpaY+BoM6D1HKPy3FC/S3IITqdihe
         pzzHT7u+j2JiBlH+rXGwm1gYA/coEWg4XWUyCOsW9v2f+bewrgzhwMvggzty7wmEQT1e
         /pfeodc6AtFcW+hqqtkhSqxms6A/QYqI8WoLmZWY6KpnkwdmbbQ7ilYTKgfRYvnbVcF9
         oFLh1Mn0RYMdaQphB1Mx1la+v2iECbqLymHOXLnAySygFomWtoTW9m6DZoFoucLpNlxy
         9zog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499298; x=1798104098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ej0to/osjesHrKVu1KnFbPqGPzF1krWOyAYAzdfgBjM=;
        b=1aOxqqsGj+t/dMPpjlKpZBM4RQfo/MSB/xa1QYG5JBa5wsH95gurdLayP6nZ4GD9T4
         KWoAV55+mVEzd/1am3AsIS3okAc3A2b7s/ZczZ3k4Hx6PyhHYM4UGqGtgfDvdnR3Iyot
         h1IS6NZzTtlRDW8QFfWqRD7643ATfjFWLL5oO+vrMHyDFmMSRLOfXKpc+N+qXqqFmJwS
         SjSrqVDf3KdZjschTbTuRdW05zvgXJY49vVHoIY1DF//61fR6u05F0Jlmm8s3kM/bXOg
         +PvmOHzmOEohZQWcYzLSUBteQndCFzrtDZmM+bm2AJq5pX/w1gtvludLqdkrbAXp6j0K
         pG3g==
X-Forwarded-Encrypted: i=1; AL+hErEfLIgIyp2sPEkonPaNfzszL1I5Ze6UZy993in9S/VYlh0SY8YDYVP2dG0X4HD7u5i5/xr4xL6jzHki@vger.kernel.org
X-Gm-Message-State: AB4q+uEA2dWI7Vzeh7LxiiwNI+C3G5RCDjQL9EAZ2OfEHKUifnT+N7sk
	y4SZsU28Z7nxIWec6Aq5TXfBgkm8koLA+TF70eOFlABGWD9u7f93xCJ1VSBa9npb2o0=
X-Gm-Gg: AZFdTZempU3Zi4xHdGBIWkrVvl4jitjCjKr09CDU6/YtFODyoj4eiqruN05yHmmi9ZQ
	gZ79rzeqYn2dfRv+3jBp+iRAcCJik/vDcPEBntdg9YtWeI9W6aGj+HpmiTslsraTZhESvgpkkP+
	c7JrCxVuN+VbT4uVWOuFk6ugQOzuScSWLcp0xj0dlyVlRV0ijVX+/8KuM4j/4UioeFEEgKayRpV
	Wowkr1n0Qw0FXrR/oFqq9aApESp33rI6I86B8skgzlEN3ECfk29BWaT796ROdEUBdEZQoPs4lpT
	gUmBQ7r4/SVVswLXykG7HeVSPCl6NpvEIH8xkL9mCOSgQ1BJRm8jwWOYfAfYTjTkNdrd1HB78bQ
	L7tyESFk1ShKwsBuSuaCfEZdcylF5GHj02DTYAzNBZyan4GMrfIyDWaj4doU++xAV7Lmrr9lyiW
	65yezb/NIOnmRMnNDca/NzYgKUcJRogzAtjgDjj47qcL3N82nqTSED76HQMQ0Rje7OdyFDmZk3G
	YQoJEb7zsRsIgdxuh5CWVmTjMsA2rrCuFpyMgMM93t0Yo7DSGHSkEo6kgZx70wW6yYsqR6+GReF
	k7oEKrIc03N3udla9ayYVyA9wHzSDtIRCvEfbavICN6NRZvv5HMEaeeCwSvcDpJeFHcxE6qGb+l
	Rk4dLw23M6ENVyOaF
X-Received: by 2002:a05:6000:2dc7:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4ec1d0dc838mr2207298f8f.28.1797499297522;
        Thu, 17 Dec 2026 01:21:37 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:26 +0100
Subject: [PATCH v2 02/15] ASoC: qcom: sc8280xp: cleanup the WCD headset
 jack on exit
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-2-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3052;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=tO5H5IJsWElsUsg5Rf37dp5rm4FlEPS4O03oBySZ8YA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mYhKhsW1p76NJVPTOkjgilnZbUaerQK6F9QnAY
 NuDiKaKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmAAKCRB33NvayMhJ0Tl+EA
 CQDNKaA28pPLPh/r9BeRavjzte0W+BXFR/t8jYagXRwYKE6bJ0DKPa6TulEvWIGOZJjXOVye2KF2Nt
 J46pdlbYYZi7KwDyVlU3Svc9+nDWZVqryNej0WuevOQKBpjaItZlYTJc5knwHJwy3MwnCKLyp/6zsz
 RTGO9XYZidnugx6P6c/b/QLUKJ6uCAjAzcSmsQzXIPIM4Gbf962rgzzaDAJgprS1T5CNVWq+pmI0IK
 FZ45mTLCrZTgBWbPs+fu/owwv/94xq45vlqB8o7H+WQ6hLyw3NZcxUCk2z3OUVxtcygiEgxtO6QYSq
 p/ns09GGOLDmf8HxKxvofQiCb8L8sbvBxYEjSR/c6B8/k3a+uPJguw2Gl3jA7WAtYgfzrOIQ0tZAEg
 lYueFxRDWCyUJRqk2tHzueA8EqQsa19pc/bMRN+nmR/uegozX27e45vEDFQGFFvWANIcJJIbP7qi5i
 EjwBcxolvjtAU3kRZ2riqNeeG/9GTQQi/8Hw/mkIhhKmm2IsemAQkSyerh/Dp3z24AelSS0YaUlh9s
 GMXrmbZh+xSBls/gwnkRbJwgc1tr4euNAX4FXhghkApsvy9jwLAk+gnCG0soo88AytJ+sjVnQOvxf4
 m1pqnfBWsMiZILkB1zmmPFYNwI3xaPb2fEIT5D83rBiTM4+bbwfV/LgU4gTQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The headset jack is freed with the card, but jack_setup is only reset
on exit for the links using the codec jack setup, so on a card rebind
qcom_snd_wcd_jack_setup() skips creating the jack again and attaches the
freed jack to the WCD codec.

Add qcom_snd_wcd_jack_cleanup() to detach the jack from the WCD codec
and reset jack_setup, and call it on exit for the links using the WCD
jack setup.

Fixes: 295aeea6646a ("ASoC: qcom: add machine driver for sc8280xp")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   |  9 +++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 15 ++++++++++++++-
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 80a115459f42..79f5f34e87e6 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -529,6 +529,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 }
 EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_setup);
 
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup)
+{
+	if (qcom_snd_is_wcd_jack_link(rtd))
+		qcom_snd_headset_jack_cleanup(rtd);
+
+	*jack_setup = false;
+}
+EXPORT_SYMBOL_GPL(qcom_snd_wcd_jack_cleanup);
+
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int dp_pcm_id)
 {
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index dce66a9e5f70..6ce8aeeb9ab8 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -29,6 +29,7 @@ int qcom_snd_headset_jack_setup(struct snd_soc_pcm_runtime *rtd,
 void qcom_snd_headset_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			    struct snd_soc_jack *jack, bool *jack_setup);
+void qcom_snd_wcd_jack_cleanup(struct snd_soc_pcm_runtime *rtd, bool *jack_setup);
 int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
 int qcom_snd_chmap_to_q6(unsigned int pos);
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 89f14d435005..e6c95ff3e829 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -567,9 +567,22 @@ static void sc8280xp_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	const struct sc8280xp_dai_data *dai_data;
 
 	dai_data = sc8280xp_get_dai_data(data->priv, cpu_dai->id);
-	if (dai_data && dai_data->jack_setup == SC8280XP_JACK_SETUP_CODEC) {
+	if (!dai_data) {
+		if (data->priv->wcd_jack)
+			qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		return;
+	}
+
+	switch (dai_data->jack_setup) {
+	case SC8280XP_JACK_SETUP_CODEC:
 		qcom_snd_headset_jack_cleanup(rtd);
 		data->jack_setup = false;
+		break;
+	case SC8280XP_JACK_SETUP_WCD:
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+		break;
+	default:
+		break;
 	}
 }
 

-- 
2.34.1

