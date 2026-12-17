Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499312;
	b=YkbZ44dRIw2yTJ+c5EjQqVH0yjiVUlLOWpVskvSq4tt+netJXwH9Y3BV6YgSeEmpY+tm
	 CZt1HJ7RqKfxmNW8QeCwUKLl68LI0G2XMvDsBdkdYK3HhvSRGbXaBKAJg6lXwee7qYx+a
	 BLLfaED0EimKa0HD2P2GBvaCE2HPR3bwVHB7574ER3iZJIp+ohZw7IvdB+YguSPj9LWjP
	 1JVbq0XUtX56V2MOo3bJQ864jChU8PD/bHR0Dutl43FO9mQ4VlrNRkk64arn6S7cSqHkw
	 Nec5kwQbmtf5NuSKRMR3+0P88vw46mIE2c4EIyjFXNJ7zwgiY3tJnNGHydGF9BpQGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
	b=2sRjYAy0YKruZ4mKUHoLU3HXKBHjMKEm6LAwmDSaynHIwyxJVyL2cR97yjG1NxXgxJHW
	 t1WlH3LgVOKaRZXR78Eqrq01hyv7a9D0nAnwVj7S5FTK+pklqks68JXqjBFqby864ZRZP
	 df19p6OeRvAhr3MqDRZAr1C8ywmOCWpM3KnBhMMx2LR4bFCfy3dBTZBZ06VoIHWntCWdx
	 DrmUEjdCfsmPmaRSusmB4QZd5rRFVX5SA3VmNEb5N/GGmA+mYgFZ1fewmt0B28BBhUQdc
	 ZRlyrPQ091z9iEP19pQfDa9wg5lyYtssPQNVBJ6sqN7oPnnfwmIre5Oc3NBqlvAlfPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dg5JSqfg;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84E6606A336
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84E6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dg5JSqfg
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebe34a780dso276304f8f.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:21:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499310; x=1798104110; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
        b=dg5JSqfgu+mvZrcuBV3q+gw6nhKzbdgnksohkltPJWoC6nOK6hDTkBcZ36zXCqH7tq
         1dtcKgzyTRmM8MojecClcsa4wbZJFN+GXmM2dQShyVKpaaVbbOs99jPkGlMLqms7/E+J
         +glGSQOhDqa/VXiSMbxn38PBBrf/C3sL8nLXFSgIKCrfdz+09Om7JsFZR8xcXy76aNZW
         mJoPSKnS7gaWi1QHFz+9mz9iWsqXhyDxNQufYLtGPyXYMNCDl+wuptmSft2Rd8io4meU
         LC2h30FeM94tTtkAP5rJJytd24RhjcRU/fxN4s+NyNIAg8RhQf7MuMC8iCQKVsNkxu52
         P2zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499310; x=1798104110;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2gVV6DuuqG93WDfpxN8nTHsNa5Ujqyvy8F31Obmtc4o=;
        b=X9PYPXD33ji27tzEmBRdycSBnnWaalJL9gwneWGwbGQ1WjSGvjiPnjDbgE8NLLAtQw
         T7IzTrEeOrpsDgF5NQUYHQZQHmTKublRfqygSgqH/AXwkGcLcoKCllJ4oPVrJOFih11v
         CG0x7tlwtWG+F91DZQoQA5tVcCFkM4B4Bj9Aoe8Uu7mK4YhUuGER88uZfW4ManCBYNSK
         n9Ulgp2N2pHjnCj0pbX2GsJRoRunLjLSt0sBvVvG8TcDMqXgEUYBmDOVgzbbR8TjJBGM
         HtR4ypPIU57TF/PVAcBWj6sRW13MuXiP423d3TM+BQquccUnPQyxaW7NC5JfvL7qOS5z
         QcdA==
X-Forwarded-Encrypted: i=1; AL+hErFbR1u2mY/r7U5ztkIxJ2qOoBBsu0IMwgMIfGOBuN0La//61u2Z7m473GIGVQSPsd4EwoNCpGJ4WjAz@vger.kernel.org
X-Gm-Message-State: AB4q+uEtsq4gefOCifLb4FbCYMsIreBeoCyEuoW5JZqdJw+75SF6yFWI
	krxalpAflAP0WP9uvf1K5IG9ZSlT8FXWVhwbU8wcZw8hBQWIIWmcQ8J+UhT3e0bCxrU=
