Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574192;
	b=JTnnzOQoGvSgwRyUYC1bNAEYUqIlC5NSjbmrnDPb5tHPNnOeYXy1MUFnsqkfZNazLQT5
	 hx+7oWa2iTT6NJlz5z5CCvaMymhEFoH9RnUrikwreBYB5xFsDLaYNZhgc/Md1TRCJrJeo
	 4wXe5jIPQl31CfwDmcVv3SJr6T2koGq/QiVJlYmqDsLs1GkDIDvIoOSMMKmfLvgO7pik5
	 Uyi9vvwCBG8eNieHxDDHGrmamvQ99CZR72Q/rXA30/WftH8dVRfNx1+lud5zkNett3mj0
	 lV9FlKk7YwGXSNApDAlEVpBWvuZIyXdUkIu+JpjS3Xuj18GGeLT+iKds2rdPt6rS6Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574192;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
	b=YEwliHBfG7VaqMsi7G3fh+RvsTFWjEubI9Af/BPDvebZ1gku08+/Qk8xAr6QoTYBXG6Q
	 0i+GHs7p/jURBkVESrRchal/UmGTxW2XkuB1f1oH2Zl8z9GSim2zZR3jClMIahWfI/Wp2
	 BAV2256ALQTNW960XLZ4ruh0eDcwXr7gcRmAkwuZvPZbxElqptpgHywOVsqJS7+uS5Gxr
	 +oPzmKLn4HhhJr/RBvpwXr47xYJLG/oGdZy/lCoswNPwml9Q/mdvteflvJi5ZC99hRjIv
	 SGXY0sx35nrsEdW3S/btvjClkfk7rwlssPEi3jdzmQGLDJ7HRoalsEf9/9IwGUS2fEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DM1SqYpc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWIiP91R;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D34DE606A32C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D34DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DM1SqYpc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WWIiP91R
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bY913234056
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=DM1SqYpcWUBVXwDD
	hHBm/vLegkjFlbmHysgbaH4QrLSfGwwyhW27GkkjKLigjha2yYOhH+aViJQHja04
	bruXSC1Hz07I1HnsIO7EiG/evNgHtl5qgAqUdFGbCe/IqL8KiFJTeZ4IZPmDPhzH
	CB48Ef/9YPMfRVzN0mUkmGgI5BNAMqzGXDqqaZJt9bmLeBMJd6zZS0NSyq3sk+Be
	BLl0j3d2QVc7BxYfrQmzuQsSGgfWEi7NEjg39o/aWpr1lB1aA0JaYrjvF26ow7NQ
	0+uj1U/9nWB2+6aCvZgnidv/ijvTB1N0wBYNTDHvrtN0UzgEfc94JKkYNRRIdth8
	b8KHXg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u93x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d3232fso278639985a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574190; x=1798178990; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=WWIiP91RAXwXszHx5COW88hKdftKzk6ha5lEtcBklEpeUnxJWOOWa+Vt77+Ly01jr7
         T7d80PGYGvVdH2ce3ZwB29jujcHBQFLL+emsU2qfKlZ7j2dggYHTjzqBCpekB0ut5R1T
         Onu+d7CrRqrqa7vUMgzoQslZznU5SN5x6sBIdFZZsjpV7jILF7gt3adnPeABojWBH0Bj
         tKkanf2zGxRDBQ9eq0RTtydfMZ/wexH1z1c8EhEvw0O59GgYwFIDChTNNiHpy/kE4M07
         NQJC9UmNYZIR7KdTHSksM5cE/i6T+dAEmHrcb/PjlhL5RR1sugQ74z0yxag3x9qCgRMT
         rIkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574190; x=1798178990;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=N5ieOJHCkNL74uSU8Mg7szq2xuBLHRwOhMhRxasACMatcAMJE0y1D/fQhY6mDIgexW
         C/cEAgbTDc6WIIxoyrX/vmROnyNP4eBo+6dlZ5S4Td3LeyszNEif1C4SQibN/xNHS9d+
         WgzvrZn3FECgdGAsSb41oPlLgtSA6D/zp0HwncpLNdYyhw409l6iuBdY8b9v6DVP2u+v
         Z3b+qe42pH4G/Qmbhu3HskG+uOq9MHLmUZEE+4G1L8v1TZQj2Dx1e8FB8sEJ+BU25rK7
         8+AKn+TcTMHR5gHf2YCHECJffyB1E+gHCuKALIbgTud3Slo5Ro2wqOGMBNq1LLM6H6WF
         BpAQ==
X-Forwarded-Encrypted: i=1; AL+hErErcegp0lY+Emq5yyOQ4GXR/I3j9jcRiAZvu/xVxCpw3+iy22GcgxxvmLku61PlNFsrIQ+ICHmdcZfO@vger.kernel.org
X-Gm-Message-State: AB4q+uHpKMHQDhzVRcCORRgzFmi78iiBZHT0Cyamg5tgbv/6nLtAGm3n
	kR1Z1XB0OD8WTF4fXe6EOf6kWUA1iJ5zYHmkfn9b9OblI+wFVJIsqG7wp7EA9Yn4D4cJrnpPL/U
	bk+E+qihi5MdAVQLapjxXDIuPqCfOflpjKvTu9igMlmCjYgHBDhbDV3vsSehiUhuA
