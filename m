Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363474;
	b=tBMqdHsEkZo5v8bZfh1LBR8cAyusQUdScAINlGaQ1IbHGNybiNF6GPY+oKJh7kpuUXNC
	 u0XO4RFOqT0mnJaOzt33fPNNGUybeAl0e+mc+Wym5qdozHbuVtdawzVNsOEBfm7iSaEDF
	 D1rbBUzi0FLzyAfVOFoXCmHhel196yn8mynGgYh7DzoHi4COfTnRf/FW93erfQGfQJjyb
	 jtE6H8n5hFY8Mgn6+xstfz6SgSOBz6Yzs8cWFa1JLcZusN81MicDv38E9+Zulw4fbZPCK
	 ZZm3cZTLx3nxWVSEtctg8Q4zIAo8vCOJZcyQ/7jus7u2s33sA0wmM8kFmoyBJ9buEqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oF0cNoyppa434/KlT5a1AWgPO0aAJitJxwvdFQTEyeA=;
	b=LudnorPkMT/Qv+0bmZeN66zUgU8rYEyuDsMhpXF53lRm2hw1bg1cInLv51VeKV+T3ciG
	 vGQP49Rg5xteWUFPOonIBRBxTe2bqr/YwStqKQlPOAGa6Keo0F5rjSs71gOKpakLpHPUd
	 Wt5IuVyKf1yZkfiF4D9mHB3RwdVVw3eI1onZjGRJC0Q8EHFGujByPvJdHP9cJG7nnAfKF
	 dHd5oHlUSj5jnpdhzUfhg54e1afqIWuX9uoaTykwCkJC3b5JpCLJBYv3c897bq0gHlHnD
	 3wspeJBZDgxJ/9Mdxh6nUX/LnItuXownVPgk5HC7Xc/moY5vhwJaxavlqQBnuUak75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEHpoyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzSql5DR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D99C606A32F
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 05:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D99C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MGEHpoyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BzSql5DR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Ii0a3650742
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 05:51:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oF0cNoyppa434/KlT5a1AWgPO0aAJitJxwvdFQTEyeA=; b=MGEHpoyvZVCgUHEQ
	hPrMOwlVcd/CAoAfPr06cSyU1keFp7kVwAT6vQ1kAj6ecKM0qcP0jPjv+JWdsvA+
	CAEODt2JhGddrHnluozws+mIaI11e/CL1WLgOyXMke0PufpFGz3gzQEqBkfJwnfq
	flfk2wzOlPv5AjAiokA9W1kCYzopab0X6VLqLCaE/oq+CCLKKheVrcoj3CeuRSXD
	qDqnC78Ok8E4VdzHCygshedaUVtAmWXZaO5iUzYU9LgdDYZCl4OceDX1m+JqvYOO
	gnFPaz4x61s907Z/ChXMisZoyj/+tCto1tADnqjlB+9E4DHaao38SNREp/j5kKTu
	nBFmWA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w84eg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 05:51:13 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso499566a91.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 21:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363472; x=1796968272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oF0cNoyppa434/KlT5a1AWgPO0aAJitJxwvdFQTEyeA=;
        b=BzSql5DR1dYlkqDVk4r/gg+rRuDi4eNClyjl1w3nMVGEzyzth2UxLBrcEWVv4thhbD
         HkHMUiwJ4FbHGoZRF8nNFQoaVAZqOL9+T1IijtopEYZYYBTzIS62bUFOCw5fTHCY0yoH
         f3IbkWHSl0vqc5vPmNwoh/+0FhFJ7SgSFIiWrkJC473kkPJWZnkpab99OKbthzXlB8If
         nZ/wCz4N98mDix3m/bKxYjE+exfyQhkK96+dcCVWzUISHrkl4caXEHJ5n0TmmlqEJwPp
         EihueydwCM4Mc3xk/pUBFSsR4XGHFLqKtnwOJGYo9Yg9i9AfY0QHFqOiZDD+0dCgKXDl
         eSgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363472; x=1796968272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oF0cNoyppa434/KlT5a1AWgPO0aAJitJxwvdFQTEyeA=;
        b=fTcEKkX0U+yqvQ0521kuorlGomqGwNxQ9X2tv61lJponXjqCYpS2n2PB4NTN6TtgO/
         BKfA2rfjg956+MxUwa264Es90kGksxH27emBQKfM8cbzLGm0BdBgXIvsCpT1sJOeQVDS
         309Fjw10EMujHWn1+SHIYXVYrsUPl3TjiCQCOkHP1OXwjFBGBr6NmSiE5ZvemL4BSspU
         ETl4kbfaqn9aGDP+pZngVTBnWglbqRUzm5xaAF2ObYFORkRBHuWcbEuHTVVSMfZBuHWC
         ju/zyFMYYqEVIajdw8w3mqOooqiFOfZEEG5eynkpUk+kL5e8NlHgCXJXnOWLvOedF6yW
         mw8w==
