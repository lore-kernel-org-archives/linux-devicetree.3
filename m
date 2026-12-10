Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913586;
	b=Srq4SGYtRgrNBmAZuJgmvg8hP4wk8XnGgIAf7xdVpRZ6QbFvKLdaDbqOGKgiMhB7h6Cp
	 hncPj8nXLcI0hrPqJ7kMKkGJv5Pf9Cr66snDwBbDQMDbhtND856DSXSB5sS2uYpnkXGsD
	 jbD5mr+dkGhNA10izSQ5lM7am9lIzettLe0+YbcCWbQdvvZbihSJbWmSodI4bdMJ0z3I1
	 s5/zxLtHfJDpluGQJLwlLAVtWOqb9NmUV7dcp5+x+LLkvay1nK/NRREEHHgt7yCGK42Xj
	 1QGdHPJuEE8SuT2psxODWu79aTCRTsn42+MFeiP3q0LL+OtClvBb+7zPIPjb+VuAcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
	b=sWfHj2GHqHXb+771ZuWRn54oaGqyXD3Ugg0Gwvobfq6C8msmxe+OYpRkW9yV3fJzjM28
	 /cL0Gb6hD7Ttim914a1xOqgYl/9+M7tqwQyFAadLh7zvcnB0M953u8CbvzldWPELlU0Ef
	 2sCG0WQ1z1o3+dOG6OsAi7Z14DFSNqZXSANjH4vHUmvftifJWJj0epocnVqy01KMjR0tM
	 x2BJNrylXdwzsAZly4zxaLwoABd+JhY/JvOw6jiED611o4/y3e4pwea/k3nSH0wp35kTl
	 tk+MT/eFnHYkWo+o66rc7306VhY8UHRHL5f6z1Doy7N2ILWSfWwH8rYbuS2IczO2rLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GPyPpUU6;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AE9606A32F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AE9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GPyPpUU6
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1851345f8f.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913585; x=1797518385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=GPyPpUU6yDazZmKcAmsWHLmV1oDZAgfnFNzbQG5Eaiw8haONwihR1TATizK8ZMG29a
         B+floVpo4jLs93PfzhMMSTDh0oPiVbfYYcdmzMSHOEq8LI9OfRfmvTEaG5gw45OnltCW
         AF8Vig/Um04B5hLKa9KvUNdMKBL+FmNwoVhnM7tcl5cXDIsJ9KF4RyQ+0RUjO+DdsgKQ
         wrgGBqjrkdYlSjHDTTImXpp8JUxO7BkD/VS0apAwnkmXqhXC1xeOeuglgEIBwsWBtpxN
         LXbNauE83djqEY+IMy48VJHqaddl6x+4xpJ977qR1hrm0PWlObZJtsaQNWQmCwR8c5gK
         gn3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913585; x=1797518385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=pxnUQUH10dUYxwPbA87Ej5Uazd1+sJENXVBMNh8QWJJR70b80+/iNm3+Pc1gbDuBho
         rDOy8/zYjRcLutVkgVGfi2uH7LHJsF9zMEzWjqeI8riDAKNIYUsLYVtgfPd27/q8Hadr
         z01l8TdOkBvz3/X1nDtH/rg3lPF7JwOV7Wat/Dzc84Ve2+Nmb0at7sw5815rNDT59QS/
         7bdnnHU76pow3pA/MfahcJcK/5ErBtojtuIL7zlsvp6zynHITm6h2VNdDgcRhQgADSXy
         hpDQbsUZgfBBfLXUJRZNMggWWefY0wfvRTu1ZgRs1cKE69uDDjdbnYvc4PExlWKuQs6a
         zwwg==
X-Forwarded-Encrypted: i=1; AL+hErF2nO9D9Dcg5PiEeipRzEUCc21yZUZmf1vpC2H7XLmzgk7kVX8cssXvEJwOVkB+Wk6tIUxN8SF6ictS@vger.kernel.org
X-Gm-Message-State: AB4q+uEXMfm9Crx6rTpnFqA53nkmM/QOiw3/t9if3dmqpgvmMkXvPNX3
	vMMaMq2BJVOEvUnja2g3+J8lnFNz8CHwMDymfeJ+BPFFYIPhxt67RgwYuDkUIDAnhxk=
