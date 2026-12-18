Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579881;
	b=cQubuGI+XOdfB0z0i15F7YAU6td1hVDllhawCzZIwOKvQ2XCAYG85o4lbAnBqzNC+Xw+
	 Iq7StVg2tHjwdV74ydb79M+Yr9gU89QzQLH/YbrLBmKL9/H6FUahr+WWsgS5UQkrJ9JFH
	 vZqGU6KedwgdGaHuVB2SLx68lQ6qeaRUPCs5ZmiXQJlA0+ryED+XSKiv2hJciBknkng8I
	 Csjn12xKdsvYtyM4ULHGE2PZwrv04hlL4VskGB4nwtPpnbkk8/FuEMwAHVRdjShwyCCK7
	 FemO0IPo7Tb/CYyCx5353gV1jBP2qHx4e3bmZSqm9gZtwOC39aNmWH7yvZHjGvhEKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
	b=lddHgXNkzrD82fOInLH3x34sPRwVbxlpy6wtjdKQRMOHEYAq69mhC3IOD2DVzROitPhB
	 nyWZRSCtBwZ2WyP3FWQP0FrGB1IcUHCqe+rf7a8NZn0HLeRI6vvzQAytXPYMnN3+K3WIg
	 6YOqmPNSrKAEN7WSkhN5rQtqcM4ZwBbh8Kirq/XiAOb/vVLfSI3imHiRwdwUWdI3nR5wC
	 fnuCdM9fmBb/Gxdy+4GrJnwce0wtRGL4X2SeWvqgQao+eIGseJFFW44rHvScb2NqFf3jA
	 z0fUx7emglQH6LYL3koY/xHKT1li1RRmIs7WRf0uydvqLzJXDCKCgL8XoviQ8zrA3OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+2lfufH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8rtd3pf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3582D606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3582D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+2lfufH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T8rtd3pf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB8J1837230
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=; b=K+2lfufHWpZubvHq
	SojnPWrWKo42TqeJUqUHeiCPtmMERrcGTZq1Se+QrDwg10yvu/6Y7OjeZLuivQFr
	Qj+xNMHLf1ev9jhxGMnkS6Jo+MgOyc/1WYNcU3656+maP2F44EEELiCoGD/hXMzu
	ShQjTZ8riOlxlNN50MIRGdZYrYY2hwlvhEiSdP25FZJWbjArCuJI84C4IWFJVoLE
	1yXehjqpASEcuzuwZV+WLAF+qZrwHUCCHQCAS98uZdrx/vndPCYMvTT5/ciS7yjP
	mEnDX5iM6LjBRM0ES5mdRY9hUf2t4/AeQiQvzCl4C2DwsPYxCuNnbOl7d69RiXqF
	Am2fZA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1fny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:44:40 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f5574bcc63so13608915ad.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:44:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579880; x=1798184680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
        b=T8rtd3pf7MBQRWQlPRpTHMBFzSKpRGbwpBnTyHTATwCX6JF1Wr2kH70c0Gemo/Tr/s
         N9hYK/JBzS7RcrgJ6JKmDP/cMfHRWqYyDNIlaNEIRcK9Im7a0Mag68E/F4zn1gqmKdr0
         JsaR5XRQhmIheTp/t30Ot5kdG3KvG7o3KOYiZB1LRtUtz9pzfZuSwlBoeH20ihQMUgHE
         t/fbSKHXdCxGBISIkLSFdCVyLTNIHcSclUapbNSazp6zy+zmEGQaaxf+Qft+s2XXSmvj
         tH8ZAOFAMX0/mBbAnPTLaKQhiqhTpLz+ypMVL8ZxjK7L/ohNvA+CN22j6F3mEhlXa9fu
         586A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579880; x=1798184680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dkZknBEl2VEV+DGHvAls/rz3vEj66gDlp2zM5dwDmrA=;
        b=aYF2NOBqRcI/WRo7kH69FInpFBsonXYJ6hPnabE8nzi6K0PDkNqEFLIgWio4G2QaE/
         WqNfZSzP9OUOlad7i7fVrBqQGPCg8F2LcvUvvFgorhZoqdf6PKtD/gW6CStz2g6Bl79i
         Daytg7aB7Hb3j2gLsfoLNC3EtDa7Zip957pfg/Z22E8GcK/Ar4kgQ6IpB6u2R/IbNc5h
         VEzla/yt7ALEaO5qIfgrx8+7VVBmFx3gJAmHRsolv9vefig7VUOrKRN3fQD/jN64iATS
         ++Id4t7Qe+mr3dWRxu0Lxc0QZ5q6Nt5g6I70dQPAl0LTiVdmSMjq7kqjuCNY1L7DH6mf
         9xwQ==
