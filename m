Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155201;
	b=DLFbUDEYnftIRcgfydI/ziwpHVz+dX+ReP9Kunp7k5SQl/Zt+CqwqGmINI0r6afkWasJ
	 zg5dTMajEhem2VGULiMxE8R3Fk2yOXq+QmE8D5iWwu95r1TE6s2VsdP7lqRVblV5G0cG5
	 9kB1RElgqtPNv3Z/hZXwlWt6CY2lymCQ5AnnSfoLYApbiwT3YGCENnLzR0SvRXkZSbyFu
	 wFWFR04jzsvdxgIMa3VtH7QB1nB3BR2TtQVEERLIUnjXpkyTNcWE76k6TRK8cR2Ft72lt
	 CxE+bdYfzcBBD8BD8LOy7unnQc9MJoerTSQp1pJ/QhUzgmsjf5xzUeH0Sr2z9cjyTaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mMOX8R8JcusPutKqGYfB/6cUD83x1HAWrkFovtN9Vjk=;
	b=5JariQJ9udiaG49FGAAvnIf8EHpCnGCSOfgg011JiAn9dcZ8bURTMRrpdCiVmRqho0kl
	 8T5fp1NCeuzGTyfjDQgOQ3f6Q7HuQd7ZFpAnCDGyh9ReixP5dNFyHOQKhebBanrt+BuKi
	 aHUvuzIGGd6eYkd7udOTujc0q5BbIf3FL4zMVfdccaLQ8NK8eev5ugOagahjsR8lc7qSf
	 tCSlICIoC7GuxX8A+SEHQ9xDlO9ffnZtqkw8EvPjq+T+i99JizYFWWU4/lLp6QzUymoqw
	 uC/96lQLkRQ2rwF9eG4CkzQHhw8qeyqcu8S69Iqik4a6IMAvgMyv0BN/0RDZLTWEk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVGeH6wf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbS6jSOI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A691606A322
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 20:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A691606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVGeH6wf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbS6jSOI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfUNB079579
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 19:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mMOX8R8JcusPutKqGYfB/6cUD83x1HAWrkFovtN9Vjk=; b=ZVGeH6wf2i1TfhSh
	6Im4H7TKaJQWRFWekEpMWjNSzRtw1Vm0jFnmW6S9uZsa/rkSectLXZfEAt95YFba
	ijnj2gc1suQO4N8XxhKtcjL6flrbPnd8DI+p0nua8pkpbNxGMf0GnWT4LU3sWwmQ
	tpUhyev8leukE+NB2ZN+PUoY1v1dGVwrcQuiKFV90fpo+dyahibPumassvtbSXrs
	tGKEKydl/gl1ld0LbGYErvvZbTW54uM5Hz02xg8oXgFZ8BpDzGTKv2WeioO1rNxB
	oEFvFU4NS9d7zy1O6JImsp4xDK5HiFaAMa2ehFj04DY7pTytDtsWLmRaC3bHyjF5
	jTRSgA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m88259-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 19:59:59 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso12013008eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 11:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155198; x=1796759998; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMOX8R8JcusPutKqGYfB/6cUD83x1HAWrkFovtN9Vjk=;
        b=WbS6jSOIPl6vNITqkmP4dKIDfFf0m9XQ5ZEukdcWXUo9e85QZ2Gv4BqwrfYMhkUQOz
         aC8B3YyXj7iaFl5BRoMbijguKE/1mgmQQz8aFPLcjmEqSMdoKaEix4wjUOLkVF54fho4
         jg854SMHpVCtqi3t1pGrRpkUZ/s8gOVz1YB2b3AXT7+4ZYuXMfqmqYlgAh4XUKBFZUsU
         cbmrvR6bA3YhPA4vWy0AGRw7y9VK9Hl9003UQpHoLK4YNvp3nIjlq5JPOdzHsaYJo6B/
         feBANOotPcDOZhPUIxfIjLWLO4CbUbBefWWMwft0PZAkRGSamMaGPhAYLVGJCAo4NUK4
         RaLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155198; x=1796759998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMOX8R8JcusPutKqGYfB/6cUD83x1HAWrkFovtN9Vjk=;
        b=UpEsSNYpiXFuutbOcYfpwKgNZPHJkFqrzmwb5YNEnohdJ/iVPHkNPlU/Ffea0GOLwx
         8NkocxF9QSnnyOUebQe17Ge77Oa3VnZDgNgeJquYJZbg43hcck/KXpgulGe41Ph+swM6
         IaoK3mrfSwhnjNcUu1V4rxNGCVG11Tg0lx0SYUy+CDmkLPajkuVOKXFaC6Y8m5d+Vf1w
         OZNgjUoVdr/+CKzLalKXbbrjWPWvTJ3P/Gq/c6n58KhpyxIG3ZFkjtlcn4FbYh3wkBil
         Z65zcwq9QgmcN6dKOT0cdEh6QdBQH8eoQMi0H6mXq2kVu+roys3g0wU1QbYNT4AGM9hm
         Va5w==