X-Gm-Gg: AZFdTZdtXLL4/z+cGfDt3JJ2c4Zh4E4XNIH0U/ix5/OqEb1JoOG+g6b2Fy925mIPh2Q
	n5R8ZoHNVvIr/7XTDe55t6U6SM/VuNH4G6m/Tvu9V/mGDscJ3zD+yNbPpNBbKO2YsCgv/vcfAxW
	yUJfy+LnF6SI1cKWvvD8zV0PPr0BSAFKzLNt/EzOxp5eCswwR8/27Z18P7uCjbCICB/vR0n+7X8
	gx/ivi1lvKEuhPhXonuuhrXIUv/ogl7cH+pI0RwIlYsmR2M6S0Bja9Zphz5VCBgtOEJYmgnLyCd
	e1oYdm8RCf92938R5wapQUPDyBQ/19coFNbCTyhGAydn7i8pB4CQ5qq/E4xe3cYEaLPqbSV6j2a
	Q7QBHUI0xCHWOCXjenmKx1GJJWS41q8EoiB6OXYO1mDlGePIQa6tW5jyUm6PZdBgemoqfJAxJzB
	ethMxfGtOiEloz28lGJumgNVkhuCZYAcubrAFl4jHn4VABhIIKgoHlECVZwLneCZgnj0I44Skht
	gyoaCwQDkAOxnexnjuSjbjrFDxHlc7LZH/NnJPfJhama1djNt2FI9Vz4eHkBLzoe/bqDY2sbTkc
	HO1bgRBcqi9E7hgaytzRLCdml5lc3o5zSYJUATVGyjW78BQmyg==
X-Received: by 2002:a05:6000:2083:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4e04adeb561mr11463697f8f.10.1796913584438;
        Thu, 10 Dec 2026 06:39:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:33 +0100
Subject: [PATCH 10/14] ASoC: qcom: lpass-cpu: name the codec DMA regmaps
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-10-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1526;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=OTdvqvefyxqRGi/psIKd23sFtNT++aqCnz+We4htVrU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmki3eH+e1XeweAd3m2h29gBKqEf4h/nouTHWFE
 SqobUDeJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pAAKCRB33NvayMhJ0TRuD/
 44vdC5QsYFvZBzn5sezeh9JtsWcDgQ2FhlGJr81V5wXKjmPlR6Xj5QhyEvMbPwKEckkrLYiW3mobDy
 3EabF4aPoSKKN1HHxd53EvqFrit0SslDMsE4E6tl5U17W62wqwyOuNXg+xv22eGJe0J03cH3bHWiPb
 3eODITHcSYLSuOX1F8+sMml2BxkRjYe9zfIssTfcgM9Mpqkll55m86TVGdsWDHeD8n9U2xk6nfHC2q
 WyquntZz1dbK99FuukvfXKEJ/vqtd4dbiLpjEEM3gdHRjAunkQzlefQv2gbBYRPsk8f3pUZegCc7Ig
 rz+bBGf40Umaq/vGrTu6UYIfaAAz5VZWKVFkLNk1bl9bLvHAcML8FH8z8EEIC5DK0QhznaDpX6Jpy6
 iZVFZUcn/g8PoqHWclqzgl67zyDdAZEABI8nmhZa+5+ikGw3UQVxvE0+4jhu9e5XkJy7mpnBCYlriy
 mdASvvvZlfrPYU2qKcVdgzyMJiBH6dSBXroedwqCOJtc3dSH8iIxcov4RStlw+Vi2fn04/UhlTSGdR
 OrULQb+ksxU48OIu9VH8IOe0UGnfiazOvonJExNe1Eo/9qQEmu9ervD4zprRAyOKZitKmimaAvpytP
 YTxmuTHDnp/+IURLvJALeudkz/eCnF/37HBBP0HlHBNSovUhxyElLFdwls2w==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The RXTX, VA and WSA codec DMA regmaps are registered on the same
device without a name, so their debugfs directories collide and only
the first one is exposed.

Name them like the other lpass-cpu regmaps.

Fixes: b138706225c9 ("ASoC: qcom: Add regmap config support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index a49ffdbca0b9..357756282dc8 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1107,6 +1107,7 @@ static bool lpass_wsa_regmap_volatile(struct device *dev, unsigned int reg)
 }
 
 static struct regmap_config lpass_rxtx_regmap_config = {
+	.name = "lpass_rxtx",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
@@ -1117,6 +1118,7 @@ static struct regmap_config lpass_rxtx_regmap_config = {
 };
 
 static struct regmap_config lpass_va_regmap_config = {
+	.name = "lpass_va",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
@@ -1127,6 +1129,7 @@ static struct regmap_config lpass_va_regmap_config = {
 };
 
 static struct regmap_config lpass_wsa_regmap_config = {
+	.name = "lpass_wsa",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,

-- 
2.34.1