X-Gm-Gg: AZFdTZcIl06g90JWPKC/ZH9vr8fyHcQ/q0KEreC+ARLp4KsBQyEFGZr3xUG2d8/ufp9
	urOxHN5vOad4Lb+keFD8GU5jXNwjz3GUXvrsqrovoDeEUsguT3El7U50nBVPdo0MB8iJlLhOxBs
	jkgsEoS1u9za1uLt8uF7fBy2hjCzXN/2drT2ZrV+Smekn8elzXEv4fpV57cdOlz214VvbSQB+UX
	2gqQhJ9MzwGZoCiG56mN341V94PS5aiFIIS7xRjx6as5/8h+X1T3OVQPPqsI5pKcvsmDuxkM21I
	luXA0usSZPS9wT7KJM5ei4qth00B1Lb1zuSL3rAGPzDWP3bJxI/ymR4shJexncGDmXqJxh1vfNN
	StYhBnw+UObsjTXtWzhkGEunoogx4lkO9i+69Z+ry1/Cu5TyFgq4/EZxHzfSnh8ibaVbxII/Kz5
	8CQ/T6PXCeT7MP3GLN3SYLH3o9N2059Bpa5R39Q+Z1w9ircmgCe1Zpp/6UMC5fr2eVml0vvEIWq
	DS9iP1dWkoalphGZowTQMLmzQWHTNkvSK0RIR/+m5CDanHjQ2u6N7121THBGmumw2MkHcxjykWH
	QhNEH53VemxThQ4EQJaQ2GGAphmsFPns1j67sxtyA4O8v+gqHD73bsnqDg+to0Qj+DL2kc/LjmA
	5/PLfCc+Ir4VF59kM
X-Received: by 2002:a05:6000:420d:b0:4a9:dcdb:2e23 with SMTP id ffacd0b85a97d-4ec1edd0482mr2389859f8f.56.1797499309640;
        Thu, 17 Dec 2026 01:21:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:39 +0100
Subject: [PATCH v2 15/15] ASoC: qcom: lpass-cpu: register the platform
 before the cpu dais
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-15-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1713;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=XMi3cDgeT65dkZRUAP9ao8ctC+WiCpfm1bKEBEKcjLQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6meyrBXdJSzJ/2YIRwJFdqUFXk5FYqkYWOPMSzY
 n6aPFR+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpngAKCRB33NvayMhJ0aFCD/
 0ZCImbwb5B9RltyMyxD5S9nAIbjqq5d1Jg1W7qYpMOeUJYvwlvXyizeB1p9d6HtE518fP5MUyODwtF
 VMt2fISDAO/z5/UrnsVbaRQNeDB9Vzc4GrZAemml0VVoQt3WYdqM/PS1M4hpoe7LFumSPk4nedlTax
 WcFDC6dWUI0KoNBOwkA/ohjS6twcIgFP2BD84hBcjbnx/6/g7Qo7FhGv4UaHxFHb30OqamWkNx/Rag
 MtH+oJ+lXeFilPn0Lev6yQ4sv4mZ4K3shwt9IJKSbbWzrirAfdlyHwoa3LQvOBNKu25YBeIt1AWKnj
 1Jd9lEglGJMhwcY8sBZeEHPsaRSCWDspsL1Oe8ffTOqQX5AAC3Qm4DDTv+FNlcOQ2mGLwfBMHWzhwY
 yUSEXfw593+V7Hl//WSpBS/7lHafRrenW627aHmcWs8lZNhTXYUJ9Xz5tEG49UIXdFiRBvAW57uFPp
 4Onr3XZtE2HSgyUeFYEG5iu2AMyvwsk1+74p1vBLIjG9XaofMY40U9NciVjJxAucgUYHZqwJmpqIwM
 edU6WNlXlYeg3B+LBp1kJM+t1o+FlCRrT/92OCp5EoVQfboQzDa9xivneGtEqADDLed5hzcFcSwVIP
 cS/0mIpnbcHLiUAx43R9dfmELMoYd9ZXxifzua0Knp8DL5tCo361oFR5tjTg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The LPM buffers offsets used by the cpu dais ops to select the codec_mem
clock are allocated in asoc_qcom_lpass_platform_register(), but the cpu
dais component is registered before, so a card can bind and call the cpu
dais ops before the offsets are allocated.

Register the platform component first so the offsets are always valid
when the cpu dais become available.

Fixes: 1861178fcd77 ("ASoC: qcom: lpass: allocate LPM buffer memory to DAIs")
Fixes: 7b72e26ec56c ("ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250318@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index 6d3e26b09dd4..0284f22f62f9 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1529,6 +1529,13 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 			return ret;
 		}
 	}
+
+	ret = asoc_qcom_lpass_platform_register(pdev);
+	if (ret) {
+		dev_err(dev, "error registering platform driver: %d\n", ret);
+		goto err;
+	}
+
 	ret = devm_snd_soc_register_component(dev,
 					      &lpass_cpu_comp_driver,
 					      variant->dai_driver,
@@ -1538,12 +1545,6 @@ int asoc_qcom_lpass_cpu_platform_probe(struct platform_device *pdev)
 		goto err;
 	}
 
-	ret = asoc_qcom_lpass_platform_register(pdev);
-	if (ret) {
-		dev_err(dev, "error registering platform driver: %d\n", ret);
-		goto err;
-	}
-
 err:
 	return ret;
 }

-- 
2.34.1

