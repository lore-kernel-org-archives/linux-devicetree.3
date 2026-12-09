Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854068;
	b=RdPB2haSe9Cetg2JAurWZdKpWaaoWkWTOD6bUtUZ+iyf8Pfbd11pdm3/K81BYwcCJkPG
	 oQc36p2o9wJVtUy+ohGyhRvfd/q10NIa/ZnAeaaeGYk1Tre45OIPt7AKvNZ4YnL4eVoi3
	 J/K2Afn4j8qsHCPcuEfSFtEdqCvsxTfDN1um2B+ZMHIi4T5bpnh4NFhXkeeQ+jLu420d7
	 yNIrhaRPpH2lE7mqPJjxSOYFCzUcRKctK58MhPdaQ+uGrOQLm4/0mgDxlOyQSjvJipoOP
	 pwfsKeXL7RnZ28Z6W+aFo+nHCDa63rlZ9iPhRiTRSHN/SGMFnSFwiqhfjhaI9UqsBsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
	b=DBPdUndZcLj3ukActv5gB63EGeOGEzoM2195Ndq5iLN3j1uirTo5ZyVfJL8BgKm0YQI+
	 ZhT6+NNTosfZXq8SXlFoYLL5i5vZzC1dLeRxTsRPR49t3QsjZ2pgrQVpCtUmHPb3bvLmF
	 eDXz1QrW5QPEnVEbbwkm1py5mAXaXNOkUf9hKtNeNBksPN3QULuLdkHjDHjX8d72/eqms
	 8YyfUiAJAs+GqMERpgEYQSA6q0Tkewtp2AHvuRYKdiybfxCV4TZfO2lCh/JiJryB83+n5
	 PiVP/hkK9VWulf/GfHCEeYgV7oPx/nmhFM7ZYfPkgJA1RDCyHVs8W7ShrwFCJvZKaFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7D7606A32E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7D7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TldNR6ja
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so239311966b.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854067; x=1797458867; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=TldNR6jahq+3UYYHClPUxlbuAzs3R0rrWGRQ4oh+IkgI4eV2XWwWX9ozT99eCf5+2q
         HE9/A3NqqwmWS1iTV4znVAFfWPEBdZ3e4xzApgGOPObTHJPpnbJliCoscSkUy4Ux7jUo
         kWGeuvRyXougrbyL5ReSqxpwl3+z16bg8GBKZ6q3Rw+/FkFQ438oUtNeRFlI2adEysKR
         +mSCrjxuhHgEod38BxT1sgBr0sMjG7smfAXbqZoY9Fvx84fFrfWKDLs7qzHHTRNvh2IC
         IV4QHQYWXhUc1PqZUOiwGooK7Ljhp+0Q5sCU5zVRpWKf61KEaoCjN9wHXahGnENVjvD9
         oLPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854067; x=1797458867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Zf3pUjGFd8M4EZtALw7/LLIzt7WjXk8+H7FLmBFqEw=;
        b=UjEJFCvoqI3+fp1yYiFs1yWLYfZrsZT5RvNeH60m+IXSCPEaMXBWishE0BeLhbHHtb
         jRUdyHJlEkaFyN/vH3OndBrGC3GaOK0lR0MxDZRAxbt75CnP7CZSt5EV4gTc5SKbregI
         UH78JGmAFjjfEOeYL3R0mSGeUmJzAOMPcooz0F7EF3CoRkWcA6wV2Ya94tkIRqUjuhOB
         9BGZB30TydxtZos7BUCeA9XI3nQDlpSVc0pL7pkCQz/QNVzDocOCJKhtsbzgjdKqhEcG
         pAmUMqKs+FtXfsHBXIWOzG7mC/oozkJHXTfqNrcnoBHhxJJMOnK8d4ED5mnMtMgO9rma
         xeyg==
X-Forwarded-Encrypted: i=1; AL+hErFqH73MqTD6D+CY5BOHjCSFL8CK5VUQcAf/gTQGPU1lLZ/8SrdAD9SRbvp3EsJyu/6PQ1Sv3hu1IP8o@vger.kernel.org
X-Gm-Message-State: APuU4Z9pLdrsYaKkw5o3F+kXD+4th3WoejmLGbkkA9DQIyCoj/llvxCI
	TFqGSVL3iTN0cvsMf0rx9SfiZyMn683a19vBOexKV9hSvtzkcAN5TgwR
X-Gm-Gg: AZFdTZdnxERqLHm2KuJGplpgFvNDBVpfRu/kV1XMHcsg68UA2D/3lZ0/TdBDElv65wA
	H6JQPvEuY1s8IS/BJlYnlVcURj30sGm4ZwLoJrssjx8OmuKfG2BRWaEudHpRt0+/viFv+Sk8cO3
	/UuJEXu4P14iI3cyx3vu/l6Z+8tg1XTMC4GFy9vE8C6RS53hchvQRiRStHJHYfyaPsCGLLvWmBb
	WbMhk4xgnS0bsNT3cptlXkAaz71xLi+Q2lA/j4vAPsJtfCnlt72u5C55xJOXqzJ9X7Ln77IOjFl
	8pmOOVee9ehQ2TooOMoVOsGTn9B5evfWpL/C1J36OB1FZSvo3zVhoFq1JBX2sHls94qbnWWeqUu
	wuToyAWaiXNj8ay80Kii9jYtEMzJuGPtMjTbu8VJbg16peBQPrsWSvXiyJB6SMNDDlUdoYT18wr
	mTbapKGxh05YLPPfwnLDsRVz7IiLBZfJzeptJvvz7goKTS2ozIfHzfAhMI8579mF9jcD3m8L0tr
	VTdn75gavpIfmqhDJFuaGKdogJEXFGDRAI0XICi2KUcfHP5flekEC904nmH+h8fp+MaL6TdFBWA
	zrnpEyMaB+auED6eVRemCtB/Kw2nIkt2yd1Gl4xfrwjv
X-Received: by 2002:a17:906:5415:b0:c46:8063:220c with SMTP id a640c23a62f3a-c5596065f01mr242216566b.11.1796854067027;
        Wed, 09 Dec 2026 14:07:47 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:46 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:38 +0200
Subject: [PATCH v3 3/7] soc: qcom: pd-mapper: Add CDSP domain to SC7180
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-3-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Add CDSP protection domain for SC7180.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index 4294a38ae201..7abf830423dc 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -486,6 +486,7 @@ static const struct qcom_pdm_domain_data *sc7180_domains[] = {
 	&adsp_audio_pd,
 	&adsp_root_pd_pdr,
 	&adsp_sensor_pd,
+	&cdsp_root_pd,
 	&mpss_root_pd_gps_pdr,
 	&mpss_wlan_pd,
 	NULL,

-- 
2.56.1

