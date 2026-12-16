Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380803;
	b=MdahCnnK5AxKQGoscVGWhDXNltw8QFttum5E6ii6tATO+wdSMxshU7Tz6KjyrJRPFxx8
	 9wMNc6Lph/4UiVmDVY0QrkDQNdlQnfByQAS9MLenBk3IxZB4NnGF3HJFdusZBvc11ocO5
	 JRIE2h9txG0o+SJ8U51RSyCYHmObb63LHbxoTDdPlHOzVcI2HeTspRTLO5+wFic0hR2sN
	 Y/aH6yIN9KJPK5UM5z/E7OOWvYOqEp2B7klAojGiTNBSVBZhyciKvHz5armNV3ZDrGF1H
	 bacYUt4LVQzYSX7mm7aJMgLzAGJyOBpWaK6xswlD8mzYaOP+Ql4UCOXSZzpZsSjBnKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tcIwNWiivgp4N6TsAPMD33aKTF6JJ2+Fq2RwLiqxCb0=;
	b=Ox73GBYkY/enGhMOHjber6QR3qPUrXfsUPPbhyHQlNuAX01RLRq+xZCFvCf6YVk9tWZ2
	 zOYRJIJrn9KFg+y1uDrmJ2CZg31nAc/8DDxkGRIUpviEgg6TDjr0eYze24UDLzxT5Nayf
	 70B1jt+QN9fnWb18o3nKXPBAJDUD8qFq/KLepV0XLRlLqgrViD/e5Q1IX5lTj8+Rl0XIH
	 uCvTKZNRM5YKOU/L+9RZQ1GOk9MVZtIEefoG4nij9V8fVsY5+tl8aK9/4bngjpRRpfgT6
	 7GeZJu61hGplfBFUO95I+LWZmUW7hRFLzRi1ZAPp7AFxLkB2GaZlM4D9ywfgGQW+seA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0XtPqQT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+Des1tm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F8D606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0XtPqQT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+Des1tm
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGusi1462261
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tcIwNWiivgp4N6TsAPMD33aKTF6JJ2+Fq2RwLiqxCb0=; b=L0XtPqQTLItn5zIS
	MEs3c/IheZ7j0xFbtNNfDseKFPW8f+bD15t/u4tELPg7rtBT3u+jTF4JBgJQwnSB
	TBF+MTjJuTvQYM3OMo15nXI1rzVCX0MeR5RRSsO9fJ6mDOeOHMuYZ9WKJgaPjQSG
	Gkq7nL4n0opWyeXZM3kun6sHCJYpg2AhP4qOGHQF+d5//egT4FtGLWTYo9l82C/S
	/UoaUPp9XEkaqNY7xuOpL8OJaoIUoBkZh/84kQb3hkR4VVtfMpi2772G+I+INvRC
	Mj30ZPVzjqX7ms5TylGOSwg3amdBBKgXrmYHCUggolsrmOjH3UnVKine5hj5jwFV
	aRkwYQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49qqy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:42 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f25154c37so24605791cf.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380801; x=1797985601; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tcIwNWiivgp4N6TsAPMD33aKTF6JJ2+Fq2RwLiqxCb0=;
        b=R+Des1tmLCHl5qpW1+MCFLdNFKBPoKEgcVseImZM2HAT7BMPIhJukZuZ9fqC/u+1Yr
         +ee9GaaH1VvQkNG8+gxSP38icJAa61r740D3rX+Boyie3eibE6KsstVfX/p1VlwkouPr
         OIr6WBnU2NvuC+x5QyGPJmLCcciNNXgOYkaLdtYf7UBrPXWLcZmFEYjdBTCeQVVCKUH8
         UEA6N4mc/cZfxn8cNihaPnIX5zDMqmqLWqMNR7zJduIXw4NFY74GmrRYsKsd7XEPgTly
         zRxssFT+ErOlCWMsjLalr1RFaSXI1jkV/qPC3tgowwqPQKnGny+L/0QLqtgB5QqI+lkb
         ms5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380801; x=1797985601;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tcIwNWiivgp4N6TsAPMD33aKTF6JJ2+Fq2RwLiqxCb0=;
        b=hxpu/EFA9YarU1UfEI9ZWqruJ9io+F/w3Acf9cDKRXAxXpwLYVqTFr9B4yqGST0OzD
         Or7uMfpyAOWtQtN2OOnt8W4KKbYfvYzz9qdIPPbNxHgJ5pCBClQm8xULJUbHN5A4Dp4H
         OqSq5wjWOiC9JafGkh1zkOupYYN78t9CXcH6AfacnoHd1NuR4T+Dxg7oBK4peLCWNIgC
         /VQH0JG89qfhwNybggdIMcTTSaijHV86nSJkrQGzGhUnOGscPeOfcJztluzkxhmEIcDT
         X93xKMVw1DPP0xC66GKCadZ73Vqloa6VA7MSGJMU8ATqrPY1pG72EfkG9/udOlPLBH5f
         PvLw==