X-Forwarded-Encrypted: i=1; AL+hErGhqR/8IiCNtFwb6Ks7n/QZ4rBxzqNj0fUPA25l/8h0nksFv62C6abhOFGjeUoMlCBBYMCb6WugJ4pT@vger.kernel.org
X-Gm-Message-State: AB4q+uGUodL3/ETmI9wNEszpfS7Yexq8I804VeP0ziQZn0V1WwixZfBL
	mgeUWkf60/FW/blBXhd4Zb6gV1OqOQe+wnGGhW5SnsF3Lm1566KguIv+udEoyD5EfDsHWGWtEFc
	BrQdgWT7tPWWE1nq0cVRYSq8B4Kc8iG+0INwlQx2ARgcLd80J/aJAy267MTK+4Vrn
X-Gm-Gg: AZFdTZfyAIqLH0byx1jFZRyaafmLXhqAbXy6QUC75xqCokzeec8OitJdEC32Nq39o+K
	DS18eRW3snPGQUK4p6sN7byMBaAjeR0/RFKzAjhnw0bKqYxgmKpBN2ifEykWa4SGyF+kf6ecO9U
	/PwqTFJKGZoB6ALm76C1Bm690W8P3zO4dQgs2X/+o8vUZWkb5V0ABikD0t9xMQFNWWfcGnb9ivW
	NUATyShUYxFJGIT9++c9rWNFey+61RxZQkTtwZHI/Q8w7nEjLRdLNtEaq1AGhWXtZm/+OYA8bg/
	PhkqRwn8j+G9U2AatUb685clZeRLgfrERPTE/NvY6d5hSFPdPrt1Ms8UGXwiVNH5kKDAEHC5VCZ
	NI+VqdBGE4CV1mEINKRK0FBSYG+gBR0A4vd3Nr1MtwAkuV5503N7egOStyVj3UJUYlxBH+fCvAB
	cwxlssPJjRJZq9hbnt
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr40160895ad.30.1797579879604;
        Thu, 17 Dec 2026 23:44:39 -0800 (PST)
X-Received: by 2002:a17:903:3805:b0:2e9:6b5b:3db6 with SMTP id d9443c01a7336-2f548a2ed46mr40160635ad.30.1797579879055;
        Thu, 17 Dec 2026 23:44:39 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:38 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:52 +0800
Subject: [PATCH 2/3] phy: qcom: sgmii-eth-scmi: switch from OPP to
 performance domains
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
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-2-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=10286;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=PQYVflpjbo05uxSbpHLxqiRNutBMpGmnkMXyclWbur0=;
 b=1PgYldOrMnGnD/Y0Hm3EbSQDjTurzzGxDF3Cx4VQ4Xe4ktUK8E7i1TOkNFrVSxZYkglaINmXC
 TobUOIWqJGHBTH/RYLlCoCzij7EBMXhbCYrBSt1Aa2g9LfJvYLJ5w16
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24e468 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-GrjfI8S4teY205YB_kA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX+a6sE9v/H66+
 WLnsLE3uE5e1I/2ldLk0gKjQbuYjz4pdfKvwMgzwDtLh5u2qa+B5LLM91wntmD/uJq/NfbGlbBQ
 qvQaJLnDT1KJBR+XNTfaSAY2eeQF0xInPWybbNRZjlUyFWe1HWuFs+lCgeAbdmwdDos7fGdMu94
 sVmpnrVqGszuVrVMI1LO68sr+W6ovkZ+xPp4YimBTnKvPi3LJyTiAAndCVfqjrvqxFcum+sZI5D
 Ym9UrZ/wVb7z4GjNzMA4GRXYPXunvzFHfazsDFDsE5oA7TSy8g9C6Px0ygvO+RRIJqiMs5/NYjr
 ecU5iIivwOjPgT+LzcOFQbsIovAq1Pv6HrGJWeI8glc3md7I5P25hQQ6SlPw/IUOoiAdfKh+Y7B
 IzGljFe0CITpZle5PMs00QfGNAVSiPXgtcmR4beteU0KnlTsGc3pwVoVdTlZdznctiZUK/dyPBD
 F8a1gL8atPBK2pcSKVA==
X-Proofpoint-ORIG-GUID: PxF9pysjB9f7drM6RgrPI9X1awW3gpIh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXybgLXMkRnuHW
 kyXkDSKWtAw8ibgMpwd5ktqzwkDtYoID7V2xSv/HnNbYgBpasvKrRis7z4IhIcH6Q3aDCARe7BD
 iC3p5txOlF59gevC4tpKKwsOVvc9vSY=
X-Proofpoint-GUID: PxF9pysjB9f7drM6RgrPI9X1awW3gpIh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030

