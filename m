Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913579;
	b=gQC8GIwgDTGi07vlU2IIF+TPCMID6Hx4S1KJilGF8biQmmDHhLJZP/N53Vu7T9ea2gnR
	 rqGIsavrKTp5ZreY6e03NesZzKiEeTBNpNd39HO6uqgKhbRYaWeavr8l9i2PJq0Ivbij3
	 ddYyv90mlTB10yMm8HOSNVIaf0HKeX4Y5kDCyj+RFOH4mSVOPHM50Q+WlqXl2W906id4M
	 HUJa0NLGtlRjGvsSGWvMFtdy59I/0RTiY0RQvklyIXqnTTg+QnW/odUBuY2U61KsuGv3M
	 +VclPdwHvYX1j/r+njnTKvM+iY+j1kKkjIJ1VwnlXVW/oYe7UpUAclljXGvLP88gDyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
	b=RMx0mqTK+ZKAv1i0h4lFIvi+kt8BBRnI3DKKzBqtUW6NhLGp1MOmagZl3GYxgFIAZFx3
	 DcU7PbQzoWlVul8GNA4Nr50lxPYXo8IuMNOctmjxq4ACXR6R9FeP/c5xjcayD8GXtlzt6
	 WLmxDKd7Ow+dWchklDObfEHCSuD4WH44OTJkoxukhA5x9g5tPlabhOS7AF8+MVLiPVJ+6
	 d/NmlJDDt5/Wnc4wOkXJJ/AIrIMSQq0IHH42Z3pjx+KyGXBUFGiVCMLBeVUOtNp3P0mVz
	 q8wob6AQ6SuQh1ybMy88qlNqHg+TVJ/uFkzjTUj6duRtPT34JNYPIRfpua3OoCtT1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Q6Beuc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65CE606A329
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65CE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p4Q6Beuc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16684515e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913577; x=1797518377; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
        b=p4Q6BeucFBXC3Pepz0QLuVrRJycTDXFHNgYlCxkrXSQtqknAx9Cr+8NFW/0gqXfk7A
         idKGEXNrdcC/V3QZk7TNqzTBEZ/HJiZQNFvooDUzwbDqmkxZaX3qAfuosrrOzk3q73QC
         CaCVP/kiaBQ91KkRklw6ONoyX7WRnHdUEbtHqZVqwrlk3ckagoP5VfpiXSHiVHxeF4nu
         u7bFIcDCB2apv74zn/G0JVAtyHsVcKgiVz0UWs2+HvFIHCBKKEhIAFBd+Gj+BsHWcPWd
         isJdNqFi7CcTqAK0DGLGBg4XVJUuHQz3EUAqd833swH5rvE4V0wjZteHM71WmfIFeVgT
         /Y7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913577; x=1797518377;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q23FMxa/G+SPKG0ZNbIqQoccwSBiZn+42qFyihlh1G8=;
        b=zSA7FSZFIi+SRb3jgCHWtBoCqwqvN/1rBK7564oTqQWV/TUwnNiPYCp6CWWsKBFri8
         0elO/MSTkJIDzZWBJ27PP/nukwfTU1Huwy+btfIKSIk2GWl9ZyGdPIweeFbOq644SGoJ
         1gRi2TmR3cErBaJ84Anktt93KA/KHFaqjbKluAjcT8qRBGmn5Qzao+V052Im8XN8UXmf
         /ABjrrzXIjvBvmbghBYuKhuQnP6gK9bFOG8hiZ4BU9/TsZqeWxBjIMB7thxOfiVvjJ2W
         Htf2VIp3GXLxWixSya5GjfdGe8WJD83ySNLzcyMUnawCOJ7d3d+qFbI3IrlndhkZel5G
         i4VQ==
X-Forwarded-Encrypted: i=1; AL+hErF6RiQrkcIvlTC7SeSvW92eBG5EfNvA9NVw8j8Y0rwozWDMxVrY8BRKmofhOsJWVRbsy69cM3FXfCzo@vger.kernel.org
X-Gm-Message-State: APuU4Z+P+VMMmZ1RA1Wy5ufOr7GjAl9n8J7YXaN02nszfxa1NLPp35LH
	ihEdm2cP7nNPhz+vYUJ3x9P1OeNthiE/BndQW9xbEUVSvrYnZzIJZghTqRuEPzKPOU8=
