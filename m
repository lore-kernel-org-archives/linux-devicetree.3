Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680973;
	b=BLmpsDTB3ZWu/ay8iZbSqLQM4BZG2bwO6IXba9I6NBPVFgsniycESeZqs4qwa+FAEbxF
	 rCLGKMdS4F8j+7FYq7aS/N1xQ5K+wx5GA2FXYP5HakSZrDJqfKzkjTvpRCTfVfs5s2rOe
	 DqdaNWcssKDiJtVg/Mv0u6v0QOuXFAhjh+DphX/wFE2XrsLDwwWJqJ9cUCklBn8TdOZ4N
	 3bxp7O/1vVzxrpvdWqBurBue4A9EaISyZQeyvwseK05kkl7UEE3AoePm4yzlyHesZWz/Y
	 O9+/ST54PHgdpLuG0G0vAjH+6+CwtlSQCxbmF0d5F43cqMf1zlZAq7z6YCUidFPB3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
	b=AznqHIttEUX3gKTQ/++iNSMmKktP/3B0OS5hic5/mRgr2E8DT8kjPfCqsFb7b+qMYgBE
	 kUEkyfGVMLS8iHjuj9JrqJSgjTWvyDqsz74wwdd8XXmyOlH0Wy97etuoAAbElOPHrM3+I
	 u2xn01g2DNn79E5d+vN6MSrlRqWTwRy70oTLG6LIZxOdKLvexpRjh0XYBHEbi145n0wNG
	 UtdT9rMH8dfLXErA30xbdUXjpOK/RUj0ShUEoFb/dN5l2XUjZN6d2CIfre5I5+Npdb1g1
	 g9b7uojOy6UiK8RaxVsZEz8JSTrtrLT94Xat7hbl1D4xjUH+9AUj4dYFk9Gt/gqZtZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RcMozB0M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TqoDTP3i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2C6606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2C6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RcMozB0M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TqoDTP3i
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u78V3004811
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=; b=RcMozB0MaN3THL1K
	pC3UZniVj21v+ZPrQG/dQrmPbxh3RcySQD+3sSZ/3X71WOuQKoNIIDBT5VATXiqp
	5qVajh0LA//57hKJM2wWbRX5BMHe3iCL6YlQe43h5Eu39ZIgg2BGPhcKShqNIIC4
	fA/eroAr0eStjEAVA4AD16yG1WxjAJOavP/nK3M0fM/CG6pG1lGPjn4vioX07AFA
	ZZsQtucskbc7RlwlsqGJp8hzOhRIPzaA6SuOXvM5UT4Zo4x8kQNkJJwLH9yuq7I/
	9hxdmxPQbkkDbCa0cHzNRoyrlO+rjH9yiUMHQCqo6I6Hz+6YfoJUxKMfXw7v2Lls
	HvumHA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm4n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:49:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so64295485a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680971; x=1798285771; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
        b=TqoDTP3iwWpuO3HN/mSkxAG3Y7HSBSSU90lBoYG3LtZQGfsbQ4Ll+e0lm7V4Ir7WKJ
         MqQdUEMvqNlaoJXEfrfPWSOuvbBCfdBUS//Vd1vqlKFXYg+ng8cY0ROFy2ycbjC0YKMR
         P9FSODSn/tuNOV7SOdoyE1sfpTJq4wEw1etmk3K+3OHUY25olVIpPbXoyDPBImAs1W8/
         RWGVHP6rnzdtUTnEhLXmXe/zWefpDW5o6T3hzghK4qym3zG2ZXGJTqiEXlaWqSuD7UqN
         nkl+j9HeUh2QCgdB6RYVV58FIlUECwsIZ9+JUFouBCSebcCZdB4WzUh+44wqbeOPjKjO
         dLog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680971; x=1798285771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
        b=XxR1z6WKXzBkTlWuunQWe6UYc7KhkPxUyaimKxxL+BFtSUZH0xIZK7O6ITMOBUpL8i
         5M6L2bvYzYWxtF0oIGOGzjjaRHth2CvfUNDAfQbKt1Zevzm0/Vgn32hsfb0Rv0mRp3H4
         DlVo1TUUSPE+wvud7CeHclypW062oEGFgYTtHUVgcqLAJgNtEsbD3xzN6zQcUQSfRfpP
         Dk8to3lgfJ3xBOhDB8aOLIR0zM5w0MJVgrE71fdEsicE5cIDCcawot6YnjD8qIWetod5
         oxwCFR6kGKkFzTuHNlJOxvVwPn11M7lkG9rfZSvM13x6TFBhQINIPATkqFbUaoqjW47k
         Z49g==