X-Forwarded-Encrypted: i=1; AL+hErGOi3HCMZJwScEBGW/sldcLzdlerRjFmU4pOrekpFgsiH5gWLRPwfKziR7BjBXiQEdXpENWYXDMja0H@vger.kernel.org
X-Gm-Message-State: APuU4Z9fEiJ8/u+ugzfaPynnaz644NppArHi9CtAIMjfttHV8dpmYH1g
	UEzfs8czoywET9IOfUYUTxLeGLWPQuMrSUIQLBDC2fe4rY0VEpHuPCCTOThPjcDLIWEiRc/Z3HW
	3sIR9AIKj2MOjgwg86M6ld7e/8ykCMCkT5Jfn1uzM2ZhFxi7HayhKfpOiWGGw9r/Pv5bx9iu+
X-Gm-Gg: AZFdTZf6x4ZihKPf6wGfKb+agR9TQcAiBiNp3J1mAWdCuaIV9WRcmVD53GFuLyluSCj
	ZznTcRpQ+DJ1/B+iraQKQsOyva5nUBhEG10z0EE/P6g/6tmt5tx4S4tctSkMosl9biDk9K0w2/H
	iHPQ6lYwLlfEnVfMchJ71RIhZiBnQI81zbS6+cDrunToTRKMU3A2z3GcmTWZYGULSydx7TSAdcm
	aEdKO5f33RoiVMjZGviBLSMoecxjKPr+jE9d32WTKx+EUv6tu1Kz1zbnvmrEEUrPw6YT8FfpfVm
	zhtRMCQb+y7SLv+815QMqSYqv3XA6cm1XbTa+weHa6CLhzv45KgNDUVukTAxv2H9piJSV/KSbNb
	LHXLt2FRVGcZrhb9TMflFXaBNbSyn/XXHiYZDTQ/8VOGQd/qnyCGmFOrD6/KaqJI8mDYuXGXZwW
	p95uY=
X-Received: by 2002:a05:693c:6010:b0:385:2057:eb95 with SMTP id 5a478bee46e88-3857073f2a3mr47846619eec.31.1796155198245;
        Tue, 01 Dec 2026 11:59:58 -0800 (PST)
X-Received: by 2002:a05:693c:6010:b0:385:2057:eb95 with SMTP id 5a478bee46e88-3857073f2a3mr47846583eec.31.1796155197589;
        Tue, 01 Dec 2026 11:59:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:57 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:14 +0530
