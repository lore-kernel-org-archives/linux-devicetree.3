Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287916;
	b=mz09BPlj+C3TbO9kEjAVKZA/Gt2YxivWFFVO8WGZyJR/5WOI47hsmr+7RbdnjhtNoinv
	 I85Cl2D62Cp74YkaLNS2fSZNat0QWIwOAMYNjj+GFTGiOwjU/noNT2NzTLuDUg4iJYfb+
	 LoEDkErwtq9A/l4FsZHPe12ah+/Ap6KJJSsvABdDzMcGbc9VtfWfGRkd1dJQ6p/66L3/b
	 7m0tDAGUsTvd0whU/h2kJOUGc5dNHaK6nLka8dCREPDyXtQv9YWNJcZ94VdY8A5W8rRvm
	 SWeVwtfFJtLSL/hp+IZkJ/EESfiA7P/2Qp9ww8VV/4EZFBkUNGYBSaH54amCxbSfTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
	b=VllpWU+z2ynhPeMX6k0JASwU1EkhCyeTtYW1dZ75Q0qfLjIM1zJilcjNeW6eDnVhRgLs
	 GY9e1pPJorOcvKf5N2XvLTDjqs2/+fP9uZDt5NcGSYMQmiEV6zkFnC4nnMYQLPVzHyHZd
	 m6k/ED9KWE7sHDJ/R7ZGZ1F3o0NzRH1cV6s1tcwhjZuvw84w3CkJsAXST13oiyZ0POOLj
	 lWV7OG6H5WC4mZAJVB7oYCTssWO2SqT0b9YuQDzQ/08ajKRg1CM+/yEcQ/T7fvPAuBehU
	 LhAlGhMiz2Le1LAExr54HyQjLSiIoAcmET9YomJIri/fOa5vjqoRJ8ZyTZh/j6u+YhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GMNMLq7N;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DA7606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DA7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GMNMLq7N
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso6528818f8f.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287914; x=1796892714; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=GMNMLq7Nd1jtcylBxWAjqPddf1QJXvn6dPn1w6qO4OdgwO3oyvQ62/dl6+8mo8EUSD
         L1SNlbmluFWW7RUzVhWwH4IChF8sT7M7y3vofBZswtssdO5x3kWYQ2k3vyr+g5umBRnk
         f71V0d4Oa7z8LPOkck41tKf+tpGyy+LrwY1Qk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287914; x=1796892714;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1fOmzXn3u9zo0sna15AzAfOlCU75reFcJrhzZETswUk=;
        b=cLdz9kmy2c4CcnNqAw5xKlS3fjXUy03VPmBKf7BjKcukRZdNtN4unCvRb2YbcQypiA
         Wm2esFIox0v9GkFqNBgeM6vmBdoo2mbJ8h/Ljq8/7QQAnsrukR8/U9VGpQ75ue6ni2cb
         sclNeJlp3OrqDDQcaTCIoZ/9zgNUoijCPcMsp58TDvzB0rWIDFbwhZ+U5rE0h6f9qQs0
         guGMpI5SNhXaQkSQyCPgqDnjfan69UInjjqsTj6nZ9bIHdx+QwIp4No1/Lw5qNWkNk0d
         CDHNGPYO5/ClMcIJrKebPM72EpT1ksRTIr4gUJdLI3ZiXVNNQi1ypCL0C3+TWvSnYsxD
         Kg8Q==
X-Forwarded-Encrypted: i=1; AL+hErHsDqej2bmPslvfmw1mrOsliXiCq1330TXuG8w4zKd2pkayZ6L7GC38sMUKpQt+rivkL7O4CvtKC9Tp@vger.kernel.org
X-Gm-Message-State: APuU4Z8mhrzzonXg+hnsM28B3Xr2TTekV4NdXdlg51Eb4lr9iPXJEr3O
	iv2aLIofWelNDatevuQwc4fLtFGb5Q68FcYDHbX3UGX63XxIkbOPZlVer7/YMdYgzUs=
