Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548126;
	b=hEvxvqbR7x4M3wPjfA/MyI+I9jucZ9eY022d6789P+gu7ER9Kl+rrKlBQFiWwJSKEdOa
	 m9GFPMYP1hplMKnnuDC5pLvEpHGPf+mewHlvGPASOJr9n9On2SDro2AT6hStX+8duQNdY
	 PrOZAyAAxIVFtGNL5Tre/8iXKAUWzfETWok/OPjWptosj21QaKu7k3ojM/6a0x7UT86cR
	 ikOQAypAzXRDb4573VbaVzEFhhcjP7T+JbKCQSh5Oz2KQ8m8TKfQyUq4PTjw3sIOM7VYs
	 n7SKbTuFNWgQvPHGzXJPGBqK0eI4qIaJsmx8UenJlZX3R83rnY07sbS9nAnDVfS4nKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
	b=Gstc4SET5Ul3Tg2jK948Owc/A7afLbE4n08kH20/y6ufhQSa3KCNG4idwfMmjJXp6ub5
	 1z+gMx7QonvSORW1dIdmcTgDiZlpb8kzpUfiNTXik2i4yMY4gFhrDuGoV2n8QLhqt1306
	 fO2jt9ukMk/Z5ARJ0mYATzPSVLOqFghjbhnGRPoAmsR9GRB2F/NfGd5y7Z6/eC9nJg0bA
	 hX8NPbZ9lEl4msaCD07T9tn1mNLY9QRIo749BaJwJHhNWyqPB7nhpj4nyfKifyERxcNDq
	 rIYUVvljzWgUa1Le2VRhIlgSPdsUPWgVd12CQBpu0fYzAXE7W74lWI+BqO8n4aKFhvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huGAv7uo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBoSaIjz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AF6606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14AF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huGAv7uo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBoSaIjz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkTik1549882
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=; b=huGAv7uoNq2LlcSy
	1pe1fu7XeDkGc20zNfCVgnBX2Wu9iq5iuHQLkfMcccgqIS4f/ctQAdxcmVTZHHBm
	vOs/kVbA1H3r2F9M9wFx/1eAoKnjRqw/6Z4k7Yo4G21UxJyIcVwC3RwLsV7c5jmf
	fyzB5+c8dDrR95tidnn8kW3dc6zDCn0bGpHSCx5aWBsTSEEMzfRDOS9BP8sf65Fj
	NhAj7nSxi1cily57d+wiPd17eCvemLfK9kAN+PNluhF17ssDITQ78WufF16Ojyw7
	WvkeXgez/KAJC8v/g3yeP2D4vuyyPbKZaMh+Wc2hSJNEMzAYz0Zegoi4H9tqWUmZ
	pQgYEg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttk5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:42:04 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so4138584a91.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:42:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548124; x=1799152924; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=jBoSaIjzHRia1QnBRUglmIPNP+M2y7Bc6zaVBFoMQvJcDlPrfaywrCJie4LifXnnfy
         KzYBaR1j7w78dynpGUWHasIEqJlKy+fZRpU0mIO2qHdgRhgBaPwxTWqUc6CZVZa3LaD+
         bM44rZQAQGETk/DkCt0sTtxAYNJFf0CiSs6VB3QUrMfrIC78yiCNFBhhlen4NPlArFI3
         zMQzOPYY8m8qc/0LJQIY1WLNXNwpcCaiXnWI6Bup9is42kqwMj0s1FBFKmS4xS1r4Phg
         GxbC5vTLJhIvIr8LTFzQlmKvIMXAo1mIoaHxXaekGu7uJzFtVO0WE99YL0g3AF3Pupqe
         P0Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548124; x=1799152924;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HiH09qlzo6fHSBsAkGvlfpwQ4u0USWe21WOHdLbalPc=;
        b=LvevxuGzZBPcxDiCvK6A06g60rna7bCACUISzU3tqAtWNT7Hm8/M/qkN/2T+vWRAOR
         60XRtfKUH2KedXT0nxkYEkSJ7jVzM5Hg2ZS+jHROrc8WGjtaVsX0tYeuAkUNz8RZKZuJ
         SlYrMq3e0FQW69EPfPmUv2tYk8GKA5+SDDNDKqv6MWC0Ff5VguX7rt2OR8Rta+yFa5Im
         nY9Xit1swKmdPA73UEfaCIU6hWxBl0QRD250T/B6Eo6zxGdGHkfNOPmbGyHbO5n0lDXu
         Yvv0fGKlsT6wKUVf7ny19757h/676Qf0PZqGbe9uLVB6DeuFASyK55SHkqCwU3NWJiHw
         xxyg==