X-Forwarded-Encrypted: i=1; AL+hErEBzR3VNM1SfbR2bLX4/VYYTNkb0trLNCCwGFD0+t/Je3sjeplF3Ov+dABwe2Ghq4HrO4YCoZyUznb1@vger.kernel.org
X-Gm-Message-State: AB4q+uFYi+XiHa641Qr5mr3LvJGFaVnu50zRVJWA0L0EIkGKafJ1lkkD
	bypWkb+NrsTk9UoSwqauEZhu74q7HBeKmtK6AiD57Cv5N0jGd9l1ISgFeNDdpyn04fbDvLJA2on
	AtkUAt3GEWTDOgpjXsIYPItt+B5wpE7ch/U4owyQMzvSLkcCuBqLdpV6umF9u5hqR
X-Gm-Gg: AZFdTZc2x1lxTd1wnB3CWQP2y595qkIVKV38iATdElt3e12aInIib4Z8yosFO3P5k2q
	3wMuDaBObPGzY86hUS7x24mrlFPsCPZAipRJZBVOiQG/0cd5q2KUaX12J67LmgdlK4KCDZMb64d
	mQuzY2RVP/2rJLOzNAl55p8USEl6NZxQcJPX5wYuyOTwWQ/Pm+66Q9FE4j3BE+vfq+NRLXixjqE
	Y0iexKvCu9RRbzpGajcHeS5tjPVZLyAH04OC4IWv0BZovvD9qJd0aKJmlyIxHJmYJ0SF7fo/6RH
	BG4S/6ycls7MpCHieLTaHrUcYO1Atoj6j8PvR61jXMmvencqQ/tqLc9qN3bnrBQcJWyRCdfqX8j
	ij55AUvy5ldQrct4QwaF/sq1htrOlG5zFPSu/F+Ad3OHBoLMatSAmyiPD6v5ODsa9NtZ03VYcyv
	5vJkJbXCNu7GP1AEsj2eysNzqTaW1uL7oYm1gLtC40qivcl3kaDiOtYMD/ccivneU8QzxqaVSm
X-Received: by 2002:a05:620a:28cf:b0:94c:a6a7:6724 with SMTP id af79cd13be357-9520b8094a5mr174535185a.47.1797680971342;
        Sat, 19 Dec 2026 03:49:31 -0800 (PST)
X-Received: by 2002:a05:620a:28cf:b0:94c:a6a7:6724 with SMTP id af79cd13be357-9520b8094a5mr174532285a.47.1797680970899;
        Sat, 19 Dec 2026 03:49:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:58 +0200