X-Forwarded-Encrypted: i=1; AL+hErHDQRlAngqSzCMTnTg0JdjWz4ZwS+LMEUynFuYkICsON50dRS0u8LVLQJDhRgnl/Oc39DLJRU1DoJvD@vger.kernel.org
X-Gm-Message-State: AB4q+uFtp+AC6hXvbX/WX2gYF98QsraTrNaWJtUdE9lFIAUzuAyCBnrq
	P/gzr5KSvs0FfyZIqiSPsTUwNuX0odoPo7Tln8Vm6WZ5bVB6zEGHsbNuHYCmU8MYgeo4kTUghY1
	ehIsGg9M+w/g1QnrUGitLCND2npwky2qYd1zJQZgSUOW0mamq79XjDcoOgJVd5fgm
X-Gm-Gg: AZFdTZd2cY8RGonVWfoUfpKpkBXsmfstlDG4pr3+MvSFIXMtDtZRxlINMwGZw24hQBl
	8UBbukfQxqLfC5otLRHTYArHblRygFNwlDBynTqJ9PmB0I/5wQDX5Gk9dT5Lp8a+Q6cTfrFGuew
	9xdEoSXofSaf53wZoNE0lk/3doyhHA4A/AzjvOmLDYEd9ciJM2g1u08hyb/Z886BETqGQhzsk7G
	1OqzoTp6FRcWOAkL14BeVX78QSTTILDSrTW9qXbLSVXR0pCLesHey01Am/svJ/ZuLb6D0K0aT1V
	M9PKVL3Dawmy+s8T+XIkMuqe6SXca0DX3f0qqu6Mii0qnK58NII8VR22XXhneOqIQ2tAyrCtGn3
	0El05CWPp01cDCJN9Ot+sJGVqkzlxERKG5DT8wy0UlkmJ0ih6hMfGWGeFczJyK46c1kRMjtveN1
	yFDtVUB6KCdoyZ61FnUrKVuttJVtreuLRJ4c7pV9yupxWizsZlxIqG1dxqjuSyIhlR0f3zaB8Z
X-Received: by 2002:a05:622a:191e:b0:560:2a22:afbc with SMTP id d75a77b69052e-5603ff71a57mr6341341cf.59.1797380801153;
        Tue, 15 Dec 2026 16:26:41 -0800 (PST)
X-Received: by 2002:a05:622a:191e:b0:560:2a22:afbc with SMTP id d75a77b69052e-5603ff71a57mr6340761cf.59.1797380800585;
        Tue, 15 Dec 2026 16:26:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:16 +0200
