Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229742;
	b=J0ewQiaYJGEHDt6HOsMSnkXfEgIAccuwshNzsC9x4IgU49lOa2EqwY7lcto6+MaL100S
	 YcZyoTEuWzcgdRU2riX5N3Py7TYGj3KcJmPe/n1ArO+GGijEPqOmydg37fgzyrgTljjXu
	 vDFoaxWCarKv6JsX56Na1okR2ghExB0RjaP+P873qVh7QAWiL5miqwwS4vKfP95y/IIdo
	 2TtcDiik7h6YezOWIbQ0RAZxUPSFF/v5pf6Xs/eBPeE9+CTEcw2kSADnUTpeYZ2nWMQ1a
	 hHWmvEle8H3EcaOSUO/+YmSnwaCbqKQOVAmJquSNdIZTWM003+DLZ1xvEo0JqvM3rCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=;
	b=ZVInUEJ8hNmewo4Hr6CImAdfeueYSEkhdIwERrRcFGCIHnCV9h7Js7Tr72WHKorBf6UQ
	 /lnw9tWYL+zjjviJfQRxU+oRbmkjrwB19BQGn7UjuGJRTgJkWocx88nqSjUiJEIu9h2BH
	 hfkEcXZ6eYNroINqBPoPTGU6QpyvfZpl7NwMTb8QFxjvBGYEywVdSU4o7qPnlntrzvElZ
	 hHlL6+5yl0V0r4mOE8bYpl8uqB1r2IH0TDqZYsNamNmTRaxol8D8C6rqt6mtW9iHWp2PV
	 0mn7tZsOnRJwUhMWBSlwtZ/025eKrv9ONw4NaPsoXe1zVSfQM6rCY+W8a9letjTAMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f53Rddlb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsUM9k0m;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6782D606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6782D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f53Rddlb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsUM9k0m
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f7gn2898051
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=; b=f53Rddlbs4M4JVQ5
	BudhUiPydHuHSDC10gSeCX3d1OkkSZ7LZfAQ6Wh6dij10FXpJSrMzdwHppGvpzcX
	+7MtKovolX2n5EP0O4r4++600uHbpM5g+fXDiFx6YS4xq632J7mNnkGyQcEHgW7t
	pr233MGQ+uCKl7nErsj61zUISBf5ExPNm72pCvu7vyB3wwHcJbpUb4TGQEfdszAC
	NhEFWrhy9lTrEKVJ4DgFfkNjwovbiE9AMp59mY/fOO3Ke1jnSDOcg7I+N2oo6N9U
	vQaJmKh+qTKNUSroIep6wxj5HAuYaXEuN2gHryIa7O7qsovpSU8q6t+ki+w9tRUj
	TMRjKA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqvmnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:29:00 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so44356125ad.3
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 22:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797229740; x=1797834540; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=;
        b=CsUM9k0mtKvSuaIpnswMLSPEZnRhA2w+O5hDM2nzDZ5MiST+tvtV6MHHaOIy+PiYhv
         PCIffmeOPU5iIkTfxs5GuI4fdTeSKoGKOy20rGuQhIq5Vpq9TCXe3c6SWwtHFynX/fJC
         pGhZ6q8tUZxWoSJEKZJCQALd/WDC7zT3seI8U0HKJGXIEMHoCCWkUnIlk2HjAVNHZFaf
         vWc+rt3/J7EB3oLLs2lzEQAJmz0EUjn9rRU5L+vIvSzUB6a4/EUA3Vy4NKoaTEdj1s4c
         0yq07v2pW/+09SmW9rd9yiKb+MM/+vji9jmAT+P1dRmdSCeSSNJju6bpDYvlBjBR5LQq
         hzUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229740; x=1797834540;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kt4Y/tS5GOU4+L0D/QAUskc/3As8O+ZCdgiMBi7jF5g=;
        b=oZJocyKlMxIJqd4krh6EXGH57IxHOwn/0T5sgpbvJeLIul5bHS038NtcY5RUDtzKj3
         DrQ7i24j9n24wAXDo2YAjS6hhZ8LX5DGtPSYIs4dRRlbl0MTZoa7oAepAOmQTcGF+zpE
         jY7wHeFk+NbpNleH49hFRqN1628hwD66TXNp0r9XRxSdq37HlBLLS9lQ7MXucQzEy0Rj
         gQ5pn5RQlxJnScxtI/VnYpjd5TfaAh/VGINqRtnaz/8VC0m8kYANCbcMuasDz+w7+Mqc
         VmU4DVY8n2R2fjNfmmykzNGXyMyB4TFByMKApb9dtx+v3YESTYyIusZm4ruCGzMlh9bZ
         lRIQ==