The driver sets the SerDes level through the OPP API, which only
handles a single performance domain. SA8797P has two, so switch to the
genpd API: attach the domains with dev_pm_domain_attach_list() and set
the level with dev_pm_genpd_set_performance_state().

SA8255P has a single domain, which the driver core attaches before
probe. Put that device into a one-entry dev_pm_domain_list, so the rest
of the driver handles one and two domains the same way.

The two SoCs also support different interface modes. Describe the
supported modes of each SoC in a table that gives the domain and level
of each mode. validate() and set_mode() both look the mode up in this
table.

This changes when the level is voted on SA8255P:

  Before: set_mode() requests the level directly. The request is
          dropped only when the driver is unbound.

  After:  set_mode() stores the level. New power_on() and power_off()
          ops apply it and lower it to 10, the lowest level the
          firmware accepts. If set_mode() is called while the PHY is
          powered on, the new level is applied right away.

PM_OPP is no longer used, so drop it from Kconfig.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/Kconfig                   |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 221 +++++++++++++++++++++----
 2 files changed, 187 insertions(+), 35 deletions(-)

diff --git a/drivers/phy/qualcomm/Kconfig b/drivers/phy/qualcomm/Kconfig
index 7885e98c904e..f704fb737aaf 100644
--- a/drivers/phy/qualcomm/Kconfig
+++ b/drivers/phy/qualcomm/Kconfig
@@ -265,7 +265,6 @@ config PHY_QCOM_SGMII_ETH_SCMI
 	tristate "Qualcomm DWMAC SGMII SerDes/PHY driver (firmware managed)"
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
 	depends on PM_GENERIC_DOMAINS
-	depends on PM_OPP
 	select GENERIC_PHY
 	help
 	  Enable this to support the internal SerDes/SGMII PHY on Qualcomm
diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 81bed5702bc1..8d9218d9568d 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -12,72 +12,223 @@
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 
+/* Lowest performance level accepted by the firmware */
+#define QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL	SPEED_10
+
+/* Index into pds->pd_devs[], in power-domain-names order */
+#define PD_IDX_SERDES		0
+
+struct qcom_dwmac_sgmii_phy_scmi_mode {
+	phy_interface_t submode;
+	unsigned int pd_idx;
+	unsigned int level;
+};
+
+struct qcom_dwmac_sgmii_phy_scmi_cfg {
+	const char * const *pd_names;
+	unsigned int num_pds;
+	const struct qcom_dwmac_sgmii_phy_scmi_mode *modes;
+	unsigned int num_modes;
+};
+
+struct qcom_dwmac_sgmii_phy_scmi {
+	const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg;
+	struct dev_pm_domain_list *pds;
+	unsigned int active_pd_idx;
+	unsigned int perf_state;
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
+	{ PHY_INTERFACE_MODE_SGMII,	PD_IDX_SERDES,	SPEED_1000 },
+	{ PHY_INTERFACE_MODE_1000BASEX,	PD_IDX_SERDES,	SPEED_1000 },
+	{ PHY_INTERFACE_MODE_2500BASEX,	PD_IDX_SERDES,	SPEED_2500 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
+	.num_pds	= 1,
+	.modes		= sa8255p_modes,
+	.num_modes	= ARRAY_SIZE(sa8255p_modes),
+};
+
+static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0) {
+		dev_err(dev, "failed to power on SerDes domain: %d\n", ret);
+		return ret;
+	}
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 priv->perf_state);
+	if (ret) {
+		dev_err(dev, "failed to set state %u on domain %u: %d\n",
+			priv->perf_state, priv->active_pd_idx, ret);
+		pm_runtime_put(dev);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_power_off(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *dev = phy->dev.parent;
+	int ret;
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 QCOM_SGMII_PHY_SCMI_MIN_PERF_LEVEL);
+	if (ret)
+		dev_err(dev, "failed to drop vote on domain %u: %d\n",
+			priv->active_pd_idx, ret);
+
+	pm_runtime_put_sync(dev);
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_apply_state(struct phy *phy, unsigned int state)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	struct device *dev = phy->dev.parent;
+	unsigned int old_state = priv->perf_state;
+	int ret;
+
+	if (state == old_state)
+		return 0;
+
+	priv->perf_state = state;
+
+	if (!phy->power_count)
+		return 0;
+
+	ret = dev_pm_genpd_set_performance_state(priv->pds->pd_devs[priv->active_pd_idx],
+						 state);
+	if (ret) {
+		priv->perf_state = old_state;
+		dev_err(dev, "failed to set state %u on domain %u: %d\n",
+			state, priv->active_pd_idx, ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode *
+qcom_dwmac_sgmii_phy_scmi_find_mode(const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg,
+				    int submode)
+{
+	unsigned int i;
+
+	for (i = 0; i < cfg->num_modes; i++)
+		if (cfg->modes[i].submode == submode)
+			return &cfg->modes[i];
+
+	return NULL;
+}
+
 static int qcom_dwmac_sgmii_phy_scmi_validate(struct phy *phy, enum phy_mode mode,
 					      int submode,
 					      union phy_configure_opts *opts)
 {
-	if (mode != PHY_MODE_ETHERNET)
-		return -EINVAL;
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 
-	switch (submode) {
-	case PHY_INTERFACE_MODE_SGMII:
-	case PHY_INTERFACE_MODE_1000BASEX:
-	case PHY_INTERFACE_MODE_2500BASEX:
-		return 0;
-	default:
+	if (mode != PHY_MODE_ETHERNET ||
+	    !qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode))
 		return -EINVAL;
-	}
+
+	return 0;
 }
 
 static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mode,
 					      int submode)
 {
-	struct device *dev = phy->dev.parent;
-	unsigned int level;
-	int ret;
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
 
-	ret = qcom_dwmac_sgmii_phy_scmi_validate(phy, mode, submode, NULL);
-	if (ret)
-		return ret;
+	if (mode != PHY_MODE_ETHERNET)
+		return -EINVAL;
 
-	level = (submode == PHY_INTERFACE_MODE_2500BASEX) ? SPEED_2500 : SPEED_1000;
+	m = qcom_dwmac_sgmii_phy_scmi_find_mode(priv->cfg, submode);
+	if (!m)
+		return -EINVAL;
+
+	priv->active_pd_idx = m->pd_idx;
 
-	return dev_pm_opp_set_level(dev, level);
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
+	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
+	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
 
-static void qcom_dwmac_sgmii_phy_scmi_drop_level(void *data)
-{
-	struct device *dev = data;
-
-	dev_pm_opp_set_opp(dev, NULL);
-}
-
 static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 {
+	const struct qcom_dwmac_sgmii_phy_scmi_cfg *cfg;
+	struct qcom_dwmac_sgmii_phy_scmi *priv;
 	struct device *dev = &pdev->dev;
 	struct phy_provider *provider;
 	struct phy *phy;
 	int ret;
 
-	ret = dev_pm_opp_get_opp_count(dev);
-	if (ret <= 0)
-		return dev_err_probe(dev, ret ?: -ENODEV,
-				     "no performance levels available\n");
+	cfg = device_get_match_data(dev);
+	if (!cfg)
+		return -ENODEV;
 
-	ret = devm_pm_runtime_enable(dev);
-	if (ret)
-		return ret;
+	if (cfg->num_pds == 0)
+		return dev_err_probe(dev, -EINVAL, "no performance domains configured\n");
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->cfg = cfg;
+	priv->active_pd_idx = 0;
+	priv->perf_state = SPEED_1000;
+
+	if (cfg->num_pds == 1) {
+		/*
+		 * The device core has already attached the single performance
+		 * domain before probe. Wrap it so the rest of the driver can
+		 * always address the active domain through pds->pd_devs[].
+		 */
+		priv->pds = devm_kzalloc(dev, sizeof(*priv->pds), GFP_KERNEL);
+		if (!priv->pds)
+			return -ENOMEM;
+
+		priv->pds->pd_devs = devm_kcalloc(dev, 1, sizeof(*priv->pds->pd_devs),
+						  GFP_KERNEL);
+		if (!priv->pds->pd_devs)
+			return -ENOMEM;
 
-	ret = devm_add_action_or_reset(dev, qcom_dwmac_sgmii_phy_scmi_drop_level, dev);
+		priv->pds->pd_devs[0] = dev;
+		priv->pds->num_pds = 1;
+	} else {
+		const struct dev_pm_domain_attach_data pd_data = {
+			.pd_names	= cfg->pd_names,
+			.num_pd_names	= cfg->num_pds,
+		};
+
+		ret = devm_pm_domain_attach_list(dev, &pd_data, &priv->pds);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to attach perf domains\n");
+		if (ret != cfg->num_pds)
+			return dev_err_probe(dev, -EINVAL,
+					     "unexpected number of perf domains\n");
+	}
+
+	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return ret;
 
@@ -85,6 +236,8 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 	if (IS_ERR(phy))
 		return dev_err_probe(dev, PTR_ERR(phy), "failed to create the phy\n");
 
+	phy_set_drvdata(phy, priv);
+
 	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
 	if (IS_ERR(provider))
 		return dev_err_probe(dev, PTR_ERR(provider),
@@ -94,7 +247,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
-	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy" },
+	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