Subject: [PATCH v3 09/18] phy: qcom-ipq806x-usb: power the SS PHY down if
 init fails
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
Message-Id: <20261216-msm8974-usb3-v3-9-22f424155c58@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3175;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=6BCJLvTK7yEtAGSS/+XcYQJvYiRS2pR8G2tRj8o/b9k=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqpGuyWlqzYqjmH69nO8l0Y08ta0g5VEHRpF
 hbE4kTbLrKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqQAKCRCLPIo+Aiko
 1aqmB/4/uJ1y9hS7qSxaYLmuaec2iZHHHnTDblWM9NypBLzK77MbxN9fPI0o/CoUKNrgxjQyize
 x3XdVVnuurL0YspG1Afl2cnXVOwz+v2rmblZICk114fZMXoZi9OOsWPLLT7DlTlcrxwkw+HeLVd
 i8xg1fPbHmptZyKGw/V9bt1BmPBqXJvqUSoZJ+0mP3Rp4T7OkrYQTqdkfkc87no46BPrF2bX59+
 p6pGYtPOHv5ed2dMEUgjZ6F7oF6qxERLphlFpqGDzPS2N/sKfDlZjlHNf6Hg/xH2ShJnakx+0w4
 Lq0fWhEouIDjXII5p3Gfd/n7IYYssshfz+BVNRvNdqbEiJdJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9q6NauEzsZIW
 SAeSUBcWvz7pymII25HYoBmkJwDL8i4J6z1x3osfBQ8H6BaF/PmpHxfe8hUxEWB70WK6jApcNPf
 GVxoy10tXJISYe0UsSWG7ooqWgC0Jhc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5j9TQ7bySmr6
 ZZ5GjtO/vDQtjeGUCNg2O0t94q/RKQOzBtoUz2TfjjkdR+mIW3uF/OousD5E5033ckWJkDwNeMS
 VWlqJlL46hgTIpVAV6xF/vtaLqWqDzbTQHghjB+f1p6MI8BMcgN30RvkQpyz1vxD1++yJDRL9ES
 ZKNNpFgD0+THR75A9t0cB6DEdy6TIivixgnCxZLFzcKiRjWBFpDQc5UJX/6c3f5/GOYfcC6C7cH
 yOYKInuh391Hg03AoO3LRf+jFrPq1hTnHOaQdzrrjR812cTyWob+g5sNJVCtH2LetWALvG9O+bb
 HPHtHn9plzy6GtEv7EkPdjZJqSW1spWLqiMAkgK46vs5FtkXf2NGBwbXRk6LHsZ7KFFBrTEwTsE
 cVg2cZ27EZx+hPgTPNohS9XlpnDBPHQJCxAXVegpkIEY6Q8BV79Eqf/EfYkiWaxzYspFhbnOBg8
 klb2tcJllRPkyAfb/Qg==
X-Proofpoint-ORIG-GUID: 4__n43Ece3VoY7pg5h-sS_DyL-_T5ons
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21dac2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=6aNcIduoA1qweQH8xVcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 4__n43Ece3VoY7pg5h-sS_DyL-_T5ons
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the PHY enabled and the reference and XO clocks
still running. The PHY core does not call phy_exit() after a failed
phy_init(), so the PHY is never put back into the low power state and
the clocks are never disabled again.

Run the exit sequence on the error path, powering the PHY down before
disabling the clocks. Move the exit function before the init one to
avoid a forward declaration.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 50 ++++++++++++++++-------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index ede53e1de00b..a228be0d5977 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -298,6 +298,29 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+
+	/* Sequence to put SSPHY in low power state:
+	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
+	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
+	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
+	 */
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_SS_PHY_EN, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_REF_USE_PAD, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
+
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -422,31 +445,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);
 
-err_phy_trans:
-	return ret;
-}
-
-static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
-{
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
-
-	/* Sequence to put SSPHY in low power state:
-	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
-	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
-	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
-	 */
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_SS_PHY_EN, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_REF_USE_PAD, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN,
-			       SSUSB_CTRL_TEST_POWERDOWN);
+	return 0;
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+err_phy_trans:
+	qcom_ipq806x_usb_ss_phy_exit(phy);
 
-	return 0;
+	return ret;
 }
 
 static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {

-- 
2.47.3