Subject: [PATCH v2 11/18] iommu/qcom: restore context bank state after
 power collapse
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-11-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2612;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uDGmPPB+EKpLrDlFPuS7XHmtsDfIw8zp+LtnTngRMkg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8sdwmQnBnd8VXkXSxVbwBf3fr6HAYWYMM/r
 l+JgZksJqCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLAAKCRCLPIo+Aiko
 1XgpB/0Qv8+g79J/rUNhbhYT9lQFYFa6d07Hato4QWjq76ftLTZAy3xD1XHYun2MOihtvZPgfE/
 IWLZ7adWZP5HbOnpNZjQBe093r17dRpv4pdk3YOKH8sI++WhK34Cb+XX1mkNmu1THoSt+gOYMT4
 SQHgvV4neP2ZfcsWYy4Si3ah4wrFb9lA32A3bq6F5ls2vNrOjw4EYbhT4drFFM/jAYXbZErRRE8
 hv/6copOo4zvAqJ6NhY/KHE4VcdiE+4S9iOxDQmMfZp/Ls8GhIryl9Gi768j2dggS7kEt5U65XC
 js30e+nLX6JaLCqYCyW/KaXsgFDfdyiTGmK4DfnMhrYRVqWI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2KezusgQuRyy
 xtlAftoTfvSKoooKNzQc8pEqcvq/hQviFhmh8vnXDwrU8eIk+n/JTW/TUMOKJsWAbDxtO9sOG6Z
 +eY8szOkJrTniVgbfB9MQM1dxEe06Xk=
X-Proofpoint-GUID: XnvJXP7NU_zauLGKxL3fRG4V6IygbrhI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxaUUAqfEh2H+
 FwWb81PZYhDkTPo1gBXNlCMYbqQkE5S9BkM3wGBUu8f8OJL+vaMf647dDLsGDoIqQfxRz1bwhC0
 YOu2PGoMIcsBT671vzfu/bAm3tYjKZ2V8qnrLFob8BbywNhL1l8kVfEosKdza7b00jkAljHv+l4
 I/CW+Jrbl+Bx8vK70u8Xz/vC+HQH7hdZ8N8D4IEUiPa1wixw6gD5rYi2f1CnpCeI0WtO/XJUf/s
 nJKIhjnFNc9MdLor0bTtGibJS5aMFLchS2Er9ZcKrLqv95h/Cd8vZIfmc4BaRA3IzswbWy3cZt0
 x5/b1rUDMbINq+Hc22omVKXfcNs7TAVNJIszkumPus8d49p4GkKgm1Z2vXJ37BvD/2o7z5WTkJh
 jbzPjzgPjuHzXAz7IbS5l5GBSojBqgyBqI5a6ZiMZr3r1Qzj+KegFJrNJKKeVeZIY8ArppBnN14
 r2HrOWQkh88ui3Jewnw==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f4c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=DguvtcLGRnFhd48z200A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: XnvJXP7NU_zauLGKxL3fRG4V6IygbrhI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974 QSMMU instances sit in MMSS GDSCs: whenever the power
domain collapses, the SMMU loses the global and context bank state the
driver programmed, and the next master transaction faults or bypasses
translation.

Cache the computed context bank register values at attach time and
replay the context bank programming on runtime resume, for instances
that opt in through the new ctx_restore configuration flag.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 61e2695c96a1..2e4c48028c74 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -49,6 +49,8 @@ struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
 	/* the walker faults on the AF bit despite it being set */
 	bool				 no_afe;
+	/* context banks lose their state over GDSC power collapse */
+	bool				 ctx_restore;
 };
 
 struct qcom_iommu_dev {
@@ -76,7 +78,7 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
-	/* programmed context bank state */
+	/* CB state replayed after power collapse on OS-managed instances */
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
@@ -994,6 +996,7 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_iommu_resume(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
+	unsigned int i;
 	int ret;
 
 	ret = clk_bulk_prepare_enable(CLK_NUM, qcom_iommu->clks);
@@ -1002,11 +1005,23 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 
 	if (dev->pm_domain) {
 		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, 0);
-		if (ret)
+		if (ret) {
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
+			return ret;
+		}
 	}
 
-	return ret;
+	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
+		/* Restore context banks lost over power collapse */
+		for (i = 0; i <= qcom_iommu->max_asid; i++) {
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[i];
+
+			if (ctx && ctx->domain && !ctx->secured_ctx)
+				qcom_iommu_program_ctx(qcom_iommu, ctx);
+		}
+	}
+
+	return 0;
 }
 
 static int __maybe_unused qcom_iommu_suspend(struct device *dev)

-- 
2.47.3

