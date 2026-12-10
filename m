Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913588;
	b=bTh3q0Rm0HZ1iXWM2Nv7vUtHbswMrfZFQ8OdpEV608+ijpCPhh1C9C/PgWrSrts86mdD
	 u+eN1MJG1KqhCaOFSuF4F0rruo60GQ0KpJiTAGR7Mu7x/h5ypmDhavoiffMh+o1DObrAv
	 pDeXWA88tpyRZ9z/uGIb5E2gcU/FGDTS13eM4qehrIAuFQfYSGCKGmrXZYtTdSL6hI+4j
	 Yw7TdFwxbqJkfZc7JdV5CUgarrxnuK7QjEyZ4MBDZVWAhe8SGVaqRK6afIEJR5KjDPrIX
	 ExopcmxVGsxwRV0bWehFhfKysCa7GnnjaRvxNxENu+QL4HgXKodujSaGpyQGU2Ei4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
	b=cOvTZUzcXpEe+7gqXbtXHHzXdBBq7g5Gh8VmPC4/xM90PcgzHTRjax2EhJMgyz/Gpbhx
	 XihbE+6MISlG6LpBWt2m4cK4PZM/bJG3jqqDz/sV6Ywtne8tYTf6d66Bdu4okyfeQASaW
	 sk6iPRlz+HSlGUAc95/YWj/vOR4npf6LvAZ/sP11eoneGa4d6NUCuB8g3VbYEpeOUG4dY
	 OWO1GchbLqMBQzniXEFuiyejB73UAuMJIjxLlANNs9YH2eqND4RKivFRgTzqq2MpEtGs+
	 sDWfP/72FB5f3pZ/lh9/0d7TCCFsrpv4JYu709jUxdJ6mjrLQsfQpG84ELb9Glo5Wtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="BD/WtaoL";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7190606A687
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7190606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BD/WtaoL
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7019325e9.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913586; x=1797518386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
        b=BD/WtaoLHKWnnk/3nEa0yGpfFzsAAoB0mQQ2GYyCtrdtxgh+23VFllcavYh2YUpxwc
         jRvAdRH1f9KUOpNBd1znnPWID1RpnrwVsoL7dTq0ESzpSDWNHjmOcyUlamyWuJ34Tjxd
         v2mpEP7XWcPgeavN3CLWApaOYvFkbqZcIXwlZIh7Lw7nv86HwuKm4a1pVUcqX4XSdcmr
         whQqM5+pZX2ugDCQ6iF44cFPbbrOUZGg2+h1PHZMsjSLRsapK1SPAn6oLbEk0oYIPB4U
         JE0ADtsl8JXlZBITxvkARigQS6TNVF4/zkcKvILbFNVHCqwcbwv2CN3WMf265Qiu+7D+
         g34A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913586; x=1797518386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4stjy+Xx1FHBMnlV65IZ0yFr9VTY91go/bapzUSVSqw=;
        b=vfo4lzHYWwMvhoPtNfWb5vn6JNv0EumR8PpReKkNOCibH4bsKHJ/deVaJC924MC9C4
         2Q2iND0eegQ2gBqhdCsTF+pyPeaapL6ZKmE778mhARLC4lVVCiEfm86OesFVuZ/7q1xs
         YbeDuxHjW3wbQeGyLh1VgLsEY54Eu70MQ7Qriuzb7GkMg/9NkmYNDnneqzc74Q4VP+um
         poU53BCwyo0pclhOrHUPzHd51Lrqk1i5bSVk38JSb1juOVmj8V9JbB4pF/+DG3POwm18
         aXM6kRa2HruqoYoWTfdcdcOy5gRUAdgWhRLCYRufxKvM0r895e0maCNg6s2F/jde/8W+
         /RMQ==
X-Forwarded-Encrypted: i=1; AL+hErHuvaqamrQdFWItqDjoeEyKV5BYLuhBOMAmlFsSF2+xDZ45pwzdO5/ZdOtSLONYOUCI6cB4pnkk2FRo@vger.kernel.org
X-Gm-Message-State: APuU4Z9KmdI8EmVMXDtm8yswZ2D0Yk2Ecx4ZzpQjvasgJgHqASXGqYNs
	cw5o3pQ1UXpY8lZ3Y5/jBfc1m7LPgUqMluvFfmVT8EjqvdWPOQLlRadlFUveVsmg7ZI=
X-Gm-Gg: AZFdTZfvNuHDpnED5On0OMeyLmeaBsu+a1q0iTxlzIT9rKd8pLa/prRjemW5ZlSmPuF
	dwtDaPk2J/U+I+9WigLS0/mUlsQtRG7/LVtBkwDQJAR42jekLe/i+gHxDXgTlhXL5AVWJAImCzm
	Fm3J5f4dRJtAz6MMUtYYjwrWd9N5teTvki5Kbmv3rpu+49kubbwAfxVEdxyQlF9U2yAnuA1pELX
	VUtGA+0L0Lic7bYxPu1KQAaHrTvemXNDlVApEqphcuSg2xpn6aA7Ybk89uAi63wtkTlp3gdFDve
	4YiTTQNyuut8RVGLHd/uzK0ItJ1fMSoAFz13h6cjbz6285uJaJLjmt6ZR87DVF5p14ZC6xSHOaO
	ay444lVVbYpjLUo2+y7dDRngdqq/gFQOJtNhmSHvO3+Hx6d+UOff0oyH9YmkgJ+6RSPMBjIYFYv
	FEltlAx06KxQVlIRsZtWPERroY7eWnDLIVkQvCVc6POUn7mq4WFWrY5KUGwe4dZ625Ce81r/R20
	OvOW4piHD2GFSTSL3A97ggzKXLIieiGCT/Uj9QSKkmaoogXJuMF8MbdMkVOFFZgBqHbdm4I+bmJ
	TGyJ+ZLCL3fB9liQCLCnAq7FqYzOTVtp+hGg28NOE1DvzikThw==
