Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597429;
	b=utrZp0aEtUDKLZLf1w12rM3Zmff2/yps26md6EAoqG0TKVvXY+kl3ZTSoNU59od8Qe9m
	 1mjI0674i5hNq6LQi2Pq765ZB+1DzM1ZWW0ogW1X14FXdI0scysR6SK3GFz9dedGKUvIF
	 gYAG4lzEmWthKRTBxay1DmM/eZYyS1wnLDAf3Q8kjaXbXiATFPi609CoYErjA+fUsq5jM
	 Zh1K3A2FxyRU30GuwGsq5K5Lvxb1ePURgGFFsfv7BovQ3VrgxwMr07poWnt1jNV7eZjkX
	 KqqxQvMmlKUvoUE0YHCEdHkiQLJOM+tPhCVjUkuamVjW09mTRjMwJLXhM13E+6DBA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
	b=IvMUeUPN3foA36QgzXQ5+a0nnNLUEE+zWxjvX5Q6LnU8u4kYjiQ4evUgqgZG4sHi1cRS
	 20PLfqZyuime1agMU2d88igUBzazRAnog1uVmxmKLeL/qyz/G8rhHPh4oeWgfEc8uRK8f
	 N+q2UHMNGCYPr2hsQpf1D13vXCU/69csMjFSR5MJw93btAKIOO+BAKIXUH8Gr/rflcdDF
	 luQA7ORAEEwuhOP1DCrOMpIf9pXup6Qld2QSH50gKOs3Qn6dn0Ru/TRkkiG2QGo1PpXPP
	 fey4kfMVirluve9fd47FelJJBusAEfpgo+/nR8iFTs9+GRXtKPdu/R1YaXgmf+bQsFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7XbitaM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OR/279qx";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67748606A69B
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67748606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I7XbitaM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OR/279qx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmlZ3460811
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:37:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=; b=I7XbitaMGEuQO4Gk
	hHSIim0q8AiLtH5hp7FxXbUOV5NBADsdVETIysmdOipyH6j4AEzvT2An3gtMSmRD
	zNu4qt/AM10Xyik0xMsuRSJMimoYXyHWDXypjEn6uZf6hdWaOKTu3RNOOQa0LBv+
	Wx58NvcICvekgslZ1MugQDvzx6h49b/9zqq8edS2g6Nx0X2Ek+cbRkYHLDT4VGPQ
	2Y5nQS0gdu+lYje/kj+YBN96WpepbJXawYRFYYuM/TGYLLLCskPfi/JdDNDpIGcb
	7vQQq6EgF4pGkbw7Ih5BSaWk16blWWuKrrdUxGEUXQI2arRz+3ANWGaXmR4ilWJu
	vBKDew==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9g50-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 12:37:07 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9872d437fso1600857a91.2
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:37:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597426; x=1798202226; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
        b=OR/279qx4CbbaN0P/4xw//AqNjrEpUX5oQ2LMaEJJ8zoId/QmC/6F6oMHYzBTsIsfC
         qwg7sGbhzmlB5DKSJBWqQ4UoQshagkyVcCQ++cfJ+YNtx0sG63fwHA7gdfiO7FspO5aY
         gqDMmpiP33CNjflH3dERsGbtDGBQVbofehKnMdzjErR4JoStk0DKTP8a321WCLJ8DLhW
         YHFZ9i6zLRIodq/34XQvcIZEygx5ssDVu0pFOQ7xp0KTVW3+LNzVj+VfS4kNw0CPVBLy
         +gqEKJ4/fWepBqMCLGHT0i2VVG4g6Uy5BxOMaiZQS2u452DZPdMEruJrc+ynUvXnZXMz
         Q/OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597426; x=1798202226;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
        b=oqFPq40p+O8MRegBfg0StNbOB1WbS6O0O4gij3Gpi1ezSPD2D0a3VQy3akxVkUOFPr
         svB3q/Tvmzqx8otvmcqWHgWb6g0V1dQLd9o3WxGCcSn/rXnOo3uMka8zsNEs81TBDzTI
         PGEn1ckCTPM4v/cWLSRdnbuS+2JDWWi6mWEt3amjXosMdzImjWCliS5x5mpCq+ppAX2T
         aI/0uwLOW47awcFJeUT8Ch0pT7fR0ieCPOJIsdRRO2mX6wfM22XfaZzRrX3Loz+qDzuL
         zDOBdHAW/XQqi8iXPzVrMyoCyycbAvaWjHocnDi27A2wEK/7WeM44h3pqPfZ8B+/ce6P
         dYkg==
