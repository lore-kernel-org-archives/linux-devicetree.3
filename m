Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720536;
	b=a21N4WEakxazTN/mSOdsWbv/FORovUqsGRsCbGH0TQG6hrpK9I/CL+rON5oyUmqRDC1C
	 DGaPXwl2AegMPgGbVRr6AHXRffmPelDI8+yQk+6GILDglRZg/KVUR9eRLHCzycY8apH6T
	 eeKDZb7UsxNGC1b8ij1NoSarpzdsocakyPgnA6Z6MTwjfRhMCafX7xV0mgk/6sM3f867Q
	 MpD7aNsAo9AC3nnsoB5QCpo2Mp6eDXlXxLF8BxJfUvpsY/LTsb8Iet+IV5D2/7fidcqGp
	 5LYsc1AvPQIlqr0AAQ7Swu6HhjLucScDxTeBuAUoboayk6wjZUWcDPtlKK4bN2YcCKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
	b=IeWDZHV/zfwPZdsR06xki6cSnMnZ12KM84nSKHKOUqnKKD8kZ0OA63Dqe2xy1OoLumy0
	 B/Wde16y6O4CykAYnR+wjkKgC/czlugKKO630vyQat0oFysEgRTfGEuHPZz5gz/LgcpOD
	 XRSygyuqqcaNI2NxDDG5IF1OGCoLu8MIwWxe3PtD6G9esgfvI1vFldUHTwWY+duCqJzoz
	 KznBLY8LYOdAS6fcwsSCFjBkggLru3+Lf5v/wPdqFFCfC7nvpMvU4MmgYv8ssr2DmQ27z
	 2XvWpdw8RN7HbsWQpnaOy4xuRKZZilm+4A7e2xduzpqRd48YLnrj5LL4yAy67eZEZPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pfBHEOKQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erjHi7+L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BFD606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BFD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pfBHEOKQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erjHi7+L
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBuAJV1085692
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=; b=pfBHEOKQevUnkCEh
	vM8mjz4mmYCaOTGfWz72OkGpmn/8oXQbqXg499dD/iDI0etBvY2sbWq4vwxt5wyR
	mXhi+XPsSxO/ePMsVem9a0N5sLQIyLzRmUkv1UYylHOEtDzPREn2KnDqIdgNqSRo
	OL0nqdE3CBxsjH4XdOUkqp38F7jbCgV354mf1Z9q/dXHyh26oE6iPnf2IGhFLoUc
	l+bub+SLjI3oNF6QiPiyfw0xjl1rSyIcHP5BVe0DRWB89wJqxF5kBCjIuLzUxPy/
	Vpn8cpdDrs8m+2hsB7KbhDspyTufRM+GbRL2P5MUAFGUcmqbMG3IcoSdhQkCw6A0
	lyavJg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf027a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 12:35:34 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e119cacab1so6393595b3a.0
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 04:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720533; x=1799325333; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=erjHi7+LYJlgLM6PdQdSZhVIe133+nPfwZyBW77GouL+U/fHnsrE1t1nM4tDKIOKNO
         Egg9YyW+TOnhn4n39rZkGWZwbkhYIxm5zkZ2JsTyTN71+dQF/tyL67l4jzxkK6leOO+P
         TW1wtlx80M/JmyhzenO4M1F11jLPpOs78LiZ5joyBb7ga9+B8/25vZwg39H7RC7Zh7Th
         cFjQezws4Mc1Tyr6/7TW5CKQjdnynxzpBxavSUzo4me7CoMQqt3b/0vbd68+WFygGWXo
         gaQdj7EG2xbTox1LTab8cmme8Zy5HdJzxhEgEDZfKfYTmIWuhzDqNCn+GvcgqmKirzcQ
         GORA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720533; x=1799325333;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bGzWQfO6NnQD/EOxDC4FFSNCzB0yJWsTElg1r1EZPts=;
        b=zq8o+GYIKelInC//bwQX8Lk1dzriwyKNoKWd5wGQHX1OwuqLjB/U0c0anfqXqJnC9i
         +RsGiL4qX/BywBG+6UDeMjJbT3VXV8hwASVD7hR751uQu2WZZ8RJX2Eq5lSf4QTcPNuo
         hIa2WU9rK+LBHGflfmtXCGWGzpEPfemnwFyC/n7ZCslmECl5L/80AhqSN477edHYn/vZ
         Ak26fmnppy7kEGlMAlBmrOBBTbojXfE+cg/ku5HCqcBr7iCiYfB6fZps8VWjfkdHGfnC
         tkOD2wGv126yosa68kP2I9pvm/0Fj56HGYoGuxwqeueRTnmlEfE2uaJqN+T31lGTq3Jf
         v11Q==
