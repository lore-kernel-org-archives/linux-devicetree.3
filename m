Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380798;
	b=qNxvZXFXY8CKk9U8jvZgPz39T1UNn1Q25PlvS+AWWW3PMI6aY7Vi0wIE4AP1AzR5Drw9
	 90NZv2GZga+qUbSlJVaaXFigvCtxjtXjEjP9fhuZppIY4UNnQpARj/W6SklopGEeO3LvC
	 C2fenncpiOlPy+UL9wmx4m204Cqv/aqvaBORjObv04MJbRKCzx21e3uhoBSuQ65H+z06N
	 QZIMuEEzAah98hcXsC24OAs91o8C88m5hQVPNgeoOs7Tc7kGVYEJAZiJCk67LXx+5YLaU
	 /W7i5BoeT8jq6PHkkmjrlSkprXJMZGpIToVd9EyY/0RgBXHWZbhCrpAKZmgkEo+EwPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
	b=eGQ9iXhK9u1SN6Wrx0hEYfudIma+r95BpltHO8oFBGAVjSsxJpC9HsGRSWoBH44cjRFV
	 yTTTtwAa1dXcEXWpnCP2U6QbtniZo6W3I3zCk2oAjC6oACC+4NNpFXA3I5LF4CwUC0KIT
	 5YAKy31xpcMwOa1Loin0MjRZr2TxlyAZaRPKwY+kWBDEdQO7odsaPXRoxmZOQ5F2kn7hY
	 JvEuv5E2RjfcBa4ztI9Yuo4QWjHamY0i2A9tJnisAihvXhuHQR6I0n8iNeig+KS7k6nln
	 CQwMaVLO9HvrqZJOz7QS5N2Q1Bv12pg8FlEXE3jZoU1lmPADwurWolQMtAXkYsqkOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cEGO4ddu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkWbvH5e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153A1606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153A1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cEGO4ddu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkWbvH5e
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGgEv1982885
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=; b=cEGO4ddu/Ym8fyxB
	Lv1CFmkm3w67jwzdDbBSCF2plgYgIWHfTrLE94pfKiSU9mBvg24ACcV3RW+cw3ht
	YCVQ42r9AsM3RzipkULN7pR5wcdAAgv4vTBPZRjaq4YLn1BKCSXAiAcAYcrfNaRY
	PtbuvtLJUpDBki4oCZCfbLOxrj+OeazoUHrAJzAEMceNXAXz2VuBoIO9UHA57LHN
	vfv87gCRYKpzAR9KkY8Qkm+Zoulnxhv6j5PZthYSULt3ku2oB+ATmvnPIWwqfgUx
	fsnXOh/M2a7WbARtXrRBngi3CLPRCizrv/5+1U+d/iDji69t4LTu35Fv6fIq6QLX
	Y+0EWQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cfr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:36 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea074cb4fso17330151cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380795; x=1797985595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=KkWbvH5e46c6mHkuZJn8czPM+uKTmalcyfBUyONLPXbtwwd0C8W8Qd5vl1v/Eo2cnx
         JTnLXS8V/MMH2/ClU2Ipbe9/hPmHLQylLS15J0wlYsB6+miaVPpCSkAXy8h0qycIXowU
         d325UPgCrXJYKIbH7IfgG8bRKEUO6SnHggeYdZ1PkfFO4rJmMfat20RlZruag9gnf9Yb
         mjSDr6s28egm9MCroLLomFRJEfnqs3oAYKLR/EW+NJLSJrlB1JDF2tifePMHw26/u0wt
         jjjzQeMxRTALSUn+YpCZIcUQoiM0ecenJKNTPTx87Fhfw4vum7FtBzSQa+vUu8mnb5bq
         +DAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380795; x=1797985595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=Z0Iim9U8BSy+VnE+J25x+jtmOxy0Drk6SaefgADLCsM9u6YWeoe7MdC/6AHfdZv/fa
         I5rubgX2zj28wz2dOIC64QXToR+xQHM8ZhTfqhQrCE3zZrnZxT4Cv7ZQqNQIcOF/FMq4
         ulCuszWbI+ajfRspdNp/v8ZAWreL7CXUkhcZSBmdPZb8kBfKH68e5B2rRzxdfwJT7r/j
         uecQ8c7bok85F1U60Nar6gSldoQnKv7IRH5tOPAoWAkAjF8wH1TFazGHrXoKc2egTqVV
         wzCHjNOCmcvKqvB10ZPjvD3IY4G6sA+ogw2Nbi0OCrSQw/5Mx7Wsghv6sl1k/H+BotPg
         K1/Q==
X-Forwarded-Encrypted: i=1; AL+hErH4ni2+AFKHI9ufL9gmk0TRgfdK43wrL0ucKHUMsSSxpY0VRSyvMvPcIznX0jKyQnE9dLm183cm+iUa@vger.kernel.org
X-Gm-Message-State: AB4q+uGIRG6wSS+FMlAxkDsMuCvpdBHV8etO5a49urWCbi1JqNrGLBQX
	Se+wIlJ9+oo2tfbkjWcyEwHkbPLB9/FUtdL5QqeEJjC0CSWCeocpA68lup15sqOPEDxBV2tRStz
	Bl2Gh+85Bl3esguwYIlKULgpHtkPBP7YvFZm9/B7pj4GrXAXbazG6EyviVbEJ0/1O
