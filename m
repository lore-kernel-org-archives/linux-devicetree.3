Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380795;
	b=zVrUU5I5czD3CF8BSB/MQgnQ+012bP7iTnMaKssF13MaOmcCr83zVO2EXCw/9pJCiJdA
	 GG/plJ/0U5MhHUuElwl+fgmQ/b3+hI130qYPxv8wVp1QMYbojG/Q2BeE0miCwPC5PCz7D
	 WKvaK4jQS1eOuhSmGT21XgvmA9XqSBRHipOcukIZRxtSltJc2c7kEPecC5OoOJYim1xPk
	 3MvUg1r/QB7qWRgD477zKZk3RhM3Qwrk3cNQNiY6XtKRH+ahVNP3cVtw1FwWyFU6eGCBH
	 TyAFjKDAwRXmZEHQY3RDQCFvv/dN10wLxlsL2jyFs7PlVa9ftR73YmsAo8TnE67wHeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
	b=1ny0LIhLLdKAy3REzCxxAseCDqxVUAv852Kw7Gj9hWkbe4Hee7k4YERrDleqV0fJDBnm
	 hrhZHHAMoKu++U+/g8i7Ef2NzHpcc7pvFy1que9Z//i3l87Z3SFGNnzX+mwZGQuQBV0cO
	 PaDCdjw/qzc297OcHsbQu9J35UnQ1h9cr5lLUUW+/ukv1JOv17p4bxovBS+A2aTauaEo1
	 aQ+xIqb5xYkbc3u4nmSeI5NgKazb1LzOb2UOuEaKpRka1kuUzY8vV0unxAXi7bnLtGKke
	 0J4jSAll9QZbx25PO4nYyBpg1Hh0MHiH4+8sgu2byKJMfreUYJ7uUGhCqF4ZtcWrP5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+CS7QZf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SahqPC6n;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6BB6606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6BB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+CS7QZf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SahqPC6n
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGPDi3683770
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=I+CS7QZfFNb1B2x3
	gxgKk5A61hWLquGBvNvOPs5z9nBBHRmsBM/++CKmCwQM/Q94+bVdj/NhC3wL27gq
	7N5GXq0CXhy+U57mplf8KIWKxF/u++rhCzTIVkglgwHSzAhrVqi7gbSuOr72nBrz
	6wcp2ZnwuuJRn9jXF4RjzFcTrFFyQT0hEA1uj+fHAUTeUjoGZm4MfCUFSdE8mEri
	8jy5/zcIP6FGdZAglIF2QrfGOvbsn8KulJLWzK0slguC1cgJfEcYGCPuaK+1H+u5
	oJkm5AaJJh7nKepAteynTIb3fBSCWgukwc/xSDiHpo5ip0CYwaQAKqVsHUdWuLda
	GrQj7A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wk6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:33 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eaf4e4f92so18679091cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380793; x=1797985593; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=SahqPC6n3GkKgdPFq7gpptW2vzUCiWGM9mw0U5xnokn5G4m945gfOAiNUd5L9pSFNt
         +TK4Ct6wefraizFie5xwdDMByU6uhHmXyrMSEwffybgIuzbMjWjI8GVLryBhNclgEWwc
         fH5EaIaD40VNipBvlErLqKiAG7cCUd+b85elWO6KCWJGWn/BE69FGSBfwrN+aVn+B/3L
         eoCPiv8DDaksThGYIbgg9QrQg9vOkupxELgnlHRg8y+/EF+lC6K8oMZ62e4Vqap6op7E
         FG/5igMZycQp/9t59F801xp0LdDSdCs5QeJ+Zmcz6LGsPp+vuOObEJGTpfjKM9qnWFRv
         4QnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380793; x=1797985593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=q8vbsog0uWQoiNlGOklXhka5TZMGL4ZMexEjeHN7FB4dnCjziEwFtLuMSGIkoMxq0O
         2k6VeoRz9KL3LrzfVDCnWSii8Zt09DHCMJAVliFu/h8RO8f4BMttDktOPVWOhaLJZmFA
         6ufIDZ6pbHB9oNw800DvnAU3QGoyajm5YiStqjDchACHtRAf67VO4cLnYRzGwtPGE3g5
         dMdko8+0F2j2fOWt2UzWSYw93TDCO+6J6yZq16FSTahP07LzP5x5sMFBFpirmeHpW1ie
         0KPARUJPsCBAgZXg3yxVJ2mC/1JgH0EXp+csvE23FLtk08l/lcI86NnMnZ5VPCUWh2pT
         FrcQ==
X-Forwarded-Encrypted: i=1; AL+hErH1uHR7cfcgiuEF9Rm+kcOaSF2kqKxsJz7kxNhOR3p/95bbOwN3KzXOGZ3uxsycZsrt7Xl3lR3N5XE/@vger.kernel.org
X-Gm-Message-State: AB4q+uGbFj5Vu5kapiKh9cgvxaT7VttNcwQ/p4xP83L9XKdooJZJwgcR
	UJk1rh0gJnVb5WSHOKt95qyfu5hXMrSbEVU2rygokNp6k9pIx61Rcb2b0aoIa/iNCg2Pj226+4W
	9ESX9chGO/0svSjveZNJsjdOhaqS2jxcTPd1bykIG7ZqxeZooc1t+4YznK/vNq1Wk
