Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913590;
	b=dCClb82R6PUAAoU6vrHrJsuTLr+j5nsI5vGVVcdBuenuwNOf4WmS5y4FSF9cd9WqOTaN
	 rRm5psOtxPu2UsySfjMNuWXY4Y6g0Sk8xchL4iGVn/nl2/bQdTMM5700AX80JGja79k7w
	 dfL/zF5n+LjruUWukPCLqlYYMf0jjKr7PfJ9ZO4aYwlJvlOrDjNljLUiT/garCBiAqhMB
	 gVclj4+YcOeYHV45C+GvCDqPX7RoY57MYF35M6LbtL92DDViHmH7FbjhB2xs5u0UYFq8x
	 W88+0hWfIYsyMzEGkxeh0nn+griThoDfeF4PC59yh+oeeQfyptZjfwz0YxdBhH5LEFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=s7AkaPlxKqQ1XrQ08u1RbntERDJ0boRXTIKekJhpkKs=;
	b=Ohg/R747tcqz2f8EZS+08P4NJuI+dkKgOhrjOMVViVtFW2swYJ0ppEXrN9MfQCvHIlo/
	 nqvjtElDl7vHtQIX8JP4dbXL4KktzaYJBQhztwyCaXw90/SQ3I6BY1uJyJpclKdRL/Fm9
	 vy6jyuCVTKQO2XYfRHRyD7/xTm6gTilisdpM+qwzF5IwXGhVzCk0SHW1vFlsePyJ6o2Iz
	 s6iKgOci0IkNoJnplC7+OcMP3WhPH/LYyy936o8pI/Hn4MHeZYFYz88zXH11eDLwjOtXo
	 rrWSUF0xCrvKS5w6h8QyUgaEWnchFwXg6Qa39bQZgAN1Csl6TkQH2S/SApV/5waHRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=atIBdqjN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A96606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=atIBdqjN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1292913f8f.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913588; x=1797518388; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s7AkaPlxKqQ1XrQ08u1RbntERDJ0boRXTIKekJhpkKs=;
        b=atIBdqjNjE13mvDsWR8rwsQPtYAZbfs3U0emVQ0nqMFbHgcm9ZBKJ2APHBctBuP//e
         DzA3kQY9oKaKCF1QbKWjuzROH9aUh3M5qYkg8DWMOfrRWsmwHritOZInobqOLP0PcMJp
         W+veSRn0CFhi9iqmR7UKrmehbMQGB4EfYh4sMy+AZmYcU030v1cpPeu4REl/Xi6TrF52
         hf52tbopWJVbOXuzwDnhhUd+/LjQWPDUFGwSXco4Nzu8rPYJbeLnwmd0gv5kJeox9zZS
         lN8LSdMOIA06gkxDebnALpfxE4hm72bbPgkpUDJ7SCuOhgSCIpBAWzOnOK5+3jl2w0VQ
         eeJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913588; x=1797518388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s7AkaPlxKqQ1XrQ08u1RbntERDJ0boRXTIKekJhpkKs=;
        b=kY70eabIHVHJqWHaGyrz7MuNkzprC2eVcVgGWnRK81caQTegDfxvmt7gjivz36oIAM
         0e/cE0xg4xTpDNjTIdrd/GlQQXlRKe6BDoWynwVWcUSDe3MvdnXcVZ5PYdKMLQIY9kOm
         CeeeY+gNMxb7sriVy/vbVVvd7LZ8+rarv+aAi8j6Uih9/gEvGVnmqBBE+YYQyvmGIfO1
         zc76upFj0GUR13tdq3ueMNPrk7+3VbVdl/OwuhRXQlrP2vxQTniFYlrzxhOruDqMD4PA
         i19gROBmUHwS6XjmRfM0gXY7lzhK7EIpHwYTGIvvStMbO0WsP+M63Hjnmoz1MQtqWxQI
         SmVA==
X-Forwarded-Encrypted: i=1; AL+hErEOKAEFJFfY1nvyTEwxlFXKiAjxjwYdeNwwSZLCvaqtiN16YfwsFcLAQQ9OY9SgiTCQaI1gSWrnJL4V@vger.kernel.org
X-Gm-Message-State: AB4q+uFRjJ8KalmEy4Vt2AHzstw9n2vg+zYyvmKYfVnWT+Jn/m0sLJfS
	/8wyrff29hgBQVqeZQY54EHCDeNpTZeBWl9QArMgtqMvAJLCwBMEsC03DJASakMEXhI=
