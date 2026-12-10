Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912506;
	b=NnCJ9ifwm0Gyg5G43N8WYEIVgxyig940D43e6L5nwCDyu6eqJNcvAROqKXj+nAOKy/3Z
	 7KmiEQm4d92g7qvpZkI5RNfAYV3TCP5PMxqsSd0TYDZ6NWjnrxlDej9VPkHh7OBPhwA/0
	 RzTW+aFf7AiJTf3nBjFnd1WgcDoXfQJvdRR7miOucFQ6klSuZzQHzX5RD/ZXBswdHOORJ
	 05pgy/F67muURhs1M32p8vQOz4lpTvEejSTQLp2ebCURZdTBR8qP6Yyv/b7cvtWq0TZLP
	 HzewcM+ADXpZWHzF12jbkgLjiVTTbEWmtopRn9KvmgyNEKqdbPsIv/gX5/NkRztxZmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
	b=3ohPk4nviGIxU7WMl/Z/fNnn5KbyQ/7eSCeP63Qx03UY6GcUSTZ1+vkE+dHnr/NxTcs3
	 57O0u6uGYgRCT+fdYFve+Cjq1ZW71DK0qQfMAtEN/Q3UWW6NmUHT6a6reUs5vQUhhR1hH
	 xpVd+BRMVpibJenMPfAI4xilHWJ3ssBdtC8Q2hBYp9mtUsdyo+nITjIlS5PR49iGFZ9mr
	 BxhkXzwC6fITXXdC4/kf+roGSOhHG/S+US+tDMsE4zk5kgqmtIjt2cy8EfNzq0PBTaR7d
	 k8a8Sjgw9fJDFLi1+5IS2mq4LWnqvlpik8EhtXe7/GNC8w7QcQE87gWefQI0tDLtBVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91B2606A6BD
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91B2606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2Dt5ghx
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so16471185e9.2
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:21:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912504; x=1797517304; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=b2Dt5ghxAbxhoPSQ4Lk7ZJldA7ZwFPE5tWX4HktIMT0QVF6lwEULIHQPIErnI1Y42g
         foSWNUIXUeF3VRZn8akQ0HpALHdY2I6Bj/RztjS95ZgJLVsMyaExEDb0Q5LQ7Zq2Gh0O
         wDFzyAVq3FAqV4AN3EiTIg6hIhtXG7kA6stA9Rjgbc6zZLbb6vHDx0MQPriW90Cbk9Gy
         ZBCPZJiW+hn2yiRyAnQAHaKRyw8zfbVZT2Om4ajf6Vg0XNyCqGMsY3PUarRJkmwjK2qO
         CVyvr7diwyaSSSqVn+c8gCwhiCmrVkx/pC1mAgRHHz1GEtUfG7m0Bt3eX0ctNz1ENOZo
         A+3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912504; x=1797517304;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnuJ/9nDNHnEyyDZoO4uBSVs3Sb64egQ7wZzQFQyuvk=;
        b=K97njJHyn1SQM3FjUCd17BvRViOX5B3uLhqZV9bN7s8LM6Q8DDsgwlS9tkQ8KRZPW+
         /E3y7hqstB5iAZYfjE4xXkYGR9Je59JFa3o9M5lR0zBrXPLzgNHf0q9XyPBQi1NNPuzu
         8LM41XvYnpzaWDfamzAQONYv3No6DiTgmThEezC6+Mbyzhu/uxmdNsDeTkGaqDywC72m
         UrGzzSKMLw5KAK2j5WTocX7OrQMTeX66RG/6n+EqK4PvQfN7ni72DWittDkevsjWu5r7
         AywKvBNwTRUmeW0OE/1xjmSJLEOx1M4lNNCG7+c6wUYKIEYxi0hxcnqgXtDXMOlznNmQ
         AHhg==
X-Forwarded-Encrypted: i=1; AL+hErGXcIhjosPMTJiUmI8SflgTYX86QfBcxV59Kdkc2WuFkBDXR7JMcXSVsslLzN2U5wwBkeNMMZ3qyZ8E@vger.kernel.org
X-Gm-Message-State: APuU4Z9m5KaQ1QNMgeg/+JeHa+vUdKi8rPRtoVDlJMc2JLZNMRBT3fNM
	Fku3GqLLjsjA9u3mtEjUAYinyOBiSbbT4zuHtouIkZLvbq97EWC1etvC
X-Gm-Gg: AZFdTZcrHb1f8s8JtOLqA32aVxzEBMaNfJklB6taHZbBZ7hfLU0M+sO8yGqh9zihzq9
	mns028WOozMV9x/ogpNvniFEbsgWdfdZgw06KxXxUpVuJmT1N8ZkeFATUAPetI16kIcPtCTqtT3
	Zx3vSX/AnIPdQMqScXWnH6LPDt4cSMx3Za7zK0H/iQ0gp3gDE2brhxQwwQGrZeOSDHiZiLsaYoL
	6Pc1Qliehe4cSG0O02zxITPgT+icM4rghuFO9SC95ix8nRb27q3O1KvcaKEQhlDAO/VEex88FTU
	PFTBN/yd5k6Oal2pq8H79TpM8a6tda/aSdA/AyFb3oQOCRAGBSUF1MFnUnuVvUZ/lsrTLAXzGYy
	/dgejvje1Fvp96zNw1oY73eVYP3cdo0K+2sf2SK801Tqu2l1qql3A4lxzb6ygbhdUpJEBHCWWyT
	xk+f4Xrzlr0rH9P2sn2CYaL4Xb5kLHO7XfUGJ8EyS97TrVwAjPOiDhB/EYJuJ/Uj7xzfguALX1u
	uXD1rKptEyGYPLK8xYYb6oyyeZEc9/TCkaME0Kw+odMDP7NcA96CUGXaYIM23nS4Kihl47atPrl
	DYn5m9W8GOwEmXv5qZ9yKAkoKUbLnWxQ/HMB3pEr/tko601Gi+ojSsnQN9Hd4zJby/ATYm25WP5
	q
X-Received: by 2002:a05:600c:3b04:b0:4bb:d24b:91da with SMTP id 5b1f17b1804b1-4bc0ed66394mr106336275e9.33.1796912504076;
        Thu, 10 Dec 2026 06:21:44 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:48 +0000
Subject: [PATCH v5 08/10] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261210-halliday-dts-v5-8-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=0TEV+PmG2AXZY3/qzSypHYsOGcmB29liY3lBLwzGes8=;
 b=+pOSr7kkyFb9Was3xR4nGe5C4zX0iV5TuHY39gNpA6joJWl4GSxIEP1LXIYpiIx1xWjrdG6Wy
 acrUvC2+XdyBbmDeKGi3z2xQa5e0LeW5ynJD0C2AgDfSFLHy3IaW8Ph
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 1b18f3d7c061..d63d7864b7b1 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -553,6 +553,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 1241a26008b6..d33b26d50754 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.56.1

