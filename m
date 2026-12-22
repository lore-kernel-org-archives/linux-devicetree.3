Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937132;
	b=Im/z9VaioXZn8BPbIp4tRiOfc7/lhTSxX2CQa/dhl2RQB1uV9L00ALgvlvaC4PMAGssb
	 cJgeLOdqNCIXuyqoj6KpbWv0Ck+8eCNxf1eCWD2cMdNBn1NzJloUT3kbZCo9Xa2w0AER1
	 fOJBOc4oha60Mmqg9ZvymomQoWuTSGuWvn7nnJTKoObNo3PvAtv3KYdkX/zmdMyxB6mMs
	 XcX8ASR3uuHLdG87uDO3uGpEceBnszrZ2eDaKVFWfgPkR6YSTXNCgBfSPNvD5hbCaBPt3
	 hvMyqFCCM6NQyWcVcb1Ol8bciFUBXd43BWKs9QE20oG9ZzCZiTgo/qIAUHAL7BMac6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
	b=rANOzj1YryX8x4mEJYH8llFrsGHmyLI5X70nMWa7wX9VnUAOYHWgujqUgFsrhg+whIPP
	 lNbcZWMBkE8qsnK5O+O2xBuozE/uV3yyjKCZ8dqI2JoPEF44EHeKoQugxALoNVeR3TORy
	 wYM4D1s06BZPdVyjg+pVvM2KWb9PHqASnxbeZX0g1T9gkSpgkDizSlFGHmBY5w1VBxg9+
	 BgNoVerMc7OnKYgTmzaMS2fN3mik559JNMiN9DG1HVOMBuWSBcXVCS+hqs/EVk6yqMPxM
	 lrsBBT4cDQ8OiN/CSAAl8ifMD9lkZRtOhzZVzFWeszOULEuJEV3RnVPGg6zpod7rZYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CwCiU138;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HQ0/ns5e";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16E8606A333
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D16E8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CwCiU138;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQ0/ns5e
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9ngIE3412211
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:58:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=; b=CwCiU138ve7zh7M1
	5QkgQag4bbphPk6S93NRUZ2ii7o7ZzSvK9U0dDGGvLhFG8W92g8drlon+dmn3/CR
	wvRnMsZnBcZOvbFvsWaspW4V1xqJLcLMjyEsrDocMAOEwsQfTllLXDSVjmej7kkT
	6HEa5a0kyhsm2GSd8uiPmT/jB/vlxS0aIoE6UfqvrliaVqmgSlLwS8d8mnaVrxDD
	R4/JKetaeAGei/bXUPXNa5fwJxhTxTK78FD6I4Vid0wny+0ix2UAP/rAYKzmJ4YR
	+OYjjOcjkL5Xivo9RttQzNUg6Ttmkz1Lihm1xCdkr/vicGZiinPuGm6z7EjhpwGX
	B7pkkw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww07bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 10:58:50 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so11888805ad.2
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 02:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937130; x=1798541930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
        b=HQ0/ns5efaL3erIfF8qH8GNs03HrVgiz8CAbVu/A1dUixkEw62DHpMRRnHieKHBF1w
         mh9xSjnbpv8nm39fGZNbzp17Dxzi4bNynRRhv2f4wwRttZjgbM/6tDUfd4SIRq7imljm
         lJkWFvFCaVU+p6tVfVwTtUX4Drog1xq2TIVqM3LGzn6WTXBHopZrUKpMVHezKT+0z7PS
         9oaPPHdZHBj6lkzUcIp1DPZoH+WvdaovrcQtnW9SWzBNEKkRkeWSfR/vcEk/eq/clys/
         Esb0FcVJu0IRiLUGA8q4Ev4m5YrBAI9ecQZ+vnCtjngqZFCmRJcC3FQx1LTUnPNQXoBo
         FeiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937130; x=1798541930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=haobPvk3IphONj55rAPt3ALP3pO67oQk87Wa/hcHBZ0=;
        b=nz9EbFTXOTezTEdEoJffbEwKfnuYpOI56X52sL3D/7TIN9inreAlpDXkbh80UGkWhi
         H4wzGbGpRWskhfYOrpJDeuen5ZxJvdudlAH/ysn5dvxRCxICVWkVuRcSYPYYx1PBfacM
         2ZNgAXkPXnvQCyUn7QZL5NZm+zb6qOVbGBuXcV12ugKg5lLBnGQHwi89X5NZy0QWo8lP
         qH3R2WoN7MS8lL+VG9RdTdNyALx9KutTGi+G/7YDVzAEYKZNYsson4535mhHPKEcqoyu
         GUH0Gi6KEJ0oacsCAkCsvAtdzwgrJ5Bxp5aE8pDO8353QJN9nqAUIYJ3JhiBaA09BaSN
         gVxg==
