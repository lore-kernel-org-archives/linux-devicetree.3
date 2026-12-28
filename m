Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462543;
	b=kPdM0PoCrtnC2uSsNTL7IpQ5PNB2JpRvx4SQ1eJNThAQtvd5BjboVogdR/uv6NmI19FX
	 MCG20QjbRB7vVkCpxiO/09IPkehw6v09vMQBPTWdDdMdsrCcsiPVmhgnYGyLPmsJwd7yv
	 3W4jvoC6YN2kwn3/GkQuvczSg/kbZ9F3f1FBewG38V6Cqqj63QMizWEt/jgxxfi/MHIAM
	 FXPk5DjWegVm/a0ovArj0kSaFUECa2umTCqQsJGQ6uaDyOJH5aC4txwvWJC6sAvL+pDPQ
	 6NYxoEz14IDISmGyMZORKsTSWdprWAohHz60aH9oXyIbT7nRz8WXqGKmK+UDSTARkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
	b=yDDx7hBvYxP/btjBVeo7RoD7mStpy9eXvCfPw3cSgTO6GvbtjUt9PlGJboFk8Zmp3Adg
	 f4XF01kmjEHsyPjoN6n9Cndax4SHMIk6GcpKKqq2z9FOri5VDJWAWcrzLJmIB8KeEEHFv
	 xIdgrKX9RXQPw1MIu1iu8pQKQc0u0t/mvfuB/0yITqTI/5CWJ5B9ZsKismkTKGQ+Rn2V0
	 XQ7J+I9HnwTz+d5WtaV7QWVaE5Ego3+MgDRQSsrt0H+La3DKA9hjTzyXM+ehNRGOSyUZL
	 4YBuNr6hKgH8KGd+O6POdbGgPJa0Yhlro1RBOEcKy13uzapwa71niXJ6uvMrtOk8Rpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777F5606A6B0
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777F5606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so34744855e9.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462540; x=1799067340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=ek0ZIIUvmiA2qPNBQxWKoMk84uvBGLCtHeFXyPWoTHScLUiBFByGOBF4YkVacG1xeU
         Y+ACMW5FB7FzlKQXDYxylVK6mWoksitlmQXH7fcKevAEXB8c8EzO3opYbxlXHXR/O6Bb
         gHYIhG4U4FZyVq7NCqQjZe8QiMvZICL3BtAlw3oisXdH8Ih2gDy3SwnxQbpi1lmA4ZS4
         5+8+Tby78rnoLWtBp4SDgbcaO/aGHaB3gOQt4AuNK6Bmw8eOga0olJ6uiHIiEnRfVwhH
         8WSVp3B1FXg2ZcJRlXiYC/CNjnh7XSyjmoRPPtrqPl7MiKkiNBcZ9qQv5hHcMA9GHBHN
         38Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462540; x=1799067340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=b2CvqzzA/WX/Pv/sH94Sog7/xRMEaYouyzbWl/0AYrgm9UiQUj7EQ95xc6+gTGSRJL
         cX2wHepasd1+8C61wOaFs05iHLXov5JKdht/l7V1/Dc4oqbO1obCawmHMH6xwMbClmvw
         fp3Mdz58MjR4qAGL/mv0DgCcZXvZTBxXTfEleOWHeNlegak3MvxaUH8zQOfAnj+RwipP
         moT2ZT1Q5F6Qx0H4zcoqWW0m7NBQyPgDQF4yG51nJhz4+7v3qAv2YvrMm6P0X6XJexYA
         EHXjoT8vVWHv1bdrnJvw9dfqWakYxkGuukmXkh2hXSMDlYjnFKdOTMShu/08LbMf8yac
         onxg==
X-Forwarded-Encrypted: i=1; AL+hErE/oztdc2aBd3F8LeN5czu5dgZ+ZPikEBq9G/Uqz89WUTnihzcKwpWToCAs8UEm21I3MuT1fxdCa+qX@vger.kernel.org
X-Gm-Message-State: AB4q+uGFSzPlzhBc0Izegger4sh/xah5yVTTx9H/NPIkB341uorcXAdT
	Ybl9ygMajEqstwsCGxmKNWiMXtJoZCppxDNgoak6cnfCEv8W2/epoJaZ
X-Gm-Gg: AZFdTZfOI5bKJYYnWpZCmtAsAxpD/DpNp560M/F6+VN5+D6OcUy5k6KASebjq9qp/WW
	GNwYHILXCLs5gIC3xvaWASUbLO1lDYfJ15gv9WOqocBK4+m+be6zTvb5SvitjsdJYnZKoOwGaHT
	hc/fKmoYzEIzn8Mob5zsDOuwElNECxvZsQBQs0c5wALoIpT/j5thC68YZU9OgA7KSBU+lQk4vIy
	kicRVk622fltpb3TJl+khOuL5nyC8IX4fzFRJ9TxFXVPLHgahDC1+Yu5wrtG7yaMiJJdVKPQHXk
	iCjDmDmFXpLY5ND6DqZlGJpt+fGNrkhD+Iy4gvWfkSm64XGkWsmfecZ0/SRa1ti+z1++2Z7NpCz
	6RKxkejWIY+dlfAdiN3vcIVHdrHPiCnnp3/7QQKiNMI/bNUUqFzx6fKCPm+C1LyNAexOK/pLBaf
	iOooc3vUO59AB0TIODngv+mucDUzFp8LakWuCTGj2eMxN6GRCWQSQXFpxtBitzAIro4tawIJ4LS
	DM0UKlUkByn4hKbF+Jxc0dBRwrBX5IKQ7PGJeoxb6I2BAh7U8Gd5B99szoclTt7ShvPNDcaFFsy
	8fMAy9DyFzalkCzBtp4hOnhPWlcWG0Nkm5Tk0oPtdowhb4G8B370mU+vcdq0KFh1zB2Ly0VSAXu
	NTeqxSjYDpQOpvWBhNkC4h4aEGoREgO/hv36DG3IpL0eKXP9ywsMLDoLcBUvtt14ELrgaGVYAE8
	GH5iizTzUVaVS2OHEdZQ48t1RnnmTeImWu5pX564LVI0PXftoocJJdAHgOi+FeGwmf1erNj/K66
	Wsz
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr209117355e9.14.1798462539865;
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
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
Subject: [PATCH v5 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Mon, 28 Dec 2026 13:53:54 +0100
Message-ID: <20261228125528.482525-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

v4 https://lore.kernel.org/r/20261224164554.970498-4-robimarko@gmail.com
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
2.98.0

