Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057893;
	b=tXK0UCNk7/Jpn+u9FvGSDvOh9VssLrvjITii8QxYorcGLqlVQsLLfJs18Sw5v+Mo8pDG
	 wnIg63JS8KXBlvMf64yQIkCAmNUtnF4k8cFW3hjHGw2cP9qmMptiNT5u3UDG1oprMZrMP
	 Dx3aeHUh3qN5J65rpIXkBQ8JJczR3TKSLyqgaX4BREgE3yB4869w4eDvmyeX5JA2g0Q5C
	 EK0roXq3QTX9m4lltfmph3QrARmj3R/iZiP4Vl375F4Ip8mwygQ8239cC2Se86GP7h74l
	 7N4Ot7NUfAZm0XyHhqxplvNHa/hCc5OJWgLdDqJzeX1WSCSuqkSotnLcSJR0B6SQmwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
	b=IYs+vuBIzGf6oSVVwEew7LjS8IURpeLalgXXsl5SMGzppMNphBbwyIQ/MdBBPoDntE08
	 P/u3JyD4fjuS90DlUXwnDBJZoV3Kw+X/4dtxnP0CO7yIBkYsNBWSqeZnVYthleBE4SPAR
	 DqPy0hKJldi2Swrwp1sXe8Q8scnM2iHtHGkCMGLCkA7bpetX1LIexfXlzZQLilCPvPu62
	 ygqqPJpZyE8lzOma30lgcC9JZD/F0MeX3degOQigITGkDVjjrfYi6Uv6HxfaeEW0AWx5m
	 6UyrHdrAhu6YCUtraUCI2jseSfToPL3flEFDS/f/8uKlsyLMPLz/7KQtlXezmllrzOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B35606A683
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B35606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1361277f8f.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057891; x=1798662691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=SBXUaLc9+ofujNNsla9Ybe07O0CfQnLrSVvHNFxDcBt9OCStMF0/NZCbCSAzMaLoEO
         lZfk/5wdYdwEQZh8yuDDMnBhXFwM0kpzAJ6MbMmGdK6iu99Tyw6Defxe5l4iStXirD0Q
         9anI98NbWgFGdxbgtGpRAswLo93O3hMATisma0z1h191SmvSefd0BEwwA3bNk8SM6rfl
         wnOCXuEBJjP7ku24XJIn/b4vPV7ODmLinaXRjfpGx/d2k8UHLlcQntTXtD/bRUPrd9Dk
         RYsii6AgDVjiFfSfCMdPhFfjj09lxNvGsXnVyJYFmDzqE8unhYqCzCd8ME19gFexu7YV
         6A/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057891; x=1798662691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=qQZKdvihaqa+3KCixuAoGXW5XwwhJBz8i8IBUX9kwLOiYOWmg5uHIbaWc8VC4aBi2+
         V16jvV2Sqse73DNJBp4uPFbzEtNi6S8y/atEY8YXzkgE+nOK7RsrttdtDQfCxJbRr92p
         LyFObAb+xa+iz9zcn3JHxkyjOZjuboyjNi6bg68PfrJf+zfjMxbxD9ZAlvF5vg6beXtt
         UF+2PXc3zDT1YWs5FZ9QDYPqfO8Zn4DKJS7WfVXmtsV7T6dUZd23tcO9bYVZZmse/CZ1
         l8nXXB455L8j6u3ms3mrr3Mhw8/vwqL+9BOjuK/RSeHm8x0g8aM/G+udcQ2kKal8CdV5
         D38g==
X-Forwarded-Encrypted: i=1; AL+hErG8wDlzBoou9m9R45gd9zeXLmNR2EiHiRqouMxp8UKCtJwORu9/L1pzaNxnZ4q1TXsP99RPEBsMlrS9@vger.kernel.org
X-Gm-Message-State: AB4q+uH7FLlIxuEnFWFGmuvZSo25uDk+qHbLuSr3kNeLts5SOXvsdp9k
	v7bH02J/gLV4Lug3w1TzUJsKDMSd0Bl3LnmoSLTpSPMWquEsQDP1YPfl
X-Gm-Gg: AZFdTZcRBfB/nuceixKjGYf/fWLEwwwqReaUG94/3H5J26IUZNLuWf/NCc7DsA2/jv/
	k+umhDKv0/lLGotlaNKuXvN1ep8z2iwzSvFSk2zWl7TgYGrmHoMutN+TBYbC5sdvL1AGMqbdZEJ
	EeaZqS2tBfKVyTxiFSnpDSeW6yl0li+gYlMMPk1/8g4w35q29aOCf2p7BzlhAhssgRPcWibzNZm
	Ml9oINXCL1egcrm74T3x/OdYP8/09lSsRNDbaZx+1ez5j9LatGSt7c848mwtI6gyZ3fVpzfVOlE
	whX7w4OiCJl+MV/cQl+IN1029Q3RX0nwu9l4kiGM3utPyoAU4manBdL6n0RfrzFJuuEUI7wQJi7
	unQEWiKpckNrSTK8SGEwyQHt+OScBfBtIYYPaAak3WUG72S91rr9ovalCGInl8CV/KcYwW6GlC1
	rUFzh/uw8gM9C4Ow5tJctPkuUlxYNBbdM948WvyIeqapwNvKLSVpv8AjDVNyBc+KPvBuYpLilPz
	K+y4N4l69LrcqHWNTqBoFcZWCcHhhNHRTjON/6laTYts9oaoQfSdPE6JZzIw2XLGxMh44zhKaOA
	K996OsAChNc8y9ut+di/KR5pKPb1LePoDe2BlzQgjzcgCedhO5s2CSB8OqMkLVjgICVavHHV4sP
	3TXGLkyQUXQsmj5zLC3D7C8NZ1MATkuOhdBnFutUX1ixzqcNBdxBlR0WTGzSJqUU7Nsd7KnwCGL
	8aeDNwZq7K5sC2ppEhComK4xSH59H/CyO8nWX+MfQKApzWlkE3QhhP47+XxK3Uitx+4X91a5asI
	a34
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr12816683f8f.37.1798057891013;
        Wed, 23 Dec 2026 12:31:31 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:30 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Wed, 23 Dec 2026 21:29:54 +0100
Message-ID: <20261223203117.1652562-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