X-Forwarded-Encrypted: i=1; AL+hErHx5FGoaeNZVNY7kQPBZF1xr8Mkt70Stb05YOk84wlXxnq/SXdlL6cvq56nUHTroPw1uGEPkmaF2p08@vger.kernel.org
X-Gm-Message-State: AB4q+uElwwissJvMNtEzjQReWrtNGgmmNpL779+Zcz0V/0KB5QsSbvw7
	cjmlMSfeA3Vt+Scv/mMbHMNCAXlrbwVF+8X9zcIjOeG85VcMBER4doBm9fhjpV1hOMbYSigYiG8
	NZevomGcZ60DrxcopoehfbtOUpkur+TNIAlAlppstROK0ILiYbhNwFzyNiDI+QgqP
X-Gm-Gg: AZFdTZdLOE9FxH+P6PE7jMdje49FBgggziNNJ+tX8y/7iDFF91s2dTyHIfYYk2SE5Co
	23ci4ddav+qT0L5S7S3h9z6B1jiR8g8+E8ArAfKf4HVAyRqVYH4nIbsNbg8+ktmdfHCcJgEn+gH
	Mwclj1CNyI9P4PkCzH7fL4i15vdVV0HxJ3ErymWRsm9mx52JFE32uaYwaPXqzixwYXklfVNZxYN
	Qf8Ub+Xx490dE7uoZZfUUOT+hC2EEWnkK6xuTwKrvIWK27VkEJJSgxFv3YdB6F/P8QU/9huPiii
	IZDUu9tmtiyJ81CY90bftZvzncBVuYN0HyJI73qrzUwt4ifvsfhTmmTzsUIL6n9do76FWPgXee8
	/FxEZsc52s6hCZszkOo30LeM2W6qm8kgOWGUnQVREHBpX44xUi/VR+6hCWFeiDffazVXppmwF+N
	IIubTOcKSvvUWSfMp8
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr16572595ad.35.1797937129781;
        Tue, 22 Dec 2026 02:58:49 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr16572385ad.35.1797937129293;
        Tue, 22 Dec 2026 02:58:49 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:48 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:18 +0800
Subject: [PATCH v3 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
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
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-3-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=5605;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=B+bWrYSDWt08URJ27NEqicTXFWKxumRsJORWqPecWsE=;
 b=swGhguaNEqg49k6APdag+mI1Twkj0PmcrhLJHIy67q8sGICSoF1l11FoFe+RvYfERJttIyRVm
 5IVJ3Nze2aHBBXVkrCQqooZ7lhurDW3lBXbrihkp1SuFRlO+91/INku
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a57ea cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=XzBgmecbsX1FsNJwgBgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: hqGZR9dV23I2vJkEkzpxk5mioOrGt65U
X-Proofpoint-ORIG-GUID: hqGZR9dV23I2vJkEkzpxk5mioOrGt65U
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX7L24/8wAsr44
 OKWV+S9jGDHfFVJuSG3mkdHfqFUKk0sY0xXz2RNjin4NbY321a1JasyYuBvEXV4ACb7gObxyauo
 AHDbdUOk3RsJVi2mZWni+3H8HVOtTiM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXwARAiSjDeXf0
 9kiK2F/WYlqhScNT7PEj9v0GZaWHP0RYPiveV6QvyYpwNBgwVBE61Bb2bSG1YXQEZyXCDpwkUeY
 NsHXhpE1gXgAn45ZFxVeRhJ/JzqyvZ1bz5G8JIijAx67ZpaqEXKBdsFYE58IEgqn2hO9tNfagJa
 9b3LmhtCiop/ndX57T0h2c+jV3BjfUs3Rx30xjWnKH4ZYHvHGoanrHLwBfxI7VWKTuUN2is525q
 4RqUNuZdWjJ1hvo5GzJPJ9r5+1MYZWOTQwcI7Qw3/h0Nw/TB5+0dVBFQNK/2TJZhOky2wqqLEeS
 lym2wgye0iyCqifjh1kFK2cc0a3qhurVUAzf305Xe0d2zimyT74BE0G13oZ1IWKHQNWVbyYE41a
 eTqUWQK9GLnd9uOZsaLvh2UquJZsB3Cn1KtSx3IbGYUvVS9Ix+dFTBA57ppcig3vm6byMiT40Sp
 AefzQVwBD8sGBf6SiSQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while a level is voted is not supported and returns -EBUSY: on SA8797P
the SerDes connects to a fixed-link switch port or to a PHY with a
single host interface, so the mode does not cross domains at runtime.
The first set_mode() can still pick either domain, since it may be
called after phy_power_on().

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 74 +++++++++++++++++++++++++-
 1 file changed, 73 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index 28eb55e0af56..c036a8c57e95 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;	/* 0 until set_mode() is called */
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static struct device *qcom_dwmac_sgmii_phy_scmi_pd_dev(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -174,6 +195,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -182,15 +205,63 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain once a level has been voted. Before the first
+	 * set_mode() nothing is voted, so either domain can be picked even
+	 * if the PHY is already powered on.
+	 */
+	if (priv->perf_state && phy->power_count &&
+	    m->pd_idx != priv->active_pd_idx) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -256,6 +327,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1

