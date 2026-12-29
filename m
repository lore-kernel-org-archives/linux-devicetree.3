Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566286;
	b=V9p1mCcYflLUleHfBAnctaYCkV3s2H2a4VaJxZxYn5QVzV1XsGX4Xjd8IUCH/+4y13Bk
	 W08NaQSqY9ELCjZduFCaMRW7Ce0TbpOIDn+gBxvtPKyt9ICmbY6ReY3UyM6GioJI9v2yd
	 p0tEeXBdc85AZ3tnlZY6o3jDOAzvHPpJuPMfRcutrqrHoia8BdL4keNq2ItGYtS7w+ftN
	 Y1/gOeQ975fOaFyDIPL7mG/h6o7b+Y+hibZ3HLiIo+0KH9089IelMUym0dWbxgBV6m/A0
	 bv1cNnjXTI2nc0Yt1C9gUrIPe6KxbsmmdzPgDQ1Rt/Ud8NOfIWMJsi5uzYnGnq+qt0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
	b=uXH91ohapvddDUNoMkfRDwJ0sRLa8ytIISoSNjahXGkX2lK3qd3PEzVE1fWmrgxvBGN8
	 PhtcR4n3dlt+1X9UBgjmYT9ThoBziHwzhypdAkxF7I/jM+CqsHyOM/IimWFqK+HrcxDvd
	 3mIyDCI5KyrpaKc213vMhK4U78NUr78j0IeIiPfBxzJT1XT2K/vawkIxAKNY/cEh3CiX+
	 urezmjnK8WvGcuYmU0efz0RfBDw9Jo9I91xWltdnc/HIh+z4vfBVsrSA2vdHxFP2bfXfQ
	 mKFMqHXyEPJKj7b7igVWZdr3fkMmd97+EyswYAm+KpntC8LuX8US1c9CKftWmlS5qwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316D4606A69D
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316D4606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBFth409599
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=; b=UuEaq1T1FSJIGmZd
	UgOVPDpcIJcKAPZHYUzyvqC5gZ8t0j2rtBLOoHuWy6hGkyNk7iIGMEDJV98w9JUb
	kqkCK/r6fVI2EWeDfiDY217oUB242YkOLMkjYZUzoJxt8TbXHx7w9WTOs1wLzO6y
	Ye/VczPuGvzx6ZmrUJdYJdXWSAh28tn4DqDiY048EhcMN6cS/7FZUFa2ahoBaHvy
	gjPlMK9pwWtUapAd85S1dvDC2o8rgDjJCseRHmf2B8ngQRapYI0mG4fojORYT3Xp
	4tFQTZ+rMliEfAXvCB5BfzBb6TT9JtCi9rcNtVL4ORyskHGiKoeuHUbF/iVZ5xSR
	65ob/Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89gfme-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94c91069873so1190034885a.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566283; x=1799171083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=JUGS1rMHEsg4OMlOTc6WoidacXi4vo6Fd2EG3I9oabpB8sU9jnwg9QiKUnwb7YHuhZ
         qzHwndbr+Zqyl+fACbj20P0R1nXKLm/HC+7Ug8kAgS/a6sdBZ3XSBgTjgliWl7IRYbWr
         x5lOgZk6qNDAXPfhWCp0CpxCxr04rtCF9g9ZbLZaqq7mdzAM6ipC1cNj6e5JrOma8VA/
         H+TNIGkoJ7qLIGXIyq390fnZCYHKapMDwYLFpYSk9tBgR8PMmcjnEtPvlfxTVP8qN/Gk
         M0NFoPKXin3maoef7CkKVKqAGz0Bj0edXa1wafrws9kKoZ+QxvBuR8rpg/BFB07QPsBT
         6dOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566283; x=1799171083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=Hjb/I7A9V2Bgif58KBkpKmKMyoF0SKMwTh73gS/Nb/PEcna7dRah6hoiNaEJSRs//j
         xU07kPFc5IUqVcsGCLa8CJwfG2lHd/9H0is06c2gnyj1Hov/KpNefkP8jVy5xGm0Oytk
         fDJ/sDbje9eIO7Kfx2QAdBJfm6NpR4/ONem/menpLwt7gv/VkYe3GyvyHJM8uaSPm3FO
         prnNAcmNtVX5RfvilbXhgmSelw30Kp6f39zGy65r6yTA6uXu8dM3d4zmGMLIHqHddnHn
         CkHp/TbTELu9Hdi4Eh7HoLgu/cgiMM3TcQmLGDNbbuyBgqBv0mWsXDtAH8gHNw71XFVp
         usOg==
X-Forwarded-Encrypted: i=1; AL+hErFmsiLmNbLl5FzLOSZLMx0RaWd6+gHpHXOID72w7yMBX/br6ItswKwCbQ4R44lMHWRPsRwtt1Xl5az2@vger.kernel.org
X-Gm-Message-State: AB4q+uGdTTQXC/2ff1ne70Wl0eu1y0PjOI7M7ATjCHZO4vK49RK/fKYg
	oD86HzPEmA55tiyWsVOBC6yIFPI8qguaS1Yo1v11zbAoIA9NkcaJ+100cNvteJTA0ep3RMtkrnu
	+5VKQuO8+fCo7qi30pWJr3gT7Np84B29eMarIV6OD9JuGZF2pXwl2BWeZYMMUPnk/
