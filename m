Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160951;
	b=HuEjzgqbwmjRJ9ILnsMzLhRIyNwTXs2HJBIqcYDXkXr7hIawJVxM4xT9od9YVK1TRPMn
	 8sTI2InsQetoWYAqv+vKR8oRFlo7fUdH5b6wsNzAFX/kEFsXGC4Zr2kldkkFMiNlgxI4K
	 Omc52NrUC9PhmIhkUDCQ0nwiqqTgWxCgn4pAPRR+XlOVhcSSeDRYbEB4Kw+2fjkFPU/hK
	 w+fgdLBRhR1f6tPpaHNbr4wbq0FMJBZxfPSNf8Qg40O30V4Pqw8WbQw7PS68uHqpLlIPh
	 +NRRMLAk22/ouq501fsHaYlGF2mOXYcjYcTdps/T9IEqpXo6j9akMfAOAHm5Ew6vzqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
	b=Sh4i1fTqHQXr0P46f7xzQ8262TK5/xEVNFqUWyiEYa+oDJxVxwyMd9o2MCyh8TJmJWfP
	 XbrzlKun2VH+uIufLy4qOw3DqH+L++JvCNsqoh5R4UINqSDh8YHaIlpj4OXuw7trNGrRX
	 QoddIh/ZxTGCh1tegYt+0nHxD865cNLWJwJj9Sy0TbycuwG2BJ015RxoCULJUkYE8xkTq
	 HlcDxDlezpnnCxPO/frzV+NUp8kbr2y0V7oUJtuz4WYxT0GBrgB+dwd0j0MflAODg9LRf
	 xl+h36oGc4e8BGntTKboaFlf/oX9aNZEGitd7n34jHcQfPKEIniFCctm2Bf+Z7RCL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3D6606A688
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 21:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3D6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so74593895e9.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 13:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160950; x=1796765750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=uHnxWx8h9xfFVgtpxSA99M2Cpj4Te1M806gLk//hxB1nmxzhWOgxTSN6/emtP/U3Bm
         Y9AQWjs6Bzw/6uhNwJcTrJCwnuNUD2e9/NLdU9B3z4c9eIQus8QPksBrjwc2ds1X2LnQ
         Rq81dNWvgQdULkBe9hV6+R+cd+BbjM4mfXgyqASqYo7QaUh1ByD2S5gOM8TIi5fhoY2Q
         V5N3YXstu4sBqiZAAP1Kjupklf1bt84AbiLgz6JzPyWUvse0AkWVZlSeGuHaICPnqRjA
         A1QccEWYjrFLXa7FIwzFvhsG/KMX5eJUE6Kum0G+Mq6MbJe37hD2FOmTK7ghoNrTAuWj
         qHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160950; x=1796765750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=ssyRDZcGoRFTerwk05PBxdRck0RXoucCM89QMqt+HBTZTJYKxRQkUCS4lYaUUnVni9
         zZMFZgCof6rVib8c002eeR6tv2MzaVhbCZaLgJA97ZjyDomLXDYWYdwU+KWgkrSaIANG
         bJ6QSsObQCmgJDxKwmVO7EZv6OUD5A1JZClPD7/CyFmgLNDEf5BttXii7+hfIQE8oTcb
         hnSyclVl3sSeCTNZmfntl8yzktXJeSVtlEPmqy4JLlJVF4sNOMGLDjsS+vJiqSXKymT4
         6/WTpah8C9mwwZejx6yTeIIjqq9BSZ1ovPJUJfAJrTIT3dnES3QXJeO2fJvX/MfchA1f
         V+5w==
X-Forwarded-Encrypted: i=1; AL+hErGv0RLmW6t3rk2o0krn0MrdOCDlNOcS4Yru7G/4od64TPbstkXkNgCw2n9H2uvCRzoNVGKfVJbJDAED@vger.kernel.org
X-Gm-Message-State: APuU4Z+GSSSI4Q6RKjDUUnD7we67FSA9utuuERonJEkw/Mcso7u0Qsqn
	fm2ST6J04rUJ8i7zAWB/Y9Uh6hO/6J1VwhKsQed5VAqKTmRllLf5nn1c
X-Gm-Gg: AZFdTZfWhNxILio9/ptY8HIgTEuX7Cbt5Ep7Ln4tmylewL3zaD8IA/oNreuXPR5S5AP
	0ZjjInlI+ZvEI6A/vhTisgCcdZTLOd1QR2KVj6yhhPV+Aw7GFGXPOrqJfROleerPlDpdk/nfBRV
	o5DuJh+n/rHTnN3oLs/l9yCwaWgv9Dyk+4Xos2GpIELVb7c5olcZasuMh3Y1H1alvP/81QWyqv7
	WzxOExcIR5q7Q+4OElhcURPJkWTl7dGShb4+ydiuKiPZ3DvfeV/8bgNsuP2u9LGn2pFoxlVMawf
	GQuKlME9seFSwt2AUbGTOrb08hvQ+KhMOWRY+Bmieo4oyOxePSoJeA5/DM15AOv6Pk0ZUocJyQ3
	UmsLv/QeweTLgwrm2xVtALEu05VjyqUAPYrIK1ez1lkd3bzfSoX4oir4EWFMweiGxEykSsueLyn
	HTXq8ITJXQ7tFAJir1PSkj05Gz7DNFI3mCqmcsYP3RmPx94h0tz/EG7FV8C1Xi/tF1mTn9Epr62
	EcA+OSOnzedutUcukAZ2WNbxaQVzz5p0zMg9HRLg4BCd07iXbMTblMf6yPwiWyHxZnxkxr4voG1
	rn3oZNHwx19ooXhpZ7qGqR50AOZdGvVnZCYSen9S49ODgCOO+UL5w6Y3CpYmthnb6K5HaeLfQWq
	b+9ru8gXRG0J8Z53+ePkh8YJtEhEWq4/reqfkTb3Nyyk5wITF5vQD2JvPUewnNKRSXRi9jnLnfR
	7T0GP2/0jdmjyKQD0Bp5HRjZqHDZ6l8996GD6C+yiru1JGBJ53boEhNw==
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr291114145e9.8.1796160949702;
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 4/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue,  1 Dec 2026 22:34:17 +0100
Message-ID: <20261201213534.343361-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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
index 2b458ed1f6cf..776cbaad9a25 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -470,6 +470,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.56.1

