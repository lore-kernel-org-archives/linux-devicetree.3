Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360717;
	b=pGbW1ETNCzhahpizPJzAUJoj2Y8Hvujl5YrvkHToQzJBx1arLlFwTf02MJ0lNGss44Xa
	 MYJXs6QLRymiedXqaRlRQYKAWodGtLtZ9UEQV6ZRcEmHfOnbyNahRu0YfwdnQ/cZnQqxY
	 A15TxprI/sdGwCM09fu3rMBXViEvMyAkt8JGBHRqWDATaRBEH2S4IV4wuGS01mgjdBcsT
	 1sPE8r+3hFH9mDYeRp8919E6LG4OtR3VwB8K9Ti6bfKJRKxXRo7kpI4K5It3XcLw1q/0e
	 XrAOvrjC0Xg9iD5olESPgHUXcw+N7VW97ZDcNkiiSKfk8Ummp8Hw+CcfWg8Rtw8m9XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360717;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
	b=yomvNtTHzq/XVNKVdSKgkOmp+7aJ34lD6HHX0hQdOdccMuPI/6Mh5IBHdh/Eg/b1kX6z
	 MgRlhw7np9vmoUgS+7mb0MGFOl39lS87B9AIGxHF5zRI6U4FTzb5ybO09K9ejL26gBbt3
	 Vgf4r8EIG9feRYAFfwzbEqfGHUJn/pbt54dTYzByyxUggI5G44hT20sPR1r09HynR4NDp
	 3CZxVJ0czUu1iBNgweJtWKBg3aU0tDj/3Of0lyqT9fMG1rZ/UzHGSg7/J8Q4mizlhp5Dh
	 IZyxCczQs1ZLBDOi7LPyn7sNtRiS/gCSIq4Cn8bDcZ+HCRDKTnH47SZX8Bqd1v06btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMlFHow4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTrJg+Nh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AFD606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AFD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMlFHow4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTrJg+Nh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwLPf1406978
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=; b=NMlFHow4k6c7OYlE
	uAwaClWIVNfsCvl8Y+AqXGrPZZdeDWdujXz7d6q/lCPjxf3/GdPFBJ84t4omeh7A
	RiVDol34H7eeh2Ju3y71PsXDU1bSfL/6a4CdmcOWGYGIuWX4ZxsKZN2z0Dz1ZMfc
	hHZQGpUiampqnVv0jdyldJzgfTuPCsXHbHL5YM5wJn9HdNmAKmbXhqxdT2bpPRMk
	3wBBbK45LogFRmhIC3v00hIfAV1rYSX6BxBXR1vnnJSn362GTZxXdlrlZ5IYaLsC
	emh5Q3yfNsh3JWe+tDgjBbyqVJcLDv5oFBDDkRL8oV0/TMHDEnRUF+RTDokEUvlX
	Jtehyw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdqk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:56 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5364f562140so20663431cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360716; x=1797965516; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=bTrJg+NhCENx0/PIXPCRlAk+9pkCkeUDixgvSvH4JFovqpLgreO3ORBvw/8OKNYx0y
         svAztqRCc4bf/IzcXrFIDx058ZW74Yg3090Cmodd92GQVe0YgEg/yuBeGKoXL5sqSgR0
         erjp3Gku5pztFRLYX02zWP1/RKT9t3fLX4e9t39pLKiGUuekJJf8mKWFnAFR0mYoCfdK
         MBW/Dhj0mS+5dLVMpbyRofsChVwJ1zrG9vDdUH6xNLqduEzSeo41YfoTa/v1Rp9k9oGn
         VqdZegAdu7DeVuAMaZsdbcueKyYeFsoPMK2WCggOrC1dCXBZjh9VriigL4KBi73mFdH6
         qn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360716; x=1797965516;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=jota7MlkO+I5SsWc/cnRkqn35JrIMZkDjUM+QJThF7/C2iFEig2vridG2eGCqnzgE9
         AUb/9X1NAMTvsNBf/RGHdOiWM/SXwciR8nBG4OCnQ4ZWmSj8FSg3y7mhYHgf5qaFHLUG
         dMKIj7jPrW48lRFAVxHHKYDvrO+tH1ZOHws1i8xG3yW2in6mXX+8kWFqF47niYTruGUs
         dTRtgE52fFpe6mbIS6UZVIs3B+OumWUG34BUwNbkGbySEuK3u+8qdj2edik3v/Dg90tW
         RIFWw5IIN2bMTexcvYDuMhb0ndXGZOCaiuodORryAhIWUBRt7OXl9zMqoIkjnfC3nxib
         DBoA==
