Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574193;
	b=tQthefBvjJRA0ubRaKZn0TE8m/ajWg6ESffCdf5AocqdY/G3idXsVzCE6bt7ZcHwjbeA
	 tOSbjMKtac8j7IjvDtGRV9R2cu0EIbmEcbooMRtWMu120lUeRqORNOoYX10BZ5AOG+Lyy
	 sRJoYo1adLlsJSyIzCuPUUT1cJibifqbm97XHscusWi3zaw+Dg2AJ/xf6uBesg0Q97Zq5
	 fCX7+yEVWprNkpYT4kesHXvCbVARvTjVvvSLTXK985QKnScPXqCw30gBt2V0UI3XPlXem
	 ytruvFNHZBSnRKLpI3jxS/xh9J0S2sppi2N9aL3wY7/KNd9y8eejmm5os8yN9weMRlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5W7L2Da8QPI1nH9u7Ukx7Dgaj70GUCl99rKqMWGsVOo=;
	b=qiIuuJ35iuIHw22Lhd/HHdK6hTx/WkJKIiTa4Y18+SiiXUpMj2MSZXa1APCkVZqP0VTf
	 xfWVUXkasYvtazUa2RU+IvHWAblICHCQ/MyUx1SLO4Ky2ogrg35coKpcFjNYTN2aFg+Lo
	 URY+8QHR6/yBRGCvlvUpd5G3+Las7GyzcET6BtAw+u3gc7ilqSC5xL/YWOiVCVTNBk92c
	 kz0k/agZ1UeJoqSVtqIeVvEv9TLidKQc1NHTI18p1KejrB+9uou5n0WDd/8X25Z+vZr6N
	 vHNf+VLZDWwiuhb1OjnI6CL7vwzfTdaiY/zUhrhJfbGJgxgc9YmaiQ/YHXlk5TNAg2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gogvPMcj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDeAf7Vu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5211D606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5211D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gogvPMcj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bDeAf7Vu
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b42i938189
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5W7L2Da8QPI1nH9u7Ukx7Dgaj70GUCl99rKqMWGsVOo=; b=gogvPMcjyLAHu0ty
	X8FZhDIpigk3a8UdChuz3wP0TWWAOpwpNCIpOhXrcOdET4qooApCfOnXuiGwcWEu
	DkQNQBdyop/s7c5d0sq1BfCuAQEgGzRibltxXUicziWPBWldJDaBxVU1RrrgbpvT
	AJSaq6EVRSKeq9LtjVkLZPwJyWt/HyaXoX7QkPm+443mKAWKbHEsUCOqxcNEKVi0
	sKBMQOZoLp2SULRkCHQmPXnsfJZkzX03EYx6wPRHYnErOsKk6FAeCwtNTBcIwv7t
	hdOJCn+C9jgVuwtJYWeByv/x1ChU21FhBFf7F/fZJ1UXA1OfyNYIN6HfXZCeEuf+
	k0AB5g==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58tk5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:09:52 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923f23c7782so32742586d6.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 22:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574192; x=1798178992; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W7L2Da8QPI1nH9u7Ukx7Dgaj70GUCl99rKqMWGsVOo=;
        b=bDeAf7VuCwXaYXnxlPl/rVPujqDP0b5VRXG1u6VDVVhgLTPtem7fxefBqIPU2Ch1Mc
         3PBg+XxF0wkR6US+z5INmGMFjE72LuGvkq+eiMhV1EEKw5sxlD1dn5kjTxEBwYlMnQ8o
         1fDBJ6dcqBksdpw9i1gwiRvaH1KgiBvDmhbNvJUmC3suesvldGPb8djXX4mWhLBX9bhr
         AdU7rT5AgQTbBVnc/hgtEO6DdC7G2A6dUccS1hOVVUwyFdsxM90hYc8+9o0cHZbL6WfW
         /BrU9c9PX0SZGeg0bHyEkogNo2qEat0OeTUnhf8YRY/cgD2doyNLG6E0o8PopS+3ZMfI
         OGSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574192; x=1798178992;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5W7L2Da8QPI1nH9u7Ukx7Dgaj70GUCl99rKqMWGsVOo=;
        b=f9fl/YqrbvTcLyJQj1j23dKyGFOMACAbg7yKJq2yU/4vPL1HHDCKY151CtTS/tmmGJ
         UN/qzQUGUIITXOnT6AkcG6PcscOymZ02WQJVD6qDFTBfzravb5XQbQ4jZKU64Yn7i1OP
         /LVVialnQYYEZNV5FXLwhHw6cPfllPpYVm8NOHJp2lkwGc+q1D+EA+uVl3DMqKCyS1p6
         xg9vJsNl5+sRchdFzZWv7PCDLGkIPZUlyzsC/xj/+Cu+Ziy5FxFQPql1bawZtjGBIOag
         fbRp+dCRNZ+5V1l7b9W+f5aykHcOl8p4vVCFvi+yzHXfEJplo7TW1aciLPXvouznlVyx
         wbfw==
X-Forwarded-Encrypted: i=1; AL+hErEKkKJ6riZyZJ9GjJPHZf4fuMih0iKcWbuh2wpR9zoAMnFEqJ+9yku7JgMWfsYcb15x3Bkdy4PzfV9G@vger.kernel.org
X-Gm-Message-State: AB4q+uEDUnwR9S6xQT3gG46rG1Bwr4MhW037XLwLeeslrNILz6CNspdV
	8DHHCO8RY7cLKi01n/MLJVXylDXdVdTnCNY+p+NdocS7bNOrAhA8wQCGqxL+Pntv/tnVi8ZwxN5
	8mDaE7U5XOkVEILKUaVgouZ3hve6K/I7rziwc3UOiuBah3a8iAwZjSlQT85yQt/xI
