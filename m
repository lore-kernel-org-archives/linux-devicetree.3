Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501876;
	b=kbCWKRC1evaa7RpPiRgNLgr02TIXvCn2IJN0oDL2UiieYHCoNBnvkp3qBrrCzTaPCKDu
	 jQICeb5n7/JQEbBksAmwyvbZ+6YaYDbldJmwYTDNCPNPmm4lv218QpS6uHx7kb6a0BOS6
	 KjNZPf6LLU5NieZ4wBS4EQ2dd0DywyDCPS15zcDuOBlnynGQ7K7damywZ/G2at5xVTKGf
	 w1SgJKwBqQPLiQt3lXL5RmSjFMDfHE/5Ex/cv1kAH7fdrb20EPzeSH+lB2uPBqa1R6fns
	 RX+7aOxNyl5sObZh9AL1GYlSDrh9kOWuE1ubLDMVLGy3vo5AxJ0pxuXm3h+jhZfhyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501876;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
	b=FSrvsyOOCCjfrxFPrQF664QXQMy2A5GVz8vcbMEU/VPucBCxLPPsbsoO1qDAlTbfdRYf
	 lz/9jksE5aVzOs+5AvYLroDa7k6vE9bL/4awL2j1rNbnQVYI1Pyn540RF66s9bDajplTS
	 gJvnL13MJCZIkYo1NljfUxbFEHPJpA+TjZ1E3aGeza2nEWyOjvaTFlzARdUm38jTz4PKt
	 10x/HMDkxjYlZ0Fl7vxCKn+Xl2QRKzrqq+GnP9m+z/O1k0JunOrjQooP3SKgn35LYxsrJ
	 r6C1+2oiG1jE0eKnxWlOMIRmV6lDOj4EIoHNZQpsETKojfTsb9vtFPnEmWp90MPVfug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T9/YO5Hj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cln863Sd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BC9606A338
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BC9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9/YO5Hj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cln863Sd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iRAG3859807
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=; b=T9/YO5HjqZcCL68H
	tjywCdvYXe0MJU7zNgpbomoeS6iNzxe7Frq5GHQSscDET0XyKXDFbbrR//1bUXgZ
	fX3aoWogU9bRIRDjhk15McGHXo6FiCckin9lg+aAYRBAGu2Zk+BZPQ6TpVahhUjA
	7z0R2ifE/zDuNki/dLHh/RkTDotd8iEVG6VYD34jXRcPnvUI8456JRSHwmYAvJqY
	BCdzPh58lsqfx3xQP3wdWKJybcemmiQOLQLTFR43Gaqy4GZj0WirdSum0M5wEOUF
	tkOSUjKD1VGAdaXhuCoGbWkp16qQg8iClvGaKNilDhgFMsAE6gYRQvncqvpU98rd
	jdAUTw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce839j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:04:33 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4d184de76so6067465ad.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501872; x=1798106672; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=Cln863Sd07X+VPKFkPFjatLkK+ftTna+58zWZf1kW3qaatM5ZtB/L7bYcjO/vIcLxZ
         nzuKQJGnQuVCLB5DtZ+fBSZz/WR9zjaaDCbeLNlsEooUOVp3HSiSI4rKeNOMGcU/gvLd
         +2XUeamNslkJPYpkBaJXKR83SatDx7vaKLKoiAlqkEGLjPPb8hBaqxHsMrdV7bwcCKpI
         BSveDCUv2CcKq6G09zAwrQph8PHqXS9q9AGTwcy8QsLCalQFRcwmAgsH9B4Jn38nx+CI
         4g6cHLUBzJnDgVItrTWXSH9ZFWZhk72HKlVRRSngjIqwdINlwhnp7MkbXYX2WGoUZRY1
         AJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501872; x=1798106672;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=H7oZhWO/D6xdwmXhLOuv3d14xNzYK7IzLnS/ymp8/9T3EzcQV2jOuG9rS309traqDI
         G54GDpDXp72caOAsbDofR215wNvBpFzD1jl6sLyj9i/1JTwwEiqCg93LGThdKCO3EwVi
         cjqL3TrGNHldSb/IUo3+7QcS1xsnIsmViVMvD3QKPx6MVSPnDRlDE0zgU0FM3+qb1Fgq
         FFKo2vvGCU2BP7/Wb4SlWVp925FIhfbBvU9vqlGzZjtDxqnevMCsTukdLP1+tJSEXntk
         KVPWZDZ9g3WA89QwAv4og6EknLlBUKvM2xxitMqbA8J5l4YrAmGU8qmfsFSYshO41FO2
         EX0Q==