X-Gm-Gg: AZFdTZdvl6w+fvKoGdJ1B0OOpdTC7K8x3D/e0JBIYfEuwmhrLep9sTRP85RP7XbDcDw
	jqrAvwoxiQAw4oUpiijEfJVy7ncT9uBHd2J5PM1HoosrytURi79nYf0tI6Kv2XvIFJjKX9UE1ja
	MfBrXBSkHHjT3hkhlMcg9jZEEyu7nqZpnaJ8mus1XXd37nQPsG6+OvixLpg5mYHTT/iA1eczKBK
	xHIUrxBW/EJfqJt3j+FkDo+bPvr26m9XFTDYdJ4rj3ZFbzKJKLNPN5JA4JWnnE0JfG+h1pxCyLa
	N6hzPhgG5wMK2cMNuwxOSmcc376AL6LQ26iZJkB7kQIKvvRDKH8pWctBH23ezxKV1w5Z/YXEnz1
	QE6+on8oqQjtveVKk9tFDjJZQef+N6hCOhvoR8HDnxqGA+tiKs8IrzdbFRprqYTS2164YzQuQ3Y
	C4NXjHbLVnHgg+LgHPoWdIsltSRr27xqnv3KNzlolUi69T5/iw8hEVqbdlqV30XxXyelzZFMC3
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732484285a.53.1798566283356;
        Tue, 29 Dec 2026 09:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732478885a.53.1798566282766;
        Tue, 29 Dec 2026 09:44:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:19 +0200
Subject: [PATCH v3 3/6] interconnect: qcom: icc-rpm: Allow negative QoS
 offset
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
Message-Id: <20261229-msm8998-icc-v3-3-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1569;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RxYIAk8I5KcplH/OGbe77asZ0ABDuSRg+VfMXk4SEX0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F9dJsA7vtpUQierU8zD0ZPyVPsO88LmQtj/
 qhqcMVGKzOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfQAKCRCLPIo+Aiko
 1QPoCACWc3m/kwLFHR0cdg7EXG+dZIXvyqsAI4esHHsHTPfkMkPP9IRGYqI5CvJkHZmpLfKY4Pj
 /dz82gyNIyxzzEfrgvGU2rFD7YOC2v/S3PzdFp/ufcAkwAbZwJLR0ElldF1GCPWWvlfSslLXnBC
 mWEpcWA6+YjJWv1oNk+DnNhvmB9PquPyaBZrXvuyuPajh7mmdRrbn+d6zZ5lh08sfct/5ZEWnmx
 tO1HPfUA82d5WY4v/ELYad+FeuqlCcj9A6w4Ik/taGWaR8ZrMK6vPzakrr7Y+hbJu0Jx9j4cvCs
 VIwNmJ8+gSVjZ/oWN3eWYYAFvqc841JR3NlkvDiU9WxdiKQn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXxudZGbfhXRcI
 3FQas+crYhOkp/sbcLO7KwXq0nDY71bLNhaBPqgheR0Gp05vddtBJqvlni4jV/VvLXGtFM1xVKf
 5boqzVKkd9ttStCSVnATKxhQPe0qPwIVD0hYz8OD+IA92XNn2pfqw88lEi7+G5QOS74CGIvCVie
 JkUDOQ6WeuZGHC6gLkPlJ0+ePRi7cT538vtz43vTKTfFmhTC5xGtPdO2Z+jKFTjQkMOgplZxxHO
 4PO7vAiwJ60BzuLeBcV7kf1QJ/ml6EHdqJfGoy2WEiiX7qi5j34U31Of2oRCs6ERSq6/Pjlq9Q+
 vSXanP1yp7RPfP+vv6ab/Msi4nDpQHf9P/cPA2uDOggSlwpDLHwcVOeKiRM/38fBl6/uirq0BY4
 aIvJa+aCv/4JRHHgo+SchNT8HnlUZM0xCjM3l/DR8nF9Ld5H1gQa1316I8JzhpSsqUAC/Tglt7e
 YjcERe3vXucRVuQY1Dg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfXxb6mH/EULfft
 HEmpQORZFsvz5K0bf5iMIl7WxQ2lDqE/MWeUmYunmrIbRaRUMemI1zWJa9I4/9/a5Myj1Wf3pgH
 h9JmG/V2OW62mUga4+3Zp2reBRS0CP4=
X-Proofpoint-GUID: YDcSP_OUplndrbWoAki19dSTbaedEJ-Z
X-Proofpoint-ORIG-GUID: YDcSP_OUplndrbWoAki19dSTbaedEJ-Z
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b33f18c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=elLCU9-XzFY9okJIdEAA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290070

From: Konrad Dybcio <konrad.dybcio@linaro.org>

In some very unfortunate cases, the correct offset of the QoS
registers will be.. negative. One such case is MSM8998, where the DDR
BWMON occupies what-would-be-the-BIMC-base which we usually
take into account with the register calculation, making the actual
BIMC node start at what-would-be-the-BIMC-base+0x300.

In order to keep the calculation code sane, the simplest - however
ugly it may be - solution is to allow the offset to be negative.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: make the descriptor field signed too]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.h b/drivers/interconnect/qcom/icc-rpm.h
index d2c5f45eeedf..1c6b77923dd3 100644
--- a/drivers/interconnect/qcom/icc-rpm.h
+++ b/drivers/interconnect/qcom/icc-rpm.h
@@ -57,7 +57,7 @@ struct qcom_icc_provider {
 	struct icc_provider provider;
 	enum qcom_icc_type type;
 	struct regmap *regmap;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	u32 bus_clk_rate[QCOM_SMD_RPM_STATE_NUM];
@@ -136,7 +136,7 @@ struct qcom_icc_desc {
 	bool keep_alive;
 	enum qcom_icc_type type;
 	const struct regmap_config *regmap_cfg;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	int (*get_bw)(struct icc_node *node, u32 *avg, u32 *peak);

-- 
2.47.3