X-Forwarded-Encrypted: i=1; AL+hErGQklBe+U98oOZD9aC0/EssoU/m89WO7rfYYcHCHqNUvnspobVCER/g6YC661he+4tPsUb7ps8ctiSu@vger.kernel.org
X-Gm-Message-State: AB4q+uHkHsI4ERZvS4tl0TyOstSegiwNqbHl7NNXkh6pC+IpHrGOMNWm
	HyHoEKT2RAipI+wnJYP7tQaG9H6lYITJkGt74d2Zh4EeEDiX1BEQg6y6ldXQcQQUgTeku6vmtZ9
	7/a6NsNxEihmWnwJ5B4yzws+srPOZPWzrBeg88EELILbojK93bX6gkY/JhYvTzf1Z
X-Gm-Gg: AZFdTZd83tt6g2BxxqMoV3zhwxch6Y2aw+pM01S98UuscDhUELHz2bGcZXK5B+OEjwI
	Xpo4/L9jX+22GS0AdGKyGbujZg4nxe4/UdNjXGYv71k6Ggb4pyten01NIMWQBI30QyCmZ5Ckl72
	9cgi7ZszHVbMmKzjJjkx8e1bfEWeYx5KGQmr/fmlq1UyLBJ40w6s3M99jdZm+/h9LgWe/T62ftP
	oPJ/P4t23taRDKvxDzNjx2C1uLPss65YmOtwinOp/gvNdG6iJ5/vs/yDoJ047ptAbyugU32F4Nw
	AF9q9rxQT7yzgd8HuFEeNZS4GelJb1TTvnyBwv/Wshd7pu+EUpLQswcWFaK6++0rTi+DNa+JCoV
	FASRmvOgIOfyelpY7egBjP/dUJej6Sbe/tjIhkOZ509kUqCbEiiGNGYl00dsPZ6dfnzjxuvmc7a
	HoR/kQU847dB356B/35s5tOCa+ySQyZT6SLDh7es4A7iKeNQTlXKf/JypIUAxiiFuD2rpto0bn
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329851cf.33.1797360715801;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329451cf.33.1797360715338;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:42 +0200
Subject: [PATCH v2 5/8] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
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
Message-Id: <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2955;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/Ds3uvu3X/CHTOTDZXTDjS1VxjcFEdBO3jNb8dcVQqM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9h9KwYZ5Vi2G4EqdAmFHkz+NB8DMMcF1dS
 WRwjbHlgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1d2/B/0YWg2L1F14Z5MXZ+w3BKEh5xJKjZNOgKDt9I6vUZnaBbR1osnH9Z4W/yTCmU3N4eNEdX3
 +i+CW4OdbxDcytLFFuTEG60C71u4abFLIsqEUM3VWguEQ1QToqMcECUxK7nTb5fMLtbZ/WGzK4y
 rHTNU93nilsBsMVIG3l4q+wLa2zxoZbvVWCXj1y7tW0p9cb1DlPDVqV7hGIo/npse2RQGT1TQes
 SL1Ef/t7GD67Ms4u7xykof/MAeS9k9o7NiaI/Q37SxLVnBg3WZtCSNBHyqXTi6OjHHjbI8dyCNj
 k0frPxpCCyImZyYpHwWMCfX5573IbU/Y0yhit4+GVFkuQbfI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX9Ub3afl4Qd4O
 6/6CaN/n9ql8vtERnsl26Stv+7fW5S4RJw8PZ8y6HjciQ+DQ264HvTwfL1FVtGWK1FGkco9j6Ej
 R2AxquQKCMOdY+hR4DNrzUmcKpgcZRojqWNhqQWB+jTWDOCgpc/VUEcym5Q/k53q+IIX8atGsnG
 e9Aul9XXCQPNxOsptM01aUYxbnTu6Mvu3XUs0ufT5B2grsQXOKW5/u/ZKKO3OAHxS3jDF4mkQEf
 A5Ak50qzP1lxk2vmVss9a6NqgzOjVAHwOWRMwbSrmDJlFWfDLNmZrHBK3rIC+RC/t4WOnWzbOhj
 ycOdq65QxzewBkX4jgz5Cx0Hhu5RuNYf2fFDFgu0PXZn//C6EkPO9J56hhuPSET3ZrIP4dsW3VP
 yAu+mldvkZYWWVodPPJ2ZiYUTHx9yU+MQVbePzd2rkuCq5fOhICewJCylK0Qoren7Tmvks4uxHe
 o/z++WfU50xcsqs60hg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c4c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX3ToEeoVCghdH
 rvpI41Ad103ZROaul0F+Bx6ImuG9NNYG8Ts7xHWUQiSlRJRZ5p7nrx7gmsY9NGysWhHqw1Di4rf
 EFvLfgAD49CSFSEhDY1W0tuhShYeyIc=