X-Forwarded-Encrypted: i=1; AL+hErGruF7GWcl3KGAV/N1NhdYl/lepe2y5JCXg0ufo8zLXc4b3OmMR/d+5aklzbeyahvVLpf10rc/yCjxK@vger.kernel.org
X-Gm-Message-State: APuU4Z+uzuTcNCIk108KvCS9CTGyhGUl5vXHp6dAdAM+2SJqv0zXOlnh
	vMTNzBK/trhnjyEi87Gq6E6IKo15gvQjQFVMQHvrHK9A0N9KdPPDr329rItA4Bew/oVuq1gV9ez
	tAuJHzrnQNfw7/B2nlGxlU4G7LQ7I258GuP52g0YKgqc/z0jnIqyV0Q4Mhywu4A2h
X-Gm-Gg: AZFdTZdUtHRNBNZHo0SeqdiHRKjWzn6dg0hQODXcZ/G1xb3slYdoJapT6+ssXvqrEiR
	SISfxrYUN9y2R6JWsBDyERKuHutCrj6ywBnpYajNeCm+396oRR4VcgfqYFqE24SPKX7VvN92ghv
	QiCBg7KyGM+B8O3eFVFWbJ+i+Y2G3CAaW48o2AD4QgC17OdzEsG2l4IHwqaIx5xW0jVe/tompL4
	+FVeBCi5uCq5mJk3YRqf7GQfaYGD2z+6yLEM14aZMU1JkzZoowVjTWUjxkoyZjC/kSKHTCgXfbo
	47rgSvyrYgsQCAd0BEMlzBttMCpKqoQkhNOY3YTzWcUeCjiaptNYVV+XmO184UZ4uIfOD2VdBtg
	c+kaNNpa9ybTKSoryfazZ67g4yuEdL29L/M9VHRJVNbQ03npyCmgPDZwtATc/ZMI+WkiD
X-Received: by 2002:a17:90b:58c6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3b5e069cab1mr794077a91.53.1796363472035;
        Thu, 03 Dec 2026 21:51:12 -0800 (PST)
X-Received: by 2002:a17:90b:58c6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3b5e069cab1mr794060a91.53.1796363471477;
        Thu, 03 Dec 2026 21:51:11 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:11 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:07 +0530
Subject: [PATCH v6 6/8] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261204-pm8010_i2c_support-v6-6-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=5607;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=OFgLHKScoJb/5ZW/E9IjUKbKjCViH0H0hX95wLu0f8s=;
 b=jk0YK3W0uUeAJsot00/8UFo9wxi6iLx9D2MSmV778m+ZoFMVd5ZguVGHOeb9DKB+l5549A/Uy
 WdL2tbaVT+5AQXrh88SapoNl59cwr85y6dZCp7dgGbtz4VL3oq6Xj+y
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX/pFSCOJ5ED6B
 YuBNNTYUgjFZJ/9gPWjKlCy2Dd1bYtiZZRPYkI4HuIoeFo84NGUeMq7V9r7iHNFsSLWaX4aDKok
 j9r1CeNxfrp06tkWFu4LpWKZ7X7cqHkp5JyzXQz9TZvXIHEAqm/eZzhU6xNQYdOnFWkZxySRTgm
 1/kaSjMw9aSZrByN0NvTgO44U0QdUm2p33uVbdCws6xdjkG8Qt9vFDMnKSImQjZ9idcHvJfd3eJ
 DHYIoI4ZcMoMy6BOOAG7C4cabFDV/6M6R7rde2T5Qv17Sz6S323z98s7BHqIauvOst+ctdcEy5p
 blgL3P5zq/E0XlgIpUzXCApQzQ/PWoDHmcxVNQjTpw746MfouG0uo9pPcI9qJD1lEPkv+qvBeoq
 iUeTPBZQPCxgLQBf+YAex3/SDcZV83t0gtAyYS/7wpGJHti23Gz+9oyLEdbVXWEb5MRXxERkeAv
 Qx0wjtoSSSHZKu1sDgw==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1254d1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXyA0tSmw07v2E
 P22xEp055gjY+WJ0hdKw/WwYp8RIK3EzC53z018uUKDR1yMO6zQQue/GzFG6/ty7RfLUitTNV6s
 UonPx0/g5ZvTb/Ol9wOUhLrMA7Fvrz4=
X-Proofpoint-GUID: 1CBYeJoQ9E206i0gr1SS8XJw-hSWWi97
X-Proofpoint-ORIG-GUID: 1CBYeJoQ9E206i0gr1SS8XJw-hSWWi97
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008. The device is
generally designed to serve the exact same function - power camera
sensors and the associated supporting hardware.