X-Forwarded-Encrypted: i=1; AL+hErFrFOSXDkYYbgjwHrusmQxfaznwvfkEEa/3HiKZWNDj4UKCgxAGoUGU1E1S2Kmc16AUHBckL21nF0mz@vger.kernel.org
X-Gm-Message-State: AB4q+uGBWyIdogUXmaxSfvnvpACgtP0tJWFTWSlfwIBVMEbqaI9QyGQW
	JoFb6A0jGirtOF0RVLb1VfBX9E3khbFfGmvkU2gpVulZ3N04Z/uvbSoZaHVHYSueDrCyaewnDw9
	uhdfcT98fa9VIdmtRaATEmAGWnvC3gzcXSDpdjCQ8vAmOFfBHohISZq3SdzQ/QUIt
X-Gm-Gg: AZFdTZdS6u+k8F5XxI0XUMnTokKpNtVxuo+6Xnj6T7y9nQr7tiFJW/ppE16Macfhkz4
	8K+zFHBkQ5UuILewFQqZx7Ok6fEZ1LZr5zPvLqVhrxqs7+9lvTOC5N5sfEOLz8JTxAvroj/06c8
	aA7IWQE9i5PTkAuaZs3eQz5R0ph2zKTRZYYMN9055LzpQArzKd29hrvxvxm4/a4Fw3YtbkbEJIr
	m+QYLSErtVSMZpYVG7kUo+EGv9qQpSkQoj3cx/ZbhcAfPZp0bm9gQnHqoyVwWqy5T0+BTadxp/o
	JY1mn5BqAZkk/C8gFxkyJVQNKi7B602LbWePNR/666tXpPLPqko28rCrRqd1G5ebeq2Asfcxdxj
	dyNnpn8xwjlgjQzjv06S6bfLRo8735wmB56U/EiTQvlj3hfAl9QeWMx4ChJCvgrJeY7pIU0nAJ3
	kHUsxQT+4t8XpVakt3A4KNRiA7ohyAiF4UGnT7ZomEDvGKQCsIAg==
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12922045ad.6.1797501872481;
        Thu, 17 Dec 2026 02:04:32 -0800 (PST)
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12921685ad.6.1797501871983;
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:28 +0800
Subject: [PATCH v27 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-5-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=4lXN3qezWhtj9uVELdB0aePAbtZvzrbWMQz7/yskOeA=;
 b=0bH34ytsY5L/1Or72fpI85oHiA2xgrd34YCHR7IGCMeSfAzURHQxksQn0En6y00vfVc+/X3AT
 qxcABR0rYWlCfnZYefqonArMLbNqU6jROnmUuJlk20lLNgTxi0oQAZt
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b3b2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: bFBZYtakNm_2Xc2Fx7lyHLCQc1YUiQPX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXxJlmCoyGfkWH
 JFLl9CiumpTR5kghgp4a9kaeT1p/PDOenF+MBVFZEu6q1xOcCDmX+1zRbBI1/jMkEPv1hJ8J4Qv
 p80/npnS3eCZ6weGDVnmbd72u95AxYs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX6K1oIVEHgUbY
 vT4JdbEQNbm7ctqXN1YbMaYBhRGUkXx2PtkpcH0bT9PvWyTiuOGH9TrXPFc28AjyDWwa0yMX3Y0
 UDIJidblzXSspsRvDaDCsg7DmFsjQxC3OmLLXNDfpSZz7QJJ35bg71efpC/bel/EpjfOm7zk7AN
 i/gKOGl3oafjrgbne+Opul7t8AVtB5xFYJUKhUdef1FLYbjXM+T6FiCaO15ocK3tkEU5RYOkSLn
 6do2kslCXSIf3NC3L4TNy62b/jS5kzReO4wXS6//AkkDGyDSQMPISi2rlZz+ZmeaZLRbqwnhvHe
 Oj8MavrChdG3ul2T7WClHH9q5qPeaiFL/2NCLmd5eOIazMiAF7Z11ztGBvNGrnEI08dYvTnvpTP
 5pR0OQoHl6bgLlj9P6Uhru1EFpSYRwDFO8+mvwNE2iAQxzt8FUxzpBBfYyB+OfLXtr3eiBdaIf/
 15p5AXOiMvc0ysNkopA==
X-Proofpoint-GUID: bFBZYtakNm_2Xc2Fx7lyHLCQc1YUiQPX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 12384109fbda..569616f22999 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1