X-Forwarded-Encrypted: i=1; AL+hErFDZLi0f4a3F/POWxEdH47Lon4M3FGeUb3XkFNck3ogNdSDrsXcZyjJQa0esQJ0+ZFj/eqjJPKF0ub+@vger.kernel.org
X-Gm-Message-State: AB4q+uH4/10sI+zw6BgvyUyj/tC/6qDvE5aHCYBhca55NsMDPoas2Xd7
	m9wTOqJSwOT4wYg8KHqw4G54eCEZxZV41r9+P/pZOq000upr9xIyOiGziWe7LigsEWaf2DV6oUe
	s/XCOZ/0mta/QmnVNHR8hU5pOQy4h+2ruipmumhayQ4OJRGFm8+1X8UxFY1CZMTBRm/VcemAC
X-Gm-Gg: AZFdTZcNWGkhw23GhKMlwm/nxn7ea/ZgVjOOnYy6PItzhoOkOCckj0RAL7ELTpcsHRj
	uGwgqR8TtrkZYG+5MSRZA5vBpgOhrm8VzbW2T5PjKEIUO/WdURI6U7msvDGVq2v3LaX+IYP0tCq
	hcXL5WCxHQPDRbESQdYoyHWAgewNkQ2o4ktlLuSRCdLNHGm/yFfALhqHHsDU9jWNSE1VZxDD+Jy
	Y8oyYavCNDKcKb9jSBBWV62snSAj5eYs/GKJtQ2c3RdCQe2u5dIu016Qfzv7CKwiQfUX/qlrKL3
	GMUCKuO+zK7lep2rjCTVjFH33Ojo1JeXXwZz08+foxjiRcpAdcRaFOb7Vfl5E9xUUhv4//2P0IB
	rXLhRre94iiHo7ws0togomMtGGebn+L45L+nSixKmte2y6S0Hrxa0AIZIVKDJ1sAqI/rhpQJ9Nx
	IXfrkVhRVF7gfc+7y7ZY4=
X-Received: by 2002:a05:6a00:4107:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f274e27282mr23437079b3a.56.1798720532988;
        Thu, 31 Dec 2026 04:35:32 -0800 (PST)
X-Received: by 2002:a05:6a00:4107:b0:8e0:6d07:f113 with SMTP id d2e1a72fcca58-8f274e27282mr23437061b3a.56.1798720532516;
        Thu, 31 Dec 2026 04:35:32 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:32 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 18:05:10 +0530
Subject: [PATCH v8 3/4] mmc: sdhci-msm: Add Device tree parsing logic for
 DLL settings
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
Message-Id: <20261231-sdhci_dll_presets-v8-3-e74ed06bbc97@oss.qualcomm.com>
References: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
In-Reply-To: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=3576;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=iWWFEnBE771QaHlnMVAhfZw1Ov9k5CfG8jTYG+0kEjc=;
 b=re+f97ATh0vA0Q25IHHDnNmeKaV249iBIAUDnV/k5Vj4lHrvWEPxtHGxfonwzwETsqNK4fIsa
 RcOlEr56dTUCf0wa6zispusxwB9BTMVUuLuVH1UYPpM/5McNMqQp46S
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-ORIG-GUID: 2bx72MGbrzS9Fr91V1qCEOKMHKT-0nN5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfXztYzN0oDDLnX
 2cBc8zl30gjm1+3m7m0INtFy3OXAuC7j+moot8V6jC9pXYMiAorzzSR4Xv40SGftXKIoC3CQKlO
 5VajlvbZxHnG7WhpkcTp4CUyaKeuYSk114/0zQrADeeDJcUxUBCBVeXqQUognorHVYi4dUjy8ia
 kNZWAU6ZMyLmxFERqeUBCUdL1VgrGRb5oPCq1NKhCMQG0kkhVhxxbLFkhIi7rWaMK3A0efPp/Gq
 A2AA5ozazIch7jUYV/BmbXcsxxC3srR5rtpMIvd1ht+ZVjf+CpL7ZKvgDwbdIgqcK7FXCQ1BC70
 SbiPoXmyHrbUJuSRNMf/kHrCxTgo10OmGnQ9WsXuaY2U6/ARj0UewCP6W3O1IOuk6/TBkbaGZfh
 b8Cul+y2W8ESL+7cbvlnjsXQuyOOXUEB4z1ysUTeUh2hG4wTDzUqJEzr/2dpSwFklgC/jsyEkFo
 yWQpVoIcXn7htkiOVOA==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b364c16 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=at_1g-YjuaRH0cmTjh4A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: 2bx72MGbrzS9Fr91V1qCEOKMHKT-0nN5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX0GFGqVH2AOaz
 Lgm3NuWEBoa1GZ7yiUjtnj832ySmRcA+wfn2FcO4q8Ao+9PSf4pPGRofmh4ulKtDSGMB0n6IeAA
 yS2cEk83hvcnxDQBNYs5tSWyU2QvsaA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310049