X-Received: by 2002:a05:600c:6c8f:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bc1cf65cc4mr34496915e9.15.1796913586067;
        Thu, 10 Dec 2026 06:39:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:35 +0100
Subject: [PATCH 12/14] ASoC: qcom: lpass-platform: restore the codec DMA
 registers on resume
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-12-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2548;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=PcwRd81kgRCuDlF73JfcBOPK2j2hFi1ax7PczNCWyNQ=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmludokFFMl+d1MRYIU2sLp0LYsLqNkwtNSFIcC
 xUDqtZyJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pQAKCRB33NvayMhJ0ZqjD/
 4gyZBN4wZSTrG7D7VN6sW6fIdWLoz8HcJliZ25+mJ2YSmFi1Zaj5WKpT9vQFY0kRygPEgo8LZaainO
 mhq5lBqIQ0+eKPFxYMP8AjEK4OH2pDIqHSpzDJvjsz2MghVEDCEHYfqzb+j0i0YCsidkSDpbzFZPsp
 InYhIpBAokmyXNTh0F3AMrf83bcuH4/6jzhPkWvQ0GXZ31nzd9gyFSxEC+XDTXdM6OaQdxXEPQUBbt
 HENADwTPvabmQT1AO5i39bxSjveMPtMzbpz5AjRqFaL1jb0JmFev75sUAWlHRDg0r9qUm/Q9ldLlEL
 zENFz4gMERtsqH3TTiWOEL8jYK6rt/qyr4/8pXtrDtbiXYadVlx+sUDJv7XWq1NcXuXseevlZwOSSS
 XuiLhFZz5Q/Mgxg9Ods1dknWBgHjX5D7MbDTmTWvrChLcD/58z9aZ2zdlgjvWcG19qEVavOtjAu5c3
 NtvlMTBl22g3pbLp8pYY/+cyM9ayleocVPhDfbxYrfCEIFN9I+i9HCrXOa55gc5F5mtvZw3vX6OpBe
 qdzhv8WGFo7xnrnzlDhc+VKsxFmb0mWC09ESqXIdrxzrzU4IWbkxHvumG4J2uP3I2g6uldf+6aQ0Qm
 L8BIwfULM2rcNi8/OOhzDic1TQBFVsx1h634oUOZ/aESe89CUtGL5Zu18SCw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Only the HDMI and core LPAIF regmaps are switched to cache only and
synced back on suspend & resume, but the codec DMA dais also advertise
SNDRV_PCM_INFO_RESUME, so a resumed RXTX, VA or WSA stream restarts
without its DMA base, buffer and period registers if LPASS lost its
state.

Handle the RXTX, VA and WSA codec DMA regmaps like the other ones when
they are initialized.

Fixes: 7d7209557b67 ("ASoC: qcom: Add support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Closes: https://lore.kernel.org/r/sashiko-outbox-250333@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-platform.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/sound/soc/qcom/lpass-platform.c b/sound/soc/qcom/lpass-platform.c
index a4bfdb15f8bd..41eac130bddb 100644
--- a/sound/soc/qcom/lpass-platform.c
+++ b/sound/soc/qcom/lpass-platform.c
@@ -1449,6 +1449,11 @@ static int lpass_platform_pcm_new(struct snd_soc_component *component,
 static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct regmap *cdc_dma_maps[] = {
+		drvdata->rxtx_lpaif_map,
+		drvdata->va_lpaif_map,
+		drvdata->wsa_lpaif_map,
+	};
 	struct regmap *map;
 	int i;
 
@@ -1466,12 +1471,25 @@ static int lpass_platform_pcmops_suspend(struct snd_soc_component *component)
 		regcache_mark_dirty(map);
 	}
 
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
+		map = cdc_dma_maps[i];
+		if (!map)
+			continue;
+		regcache_cache_only(map, true);
+		regcache_mark_dirty(map);
+	}
+
 	return 0;
 }
 
 static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 {
 	struct lpass_data *drvdata = snd_soc_component_get_drvdata(component);
+	struct regmap *cdc_dma_maps[] = {
+		drvdata->rxtx_lpaif_map,
+		drvdata->va_lpaif_map,
+		drvdata->wsa_lpaif_map,
+	};
 	struct regmap *map;
 	int i, ret;
 
@@ -1493,6 +1511,16 @@ static int lpass_platform_pcmops_resume(struct snd_soc_component *component)
 			return ret;
 	}
 
+	for (i = 0; i < ARRAY_SIZE(cdc_dma_maps); i++) {
+		map = cdc_dma_maps[i];
+		if (!map)
+			continue;
+		regcache_cache_only(map, false);
+		ret = regcache_sync(map);
+		if (ret)
+			return ret;
+	}
+
 	return 0;
 }
 

-- 
2.34.1