X-Gm-Gg: AZFdTZdTxnp8mQBUV1UaKHwN/TWq9oAQZOquMSn8lSbI3nEhrK3S3P1xEpMcgSDamep
	5LhQKIHDSGM/sUsYaVJ+EtWo+QrqnnxCidg1rfDmOrGiCcIyDYNg6d4BwjqvD1SXd0gZQ+qT+Ei
	ujsDN2cg7P0iN8ylVrkHybCNDjO+G18+LS1gahVfl6IcxbbZVR5oG4KpEnuUEnUjyDr04c5RadC
	sToIwxlyIEnW6/jDiek/5p+Fc7aGKz9Hem2oV3BtTVhomwad+lt9ICgMUs/IKY2/lZ9A3ezloGs
	No3HlxyY6HI04Hrmq9cla6ZCfM+g8n+R0oGiLiVRP4cIKsWxRDkYCtOIuTkHAjJuerePaJCdLTW
	NQ7qSUl0aY0i497o6+1uPolczoU3lpZfSWH2Pcy4MN0NNcWDWLaX6c3Z2VOpCGMEl1kjyJwhnlr
	7L41crTyC7B0GnjOW3MZSi2+2Boo2KrXRtK5s7aXyz1aAVf93pgqvnCOIjaQ4orAbsvum8KfjVE
	iYeAB5tMBOjsjrp73m8v4oX4dyBT3Ib8mGwjMcCeqscaguqS7hn47FeduQw/173JYEOjBXfzmT+
	04SEJAsXHEvk2UyqerrrCJ9MXhVEITEkVfbJGVDtiDcGm6jgPw==
X-Received: by 2002:a5d:650b:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4e04b96b792mr8681473f8f.57.1796913587728;
        Thu, 10 Dec 2026 06:39:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:37 +0100
Subject: [PATCH 14/14] ASoC: qcom: lpass-cpu: register the platform before
 the cpu dais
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
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-14-b90ed214e5f3@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1713;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=cSxGqZY4NzB6ndB4AGSY39+DZ8fixGzXi8pqVcxZgTA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmmAaerX4aKPWE6PlpCcNktakbnJtDA/d7Iw68N
 dr7JcYiJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pgAKCRB33NvayMhJ0Ya0D/
 9AVeVgx1RDzMja7kEDK0KGqgNGqOWGH3HJAFeGELeizltGI60d19L8VZjLTUctoogxPZhYTSLX2dk6
 iKPZ0jhYOO1LN/mJRVOinQBoOvvkWZqdUySjCkw3UoBXEKZ0VmxOAg/yZwPO7VTl01WtEVFrXzUwgw
 3y/cKhe05UbFjCO03JJHeyRwZU32DzCxtHUnjZDHuwDTrymj0FHwfT69fc3piF79prqxVcwz7xiKJA
 YXl9ktJlOFe4IltCWVed0T3wePwjvQRnn8IbPiL/Wl0FUgwe4vwXIzDtzt3fbXdiE4//Buf7V7BUED
 5SgxT91kn4jMVjHICQvrZ5WnDjMfjISLLsdRYfH8zAAp5FL8IbCP1hoycJT90XoAZsH7wsj8wmgzgz
 loIe0QC7n33bOP0f6cR3wvkysWDb7/YS3SHtrjKAL7VHs+g1ZQzCSjOtC5lxwN1+x6ukChDnAHlQAX
 3bPEhQnktMERumZr/gvBB1IDpzJovW/aE7Szmn6AuwyA6VTEJdKXj1CJqa4/yitPgMMhUhsIpwgfeH
 Qq3owacWafGXJvjxTLSMWVejJ9sU9Lhba4Qrv14r5vxR7lRTifCtXGUhVdkxGvSkH50tsLCQkujzLw
 DaSP0IQ8ntuGwon0RLSBZEMvHgjporUexsbwmHc/oZWvBBNDn17IQQQE1kAQ==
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
index 357756282dc8..19a5f0902764 100644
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

