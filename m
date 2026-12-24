Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130771;
	b=DSZJql5UZx7rTY/sqED1bb1cXnra+haL0eMJybjeC0kOlP8hmqcBOG7LxcvQyKCjaZgN
	 QZVBFNC9wH1FYR9mfs4M8g39S8s/eVqZlvCgPZUtn1C0ZpThiJ5clMf0h5zkparaBO7Wf
	 no3bqVrjKoLP826ftTAPN1/LwD8a9w2VOo+FNzKe5Hdherp3Q614N7xVo6tEdFkJszd8r
	 Mhulm4LEU9RsDxR9Gx3aVJbsEGOxeIFUWsou+3fZOIE9TFAgO7PLBG/CyOkW9DQvzd5+h
	 tOsYtpsSMYpzyro8yg4o9YWlARcvpHaUlb05q7UlN91rDJvAbqCHe1DLoUDnvhGmSPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
	b=ikV25u/KrZzOQavDEqwRo5xKg8ykyjD7Lkz/6q2yjlor6C83USS6P1Aq5cDot13PIZj/
	 Ge0sGBrndc2txE/e/1SxsxHkd8Gb+kSnZJ411dQ0i6asgs4VJio9mlYIQH6kLo9jiWrtU
	 mNhztbb2t0XTTy9qy4PCtYCRrWYlwcA3owcBStujuP0xkP4h1jkbC50dd+F+gHeBh9J1y
	 r8Irs0VEyGGCr6cHVuGUOZoDIL0TG/I7p8CNsQlms2Vy33O1QpDp4YgCk206EXfAHVaPf
	 s4Hs/aUQeH+Hc4L0aK++SV1SZgECcQomtcwzhsP+WMcECJ968UR7kxf8WIdBcvXk6TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD58E606A692
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD58E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so27455345e9.3
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130769; x=1798735569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=0fB1KT7jV12zNg2aIX/8ydV+s6EEPqicy/vKYoFiWGvcY6iP/GsFhoOymP0DuAp8jw
         BOxgktSC+T/ZPgFqDLPbsKl755Z3E+2dR3iNSUAxBsCeVBmqzeNODooX2pexHUdgUcep
         fI/Kz3Wr8HtK9aElFP7i79OxbaCkU+7IojT/bhGj6qAzDCPzijwLaINxOzUNVam2eO/V
         7BVu60rebWrTHclmy/PUdJXH1mLwuJP6WjwIGaEvuHZx1bWrJ4xebz6QoixS76BHcerj
         Svu09cuN9kwNh/QuoVVa4I2LfmFK+h0kfgB54Xj/aMJtdcDiZez8M2ld1GJqUB8Zq4BK
         NPFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130769; x=1798735569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=fuQryo0GbhG3C5n3iaSQLDDn0IiCG3dcwf8SaYzqYzKb2mcTNgECvZO0OIlPl0+qaV
         FqkfCYAnbN8BHRcgGzeKRwnbf3b9v8UgVxVQwQXJbKs+AkdncJss//WmHewF5Yhgn5Zg
         2ZJuzLCukkW6Wc/to9idDkeP2zEwVUV0O5mXojxlmcC1UjGrEzO5ORnJeUVrdQ/XhOS2
         HTq1rxlvaOBmGy0Bjy3Lm6w5c8dW3QHq6xPIYHZCTAE8UwQM5r8eiHIYtOZhPhQ77uUb
         Gv9HYB7YhaOscEhKud7vHOWGt7ivG8OtjGuJTgPSFANx2NWpvwxjMDBm0Hzrp+bRS1Bg
         kiXg==
X-Forwarded-Encrypted: i=1; AL+hErHd03zjgjf/jXphRrtKNpzIJ6ogJ9oSCagv3dny6FlHi2W/piCCClP74mD5mgx2EZoUH/d0J6aS3GYz@vger.kernel.org
X-Gm-Message-State: AB4q+uGZOB2mYnqp0rBnWUfsncyn1gn2vguq+26QpV455SnVSVwdF5IW
	lrHjKcY0sUOtdzj/bRIVAWHAzV8ObJNFevIDYx40Y7RCMjzFifb5AWbH
X-Gm-Gg: AZFdTZdWV1+ong5/JMhbiJH+rEH+gtDKTkB/n/LaYpT2WV+mKEwN11u5Huai+sZLqiT
	0oP34UZrOTtdSGlXdQyMvYffijKJ59ODQFwvV+ruulhrjJrY08EK/UokPtdjp+xI+7hKvEWrU5l
	FL0UHfAe1SGLpw5xxMV9yZfs8z+NAuO8BnfWIQRp+nrzXQq0yItZhFpjRk8N7xGA5Ih46NY+Z7n
	YZpSDWbQl9CEWhR5xj4MOvUA/RytRBqucF3pUxlnuy6eJK//rZJkBzgJt/K807txEhK1ig5YNd5
	P6GrRzz/BY7CsDkPTeiIUo1dCDU8vH3HIjSrHyHdUfmkW8CwmaoDuw3D3ynNwXWm2SJ7wiOh6Qg
	zx4Wk2fAat0coo/eWidrH2zkJh9ZaopXRnDjE+eGu59pyQC/ZOOTRQeJ6coIs4XdqepMnB1Vz39
	jzwBnxoMRCgUKTDs1t6Sq6fbP2UIExIG8771qDpQf+jVJe39fjZVv/qghXUenBQRkGL8xrEyfZm
	LBc8dEPqwR60E72rF02kG8B8oR7uvw940P5fISEoMKuI5z/gNDPbOpdtorOSSe6QbydvZSbxrUj
	ZdPdkQSs3349yGxeLDEeI+VAJGalTR7T/thNQo+KzZZepZHy04ViXxHspe3QeGdWvAsEhi+7REQ
	d4AnEyOPRBzIsk9MJG2zFxGftMPCRTVmFX9lRe2j5rdS4Df1+bQIMKR2BAQ4EGMyYB+lOS21Aaq
	awhAxJUxN1MxPkBc7dBfvhKt7pphYGiyKoohlkoqyTGUEGf3SVZyudYjzGLM+mmjbhk7tzbccpI
	UwA
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr165155055e9.13.1798130769164;
        Thu, 24 Dec 2026 08:46:09 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:08 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Thu, 24 Dec 2026 17:44:34 +0100
Message-ID: <20261224164554.970498-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

v3 https://lore.kernel.org/r/20261223203117.1652562-4-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-4-robimarko@gmail.com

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

