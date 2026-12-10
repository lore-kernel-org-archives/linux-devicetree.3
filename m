Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913580;
	b=hAMMImgJwWuuwPpPpXncKclAqw73nihfQYxcjPbNwjlChsw+5wV1LtrYNGP51ol9aCj0
	 lNZWCRh5AgU2ayfheQb8WMEWYEpH3VZC1SWZj5u+Fd9+H2RcxOT6REJE+T2p6rv/jZbXA
	 auFJ/JZqsYP1XxOqxovXHGyN/DOezXGZ7ghqWmEAG7rVPIrKwXasE45Bd2t4wTe6m3uRU
	 tNiuDhLvj49n9PG+Qg5S+SD8ijIL3xwESUapZu1YeebjK2g7ctc3fqg5ooxBfQDnLD2/f
	 0LrVz34H3U5ySC9IneCkc7TJn7usV2mWSx71nPX0Y+qSRFxatjFfeHwZQhNT8ZGC5yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
	b=JbMXYBUSN1ck/pxKMoMoBMIXyAZagdJZr6vUU1vhBq0POzx1bbc8Tn9vfKUGYWPvFWuc
	 KzSrjUKpURRNXF513qZhgQNZgVSu+F9gqXjtSYuNdktKKbbXVgQybjRku1CADkOi85RqU
	 lAH6Ewc07eB4TJ3Vzn9fjxgRGkLq4pxp3IXrXA19vbjYUTFUcSEGUn+iSUQH/ag/VR8g5
	 vZT7fAUMEYp9atqPdTj0ZE6IblKnbdWUJUpvW+s4y6UQxZhsMP8xmRYxo/r0h4YMUSM0J
	 StR8Ckbwmse+PV6YWiThpB0Mipv4IvwB1J7owlaZ2N6NNThfE4BlqPcLPRTBGm8brJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JZUH4fev;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075B0606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JZUH4fev
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so565686f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913578; x=1797518378; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
        b=JZUH4fevxqmtlDwa8KsdxBgYcfF0X6ggd70u9db29MOLOjj7yyXZ4iJqeNVbLBmGRH
         aSKagBhoegDH4f2/Xomjxoi0GTydR1AB6+Y8nhAJefl/NdmF2TwAMCvnPZ5o8ZUlcm8M
         XYmIrxWP8/vyhj0Spmms4JdyOHnX7hSDFUsDv7zvchhd3SsaJ0i3XjjMK5v0lzNXdfiR
         KEhQRAucN2qYCNmYS9q04Uy7KAaGQcp1tTiAvEeoiFlEGCO/05rapIrYH+/+0YunjVIm
         RogjYjbWlihjKL1ylqBUnRt9dp70G0pgoI5Rg0Cj9X/rhqFAhTBHqm2C8nPc4k+qVppT
         jNVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913578; x=1797518378;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcPJLyVpx7h5g17s1K3XOrN73R4tKPo1CIWXAn3y7Mw=;
        b=hsBJ+mgTCSSt3Vpdu0+KhJ3BSuqycqRSaO2J/JhivLNwdUTtU1q/QloITq26ElEti3
         62Oo9QcX9R5EizoA4ra0s6fueaNZgxNWUnwmhnSgZSdcLgJpvZ31Z3v6Y9I8cSM2psHX
         U0WPEadeVCIuRaroCS41o5TLje+lPgXIFnHR+LrXjMJG01n4tO+DR4RA7xPOwFl4BCvO
         LRKaXxdDgNqv02dGqhl+LDnWbTk8edz9jvjRLKGIuB6AeOtv9p8ZoSeCfZzNgL/hETzr
         8CEXy4FEIn6S/HLUUo6VMY7zhIT/USMxP8/ylMS9hLm8Q/ENWS9wI6uSqGN4VowCgVmD
         dXLg==
X-Forwarded-Encrypted: i=1; AL+hErE2xzwf3Rh8Cc+8K0RaKjeVabhyz/av9ETVJQ0u0EAxuAfzbM4Oid0alHy+IByPxyeCDV4nKL/kbNR/@vger.kernel.org
X-Gm-Message-State: AB4q+uFOs+LyOV1KjHT1wI1bQVpXqekbG/mvVt9YqkJ5lsBj6ohcv9nj
	BmKB/RlgeUIXE6dZIqnMhfqIvUI+GacpGscRjFM+DgevCo6GxIwm3QMYblqgGjLH6pA=