PM8010 supports both I2C and SPMI communications. The latter case is
already handled, since it reuses the same peripherals as other PMICs.
The I2C front-end is more less the same to the one of PM8008.

Plumb in the necessary changes to support it.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 76 ++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 72 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index 8cdf4fa5423a..e127b6fce849 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -34,6 +34,11 @@ enum {
 	PM8008_NUM_PERIPHS,
 };
 
+enum pm8008_chip_type {
+	TYPE_PM8008 = 1,
+	TYPE_PM8010,
+};
+
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
 
@@ -47,6 +52,9 @@ enum {
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
 
+#define PM8010_IRQ_MISC_MBG_FAULT	0
+#define PM8010_IRQ_MISC_LDO_OCP		4
+
 enum {
 	SET_TYPE_INDEX,
 	POLARITY_HI_INDEX,
@@ -78,6 +86,12 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
+static const struct regmap_irq pm8010_irqs[] = {
+	_IRQ(PM8010_IRQ_MISC_MBG_FAULT, PM8008_MISC, BIT(0), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8010_IRQ_MISC_LDO_OCP, PM8008_MISC, BIT(4), IRQ_TYPE_EDGE_RISING),
+	_IRQ(PM8008_IRQ_TEMP_ALARM, PM8008_TEMP_ALARM, BIT(0), IRQ_TYPE_SENSE_MASK),
+};
+
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
@@ -146,6 +160,25 @@ static const struct regmap_irq_chip pm8008_irq_chip = {
 	.get_irq_reg		= pm8008_get_irq_reg,
 };
 
+static const struct regmap_irq_chip pm8010_irq_chip = {
+	.name			= "pm8010",
+	.main_status		= I2C_INTR_STATUS_BASE,
+	.num_main_regs		= 1,
+	.irqs			= pm8010_irqs,
+	.num_irqs		= ARRAY_SIZE(pm8010_irqs),
+	.num_regs		= PM8008_NUM_PERIPHS,
+	.status_base		= INT_LATCHED_STS_OFFSET,
+	.mask_base		= INT_EN_CLR_OFFSET,
+	.unmask_base		= INT_EN_SET_OFFSET,
+	.mask_unmask_non_inverted = true,
+	.ack_base		= INT_LATCHED_CLR_OFFSET,
+	.config_base		= pm8008_config_regs,
+	.num_config_bases	= ARRAY_SIZE(pm8008_config_regs),
+	.num_config_regs	= PM8008_NUM_PERIPHS,
+	.set_type_config	= pm8008_set_type_config,
+	.get_irq_reg		= pm8008_get_irq_reg,
+};
+
 static const struct regmap_config qcom_mfd_regmap_cfg = {
 	.name		= "primary",
 	.reg_bits	= 16,
@@ -170,6 +203,11 @@ static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8010_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -180,14 +218,43 @@ static void devm_irq_domain_fwnode_release(void *data)
 static int pm8008_probe(struct i2c_client *client)
 {
 	struct regmap_irq_chip_data *irq_data;
+	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
+	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
 	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
+	unsigned long pmic_type;
+	const void *match_data;
+	int num_mfd_cells;
 	char *name;
 	int ret;
 
+	match_data = of_device_get_match_data(dev);
+	if (!match_data) {
+		dev_err(dev, "Failed to get driver match data\n");
+		return -EINVAL;
+	}
+
+	pmic_type = (unsigned long)match_data;
+
+	switch (pmic_type) {
+	case TYPE_PM8008:
+		irq_chip_desc = &pm8008_irq_chip;
+		mfd_cells = pm8008_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8008_cells);
+		break;
+	case TYPE_PM8010:
+		irq_chip_desc = &pm8010_irq_chip;
+		mfd_cells = pm8010_cells;
+		num_mfd_cells = ARRAY_SIZE(pm8010_cells);
+		break;
+	default:
+		dev_err(dev, "Unknown device type: %lu\n", pmic_type);
+		return -EINVAL;
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -233,19 +300,20 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 
 	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, &pm8008_irq_chip, &irq_data);
+				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
 	if (ret) {
 		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
 		return ret;
 	}
 
-	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
-				ARRAY_SIZE(pm8008_cells), NULL, 0,
+	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,
+				num_mfd_cells, NULL, 0,
 				regmap_irq_get_domain(irq_data));
 }
 
 static const struct of_device_id pm8008_match[] = {
-	{ .compatible = "qcom,pm8008" },
+	{ .compatible = "qcom,pm8008", .data = (void *)TYPE_PM8008 },
+	{ .compatible = "qcom,pm8010-i2c", .data = (void *)TYPE_PM8010 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pm8008_match);

-- 
2.43.0

