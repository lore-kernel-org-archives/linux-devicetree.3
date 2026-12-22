Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967120;
	b=RXkqB4aiIYPCfo5rxS7s1G1PGISaebbOv4o6KLWtdxo/hFYnEP5PqMmKs50Q3YaeA3QL
	 83VaRLkYG2ZYjFiSp79Q1BndaE/XHgvGoFFkX/xFQ5zaGYKvm3p//7XfC1Cw+p6Hcij1E
	 wLIH03z2l/rhz2xYmHvaF3cj8VbN5JlFeqhAKxAVGdPuGSllHNN8WTbFd1HgFZbar/BFc
	 Xs1lkoDEOD+VhvnA6zEM+x16P4gx8i8S5zBsfxUt65A2VN3zAxH4gyEAXB/7E1HmGGNVp
	 wxKIYyMK1OOwq4Ir/kv9s9vBbMwmfpJwbFKrrmerNwsMdkvDliAKXqBOER5R+9PsoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
	b=mnfh8bvoaQvYdNMxYL93uKioC5ykcnct8L2lIOK9A7VMkqDdaTU9670w3Wa3PicONjV6
	 yhAa/yq77dwI0PLaegoSxGPNREtFAaiwwtsxELjRxnEapwQzreVE/4BtVJ3COwfdGQRbc
	 DvskqMdKSKopMVYcUkHrDQCm8qlZ0KbF/mv7ZNGFPAA86mFn0fy4NlcfcoS7CE/Or3w8A
	 yv7to0rT+ZU9RsO05c8MsaqJG3WfsiU3z95WWE2NhijIxIeYHRySVZ45fwBNaQbReBjk3
	 1wScUjC/LOIyJvLziic7TtgYo/N8AnZ2AyZgjsrWtpRjNwJzI7LW6XTnGAZCgosas/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05ACA606A683
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 19:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05ACA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso701542f8f.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967118; x=1798571918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=qtaXsNgM5ZhtUE0T7k8PbU5cKwrIflfn3J2zUxQ1Jttmfw+XQZHhiK2y8CsaAdqcIY
         DOUBudinuK6hgjxhSpf3LPSXIFG0VAWH1p0FWR3nTKUCUrtZB4vjjljOFV+GzBDLSdCr
         l0DPgWJ9JVh8HFhXgJ2R8w+XrNeBOuXTaASiWXwDoPukpazenLrnsvU93/F0tXVJlmen
         TisNZD7Ei//jHRXF65ysgG6YHSrZ3bDEP/GPFUfZYwFZ7H9icxcuxkiNqM1W90xiAa/u
         xnPWnzVUEaj+MsUaU8jEsJDigxKbzfTpC9qn51cAG/GK2QIzlCN8n1b1jPKxzRSh7/Hk
         2BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967118; x=1798571918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=2h2uIMi/SBPo5YXHBF16UrRAvTWwWO0e9Zcfad3kB3VBj5JwryXg1gzm4p2n4k1dcd
         FJ8g9zkCUueNGU6NqGYbHkzbUDR8E+Y/RQ0KfBCI/UoxQO65SY6nx+l59iowHxbiymQs
         JWBQ0H6mYodHGl9msVqTe2pqAMVNZRMUm/7V/E+SUZOPMrjP2YKJS9Wrunt3qsJtYOwX
         PLS47ntf9nxp1GyBCV2DA7btGMFmpUJpXbkH9hR6r/UihrEEg5yaisusvcYgKv5YM80d
         sLbulQt//txAswDeWlaDGqJETHT9XSK7EgAz7fDarGx8qeh6+ySDc8MsxYt32jzu1hUp
         pC1g==
X-Forwarded-Encrypted: i=1; AL+hErFpnUC4JqD49iFI4Wb1e1dcfuj6XpE7U7K/xP0piZvbCXh1Bk5vkvFWXdik6yJc6D9uNcWCZbJbtjC3@vger.kernel.org
X-Gm-Message-State: AB4q+uH0q0odAPJ5oh++IpLuCNgbRV+cwuuCr287e5GnrNykgUtV5DD2
	WLXrI5CbodU3SbPqHtx+SY2HUUeljLFNQl1Xvz5sVTQlooWAWLV2FC5U
X-Gm-Gg: AZFdTZd0cQVUc9g5P0yU9uweiblz32heZN0M1V0zpAUf9ilNhhMYWmq8u8mS+e9XcN0
	K6/ZrwSDeiibLS/WgqOv09LXKV1d+7JAUU+V58ZcMAgqJj3l1Nvz2YzR3l+joG/bgejH4vzxFrW
	TENZG0KWBrhvpSDrfeQQ/oKd9m3eiyUV514z2XTUxzxh8slwUdZLJmbqjxK3+U6bwZJNAAbVZHM
	S7ly+P3D78ybJuDZbRayic4WecLG7fIPuACEQjlnRWD5gWRinVo4UCvqzuvFmAOyF6eg+VCNklW
	Bq5oAFOz88ZEbJH7yB2kmEtUZwkKHZACyYUY7FrI9D6WsIXypfBsLUtthKZdeRpWD5NvVGQERE+
	dPMLUznQoMbBeNSKcybFkyCvwPrTjjchFM45Tgen+XBqC3GVYnq4kN3TW4Pca/0/GdjU0c8qBLv
	zdbI01t2Ups9sF/xQtLLyMl/8T21Z2ERtmMwBNe78PnCS6qU6kdUZIX1aBl9WKOFJwAIb4JsCWC
	yZbn1u0nxYhXd8pWnCEIpGQCcVXDHBzVBKyOYcBszgxdnpXP/RVV+oQeUeqGhWSJGWZ7kp5onEy
	E5CRV83VmmlHfdDib3LSLCmts6HwEXKTmeF21CUnjR1a52YE0eaoThZICuwwk50a0FRjJ+t2i2E
	RqIRenAIGFcPLXcFcQ8Kf0O0TUO0FUMlIlKX8lTS9Mxayu7eJ2shQzGoZghS2eX/bWAldolwsot
	wpLMDYhztrqmfsaaJv/Mqx5vQ9gJCLAJVHlpmGZL0gh/aHVWvblEM/
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr59707905e9.14.1797967118334;
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue, 22 Dec 2026 20:17:06 +0100
Message-ID: <20261222191825.1086039-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Attach the CPR power domain while setting up the IPQ8074 CPU OPP
configuration. The existing SoC ID filter keeps AC and HK frequencies
separate while both speed grades receive CPR voltage control.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 3f933a434526..74abb3f47081 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.56.1