X-Gm-Gg: AZFdTZfdb3rBlXzSViw2zIr+PitCZvlpnYDJ5HnaaNyUQoEYUWJLjkSif9gMBzT3fHG
	4zfhuPZXuAzQJN4qnbkDqYfHW+TbEJ2kxMKdz7iEfCkXipXhttJ11dEWHuUQqTvc9YeERYNTayN
	JL4v73P/r5IXaXiCsLrJKcFZ/fb9X/oXobfVZWj5vjt3CKUpafAO7TCYmtYIdXrid/CntIpRLfH
	nR9/A+JjTCZ52uB9xx3ZZqWkz4Wq7ETbrtJUZohtl1eEquetljHOYRvQwuqJII8HHA7P47aeskZ
	1SMP1XZnfTHATbaFsD0zn5PN5dn5CK9W8TLuaJ2Bd5jPblTrFMUzZB2x5WK0uX/SfEGn/AZAtC/
	WTwSJVNtzgAKASQMMMjcc53UKeLwOZksTBBBzLxg5udwy8UP3tO4iYXHUPDeFL6kAfZaD7u1igj
	Ft2+2HRsQmz7B6E/IrnntBh95i8V7DviMFfHjGD34gaT3FR9cjjvVLA0V2Yl5w4oT0K9TM6ickz
	b1LpvWim7N/WyOR4KmTvjmNtrRQkEA6C+/5fnVWM1pDvAcyjnT3TNmfSl1OC109ZTUEMPuF2/Fv
	rx6k71cn9Mf2mT6cfhe9Eb3qXiSujNNeJoli166UwWFPgLyFkA==
X-Received: by 2002:a05:6000:183:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4e04879771amr8828798f8f.52.1796913578120;
        Thu, 10 Dec 2026 06:39:38 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:37 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:26 +0100
Subject: [PATCH 03/14] ASoC: qcom: sc8280xp: cleanup the WCD headset jack
 on lpass-cpu links exit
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-3-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1646;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=FSbpKplVdwYHCvkSmt7P3VJJGnR+YiA/UHoL5WKcOLs=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmhOVqw1p/kM/zpT9fJgJ0mmsFriAug1oDO0gzW
 /pKlTe+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5oQAKCRB33NvayMhJ0VRWEA
 CfEqFXjju7FvsH8PTU74oBGGiuCIp+lamBOh9GuCVxJmAy3rll2OglTEOuF+O8zGHay4RJOLhbCt8w
 jWUiYMTpfkquFiJpiX9dYwBWa9uWbECsCwwyzMQMa6EMW8uCOapOBitiZM7qRLpiBxANQLihiSCB5n
 0Wth7PTv28LFEFxbI526XMPIIGqsw6fJ3yQ7KXU9xDJpuNCKxTLCzMT3kjiTHgAAMkWO4be7ytb/B/
 qfeSxXLBbtB5RRHOdK1NA+eKqH8kGb4hvGGaD+L8xTHwelwPEpsx9Lrr9AXUslLQ4Sv8KJbqrbSh6X
 VbL+g8/zVHqBVgEFSOw13YTSWAO2MhWFTTLAtoK0K3rv+Mule1a5jRkn5yYUn6tDjaw5YKJ15X+cvP
 iYBrel/yIxwIUD8srD4sExlVas2Rc+LCjmOOJ1bjKWV6wEzA25+mSmp63qDCAYRfSX4xHAGAxLyvio
 SJ3zd2UqL2S28CAvqEyiCrkP/kMiQ1jLAzWPQ/ZVn24JIyG7V6liI1rr2YEd+5hHXqWC1D7NiD2a+x
 AA9KgzMnr1CTPB36SDEkxWROkc/hNFmMlbvJN4XA1bNQW7o2179FbUii3z3ryuYzlJL8RMPfVFBSn3
 wlVaQs0AJIKJBl4zBYy1aAldfJBxc6SprzLVLYT7femF95KGYPlV+BlxTFhA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The lpass-cpu links setup the WCD headset jack on init but have no exit
callback, so jack_setup is never reset and on a card rebind the freed
jack is attached again to the WCD codec.

Add an exit callback to the lpass-cpu links to detach the jack and reset
jack_setup, like for the DSP links.

Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/sc8280xp.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index e6c95ff3e829..ac3a807562c7 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -638,6 +638,14 @@ static int sc8280xp_lpass_snd_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static void sc8280xp_lpass_snd_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct sc8280xp_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+
+	if (data->priv->wcd_jack)
+		qcom_snd_wcd_jack_cleanup(rtd, &data->jack_setup);
+}
+
 static const struct snd_soc_ops sc8280xp_lpass_ops = {
 	.startup = qcom_snd_sdw_startup,
 	.shutdown = qcom_snd_sdw_shutdown,
@@ -670,6 +678,7 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 		} else if (!link->dynamic) {
 			/* DSP Bypass link, neither a DPCM frontend nor a backend */
 			link->init = sc8280xp_lpass_snd_init;
+			link->exit = sc8280xp_lpass_snd_exit;
 			link->ops = &sc8280xp_lpass_ops;
 		}
 	}

-- 
2.34.1