X-Forwarded-Encrypted: i=1; AL+hErH3YUaKZ+iBMegXB5ulcVF7/ooqX9/OR77PY86w7OB80qM5tgLc/gZhT1M2Ctiho1yJwHDglOFc7sew@vger.kernel.org
X-Gm-Message-State: AB4q+uGqyq7cMzKjAyjyb01zFSnloorVWOECy+FgQnUNifbRbRmE5bQR
	Ka22UnZYtye+NU2LG99j0q5UlKFvXR6Z6jHYIzpiMmxBqfuaClAMIkxAGVKv26Y1JY1d4ApOT0d
	xsDWVzcKjB/jY4X4wcdjIReWk4jGWCeSJ/W5031mGgC34x4ZcoQeDMzx9Tq1YDYab
X-Gm-Gg: AZFdTZdQ9LO+wr/IeFPXFhbPGcfzg2Z7xFfpz+sGbQXGKn1texHc3BTa94QGHFWuBCw
	LcOgCgVeZGGTiJxODLDNd/BZag8WVzhcEIwPz1zis4WJ/l6vRVqBm9d421+AJ1kJsSxdFl5QARe
	I/pGwWfeCRecik0ZElRwYSUkNpgitKUfYl6WKJ7O1lvTccNWPXQtJsoMJoC5ryczR/+ZPn7V3Cv
	U3WRyr1tMGbarQcfWvkQRKfdHTfK6AW/IIzefXNvPrYt4P1dWxOjlByjS55jZ/FtqmGYSQEtsIG
	FPWYgIEH0BD4hEgGFsjyk1kSzDlly/i9Mqh6Fvkxw8j9TbRx5NwjRWmSlRWKJdWcXn7sxFY0bdY
	KDZN0iTJj408zMkzbR8hBB55Fv5lgxIvNJFMEFswQfSDBH90uhq0gjr0SbrmiERi4Mkda/Tuc2r
	GK1deyTISS0VNFpQ==
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr36096015ad.1.1797229739818;
        Sun, 13 Dec 2026 22:28:59 -0800 (PST)
X-Received: by 2002:a17:902:ef4e:b0:2f0:6576:2815 with SMTP id d9443c01a7336-2f4a91f5750mr36095845ad.1.1797229739124;
        Sun, 13 Dec 2026 22:28:59 -0800 (PST)