X-Gm-Gg: AZFdTZf7/O/kNWQXCf6ddcqKM8TIGyEHlxueNZLG0A2e+zAh8gFI7hUwyfmTMCuhKvS
	P/XTR9fC1DdDjDg3+wkLbM27NU2WlvtX4n32/S77k+7eaCrM/v08KJWIHSUI2LA5YuFFPVBp665
	JpgA8GcjOfULhgVAQx6ud4Zumf2k1OO8CZs1jiXjNnbxUf0NKqm7aCqmVKjsXGgRAzwMQQYLCxR
	Ypt+AWfE5TbDiOdJSAZZ2Z4Yg+PCQX7hID7YqW3SzevQTxDiSHb8E6DzgJR0ow2levacU9u+d2l
	y4kmdakMZE5CKn5A+3wazy68+NQ5yL6h+wVJVcapXnB9bPBGLOS1Vf2E8NTx3qUwQNQoGW5Q6Ga
	R0j2MJcXWj9+HTwTjmIChnFZjtpxwgABB/QKre0u4nX6ad94IC3IO18TC1M6DJIrwhKcNTNJdeg
	8ONLYNtDYZXEAq++E4SctAsa92hD1qbqrRl7ARudJLJRmZyZgEQDmTpQPxNg6wpgInw6s6zJ6h
X-Received: by 2002:a05:622a:5c0d:b0:560:2787:888c with SMTP id d75a77b69052e-5603dcefb20mr17972381cf.59.1797380792955;
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
X-Received: by 2002:a05:622a:5c0d:b0:560:2787:888c with SMTP id d75a77b69052e-5603dcefb20mr17971861cf.59.1797380792283;
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:12 +0200
Subject: [PATCH v3 05/18] phy: qcom-ipq806x-usb: fix the SS PHY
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
Message-Id: <20261216-msm8974-usb3-v3-5-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqn2AZPDPPmk6CNh5RlxJBXMVTSC3yvNN00m
 QN5KDZEx+WJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapwAKCRCLPIo+Aiko
 1aj1B/dDQ9HJ4lIOiuV3RzgKecxnW8hJ/tM1tpoDyJ8pKlBxvzfpErQ4dzFJc532Kg+gGk8zr+I
 WOwl5IRsIhDKGjfQHSA0NvAv2x/qJrfFcc0CnN/4BklZKKtP0iIL6YPh22gCE+7i3iCmFyZSTBH
 83A0QeV7cypF8fpfUsn6c9N5bjAdkygcFYmcTfIpvVu6sx9jdJqgsETRK0+js/rNPvy1B1Llc8N
 1cyDw8eWFMLOE0lcr5DrjmaeLCyv9O/phPas7UeJBY2KIrXYeCnnQQur4KwKt2Xx0NzKEU4isIv
 LUiEQsnB5xjmAWXJEdBLP2SNAzRjQYSxwvTxbXHQ3YSlC/U=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX19SgT23XKi5E
 QNdtDxx7UCXoOCH4qIPzk0e73stgaXp2/pMul7m864j1dhv23MzOLOZ8tOVVxO3FVm7PzL/I3Fl
 9rDVNa8Mkx55PJseKvkeVqEQcwa3HYs=
X-Proofpoint-GUID: 1VxhqM8IcUD6xWhnR4eGeWyFhK8cWeEO
X-Proofpoint-ORIG-GUID: 1VxhqM8IcUD6xWhnR4eGeWyFhK8cWeEO
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21daba cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5C+s0dqExrqr
 OT08OPCWW6wrZkBM3a5Nzm11rcv+eCpqw0J0nak0ca6eR3FiSHo4ve82u6AlBL8BQzVlKtOqj8r
 rRbZo4QStN6LtIG5JEBEDLScKLnt0948kQOuEWs/lePFQDiuFzClyvt7pgsgnNfqmKfMm9a1GFu
 fHacCi3f7PJpKIrdtRTk3nJaLLpwMCdeqwgmS+VQYMoeDo9dL31QHw8HkxBc3Ry+iBCjVynq+Dw
 AvRQFPckUvqSknUQsAs7fV+IVVuvoqP/l6xT37Wl0UfBnMHzCj60vYioe9M1O9j/shiLgcNL4LB
 oNGvGtO3Q8Nrk4vqg5x0JMO2himQrLtzcb7BiTKOuDcGXa8JwlvxhhuXC+pXrLTS6hWFIIWchGH
 ZZYPfIr221rObmDRfOsoDaqLvpVWUVZ5XpaXpg64gsfDf/DWHu/hRX8f8WRPZMNCjx63mTe7cY7
 JGWQtqqKAzLWeZO8EMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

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

