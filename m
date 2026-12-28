Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469532;
	b=ZDEdFeaCx3/g2adeHiH/T8tBikffGynomsJl0seTBH5q1FgcY70RVRiNYVa5jq5ZM7Gd
	 R7OiyWw5tTVxE3wMTuVukJfLOwv/QNu1yWn0FCpUMwPgmOnaiRmDlYcjKWwvXTAGjyV0i
	 pDerFVcxIwu/PC00KuML2DC6jJhHSIE6FYSemfW2psa4M6Q1nvvOxIOXwaB5nvsIq6e/k
	 vUbS+H3wukxfA3UatBw3fZaW9RezVlwmdtZzXwiOKmVTzfvhaKWOzkzU+8XRyj4dL9scG
	 RaHHIWXfAvNV0ReMRgUurLh2wfoYBEDortCI0nVSkkHuJzu4fGkYncW8/Q146Co6dXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
	b=YF28mU3hnRBmHea/2RWct15qhepAOXJxtbIjMWLNvtm05QizbpuYac5J7d6bxv5WKJKW
	 SVlJG5yfHz64HZjO3BbKjtL606zYJJFRsfPRy+bvHJuxh4KOg7EF3VRMlV2xAi+EpC/v0
	 guufYN1O+00+XGoDLuT2TdSb/bk4pvgER1oPjDkH0Muo68/7oaxRm7IcQ/hsmv8OHahxU
	 wMfJtwKyNzprzo2eIdg9uaqaz8rF7S0fX8tB0qcSeA6UiL4YAB5x/bGGILoOutQXOkKgd
	 gtDvHbwedZflf4iksgE5VsvzWkWcmmJPJNmta3CI1SRCbEDxdG0pZ5KSFzaiHDaf4Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yL/pbCB6";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9083606A6A3
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9083606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yL/pbCB6
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso34699215e9.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469530; x=1799074330; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=yL/pbCB6wR2WO2DXlukPNTjZxOiQzKT26IX6LBePZfGoTukAt3rzkRQr3xp6TP7fJq
         qZ9o8aemOItfyNYAKcRkAfPodoS1Nr8UU1MxXSNSANdjkWnWPcVFuo54ZM5PEmjJBKx0
         mpPRmrClZOwSa86B58up1Pi5y0miAsMgSfIE75kyZ9YWQtDdzDuAJWTrRBjG/JE3N2Jd
         DJaekO4gkWisQ5IczQjzHTwuqPgPpmg6ymuHem9UZnJNhF7XXAC+F+hcRMKzbdWI8MmE
         xAv3Du1PpYTOrqniysMqHyLVFNGAuR5XF+lz8UI8Q5iGQC5HFDGKDb3hvC/qw1wHescB
         VLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469530; x=1799074330;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=eo6v/rv02rspvCDQ8ZqgANbHT/8/Wu5QHoytIm489gz2xZsZFxWgBchu2qGzp9EtKu
         +iLsFnQFUq24IVkQNTrTtQHXb7TGQRwF8oXDmvvXKVcksSUeL+oEPhSNJVM0ShfF4rGw
         Oe8/PQPjTeFFv7hTdjWCT8Vx01KEpyIWNCcQHirBjdjzgGUlafdas4wxTa8id8tyY4Bj
         2kuJs7z8cOpLotpCgYncIZGHo1HyB/VS4nV8JUkH0oAa2zKGiKDTuUJlLUBVHdlcXrxI
         8/oaTfr1SYklK88W8tzTap1jJ+Ht6j+SeHSGhtay5ZffXqVEZkXwe742Ae0vDNon2Vn4
         kDMw==
X-Forwarded-Encrypted: i=1; AL+hErHrl5zJvezJnL/WMGUgVS8zZKSpOK3b7zD2iXxoyvEw0yeqEC9TfC821NTOIalI8ZsVEEHe7bRHp2jM@vger.kernel.org
X-Gm-Message-State: AB4q+uHAsoQO93cNBQWXwbqkUU9ybUprnySmGEMjcQFwZ1gVsMglQBBh
	sqTeGxOr+Ynph29T7X72/7JybS++78j6M2J3DgVmb5Qdl6cntIXtSzeZ3AQIieS7jkk=
X-Gm-Gg: AZFdTZdHZT7CUmXjKu1cYmos61b0uHgm0SUKKC13nbjSyvlntRTngu7RIkEFS2T+XQq
	xLTg2Vgh3tRwbEThQaNK2FrUjDth4U/1nu/cLWKYaV+C49X/kFoxthf7qhEv+aKN/E3tSt7HJ55
	DceQnJUivGzlWnv6tNilRvZUFC+GE/EZBjwtthavnuWS3tFgr9+GZPiloxOUISM4mS9fEwhJcpc
	I/e+ffNSYTPRjJRrxfvuR+I4H1yl9t4uzlsbcmmlUf3Ydg1x69qtlgunoE4XPYf3rSz1RuRxOC2
	TcrGKSd9v0exvaQHqOL47XEeiBwtyTRtLtXBTVMR6YlLKdEP6M82IcpTJQY3FLtGv9VOO3fp5/v
	TM96dHSOIiRNTDLZZkhpLu0pZ6aqL6ICM71OA5Qz7k+luliVbPmvQEdZ8rO77KlI5cS9Ay1IpLz
	eWMftqBypTBe56OVXjqjKdcTrwjTKmcjmA1vMehNv5RdMdcMEK/czfY0s3cEudsGbGAIRv0bEyM
	8GET7SwVfcwhjNNtdAw1ECXH1hyG5nSxQCyO55ibA/iHv8zGPpwC/SMSXcJVYJiA/m5pdDOESpi
	aBknqmwk6e1beHyi4FN4R3ouHzu14uhM//FEL2iDEy4pt93hHXi1zb9k1BdI
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr290149725e9.4.1798469530270;
        Mon, 28 Dec 2026 06:52:10 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:09 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:51 +0100
Subject: [PATCH 3/7] ASoC: qcom: qdsp6: q6afe-clocks: Add senary PCM bit
 clocks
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
Message-Id: <20261228-qdsp6-pcm-v1-3-27884c52e380@linaro.org>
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

Register the internal and external bit clocks for the senary PCM
interface so consumers can request them through the common clock
framework, similar to the other five PCM interfaces.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6afe-clocks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe-clocks.c b/sound/soc/qcom/qdsp6/q6afe-clocks.c
index 84b9018c36ba..666b3a0d778d 100644
--- a/sound/soc/qcom/qdsp6/q6afe-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6afe-clocks.c
@@ -54,6 +54,8 @@ static const struct q6dsp_clk_init q6afe_clks[] = {
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUI_PCM_OSR),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_IBIT),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_SEC_TDM_IBIT),

-- 
2.56.1