Received: from hu-smankad-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30788c3sm32635435ad.16.2026.12.13.22.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:28:58 -0800 (PST)
From: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:41 +0530
Subject: [PATCH v5 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm for
 RPM notification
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
Message-Id: <20261214-b4-shikra_lpm_addition-v5-1-6062abec3ce2@oss.qualcomm.com>
References: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
In-Reply-To: <20261214-b4-shikra_lpm_addition-v5-0-6062abec3ce2@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>,
        Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
        Darren Hart <dvhart@infradead.org>,
        Davidlohr Bueso <dave@stgolabs.net>,
        =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sound@vger.kernel.org,
        Sneh Mankad <sneh.mankad@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797229724; l=6883;
 i=sneh.mankad@oss.qualcomm.com; s=20250818; h=from:subject:message-id;
 bh=McHDIBEyf6dorXE4rzzSRrle8sBt9jD9J4O2nE89s1U=;
 b=rS/SwQ4eLnFamGC4j2lHTmSabeXbdN0dW0a7aDa/9GB+BjDl5ksAGE1OVFDsv2v5AftB4Mpy7
 f+rKYksvXm9CorJorgVwntz+npyo/t7/hcsLHVagnGUU4oaYlmNFDgb
X-Developer-Key: i=sneh.mankad@oss.qualcomm.com; a=ed25519;
 pk=sv57EGwdcfnp6xJmoBCIT1JFSqWI+gawRHkJWj/T2B0=
X-Proofpoint-GUID: 9Gs4hhZJ_1qFnWuMZHfBgykZ90C3nc67
X-Proofpoint-ORIG-GUID: 9Gs4hhZJ_1qFnWuMZHfBgykZ90C3nc67
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1f8cac cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8 a=EUspDBNiAAAA:8 a=lt-0Ylhkz4Il63NEeiEA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfX09AypVs81S5X
 AjZg7P4Q1q4Gmv1hmkCp9w5bHeLWBA69eU6yRpI90weE12BM0x0g7yZV9ouHS8Jo9KcgYCTqJCO
 +CyoyNfozmL6Eyx70LFgADyZZr6Dnds=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNSBTYWx0ZWRfXwazxH/JuAdt/
 eSsceiHvaq/kLNOaCi4787zh/1ckMXo5IeiNAiKmkWUTpTtOWsNe537MULyfeFHOQekY2Va6Oey
 fuyZ+epoDlQ75Cx4lwowhyLzU/zFRFcnnAIGBOYJG0bYKGO8EtILu2gVvQakAUvKXmNhENSP9bK
 6BbiGhEcuby+5J5ovT+1vRFA5HQio5X5iec4h0l4vyZWFQxU/54e5/abLjJJPkHplqREFW6XuXP
 vUyO5SORmeWiKDvPaYYkTsfUvh9lnq7cDWSWcIC5qpmu8Vnw9gdz+8xjX1e+6joOHj9uOKIAbZk
 QLTosFE0zL3AnumiDGSGFb9NBlY/aNiZNdmgxgsQGqMowBkeM3zqMGs/KxOXZwGJYf6jN72IhJA
 VrWP78nwI5rhZsjmYt48FHx1tgMeZEa0Yskvkl48GYnYbjykuhyWT8vHB48cmyUNuAVoyuMFkyH
 Oac50sD/P2Vef7J+b6A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140025

MPM irqchip needs to notify RPM (Resource Power Manager) processor to read
the latest wake up capable interrupts when the CPU cluster is entering the
deepest idle state. This is done by sending IPC interrupt to RPM and is
implemented as .power_off() callback by registering MPM as parent power
domain to CPU cluster.

Such implementation earlier introduced a hard probe dependency between MPM
irqchip and CPU cluster power domains. That is MPM irqchip needs to finish
probe before PSCI power domains are probed.

The above problem has since been resolved after bd7f488a8e5d ("cpuidle:
psci: Fix support for probe deferral by dropping the faux device") / [1].
However, it makes sense to remodel the RPM notification in MPM irqchip due
to general consistency.

MPM is not really a power domain provider, all it needs is a notification
when CPU cluster is going to power collapse to carry out the RPM
notification. We can register for CPU_PM notifications for that purpose.
This way we can avoid such unrelated dependencies.

We cannot register MPM under CPU cluster power domain and rely on
GENPD notifications here, since that way cluster low power modes will be
blocked whenever some consumer of MPM, and in turn MPM itself, are
runtime active. This will add another unnecessary dependency for CPU
cluster low power modes.

For now as first step, register with cpu_pm as a fallback to manage RPM
notification. Trigger the RPM notification when the last CPU in CPU cluster
goes to power collapse.

[1] https://lore.kernel.org/all/20260909134240.685115374@linuxfoundation.org

Signed-off-by: Sneh Mankad <sneh.mankad@oss.qualcomm.com>
---
 drivers/irqchip/irq-qcom-mpm.c | 113 ++++++++++++++++++++++++++++++++---------
 1 file changed, 88 insertions(+), 25 deletions(-)

diff --git a/drivers/irqchip/irq-qcom-mpm.c b/drivers/irqchip/irq-qcom-mpm.c
index 181320528a47ac1bde6cf7d2d0a9f79499990092..c7a00bf16e0ca7d46885b5a01b478352b523ff03 100644
--- a/drivers/irqchip/irq-qcom-mpm.c
+++ b/drivers/irqchip/irq-qcom-mpm.c
@@ -4,6 +4,8 @@
  * Copyright (c) 2010-2020, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/cpu_pm.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/init.h>
@@ -85,6 +87,9 @@ struct qcom_mpm_priv {
 	unsigned int reg_stride;
 	struct irq_domain *domain;
 	struct generic_pm_domain genpd;
+	struct notifier_block mpm_pm;
+	cpumask_t cpus_entered_pm;
+	atomic_t cpus_in_pm;
 };
 
 static u32 qcom_mpm_read(struct qcom_mpm_priv *priv, unsigned int reg,
@@ -292,10 +297,8 @@ static irqreturn_t qcom_mpm_handler(int irq, void *dev_id)
 	return ret;
 }
 
-static int mpm_pd_power_off(struct generic_pm_domain *genpd)
+static int handle_rpm_notification(struct qcom_mpm_priv *priv)
 {
-	struct qcom_mpm_priv *priv = container_of(genpd, struct qcom_mpm_priv,
-						  genpd);
 	int i, ret;
 
 	for (i = 0; i < priv->reg_stride; i++)
@@ -311,6 +314,55 @@ static int mpm_pd_power_off(struct generic_pm_domain *genpd)
 	return 0;
 }
 
+static int mpm_pd_power_off(struct generic_pm_domain *genpd)
+{
+	struct qcom_mpm_priv *priv = container_of(genpd, struct qcom_mpm_priv, genpd);
+
+	return handle_rpm_notification(priv);
+}
+
+static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
+{
+	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
+	unsigned int cpu = smp_processor_id();
+	int cpus_in_pm;
+
+	switch (action) {
+	case CPU_PM_ENTER:
+		cpumask_set_cpu(cpu, &priv->cpus_entered_pm);
+		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
+		/*
+		 * NOTE: comments for num_online_cpus() point out that it's
+		 * only a snapshot so we need to be careful. It should be OK
+		 * for us to use, though.  It's important for us not to miss
+		 * if we're the last CPU going down so it would only be a
+		 * problem if a CPU went offline right after we did the check
+		 * AND that CPU was not idle AND that CPU was the last non-idle
+		 * CPU. That can't happen. CPUs would have to come out of idle
+		 * before the CPU could go offline.
+		 */
+		if (cpus_in_pm < num_online_cpus())
+			return NOTIFY_OK;
+		break;
+	case CPU_PM_ENTER_FAILED:
+	case CPU_PM_EXIT:
+		/* A CPU may have entered idle before notifier registration. */
+		if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
+			atomic_dec(&priv->cpus_in_pm);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
+	}
+
+	if (handle_rpm_notification(priv)) {
+		if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
+			atomic_dec(&priv->cpus_in_pm);
+		return NOTIFY_BAD;
+	}
+
+	return NOTIFY_OK;
+}
+
 static bool gic_hwirq_is_mapped(struct mpm_gic_map *maps, int cnt, u32 hwirq)
 {
 	int i;
@@ -415,26 +467,6 @@ static int qcom_mpm_probe(struct platform_device *pdev, struct device_node *pare
 	if (irq < 0)
 		return irq;
 
-	genpd = &priv->genpd;
-	genpd->flags = GENPD_FLAG_IRQ_SAFE;
-	genpd->power_off = mpm_pd_power_off;
-
-	genpd->name = devm_kasprintf(dev, GFP_KERNEL, "%s", dev_name(dev));
-	if (!genpd->name)
-		return -ENOMEM;
-
-	ret = pm_genpd_init(genpd, NULL, false);
-	if (ret) {
-		dev_err(dev, "failed to init genpd: %d\n", ret);
-		return ret;
-	}
-
-	ret = of_genpd_add_provider_simple(np, genpd);
-	if (ret) {
-		dev_err(dev, "failed to add genpd provider: %d\n", ret);
-		goto remove_genpd;
-	}
-
 	priv->mbox_client.dev = dev;
 	priv->mbox_client.knows_txdone = true;
 	priv->mbox_chan = mbox_request_channel(&priv->mbox_client, 0);
@@ -469,14 +501,45 @@ static int qcom_mpm_probe(struct platform_device *pdev, struct device_node *pare
 		goto remove_domain;
 	}
 
+	if (of_find_property(np, "#power-domain-cells", NULL)) {
+		genpd = &priv->genpd;
+		genpd->flags = GENPD_FLAG_IRQ_SAFE;
+		genpd->power_off = mpm_pd_power_off;
+
+		genpd->name = devm_kasprintf(dev, GFP_KERNEL, "%s", dev_name(dev));
+		if (!genpd->name) {
+			ret = -ENOMEM;
+			goto remove_domain;
+		}
+
+		ret = pm_genpd_init(genpd, NULL, false);
+		if (ret) {
+			dev_err(dev, "failed to init genpd: %d\n", ret);
+			goto remove_domain;
+		}
+
+		ret = of_genpd_add_provider_simple(np, genpd);
+		if (ret) {
+			dev_err(dev, "failed to add genpd provider: %d\n", ret);
+			goto remove_genpd;
+		}
+	} else {
+		priv->mpm_pm.notifier_call = mpm_cpu_pm_callback;
+		ret = cpu_pm_register_notifier(&priv->mpm_pm);
+		if (ret) {
+			dev_err(dev, "failed to register for CPU_PM notifications: %d\n", ret);
+			goto remove_domain;
+		}
+	}
+
 	return 0;
 
+remove_genpd:
+	pm_genpd_remove(genpd);
 remove_domain:
 	irq_domain_remove(priv->domain);
 free_mbox:
 	mbox_free_channel(priv->mbox_chan);
-remove_genpd:
-	pm_genpd_remove(genpd);
 	return ret;
 }
 

-- 
2.34.1

