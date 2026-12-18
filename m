Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574199;
	b=sToNGbajWXwM3a55T0fqU3/kbj2qXMm2R3vYcPEoVY0NFnvJC2W1utRlSx3X2CXB7Ui9
	 f6cL3tTEHLRL4wO+d/WGNkb8WRlfyBTPSZZjcBFyW02sqE8XHAfEpmS2Wg4ef7ze5IVH9
	 civ+TclDjxzgm00I495jV6Q+HnpM4Y9CpXiI8zP8BMq6e4AUuQ5phFVMSADDs0PVP9l03
	 rv8Qx/dV10Rgxaf2l+VS+wJBp0a5EOagYYxtsMok5eaAPFZKks9KDQryKn4MAaDzIUpCo
	 giBDj3NQHo3N1yF6l+3OsvT4clx7rpO7u9157ttNZXiB9vlKUd7xyNRnFUt6OwS7QAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
	b=5ByEhBoG4/4FW2VZoXoBS4mphDtnQeNrmDjavFEZKU7szz+S9cm5s6uSNVpiMqnfKyD0
	 3go2A1tm3uXlhrrnfhoftoZfT19j6PQ28TW68/HxCk1AjJe3HxULuHTFyUrUQEQKEuk+5
	 zY2kToHx4Vhk4QxSnnosT+cMod5DLyg8Sx8+phXt/BfojXp3TEJmU6U8qFHaTMGzmXxgZ
	 /aSiO1Exw1wEN7KQnSJoQsJ4ifJua5BETtjh1V1xsiyXsbPQux1yRtjFVtB89810ETcuW
	 jq3ttGjf1Id5ux2GhWFU80a5GKmPOhE4iIO85Vqei5JVLi24z/V0KQU35x4GTAt3qJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AY1iKUpd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ca2oYbo5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E707606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E707606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AY1iKUpd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ca2oYbo5
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8NZ3608845
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=; b=AY1iKUpdd5DS1Dgc
	zx5Q8pqS+GkMRXRlb91KbXZP5O4WbDI6uRyefw2k38i2tMKmAW1kLDfJ4+URDEbF
	vdVvbOKyQCBcgRM91etyLP2hvDNuMlggVN3L3vY4O1lqhq9nUqaVFlZudVVpYuLg
	So5RPOdyBI1sdJ7NHa3MkP47uy+WvNfseOqjCe3Z+wPGATZYezz0w/W0W6HApigc
	i2iaK28gMxYHPzdknwiBZFjQ89kaP8DgddLjeADlVGnyrbIAgCqH0GnSOIWDWZod
	SXzv5mg98uSeBK8Vvnw73R/H3xgCtxUo4AFcVgZV0dXtQbu0/GXTWl0gR2FFGSf2
	qEP+AA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8et3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:58 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9243bd38af6so39680136d6.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574197; x=1798178997; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
        b=Ca2oYbo5uy27Kx678qX5GG4cah7Zowbs2yI2kMWEEM/1ICgo3RU3dkkfnY2Dtc7Nuo
         tcjw95clPgNAOYBbQzHnRQ81GJdlx8ar2/edG5RYANCZClMIUQXT7ElDmJbPMY3HrvYx
         8kCnSZ8t82sAbAGLq+td+HTXBo9mVJZUl+Lt/DyYdBh6FFy46iiQNWhtxBHfD1Rvl9aZ
         gLKlA8bO8+ZD9E5BRJBXtKnZzHUuelmGvOUIbVJ56fu9lSBNYcVSh4T0BV5CZJWoFcm5
         3XN55Jn9tVY07vx3oPXSeYC9doVheieRSd5igOS4Vz1nhtxEJcuJ/ZLHlvoWnZ16tzoF
         kmPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574197; x=1798178997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
        b=u3FYMINWBSS0iq1dVb1lEzi3sRlqLMKJ/qUmp7uDs5LTqF2QGFqdXHhzblzmV1U/Ny
         MuTyBV44YupKnidUfoNoO3fYrLmO60jS6amCjV1IQGC/iDletGV/Lr1cPXxNECjnOEu3
         BA7rJvoUHMChBNd7jc1jNOy/5+CCEX/KV3ioPQqic/IM0TXHqfBTym7pt6htMgBq7BHr
         /z+ZlsS5wQo4eZTllrBk/8Z25ucxFLOGKouyo/LXeh65h9QI4JqFinnoADHxhRDLAYpd
         hefSQ4TcseboYwlY+BrJa6q/tQwL5yoMym3WuG+HCV6IpcrL+hD+tJZpvTPZc2v9+Tbg
         37aw==
X-Forwarded-Encrypted: i=1; AL+hErF0+5VdauFCxi8+6NINhs9s+we59Dxi8bdPM2qkFUyvGJbRJzcZEv06gIfaeYQ0iJdr/1vbUJx6FSa6@vger.kernel.org
X-Gm-Message-State: AB4q+uFn16Iu39XLNqPyYe65Ca5vHnQ/AQEfX4WreB5B9CzB+DaoqL4W
	uAXRWf2ZQpcZCHQrWzXwq08e2W4hN+fncmKlfrks35HwpY9BIodwaHr+HxbTV8jeuYOKrS5XQr0
	rhO26HVA6pk2yydW/fiAfGKBIDOeXhYZSMJL6Rail+bv1Dm82Rr6vG7gKyfbZwJhB
