Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354902;
	b=pm5noEf0mIFyK2BFmpM6HMCUM/JibUrjHliPzg6x+E1KoDjHmlq2YtflQkkj6wx936rK
	 tdmBqUqfjV8MjqDOU0VgUhDTkCHal+vU6oI9q12vfywllre9YMZqDoPW1BR4mFIkVjrY9
	 NlPMoehaJHiGVCkCmqwBz//1JPyZ6I9Wq+F1qD1sLYzE2sqqGfgPs86Zcdtrk03BjZQ0X
	 71ctFRLf4v48ORkhS4mzGVXOexaH/6f9BURz5GdQxp+PXON/bVeRkRmxXhnjAKravoeQB
	 igcTY92ZzvjNJQE2LchlvAffLQjmSW5RSxM8HF/uEYUo5gWgxnV+BRBV+c1EIm87pcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
	b=SYTW/8tTNxZl7UzamGszAJTVSU65ERH9qY4NJ0XsydB2NMsrZn3M6OHxrqowjtvM3ZH7
	 y3Udhvm+YnE5hTyH5rfalxb9+Hp9SMBmRCwLNZHhlxVGopwfnVO2lN5ntcMT65Sv+N1Xu
	 5yNfIq+TX/Rd9r03Rzzgs7SmXHzlS+6drqMRr8CMhPTcs6LvomXrousSVN3COUFW65T9M
	 gpnT/RldZQgPi6CAtOzkNTRc0OjwBxKNI7oAG0G6H02amNGnWxTwIdl0tGQEYNVrpAsaf
	 XOHFs4bkcjTWuns+VMJKy8vgJMjy/yroM+UR2ykHno8Ia7FlxattEI7f3kF0b9N2f9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ql9uGtSd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tm0muw1M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B247606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B247606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ql9uGtSd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tm0muw1M
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwkHF1802194
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=; b=Ql9uGtSdQs6UXCoO
	WxPaut5A8qY3J4AffKPjeVFUxSqV9NqmKlvbArSztkc5AjjeT0+kFIxAAeL+jwwS
	Z3BjeUBnwS3TLOgYpbkQlOBbLV7OSp50g5eM1y1+0/ckA/g/1xZVnfDX5qgpoiL9
	cFIWyGH8omOgUh6gAxZ9tkE8mNISmXnOmsf+hxEqkGWo9YDZoO4S/xr811kDOZ9y
	5sEYLpQLpqwMz4yRId+eJ92KbltWf8rckBEPlbnT90qIGgm21E2er1zu7JAvuVJ+
	zVjnhB0L3D7DTb4DnHagblqHr/Q762aqikGXBb32Tm1qXNMsqWGZ7RNNm06Qsjqp
	EI8flg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40n9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:01 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso180879137.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354900; x=1797959700; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=Tm0muw1MiWXwfB5w/9j8jlW/fWM90uaZXdeFAJ74DdE/5ZWR7idiiTH2RGPlb3UbQc
         BVK3/zVyQLtYkXruzLzpjRJFQvt4C2e2Ahz7ZBTiKpxKJ77EFY1bELOgPc1rY54YbBeq
         06CrDzgRqGeEBbVjrdGV/vI5yBjC+zS47y7tsE2+uM37snFrNDLt1j5REU0KT/HmAwmX
         PM1RWL2AMb3wbbvitkcBvNnIvmpTxGZwnGoM8O74KxGiMemwnvhPV7Q++Od5lB6YYs0w
         WkS/VBw3rfhhvvQwqA9IFP9QJ7wRmqiL7n7o67OcJeqai89khSLb68w69l5NtUlNsLTX
         4ILA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354900; x=1797959700;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=Kvgf1aeIE8xpIBgs/70+k2BS4E28nfKSxC578tWnEE2FrzuFF8I0Ao2GUNEcGA+uJs
         TnSrsacgYbEsUQeglsg/2fEzoLlFJR69yhF+yHHHNk4GmMGiwnCtpsSY4LF5pOuiBjGR
         i5dFcKM77VPlEl/pziRxCg/38QWFjmH3UH0vu3PF3ymJ8b2qvbNXP1R/uw5/X0NKpYct
         38FLOrjXaO+VtXN7TZaD/L1lCzpD5P9b33A0hvvYXrkkFh9TpcVuvMYYwy57zuGIyCK6
         7lSlyQWVwLQSUCr9WOTiL8P4cPVjZFfREo+qM6phxacqocPCpa9fhCS31nH/jlVGAdj2
         HhUQ==
X-Forwarded-Encrypted: i=1; AL+hErHDpayKi9DcxkeRv9EXZeQavhEmaeFqvyqGRGpg59E73/rx1EEt0gWIW+2X6Go3RFCRwkszrdCx04Ae@vger.kernel.org
X-Gm-Message-State: AB4q+uHNDrPIwtSzjgu3+KhuADcLSWK8pqKobg11jxG1+RxffMROGs2p
	UBWruLtjogtQOkUq+FNz5qsHq/Ua/1aFT84V3y7FTppXB3Lb9RpTc8JKqdXdDUBw8si1StpUB/c
	1YP9wRtbC7uvmAathHBV6QttcdldHQ/O5Pk26sKCvcJzMp0Edri67fH6Ai4ihH+MN