X-Forwarded-Encrypted: i=1; AL+hErG4Wgh0uFbpCjY8ygfWY1TEgD2rY8SkkRoIUvcdistTF9xfHsrducU97kx2/5s5+u+KiMTFe0CUzIhM@vger.kernel.org
X-Gm-Message-State: AB4q+uEUOz/KFM+r52Y4KurQ5b8ij0xWxxvEE1aqlhb5fy1979bp7qla
	5kFZCDH9JlMGfqZ6VWDVmoPklG6oE+wrrgQk1LSq3ITwFV0P+FC6/xZYZUIBzeBCpyHNH3clyTI
	W6ueH6UwpiYxS1CJ2CDBOABtomL2o8Lqgehp1sN9hgdaNgNrRsdSO1uTCmzDbdPX59s2+M7Sq
X-Gm-Gg: AZFdTZdAb6XVIYrGqvDN7eskQROma+jIibpfFDOxuRQvNE32Uu/mBfZ6sPQTKX6tvjr
	UPlhTpgpd3a1SfzLcp12BjL9wxiuZQn0elI+gkOXUD1p/i68GDo53JS39ap4mS1ByspAHN3FkMw
	tkDbbGXFkABogypjPnNF/bq6Zs/LEAT9paDVTM644RbSnzvgL98p1T1pCmJl82VWFJp3QAfe7WL
	1D4yDSE2jcTHGf0Tk4aWId5AvdnEy8zNNUdTwMDDb3n1qXBlwKuthL2jmYIfyeYucgfQs8PyYEA
	QEZ+RuYYEq0EcoJ9FwHFrC2Ylc1tMQwvePZyYuD3vyblXr96P2GcLJKLgrrw2R5AV+nqUQnPIQh
	6FHRqtWHR3IMLP16+x2zkN3sD0vk6Pm1628Nca1/qhHxBH2MwP+2y3VGGUX5CQhlyB5AdeDjyVM
	qmpDNrD9tzrQw=
X-Received: by 2002:a17:90b:2ecd:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b96fe68aecmr4591021a91.7.1797597426155;
        Fri, 18 Dec 2026 04:37:06 -0800 (PST)
X-Received: by 2002:a17:90b:2ecd:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b96fe68aecmr4590993a91.7.1797597425683;
        Fri, 18 Dec 2026 04:37:05 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:37:05 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:44 +0530
Subject: [PATCH v6 09/10] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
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
Message-Id: <20261218-nord-drv-dt-v6-9-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=11431;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=frGa1ZhdOKabzSRvmJ2tzxonnc5jEfEsozrgNQb7mhI=;
 b=DJ2BAvddCsyvbRC9CMxQSjkADdkuLn5iAk4r0lYJa7KyuHwlWL14cRBApKHjL3qvDdIFe0un3
 A0phtXSDdZiDu9iC/grlOoPDz8GCH0xf/RSQ+vwu9ZFnajC0fp7ADDI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: eKZ00CgBVH7JM95VOvKe2rSzcCVSPDMU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1X4FaX0EYPRs
 eiSXIheXwHLRJPa30rIlmagKLuFbtFLBoK9DBpu6k+SIcSsDe/NCtJWa4QDVnKSTOoFaiYtFDlA
 7jg/JKI5XM1t6QNy/EGtoVnHV2A3CVg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX0IQJO5EdALbM
 1KDsEnP1KLHFZKzRMYb5dZC2xhSJJtve3lJfxNlqJKosTXq9sb0RzdEnqeYR8nFtbfMFbPW1KHn
 l+OIawKiB4WWoWVm+qP5Mzw7d0H5X+sCtPGLdEdvR2kw6XFZJqkXgnelOt2CcGp4ojmi+JTcaMy
 kYDTYai39ynXDE21caV8qYf/ZHtDiuiYwEAR3VKwwVjvkCK47c+eb3zL4tjndjMPBRWfRbfY64W
 JCXK0VfDNqWmd0DJRFK+J0/RAnHB3kwHIcU9KEsqci2UQkf7gZ/dHBUt8W7IwmerATlnNbahEQf
 JFKZNRl9jJgeCtNuDT711ylUUqBfPu5XfNkqiE29GyVecZT+Ps5Jo1jlFLw5l1AlSUozjA2f4+q
 MTgQZtNg3iXMExskmLvbw+5PLHtn06e0Bh9Lc76hSoKLOWb3WR8YwTDv6pWuN22iyby4FEOZvOG
 b42YsCVcL/qGKImOkaw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2528f3 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=gsmNp1BrZOxqyMHOyuAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: eKZ00CgBVH7JM95VOvKe2rSzcCVSPDMU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add tx_res_config() and set_voltages() callbacks to phy_ver_ops so SoCs