X-Gm-Gg: AZFdTZend7aC8gCEm6vyClE5vBiv4YFvgwqGmkW1cVU2MkqAg2oYljlmvG33BLa5C/U
	bHwLMQihH/nGhTWJ8Ccy66Y79RGqYujmQ9l3ujiwgmBr11jSHdhd6hSnYmpeOh8lZ/2QIbTikF6
	hoYlStPKDDUFeqD/JI/f1MpOTM6c9sSvF3tO6xAO8TdK6R29yBKQfjZDP7Yo7sYmWXvU3lAsoV9
	5JeuYkWYpNkUVtNv7f9evI51uzejxX5k4/XNjJomXiMfmitzwHm0DCfw47DXrcH/KRgvgEwH5AP
	x3Ao43+KY3SmEGA1ERzAmKF6pv9rKVq6JgrBBGxP+Lr7tZP4u3+D66usi3qT5RSvIfoF3Ts5mfH
	u7hiPlyw6kJC6poGWFSh3RFcPSOBJFiVIUMZO+T8QmvPOZ/qFkkaL1B9+BDAAhT5KA3M++RCxMH
	opY+A0sHQbQn82gaz3I7dqfi6wf9yR7rySuFC4Glvn96SyHRqsyXDM6qBHIzQvq97gM06UboK3
X-Received: by 2002:a05:622a:1913:b0:54b:a422:59b6 with SMTP id d75a77b69052e-5603fd0a8e5mr6616671cf.7.1797380795470;
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
X-Received: by 2002:a05:622a:1913:b0:54b:a422:59b6 with SMTP id d75a77b69052e-5603fd0a8e5mr6616381cf.7.1797380795035;
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:13 +0200
Subject: [PATCH v3 06/18] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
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
Message-Id: <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1580;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qeLFgPEL/ptmbNm6lI5mYgvKYDo1jdMqKGE4RnwR9Iw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqoqiD8/xFYSKYvZdz2losiOdppcArs5Go+b
 CZZvbC4xUeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqAAKCRCLPIo+Aiko
 1awSCACljEryZOILUrwqDhktiN581PPCawT2X7V5Xp7S6dzIiCYa4Y73NgwO1s4g5nWHrBSFcUz
 aDP7jLathA79A2hGw1ATdkC/u74IG1wtw/aR9SqDzP3fvPK5E4t51llhL+rhlol2CiXNMln3fu3
 1zc/9wRrddLnsxvHuJMHK4vTUzwutmWpzc9FwZYMW8A8en6EwgyNKnIi63oGCXJ13pfIHxWue12
 Dk6cHb7O8Ck7OsWe2HDFscUkLYwGCP/fAyRCX/DazDSEBAkrD7QzPAaASqavI41KqomwfDZJ+pX
 kUeltlTT6HKkmn1H217Yw/+Z2K66y+7RUTDYfwyyJ+gD9Kit
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX+ROOXJiqX30q
 EUkyVCZKiJMg8sFni5tqmQ9LRYny4TQDl/uN84PTuo+CUsdaGspEjQXT8uhTFpFs42hY4r3ck6u
 CR7D067gfaKkENSZr/sLD+AwPKFxIP5e8kSvmhKxmol1dJMfa5u5wTltg0ou8u03EXTsePmEomI
 uEu86CkQHkAaQx1dyUu0cgKvthiU/8gGn94UFtAhsxI3Y8mjfq4oIBalgecC1EbS6KWWrsr1wme
 nFEpaGPb7kP9/9BRFu1HQ/D057Sz0YdPVRNegU6f70NUyJNPBm6TIBi++pLeabnFzBP2n3rmB1G
 qvEUOs3jKKbwwL/K/MMly5KBRn4vr6T6AZnFELCkrW9KyVMd3kvf9eRIGhEbogYYRjcfN71C1ve
 zdf0HvK5jurQ4LuwsjdY703CemDmc/dIC5m7/6Qq8iNctdu/uLi0pFO9fDCpPhCIiabMY+bBjJx
 iVFb9osVIKRJgTqFZpA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dabc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX73VCbwFDovoy
 9vrECV4WCqYz1a7y+phl3oHaL9rrF0wnLNxME6pQT4qIIOBoMk1DSfSoUwWZG9dJmE/xLvL4dyg
 z6iRQSdL9fWUi36DPdwxGSGWHnTZRe4=
X-Proofpoint-ORIG-GUID: 7Vtof1jMuA8b0EWlNVKwokSWq-5S8Rqo
X-Proofpoint-GUID: 7Vtof1jMuA8b0EWlNVKwokSWq-5S8Rqo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The SS PHY exit sequence is meant to put the PHY into retention by
setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
leaving the PHY powered.

Set the bit on exit, as intended, and clear it again on init, so that
the PHY comes out of retention when it is initialized again.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c41c53828f51..d708f06d3a10 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -316,6 +316,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
+	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
 	writel(data | SSUSB_CTRL_SS_PHY_RESET,
 	       phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	usleep_range(2000, 2200);
@@ -443,7 +444,8 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_REF_USE_PAD, 0x0);
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN, 0x0);
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
 
 	clk_disable_unprepare(phy_dwc3->ref_clk);
 	clk_disable_unprepare(phy_dwc3->xo_clk);

-- 
2.47.3