Subject: [PATCH v2 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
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
Message-Id: <20261202-nord_ethernet_serdes-v2-4-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=4958;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=MvLeSNt0oPWMmsvbAb2GekK+9IKo3eumJe/q7SxefjA=;
 b=t53RwkLPgqnvPPy+9+vqNHjxsoXajkK1s8lCFsxZ+qJ6Dj9hAaSckyJ4baMhout+VKtD4uhvs
 YsaFaNJl6POBezM539lWSrd1TmiF5Eaf1ykPJJyFe8MA/6vq0Bs/uTs
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX3CPJGGaNhkIh
 RMTB7/oVYP6nD8VVGo/mZDx6Eg2SLUjfe7wPlKtvcroGRvG4TlX9ry+VdmUhTUaga/PlcBlR3i9
 4JpKKYBQBNzqOLXQUn0fprS+X+GtkHs=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f273f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cQKIQBoqQgeLGVT08DUA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: RhfOL38tNxYakqGUVOsEq828QcqjQNie
X-Proofpoint-GUID: RhfOL38tNxYakqGUVOsEq828QcqjQNie
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXyvb9FSlbUADI
 ix1auxykYq1IiULNKRO3O2jASnFHrhh6JaiazabVRz+uplLTHirKu0u50/a/fuVklegp0I+BFTj
 MPJMeFqjOGL45yqszRGyutkyP64PMpGlWlE3R3FmX3ObU4zMuzwLM6rGcU1JIf9NkUacgNjOgQd
 QISX0PEsciOnuEYTLw6EPrhG6fa9FSYWaNlyMuy70wty50+8wiih6ftcfecYsWheMQi68tItVYY
 0FthymOyO3M/PcCXpbAJm19PLDEPoT61lvQfxzS34VhHh3OQNBJAfhpAB2R21C/VgxUF7L4fm/8
 qRw/t83vQ1DjyNcrUJ6G1GHkuvYfzYwWNU73Ix+EiRT6+nEJkQEAuA9u8YPKXXDC7i1iS4utQsq
 vM7TDK77bnc8pZrri74Y2n8uuQD0+w3Bvrjw3KK1Jon2IOwAEfF+PaHSX6HL3NUAHMLYkXddxRg
 IGsyrYabsBw2zjuD59A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010079

QMP v5 and v7 use different offsets for the COM ready and common-status
registers, while the Ethernet SerDes readiness checks otherwise match.

Move the polling sequence into a helper and supply these two offsets
through match data. Populate the v5 offsets for SA8775P, preserving the
check order, masks, timeouts and error handling.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 92 +++++++++++++++++--------------
 1 file changed, 52 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 25e49f2b6824..2aa32870dd69 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -39,6 +39,8 @@ struct qcom_dwmac_sgmii_phy_match_data {
 	phy_interface_t interface;
 	void (*init_1g)(struct regmap *regmap);
 	void (*init_2p5g)(struct regmap *regmap);
+	u32 com_c_ready_status;
+	u32 com_cmn_status;
 };
 
 struct qcom_dwmac_sgmii_phy_data {
@@ -49,6 +51,53 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
+static inline int
+qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
+				 unsigned int bit)
+{
+	unsigned int val;
+
+	return regmap_read_poll_timeout(regmap, reg, val,
+					val & bit, 1500, 750000);
+}
+
+static int qcom_dwmac_sgmii_phy_poll_ready(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+	struct device *dev = phy->dev.parent;
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_c_ready_status,
+					     QSERDES_COM_C_READY)) {
+		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_READY)) {
+		dev_err(dev, "PCS_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_SGMIIPHY_READY)) {
+		dev_err(dev, "SGMIIPHY_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_cmn_status,
+					     QSERDES_COM_C_PLL_LOCKED)) {
+		dev_err(dev, "PLL Lock Status timed-out");
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
 static int
 qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match_data *match_data,
 				 int submode, void (**init)(struct regmap *regmap))
@@ -246,20 +295,9 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static inline int
-qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
-				 unsigned int bit)
-{
-	unsigned int val;
-
-	return regmap_read_poll_timeout(regmap, reg, val,
-					val & bit, 1500, 750000);
-}
-
 static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
-	struct device *dev = phy->dev.parent;
 	void (*init)(struct regmap *regmap);
 	int ret;
 
@@ -269,35 +307,7 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 
 	init(data->regmap);
 
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
-					     QSERDES_COM_C_READY)) {
-		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_READY)) {
-		dev_err(dev, "PCS_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_SGMIIPHY_READY)) {
-		dev_err(dev, "SGMIIPHY_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_CMN_STATUS,
-					     QSERDES_COM_C_PLL_LOCKED)) {
-		dev_err(dev, "PLL Lock Status timed-out");
-		return -ETIMEDOUT;
-	}
-
-	return 0;
+	return qcom_dwmac_sgmii_phy_poll_ready(phy);
 }
 
 static int qcom_dwmac_sgmii_phy_power_on(struct phy *phy)
@@ -448,6 +458,8 @@ static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
 	.interface = PHY_INTERFACE_MODE_SGMII,
 	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
 	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+	.com_c_ready_status = QSERDES_V5_COM_C_READY_STATUS,
+	.com_cmn_status = QSERDES_V5_COM_CMN_STATUS,
 };
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {

-- 
2.34.1