From: Sachin Gupta <quic_sachgupt@quicinc.com>

SDHC instances with the newer (artanis) DLL need five DLL related
registers, DLL_CONFIG, DLL_CONFIG_2, DLL_CONFIG_3, DLL_USER_CTRL and
DDR_CONFIG, to be programmed with board and instance specific values,
separately for HS400 and HS200 modes. Programming only the single
qcom,dll-config and qcom,ddr-config values results in non-optimal data
sampling on such instances, and CRC errors are seen in HS200 and HS400
modes.

There is no hardware register that identifies the DLL type, so the
presence of the qcom,dll-presets property is used to determine it.

Parse qcom,dll-presets during probe into per-mode DLL settings and mark
the host as having the artanis DLL when all ten values are present. Fail
the probe if the property is present but malformed. The parsed values are
used to program the DLL in a follow-up patch. Hosts without the property
keep using the existing qcom,dll-config and qcom,ddr-config values, so
older targets are not affected.

Signed-off-by: Sachin Gupta <quic_sachgupt@quicinc.com>
Signed-off-by: Ram Prakash Gupta <quic_rampraka@quicinc.com>
Co-developed-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 drivers/mmc/host/sdhci-msm.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.c
index 364786d95661..3e7bca263516 100644
--- a/drivers/mmc/host/sdhci-msm.c
+++ b/drivers/mmc/host/sdhci-msm.c
@@ -277,6 +277,15 @@ struct sdhci_msm_variant_info {
 	const struct sdhci_msm_offset *offset;
 };
 
+/* DLL registers which needs be programmed with dll-presets. */
+struct sdhci_msm_dll {
+	u32 dll_config;
+	u32 dll_config_2;
+	u32 dll_config_3;
+	u32 dll_usr_ctl;
+	u32 ddr_config;
+};
+
 struct sdhci_msm_host {
 	struct platform_device *pdev;
 	void __iomem *core_mem;	/* MSM SDCC mapped address */
@@ -285,6 +294,7 @@ struct sdhci_msm_host {
 	struct clk *xo_clk;	/* TCXO clk needed for FLL feature of cm_dll*/
 	/* core, iface, cal and sleep clocks */
 	struct clk_bulk_data bulk_clks[4];
+	struct sdhci_msm_dll dll[2];
 #ifdef CONFIG_MMC_CRYPTO
 	struct qcom_ice *ice;
 #endif
@@ -314,6 +324,7 @@ struct sdhci_msm_host {
 	u32 ddr_config;
 	bool vqmmc_enabled;
 	bool non_cqe_ice_init_done;
+	bool artanis_dll;
 };
 
 static const struct sdhci_msm_offset *sdhci_priv_msm_offset(struct sdhci_host *host)
@@ -2654,6 +2665,23 @@ static int sdhci_msm_gcc_reset(struct device *dev, struct sdhci_host *host)
 	return ret;
 }
 
+#define DLL_SIZE 10
+static int sdhci_msm_dt_parse_dll_info(struct device *dev, struct sdhci_msm_host *msm_host)
+{
+	u32 *dll_table = &msm_host->dll[0].dll_config;
+	int ret;
+
+	msm_host->artanis_dll = false;
+
+	ret = of_property_read_variable_u32_array(dev->of_node,
+						  "qcom,dll-presets",
+						  dll_table, DLL_SIZE, DLL_SIZE);
+	if (ret == DLL_SIZE)
+		msm_host->artanis_dll = true;
+
+	return ret;
+}
+
 static int sdhci_msm_probe(struct platform_device *pdev)
 {
 	struct sdhci_host *host;
@@ -2700,6 +2728,13 @@ static int sdhci_msm_probe(struct platform_device *pdev)
 
 	msm_host->saved_tuning_phase = INVALID_TUNING_PHASE;
 
+	/* Parse optional DLL presets from DT */
+	ret = sdhci_msm_dt_parse_dll_info(&pdev->dev, msm_host);
+	if (ret == -ENODATA || ret == -EOVERFLOW) {
+		dev_err(&pdev->dev, "Bad DLL in dt (%d)\n", ret);
+		return ret;
+	}
+
 	ret = sdhci_msm_gcc_reset(&pdev->dev, host);
 	if (ret)
 		return ret;

-- 
2.34.1