X-Gm-Gg: AZFdTZctBZ/kM5sZS/AcVt0vDdwAo+VXXNJB3wWxSZ/GDhsNRkiCg4dwrUbk41COcY8
	ttMQMqyWlwQ/i9tiWRaQ1/A3VhfVmmCInk3koPf4ekC13PiRl4UurwNMdjxzT5AUJ6krKjIHUja
	0VNT5DqkXDMc92avnqernJmqfrGSd6OfFDTYKJ8ASG6yxx2wPIa64wDwWzPU+ZY+tycJLjqzLqQ
	0/PMtSbcZDD5LCScHnpx508bEfMH29K6TOTTOv8WpPdD3g59g3oDVQkJ0Y/EsnkO+utXKZp7Ct1
	1ydpb+7ekEhf2uGMcrO1jaTpnzUe2dKBUpWVvalsie6Ww79Se9i0GXf2IPxKKqXdlWinw7+/dxi
	pyTE1egdtdisoVyUMITdgOAEVDBNXOc9FXurMCBFiyEPuqrmqYNM5LqDpn0ffuEvLNsQ+7KL3mm
	gUw432e/+WJZpsYCxn60Skz/lKfZwsHbJ7XCfRenudZDJwl46yvvxT9hqItHJxnBvhkzVOxerCX
	AZ5nfMxtd4qVkqylOjfjdoqgxrT8sziwDZCrPnNEUaaFcUKbqJkx0WfIQfI/jN8Ljr6oHksM//J
	QfHvaNUqQa8Z1dEmk93khCmfH3yxkkZysb7BNuRKqrDUBBusuJ0u2LXVjgzlOpOzSiVh9rU=
X-Received: by 2002:a05:600d:82e2:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc1b81f05amr53638295e9.31.1796913577283;
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:25 +0100
Subject: [PATCH 02/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on exit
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-2-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3052;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=sLZWS1P/bBMPoFJCtwcGHV/l4XAIljKHXqNaiF+Yyg8=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmgQzeIpB6K0qyDa7+Sh6DQv0OwMFI4GpadLAF+
 EOgEo4aJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oAAKCRB33NvayMhJ0RjcD/
 9rLDHm8kcD4WmMhRs995mlLzGo/jMwirLacGRoJNZNmGPGuxJkTZ+HbMrXCnF0MQMeU99FkqhV8S44
 m1V+9mLWUzyCXkfFNR5+MovXGbu/D7M40NLui4BosjXTCvkWqxXaJjIShwun9JWxBazqCMHDx2h1rY
 IJXtvHoDCeNvoUp0nGLBhNPGJWm3zV9CqeZDwFGcfLu45XcYehZ4Q4dz244LUQaqgmHiMnooaUHpbn
 ufw9gPdNh+gkv2n1G9XptIF4lyfjQnmVVFZAOnePcxCo8GT+Or6V0vjIi9rk2c1iJinsACjUDCy7B5
 nPycg+m5C7y2klHBx87OGPbZNG/4OxNssKuG3UbDGiM9FGiz4QxbAD4B3eQBGTqwHaOYdaBWuXHbyn
 lsCCFWNX91MtG+brsYYXQNmDdHlYV6+nGW8DSwXdhzwMtzHQOeeXkN7gNuwF8yMsmHtiF+vacLitKj
 2rVxFOPSUZ8OaSZpv6gybrQxJQ6Vu9ZtDqcdU7Kb++mTHCyfokJuKBbxxqzL1LlTWsgtbfdgKy/MHo
 ddROnp+B164WknuiJs2AUR0hS/kuJ+Egw7Vr+FyI9aFHhtoTllLTk1T7Te2MlJ8HObE+GrINnRsDcR
 2DuqijRt5TRrAl4Gehw5Zufk7qQRmW3qXLcn52Z3rKgYkGlWl+ObMEMqTWog==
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
index 9116297429ec..5a4c4dd1cb1c 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -521,6 +521,15 @@ int qcom_snd_wcd_jack_setup(struct snd_soc_pcm_runtime *rtd,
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