X-Gm-Gg: AZFdTZekzI0UFHZH7aV0JUrlcmU6j6DcwNZy2TIrU8n1dLlUjBSx5ikNEN3+0pgJ2iR
	2y7ZO/NMPsInU9gJgodUJ06YWqFknfa5YDxpRgY9CTeUI4vPh0Rjtp7phjxfXG+KPAop5IFPyNe
	xayJ4nf4xSGOEbTVofwpW447dy4PYCu8Z5XZb9axmg3JNkwIF26/Hroa/iLcRLo8TCtqMCtWLl7
	tgYuqoQcXBhaIjOO4i/rXF0hyOTHF/pZy/KL5nA7jrkPkoJnJ9/JwbwN/SvFRpCPrGeQurfWl/A
	IFdKHt3ezjKk0wsoZJ8M2IkuIiLUHCX+FN5Pk97B889SPy/7azl/gXDIbDeo00KgWHk25ieyy2z
	ca3ANtEqU7Ql+gsQrp7kuGfcWzSKTzYplM4dL36IoSEyBigj7LV+2Lw1uYm2tIOEz3gy+lFm0so
	rD76CMslgXLgh+qgUCP8XFDmyL4dqtGZ62DBkEHyI37QupZ3TC2wL3vCLnRQhwX1UaYCyKV5O9
X-Received: by 2002:a05:6214:53ca:b0:924:3f41:e319 with SMTP id 6a1803df08f44-924533bcea8mr89501376d6.57.1797574191763;
        Thu, 17 Dec 2026 22:09:51 -0800 (PST)
X-Received: by 2002:a05:6214:53ca:b0:924:3f41:e319 with SMTP id 6a1803df08f44-924533bcea8mr89501046d6.57.1797574191236;
        Thu, 17 Dec 2026 22:09:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:25 +0200
Subject: [PATCH v4 04/17] phy: qcom-ipq806x-usb: power down the SS PHY on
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
Message-Id: <20261218-msm8974-usb3-v4-4-c57330e55b5e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1641;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DlsD1kaxmMSQVdhynih1FMn5OhyVK2XYiNkmk8URMk8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4dxtpiaRQf61t/8Df5lcRdHphANeSEdxAo4
 wbw7H5T4QKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHQAKCRCLPIo+Aiko
 1ak+CACbbgm55qrzx8Ffc4YB5G70AG13dwSx4aZuHROsZC4NZdNmZtXUUtNVPBX2ZoJICjVq+ll
 Jo0Jtr8uttl1+5V0pJHPgflltiarvk7kQqOGpcSQ5FknAS/MAGPNR91Tx2r3EMQCzEy4Ap59KOy
 wCz5dF5QSlwlX0TSx3lvoAyI3NioGfQV83/EyhiS/MRZzwaD6y6HgHG5grg+3BAGysH9UcWJj0b
 a4EC2ztLZi7IOEu80RYycQ6iVVZY8Yuaw71QhxGp9+xmWNdf9V7zIUwKFyjozqRPa57fNhRVe2U
 v6DlY14Eg4vd10p4O8rgFjV+g4E+a0BpTGhbDq7ifYz0lK1Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxwhwPx0ooy8i
 dL0rcTY99e07DcKeGrcctkGUrdiqYy1wTof7ottiAMC2TFisGy0l4SfSSKP/iQ4orwY8Om8NuRn
 i4EP2wyELRdVirQMmchJHWlgAJ0rYScmNgluRf27axGMo4a2VHAijRKteSakqFiJkjXED3+lFHS
 smG5QwzMgCHWHRkB/5M1yZ2f+B0TwzpCC6BXEkgqeLjC8JUxNLpBnHJv3Glbs2xbi6KxYgg4SLL
 beQNGYujJhFAwypj2/T+q5Lf6dNhLiMb2rdAqwxds/RrFLST+H8Bm4v+hZChHmLOi3//4Sq7+dB
 kLxPOWHerZ7WJem9FNy6zb4u/UTU62FOdPQ7c86amHQO/XGb/brivZ6oOcC7T0rOxsHtsHCOdi2
 ZzrliYHwghi0jJzVJZBxSj+s76hHHYZtiQFBHBbAMaoztdG64xmrae1EbUBGLSgprLWM1Doblpg
 96a13TAlbWoEmZ4t1/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX0qrI3Pwj5QVQ
 rzgYckYt3ZLg8lEFEnTl/H/3TJWnicfjWRERnFjE5mKQwKcMGYkku1b+hsJBdvYQR/eRZ+gcHLK
 OCytKqFqW0siVrzbBp2XkRSURwwlnSQ=
X-Proofpoint-ORIG-GUID: lQZhigNL7vEgkmR-yehT6lKsFPCZbnvV
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ce30 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-GUID: lQZhigNL7vEgkmR-yehT6lKsFPCZbnvV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The SS PHY exit sequence is meant to put the PHY into retention by
setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
leaving the PHY powered.

Set the bit on exit, as intended, and clear it again on init, so that
the PHY comes out of retention when it is initialized again.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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