with different register layouts can override TX resistor calibration and
TX drive-level writes independently.

Move the RES_CODE/TX_EMP and initial TX drive-level writes into
qcom_edp_tx_res_config_default(), which is assigned to all existing SoC
operations tables. Likewise, dispatch set_voltages() through the
operations pointer before falling back to the default TXn_TX_DRV_LVL
writes.

Add phy_status_reg, tx2_tx3_lane_ctl and bias1_en_2lane fields to
qcom_edp_phy_cfg so the power-on path takes register offsets and the
two-lane bias value from the per-SoC configuration instead of using
hardcoded constants.

Parameterize the TX band register offset and its normal and HBR3 values.
Keep the TX band writes at their original per-TX positions, before VCO
divider setup and the PHY reset sequence. Populate all existing SoC
configurations with the current offsets and values to preserve their
behavior.

[BK: added per-SoC voltage and DCC hooks, with calibration performed
after PHY readiness and before clock setup]
[QGenie CLI: assisted with TX band parameterization and ordering checks]

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 98 +++++++++++++++++++++++++++++++------
 1 file changed, 83 insertions(+), 15 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..dea435265bc5 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -82,6 +82,9 @@ struct phy_ver_ops {
 	int (*com_configure_pll)(const struct qcom_edp *edp);
 	int (*com_configure_ssc)(const struct qcom_edp *edp);
 	int (*com_ldo_config)(const struct qcom_edp *edp);
+	int (*tx_res_config)(const struct qcom_edp *edp);
+	int (*set_voltages)(struct qcom_edp *edp, u8 swing, u8 emph);
+	int (*dcc_calibrate)(const struct qcom_edp *edp);
 };
 
 struct qcom_edp_phy_cfg {
@@ -91,6 +94,12 @@ struct qcom_edp_phy_cfg {
 	const struct qcom_edp_swing_pre_emph_cfg *dp_swing_pre_emph_cfg;
 	const struct qcom_edp_swing_pre_emph_cfg *edp_swing_pre_emph_cfg;
 	const struct phy_ver_ops *ver_ops;
+	u32 phy_status_reg;
+	u8 bias1_en_2lane;
+	u32 tx2_tx3_lane_ctl;
+	u32 tx_band_reg;
+	u8 tx_band;
+	u8 tx_band_hbr3;
 };
 
 struct qcom_edp {
@@ -383,6 +392,9 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	if (ret)
 		return ret;
 
+	if (edp->cfg->ver_ops->set_voltages)
+		return edp->cfg->ver_ops->set_voltages(edp, swing, emph);
+
 	writel(swing, edp->tx0 + TXn_TX_DRV_LVL);
 	writel(emph, edp->tx0 + TXn_TX_EMP_POST1_LVL);
 
@@ -645,6 +657,20 @@ static int qcom_edp_ldo_config_v4(const struct qcom_edp *edp)
 	return 0;
 }
 
+static int qcom_edp_tx_res_config_default(const struct qcom_edp *edp)
+{
+	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
+	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
+
+	return 0;
+}
+
 static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_power_on		= qcom_edp_phy_power_on_v4,
 	.com_resetsm_cntrl	= qcom_edp_phy_com_resetsm_cntrl_v4,
@@ -653,6 +679,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v3,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
@@ -663,6 +690,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v4,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
@@ -672,6 +700,11 @@ static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc7280_dp_phy_cfg = {
@@ -680,6 +713,11 @@ static const struct qcom_edp_phy_cfg sc7280_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg_v3,
 	.ver_ops = &qcom_edp_phy_ops_v3,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8180x_dp_phy_cfg = {
@@ -688,6 +726,11 @@ static const struct qcom_edp_phy_cfg sc8180x_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v2,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg_v2,
 	.ver_ops = &qcom_edp_phy_ops_v3,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8280xp_dp_phy_cfg = {
@@ -696,6 +739,11 @@ static const struct qcom_edp_phy_cfg sc8280xp_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8280xp_edp_phy_cfg = {
@@ -705,6 +753,11 @@ static const struct qcom_edp_phy_cfg sc8280xp_edp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_phy_power_on_v6(const struct qcom_edp *edp)
@@ -898,6 +951,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v6 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v6,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v6,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
@@ -906,6 +960,11 @@ static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v6,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_com_configure_ssc_v8(const struct qcom_edp *edp)
@@ -1031,7 +1090,6 @@ static int qcom_edp_com_configure_pll_v8(const struct qcom_edp *edp)
 	return 0;
 }
 
-
 static int qcom_edp_phy_com_resetsm_cntrl_v8(const struct qcom_edp *edp)
 {
 	u32 val;
@@ -1079,6 +1137,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v8 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v8,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v8,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static struct qcom_edp_phy_cfg glymur_phy_cfg = {
@@ -1087,6 +1146,11 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v8,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_phy_power_on(struct phy *phy)
@@ -1097,6 +1161,7 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	int ret;
 	u32 val;
 	u8 cfg1;
+	u8 tx_band;
 
 	ret = edp->cfg->ver_ops->com_power_on(edp);
 	if (ret)
@@ -1119,23 +1184,26 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	if (ret)
 		return ret;
 
+	tx_band = edp->dp_opts.link_rate == 8100 ?
+		edp->cfg->tx_band_hbr3 : edp->cfg->tx_band;
+
 	/* TX Lane configuration */
 	writel(0x05, edp->edp + DP_PHY_TX0_TX1_LANE_CTL);
-	writel(0x05, edp->edp + DP_PHY_TX2_TX3_LANE_CTL);
+	writel(0x05, edp->edp + edp->cfg->tx2_tx3_lane_ctl);
 
 	/* TX-0 register configuration */
 	writel(0x03, edp->tx0 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx0 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx0 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx0 + TXn_TRAN_DRVR_EMP_EN);
-	writel(0x04, edp->tx0 + TXn_TX_BAND);
+	writel(tx_band, edp->tx0 + edp->cfg->tx_band_reg);
 
 	/* TX-1 register configuration */
 	writel(0x03, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx1 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx1 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx1 + TXn_TRAN_DRVR_EMP_EN);
-	writel(0x04, edp->tx1 + TXn_TX_BAND);
+	writel(tx_band, edp->tx1 + edp->cfg->tx_band_reg);
 
 	ret = qcom_edp_set_vco_div(edp, &pixel_freq);
 	if (ret)
@@ -1159,15 +1227,9 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	writel(0x00, edp->tx1 + TXn_TX_POL_INV);
 	writel(0x10, edp->tx0 + TXn_TX_DRV_LVL_OFFSET);
 	writel(0x10, edp->tx1 + TXn_TX_DRV_LVL_OFFSET);
-	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
-	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
-	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
-	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
-
-	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
-	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
-	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
-	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
+	ret = edp->cfg->ver_ops->tx_res_config(edp);
+	if (ret)
+		return ret;
 
 	if (edp->dp_opts.lanes == 1) {
 		bias0_en = 0x01;
@@ -1177,7 +1239,7 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 		cfg1 = 0x1;
 	} else if (edp->dp_opts.lanes == 2) {
 		bias0_en = 0x03;
-		bias1_en = 0x00;
+		bias1_en = edp->cfg->bias1_en_2lane;
 		drvr0_en = 0x04;
 		drvr1_en = 0x07;
 		cfg1 = 0x3;
@@ -1200,11 +1262,17 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 
 	writel(0x19, edp->edp + DP_PHY_CFG);
 
-	ret = readl_poll_timeout(edp->edp + DP_PHY_STATUS,
+	ret = readl_poll_timeout(edp->edp + edp->cfg->phy_status_reg,
 				 val, val & BIT(1), 500, 10000);
 	if (ret)
 		return ret;
 
+	if (edp->cfg->ver_ops->dcc_calibrate) {
+		ret = edp->cfg->ver_ops->dcc_calibrate(edp);
+		if (ret)
+			return ret;
+	}
+
 	clk_set_rate(edp->dp_link_hw.clk, edp->dp_opts.link_rate * 100000);
 	clk_set_rate(edp->dp_pixel_hw.clk, pixel_freq);
 

-- 
2.34.1