X-Gm-Gg: AZFdTZeiDry0XjFMV1fc2VfJ7rT7ootg+RwujBNCbqTU/CYpHIbww37wnpaWmFlnsFe
	FxR7MosyeJcNiRNwGVUkc7TunYNgdaL9rTIJLpVmSQwzumL9UYRFs8sGbr2QGavXEy0rDoNxIB3
	cbNwoAT3xj/NnwW0hcyrzdnnED/TpqaFpoKjjJBvO4UNWOE5FoPtVHr8dTigdo9VC5zhSevMJ3s
	pqxHCgGINeJMr4KUvbkidypa28CchDtDzqDjzZ6FDhS59b6Fln8iAbnl80VlvG3EmwoRN5oyFYk
	28aNq884RfifLhLiufPEv5mJRNNwHI6kCzWIcyTgUomok8/95ZmEy8CL7ua5t/sFCO6k5V7sYmr
	8Y9vBIZhXq3NEe0kSkRSabNDuZI4EZbEKf2C+CM86KZsbyKvuEdXTt/9cK9U9yyUwgya946iSul
	6w6uEpUsv9CzpdwJhI1bAoh+8YKfMLpIAqDJAISnZIDHAGMIMPXas5KFkJ+ITg1Cdp9NTQYx3f
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr608982285a.51.1797574190053;
        Thu, 17 Dec 2026 22:09:50 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr608978485a.51.1797574189474;
        Thu, 17 Dec 2026 22:09:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:24 +0200
Subject: [PATCH v4 03/17] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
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
Message-Id: <20261218-msm8974-usb3-v4-3-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4cGQ53jFWDI+50zvxHOw9UVZw7Xf0PP6YMe
 MLqpXtYtCGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHAAKCRCLPIo+Aiko
 1byWB/4i6cd5l2yW/Nxhgspmpj2LgpfUU9D8je2oS2VpReb+7KTU2hGHJ8tuDz1COtDHyOP2Pfp
 5U7Hwdd++ZQ4juYYnh8Mo+VxIs/R9oBWMHKjofGBQxrFlPKqIJ50P0G1H8myPz0ref+K9rUbotL
 bUrlYvbJb4dVVQHjXG+zcemkV0mZfdGbNt9PmDTfIk3pCAleRlWnBrTRymrOK4W0+BFJH4Y+V6A
 3tkBJ6FAV1BOl4Or8ZWOR4uqBOC3Yt2TIJu3+v/Cg8mY5zBmDbbSXfHyDlUyt9c+Bs3GqC2QW+s
 9C8zMkSsgCVUMquqGyG2Bl/YbUrpzMzgLRv1M3ZfTTGlpwuM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: EC-HD06jexyPufN_Pp9-lAiMUDQ6ut3K
X-Proofpoint-GUID: EC-HD06jexyPufN_Pp9-lAiMUDQ6ut3K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX9G4AeqR8UL7v
 xabxORdk0jXYuAF9RPJNS4rq6OQmH0JnmhrkzZJPBCIrK9y7npqNm9QVTMkQBEUMBX5RQho0GFC
 8KefN8zrIpcPGPz5oo/DrmegF71Nz0YA2LPZgwR5gTlKLmqB05w674XTKbvMwq433WZg3a0iEii
 iiDQQim78B7/Y6N8jxaDXsJp5GLMtg3IBt8kezapOJ4zoRHs8Nwsm2CBKNCXHFLtf388VClGDIy
 Q0T3AONe3u0zIh3+xeiVhK4tAJi3mg4PCNG1800MK4fzzA7A6+WXp75np8ZJkezT2e59CKlkdCi
 ZCojnVe0kfHS3uKoaCCruXHFB7Z9IiJ/V1YwSjMVTPyvr80E6OxMMZtCstPvh+Ml3oDUy+M2cAW
 3tviBtEdl1KDGsfB/YwMwtpPMqMIdRgcNPKbYzdJMQWKBi5gzC6ESDH3bQxI9WLTFNGibU1Wozt
 1CyV18gopDuCGj7SSlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX3PBJNO28ma/z
 K3Vz5Ipk0ecUM7FbprjLF9p1eIQch8HFG/Zznq5Hbg0npq2XRqEnGvLLKgIwzLfMfYvGRkQoPre
 CHPH5oyghdo2oKP2G45rNBZ6qcpn7r8=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce2f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180024

The SS PHY exit sequence tries to put the PHY into retention via the
TEST_POWERDOWN bit of SS_PHY_CTRL, but defines that bit as BIT(27). In
the DWC3 QSCRATCH SS_PHY_CTRL register TEST_POWERDOWN is bit 26 (see
the downstream phy-msm-ssusb driver for the same IP generation), so the
sequence pokes an unrelated bit and the PHY is never powered down.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c7e726d00edc..c41c53828f51 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -46,7 +46,7 @@
 
 /* PHY_CTRL_REG */
 #define SSUSB_CTRL_REF_USE_PAD		BIT(28)
-#define SSUSB_CTRL_TEST_POWERDOWN	BIT(27)
+#define SSUSB_CTRL_TEST_POWERDOWN	BIT(26)
 #define SSUSB_CTRL_LANE0_PWR_PRESENT	BIT(24)
 #define SSUSB_CTRL_SS_PHY_EN		BIT(8)
 #define SSUSB_CTRL_SS_PHY_RESET		BIT(7)

-- 
2.47.3