X-Proofpoint-ORIG-GUID: KwLVAXMXKnwKIwD7sYdwn-rihAXk3V-Q
X-Proofpoint-GUID: KwLVAXMXKnwKIwD7sYdwn-rihAXk3V-Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The PHY power-on sequence ends by engaging HSIC mode. With chipidea,
power-on runs before the host is started, and the HSIC connect of an
already-present device is latched at the moment HSIC mode is engaged:
performed before the host runs (and before an onboard hub is taken out
of reset), the connect is lost and the device is never seen. This is
why the APQ8074 dragonboard USB4604 hub never enumerated on mainline
while the vendor kernel - which performs the whole PHY sequence after
usb_add_hcd() - sees it on every boot.

Keep the calibration setup and the pad mux in power-on, and move the
HSIC mode enable (and the auto-resume disable) into the calibrate op,
which the chipidea host now invokes after the host is up and the
onboard device reset has been released.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 46f3a64f728b..a5bb386b2103 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -63,17 +63,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	}
 
 	ret = pinctrl_select_state(uphy->pctl, pins_default);
-	if (ret)
-		goto err_ulpi;
-
-	 /* Enable HSIC mode in HSIC_CFG register */
-	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
-	if (ret)
-		goto err_ulpi;
-
-	/* Disable auto-resume */
-	ret = ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
-			 ULPI_IFC_CTRL_AUTORESUME);
 	if (ret)
 		goto err_ulpi;
 
@@ -85,6 +74,26 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static int qcom_usb_hsic_phy_calibrate(struct phy *phy)
+{
+	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
+	struct ulpi *ulpi = uphy->ulpi;
+	int ret;
+
+	/*
+	 * Engage HSIC mode only now, with the host running and the
+	 * downstream device out of reset: the connect is latched at this
+	 * point, and a hub that has already booted asserts it right away.
+	 */
+	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
+	if (ret)
+		return ret;
+
+	/* Disable auto-resume */
+	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
+			  ULPI_IFC_CTRL_AUTORESUME);
+}
+
 static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
@@ -97,6 +106,7 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 
 static const struct phy_ops qcom_usb_hsic_phy_ops = {
 	.power_on = qcom_usb_hsic_phy_power_on,
+	.calibrate = qcom_usb_hsic_phy_calibrate,
 	.power_off = qcom_usb_hsic_phy_power_off,
 	.owner = THIS_MODULE,
 };

-- 
2.47.3