X-Gm-Gg: AZFdTZfK098nVMWi+kYdJEmlq6tnExT5vA+mc48CjpKnLoj3j/Cp33kh4eJC7unaVjP
	5eR0mp14cxMK15eTIOsTuyW8xI97h/ucC0+X68jUAcNfI4bAIe4pZNAgcWjSXk8TlJoE97aVs4C
	WMNeh8zn4RhOFtsN+nuWMf7j4B5KIE2dKMsGYXhK6MktmObEdSGkv4p/24KRM3n29t+pkDm0n1E
	WRrtxZufEUFfoNWDYvtkjD6ETJnHVlqcGK+Nkq+l+gkOGzlPpd7pYN9oWlOyKMSE709zh1rc823
	EZlE6cnAT+eC0aO+nDESoDEGe88Du/Xfj5+sRDMa2HVctd03gV+Hb0qODZKcfRUOwEUcejqAeT/
	XTCSdCr1t1v0m33DbzCWJQFOBOscxbeBUymAjNkQ06W27Y8zZNey5KyyHpfsPSOkeLXlVbBdJYt
	8aZlhZJIfirPnvR5keVtGbgGsFeZ9MMPmzBzzscXCVVSaKU4YgxDj7HT44nQNps0LxVf+yOIy0
X-Received: by 2002:a05:6214:f2b:b0:91e:a12c:df21 with SMTP id 6a1803df08f44-92453386475mr94021546d6.33.1797574197489;
        Thu, 17 Dec 2026 22:09:57 -0800 (PST)
X-Received: by 2002:a05:6214:f2b:b0:91e:a12c:df21 with SMTP id 6a1803df08f44-92453386475mr94021246d6.33.1797574196962;
        Thu, 17 Dec 2026 22:09:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:28 +0200
Subject: [PATCH v4 07/17] phy: qcom-ipq806x-usb: power the SS PHY down if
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
Message-Id: <20261218-msm8974-usb3-v4-7-c57330e55b5e@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3236;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EXylQshO3wxabKdWX6iFo10v0DCVCzMTtItka6YQ46E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4euFYlJCvRt5bDLXLjkrUeBRX4SgC6jsh9w
 mMNlZdwlvWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHgAKCRCLPIo+Aiko
 1VKMCACei58Qh3M7MhV6LiYRnjSFzGhEtgM6t9qkjMKWYvsEnclJoscL8kRWAn69sVu+07HE+zQ
 LSQhQCMyYchh6Qcn8sSP/hMXpvKco+SodbD/HH3Fu+ZYqZIVaKuMz+2BO3GSCKG8etSn4DacwPB
 xO2NkTGqf+aIf1Y3M8NGdxvssETYzTNG04m/93ZjEmsvh8G3akT+aEAakfKEu64zvvooDmRUugk
 bJZBotPx8gmaUPlJQWtl2XOqUlCaeajIjG6YsjyqzLXBvsNlO9N4bjEOyiYB2P11IskdR1JhVkx
 FSxrhT9dv+nwQOB/9FDzKvREcKLmpLz7OnOuLpm2N6Xkvz9C
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX4N0zf7fowfKw
 zd6NjSEM0frQHulrGC84QrgmC1mrWZi3xvyGiDBu74EOT+QNDlwIctv6Gv9mZ4oFpUSzov2C7/p
 g6wCATscgWa0B1IzqhM4WWpa/5uFA8Q=
X-Proofpoint-GUID: qWnU57MMIREWQFklZSCJbH7zvSfhSL-Z
X-Proofpoint-ORIG-GUID: qWnU57MMIREWQFklZSCJbH7zvSfhSL-Z
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce36 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=6aNcIduoA1qweQH8xVcA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXza5XDFyXs8Rw
 YEdvWMO5hPm1uMzII4ce6GbtsQlL/Dze15CmTpSPE9bqKtPMPWKU98HP/tOJr1xXtVeFxI44kQ8
 1EDYxZ9GfnIQYfXflF5lwptvh5skMxwfAaweWwMK7rsjm1LGyVpW4K/sGBtd0H+Ga99ZZLzkptq
 tY3E+0ZVyUUFrAjTf5wnKr/CTgqsImIiKYehOBu7MG5l1WS6QslbOjOZzQOY00xpKZutYr3llvI
 ApFc47Q9xpX9iSRPRtGlFTC2lxMx94BP9wGEwfMwTEYpVNH2FxLufT9LYbc7CLRQNyVCB1Ezb4K
 2f1rOBlbqh6Ht3Jff0VoZljj4I0PdlK3BeAcCFqFsvu/JGNglRmIpUZTRkrL3rAqAZpVcTdmCyq
 +j6J+91A7IyhG3y8x5vsje6Zhc58/JSk3k+j/Pmjlt1fZMCGp6IBKUH2hUOib4y6OrbdC1dtUvf
 zK++Oe+Uiz0V4yu3uzQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the PHY enabled and the reference and XO clocks
still running. The PHY core does not call phy_exit() after a failed
phy_init(), so the PHY is never put back into the low power state and
the clocks are never disabled again.

Run the exit sequence on the error path, powering the PHY down before
disabling the clocks. Move the exit function before the init one to
avoid a forward declaration.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