X-Gm-Gg: AZFdTZfZh9MXzQfhTa4INLEoLm/wvxVFT02N6tyInLQ/vReWBxMx2IPUV4JkuK/gaJY
	5g0PRbVbwIdnwdehQWVNOPcT2ZVwpdVy7eBSVzSlvCU/pziYPa8oTRrHc6EOMNGSLNbVE9oSW6k
	J7qua6qVMe9dZwljOZb8hCyAVx0BEoqULLQSJhWKQSHC04bFfb8GkpKxQI+o79K4x9DjdTAQY0r
	POnIKkMkJ1mDz0i0Vv3XqxJQgxvVQ6JI3J1qADu0A8hZLtdz0UB3ug9lPuz3OqArOyJB8+0cuZc
	8I5JscF1boq4Zb/oUN541SZKKlg151ujqwS/uMDmTgASGj9vHMiOuw5D8IiJr0HpKr9v1jRB+F1
	u7U786+6+d7k+UXP69jH0vzy7xuddaDhvz0s2U9DavVQDU7NkB0V3TXsWOMDqxUjAOExLOHQ8bb
	NtlpoGFdAHa6WocsWC4kbq+7ZHBtf/mbpGq20jA+uk8uOrV15KJnyN1AhAkJcPOOBo4aUwiMM5
X-Received: by 2002:a05:6102:548b:b0:7db:8ea7:8ef5 with SMTP id ada2fe7eead31-7dbd03b31f2mr45898137.37.1797354900232;
        Tue, 15 Dec 2026 09:15:00 -0800 (PST)
X-Received: by 2002:a05:6102:548b:b0:7db:8ea7:8ef5 with SMTP id ada2fe7eead31-7dbd03b31f2mr45879137.37.1797354899739;
        Tue, 15 Dec 2026 09:14:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:42 +0200
Subject: [PATCH v2 04/14] phy: qcom-ipq806x-usb: power down the SS PHY on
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
Message-Id: <20261215-msm8974-usb3-v2-4-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1580;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qeLFgPEL/ptmbNm6lI5mYgvKYDo1jdMqKGE4RnwR9Iw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWEt4wVmTu6IZ/DUJaDEFtqoacLBCL+YCRdq
 SE4AUSfuc+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hAAKCRCLPIo+Aiko
 1V5XCACBUwjyk+xhN3z7PdzlKed+8uh3yLZq48MyrvgkQMhQgW3O2XqRp0ybuFtkpvykit9G909
 pxlQobcb5qsB0wVTjfJks7b/D6OtYpaPgmjYmPZnWH8Wi6Ci7xyanF6Wc21eZ9gzpX3O2KZFd/v
 Fm50eI22XYSyNAzjGFxU0h3U4qDarnou/tWa+IX+KV4J+oKtMsC/icMaB4lteLtOi08Q/UOevQA
 YNW/cwO/4iiXnYGHWcEtN9OylfYVwiBZawZyXnvGMkwwTVuICLiY9icScbbAwCVQyJy8i9rTB4i
 YAVAeU8ahN0iwqLXG11dhLc6zf4iV8VUQVr7gPxHB1glLZQL
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b217595 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: pOl7YCHGOL4Tj_jeFNbIcUB9iQm8WTOg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8YkVIwgxudVm
 gKaMo4cI0ECeiLDMigEuxufeH9tI9rzvYGfu5Bv5dW3eOiI4j9dfss8loMpyCmpWvRoPOi1amzi
 aDifWxGWyMQwNr5LbL/RXLT6Y9N+PtGUmRc24R07sssf5aP1ef7mBbb4x+PM8cwwq9kSWfjvE73
 J80STY/1dg3ErKM+QD+1O4PBkbAYtvGpDKmSGAE/qYDA4h3Zts+sA49O8H86qteuyQ4ReEfUy0o
 F/RBZDwXDvyaxq3X6Rck/u8Aq73HtLXjxkNMZ6ujFKF42S4HcuWxW8c8NhOtFvW4fP7fUlGibzu
 eg0XGi9rw2lhF2JFKxsfaoNR28h6tj3ix23iqud16aOG+9yGD/P+DjhSgBmVRztpFik+SknOZXN
 u9j+YvcPNW85pl3bX1lO9vaMuHcT7/7nIYFPyVtRtb42bpFpbHOaveQFrxiIi77q2BvAvEN0/2+
 eYqWXrkSq6fkIybwo0A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzu91w4jz+b2W
 PvYhmoWql0q1hjadXHj9pTImlOdaVBS/iS3JU3Nmz4CYc5sSs2ENcBo0CQupjl1Q/pFt4lr8OYs
 x0p18tchk9DKyKlCwMiDSnFIYilwq2g=
X-Proofpoint-ORIG-GUID: pOl7YCHGOL4Tj_jeFNbIcUB9iQm8WTOg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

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