X-Forwarded-Encrypted: i=1; AL+hErGMtN+daGaWo/WZr2rdH7f+VzdKJVcvpMx3KtBQdcAjv2WWtlRexjgfs6vPo3Wch3QY3bTFKxruRHMe@vger.kernel.org
X-Gm-Message-State: AB4q+uH6fkM1ti8lktiD3j/XHFiS0wmJIuyri7xKRgRsgJZ6QJOxpQAd
	W9cdDUvll4DNeQWtlnfMSJGn0B6h3gJTnGE8w+ZUblZPQZMcpvOTmRPenrlXQwmtQzVKwu5u/zt
	5jv3r+2EU1238Ej+vEdJUlhNPJO1IbrFnK5eYwmPecm+cPFM2ZqvNfaBUd6nITXtH837Twh5u
X-Gm-Gg: AZFdTZczitcaMmOT21cYsQCk/ggzZhuBq8eXWH7i4mWxqBPj7YEv7JFZzKuQmeOPw9H
	sJIR/s+MxaosadOSge7j2kT7QIXaTE4y8volqw0AGDRTg011KGmGC7QQa846tu7P4kn6XARJCwx
	tF+ztdX9/FebdG2Kvy26x4T+tvuMQGYfZ9cvEZ9a89BvgHZn4robESIb5wyWoYh8TnuIZFDBCgu
	zpNu2juxWpvkgRs0eCpxd2L2+8H0/oHUjO6zf0vlvnIa0LXGyjx36VL1hUMFV8XAI1tHM7CYfN2
	c9M/DxMgjfjGqyQk/R8FBpvp5Z9/kWq+mkHw6F0iDyaUS+6ShK/40T0dUda9httCCjRiZ5XIZqG
	OY4fukxzciugS9MSpX2qVXH9uqg7h10MnqQTCEsCFsBsh5CBziG7YvrZfsE14dhFgk6GwS+Wu5U
	CwjjLbbvj3LBVtKg==
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr14488897a91.30.1798548123971;
        Tue, 29 Dec 2026 04:42:03 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b9:bf02:3369 with SMTP id 98e67ed59e1d1-3bbbb46f5f6mr14488873a91.30.1798548123287;
        Tue, 29 Dec 2026 04:42:03 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:02 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:29 +0530
Subject: [PATCH v10 5/8] mfd: qcom-pm8008: Add PM8010 support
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
Message-Id: <20261229-pm8010_i2c_support-v10-5-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=5668;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=nOE4aCPr7gQB/iuHFBCtkc3oW/aS2IyE2Nz9iE7r0Dk=;
 b=es2L2vK5qhAJT/USQEVvuUrPyIKUfOceLMQ4CmAMy0k3M37nO+nK7FLYquZ4u5QAlFN1Itg8J
 8+qIlOvJlxCBstcyY6en0VzdWgx8fWB26+21Xz7gcXchOOajrAzsCUS
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX8KyHSpAXEkEh
 wphkZhdo55IYjmqU3nYVc34V3aOChnFfr72CqQh3awzgF4AMbR9idQYbBfsP5tLkGxXNrdnzSjy
 mT0i/tMraNTJQ1yTJiUfWpXJD5QAZtw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXy76QKyBc7xS2
 BpU8M3BOQdZlAKw6Pi2mon0uGSt1s0kgzHYDzBl9n77s5FEHy43J/WPtgfcn8xYLKarjEvbIpwB
 Fr7TDg04WS0Jd+FlhZHBmu+riZvcln6XA34OWGjEtdmW5x0+C3KhZP0qUgW+zeYzumwi2ZzDVD9
 Y+ZrCW9WZVyhMo859d+L5xSUQW5b61EpAcf3XWuhkPieIwLgrY2O1icH1y+R82VGVDSlvTNBvoI
 C0XyscLutbDe5rNPk03kJKsrC8W7JCdNJt29K8kw6KbYcSnLm7CKe2PLzYC69szFBlpWTcJY7fm
 e8i1jpYs33DIVoiNy1F0IoJkWAGNUS/FvlA5RMO5tUSK6p/qz3xcnRYvmeWRctScQQMNYJjsAve
 iZeUStHlwDbBp4rV59zup+fQvFqnX64Yb9J852SCF8Y6GNiuONN4VhJg8Dm4006rBPos5fSusE0
 wS73T6T/TZQb9lZ38aA==
X-Proofpoint-ORIG-GUID: Am2hjYq2T1Xcc27KwVPZ1hI0bm-2NpIc
X-Proofpoint-GUID: Am2hjYq2T1Xcc27KwVPZ1hI0bm-2NpIc
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33aa9d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LamtlsxKl8ZIB2y8LWQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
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