X-Gm-Gg: AZFdTZeNCYDjWUlpuGNa1z14WQmKY4+6xuW/4PMmXktWNHg4FEbsSNdMwrOdAztT4BA
	jwBdKQx45d2FrvvMY3tgyxtWZJc9hr6l5GnFkmwYLwQWx75NaFx6wOIZHPQoJkxH3gaUL+2JoUK
	WU4yHKy+OUeXy42QvugTcTqW+fjgiHUwHzerqg990MFdY1iKw5zdznZ1uIp+DPTMjGRVJkXNtOO
	/M4l2HdfsY0uhl97JVHPX87o/uz+I3aBlXCwQf4r/ARm/w1BaL29/sk/8qSHUEwUbWbDwzTMMYT
	Jw9lqgjOsr8roHfUP/Elm3G1dBcot/LkEW1N59tl1+EOyebZR5TF5KdlrOCBfIq6W6PdV+k0DUw
	ff0WMKx84ou0Z6Qh2fRX30f7kWz0Me0MMQxSleRn4aYpwWpbT4Muin3uM95bGMDU6+fx4P9bwC4
	TcV9cAqzLtTJV5n9zdyNMGfB7hdOt90T+hPHGP97osw8pfYn71xFR8qq8crheCehcxYslqRfghq
	bcRpdSROXU49Qs4DLw1Qqh95zLJnbhosB9DKPeAbzBwFuNdR+EO4xf4aMA8L+CPaDOyxDfMDJjx
	lTjYXa0OMnTNPhT0kyrHz2CsiHWLGwaMysa9DT51c4jRStUKe1qM995ko1JpbL4UV0aJCK0h1T+
	mXPl9FE1J7Cs=
X-Received: by 2002:a05:600c:3ba5:b0:4b0:a307:46f8 with SMTP id 5b1f17b1804b1-4bb8880f29bmr928502315e9.10.1796287914240;
        Thu, 03 Dec 2026 00:51:54 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0055483sm59493485e9.6.2026.12.03.00.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:53 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Date: Thu, 03 Dec 2026 09:51:30 +0100
Subject: [PATCH v3 3/5] ASoC: pcm179x: Add left-justified formats for
 pcm1792a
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-work-v3-3-e8a96f1c44e8@amarulasolutions.com>
References: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
In-Reply-To: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

The left-justified format is supported per the datasheet, but was
missing in the table.

Signed-off-by: Roman Smrž <roman@amarulasolutions.com>
---
 sound/soc/codecs/pcm179x.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/codecs/pcm179x.c b/sound/soc/codecs/pcm179x.c
index 31083b438b0d..559ecaa32f59 100644
--- a/sound/soc/codecs/pcm179x.c
+++ b/sound/soc/codecs/pcm179x.c
@@ -75,6 +75,8 @@ static const struct pcm179x_fmt_table pcm1792a_fmt[] = {
 	{ SND_SOC_DAIFMT_RIGHT_J, 16, 0 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 24, 2 },
 	{ SND_SOC_DAIFMT_RIGHT_J, 32, 2 },
+	{ SND_SOC_DAIFMT_LEFT_J,  24, 3 },
+	{ SND_SOC_DAIFMT_LEFT_J,  32, 3 },
 	{ SND_SOC_DAIFMT_I2S,     16, 4 },
 	{ SND_SOC_DAIFMT_I2S,     24, 5 },
 	{ SND_SOC_DAIFMT_I2S,     32, 5 },
@@ -144,6 +146,7 @@ static int pcm179x_hw_params(struct snd_pcm_substream *substream,
 
 static const u64 pcm179x_selectable_formats =
 	SND_SOC_POSSIBLE_DAIFMT_I2S	|
+	SND_SOC_POSSIBLE_DAIFMT_LEFT_J  |
 	SND_SOC_POSSIBLE_DAIFMT_RIGHT_J;
 
 static const struct snd_soc_dai_ops pcm179x_dai_ops = {

-- 
2.56.1

