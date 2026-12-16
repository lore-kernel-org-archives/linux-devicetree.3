Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380816;
	b=1/DRvb7Yqc84GlpnLyg6hPYI7C+d3hTLQn8DHPSBqXXjKazF+f0SguCHIEv4DSpiFHyO
	 6KD+bUbsvpZBs42Uhm8C+lg8C5BllKu9KMB9AToPSMPEccx3QNwSH1U9h8B/t1E75Lscj
	 6p66VYP3GH+DDn6+B08xy87MAt+XHAfW1QF+JSi6lotzHLx13Z5o0a0SB6jaI4bHbVTrj
	 4/F8d+4Th/hGwppv0QBMnA04+MRdbdeoeUs6QANipSe77MNUejdbQ25zjLvDsTQ3ugZ8p
	 qFDjhK0dCqfBFPPIdWs38ztEwKFA2EjJezjpjdxyk8XJ/R71Uqvx2T5T4QQSItWH7fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D1+TyeT2NyjLAhLydWpf5J85coSM41T/JV65M13a5Bw=;
	b=3kZGpk3v0LsQ89W0xeouTP99lpAAFB1Aup4o1lRQq9Jhg68m/E4qvHdTwAqgYNWf+DbF
	 H5DhIVfePM/sO0o+lJeMVsuHgy5kJWky6gn0Mc/GNHa9jHZsD5OorfzHDiIE1IAYsS6Ll
	 37qaU1B1JXx0s8y7yV7C47RHRCfjK/jHIZwmJVQIHMueSffjngXL9YFHEwHdqoJqwlJ4e
	 C6cDcnUqIfxtPP5fTnNF8wgpT6CEwlhhbqIQrHrRGvZ9Ocv/YQPI/j1ron54fUQUWkMWi
	 vApNRfpIOAcpyiUXOo4TafCcax4qX0oCDay+3Ibs1A0kOClp4uax3nRrkKpxqP6fKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lARa2NkP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fje4qdtE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C965C606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C965C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lARa2NkP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fje4qdtE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGRu03683986
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D1+TyeT2NyjLAhLydWpf5J85coSM41T/JV65M13a5Bw=; b=lARa2NkP0m1qXzd5
	gtDt302GqxtuSFzuEH9g6dXImfA9aEY6TegQZSvl59dNXVisFW8In/kAPH8LcGgX
	DLM/Ih+c3PMzkUovQHP/ctww/IAKJ5rSj4LIV/2X/QDJazP/ZnAAvnxJiBSfju45
	FuxAnGJBDHzfvgmt9RtPPUMuYxcCi3j+VvogxjCp5hUf/MPBQr55Vk9APXhse/26
	9tlee3TyZ4fL8SoKBsb6JnuhIjX966VjXQTjmYbIik5mrSUvEJ970eaGVM+gnJXA
	kZLLEBlSe4AsSqcmLdrvUeqQyyEet2hoCFJRFfZZyPCRJF842e50b2eXSR+C89yP
	2NQduA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wpj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:55 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so26397621cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380814; x=1797985614; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1+TyeT2NyjLAhLydWpf5J85coSM41T/JV65M13a5Bw=;
        b=Fje4qdtEHzou17+hFjgPobqqNP4AXrgfMvRMDoFgwrbxjmxm877EJRB8AiL93efTmb
         31xNhX1g99s4wLwAWSlEFnybjdnm6CaN2eE0iK1Uu+SGkF+eVePHJb/GbjXY5OGAceUI
         RGpCZRHuQFkkFaaa7AkEzffk8+EspMKHvLrhBYtnYanrO7ope8FVGHZYAxtde5QE2zZ9
         ZmsH/aHISTQ7JlENiD0ZQhTpyiVtSZrG3VRdBidYBJ8vLNyr2Hq1besr5CRMwm+7nxNU
         sYr3+McYpe87HYRilAMpiqh3uuk8DJWnAPGBtc9sH8GUCtbtcQ6MEU/qtYJK1aJAlfjH
         f1Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380814; x=1797985614;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1+TyeT2NyjLAhLydWpf5J85coSM41T/JV65M13a5Bw=;
        b=IjziGgfDHgR+AvAHivFMS+a00EQTB8cRlgKrvu0DgjUmzpHpKoGUTuyptbPq8fmASK
         Id0uBU+2rzFzyWxnoACqVdqq0fCgxTVQmpZcCtc5JvaN9lEBFTO66pz21sLsdccyM0dU
         TIF4Q6UaEJKsaO/No5p2N68Ra96HMnbHOH7lepFgI93OHKiEDduDWzjWPhdsw826mdSj
         6A/uohtl8o8gQzfduVib4Qlc6gRcIiUh8MBIkkmO3S4fVEWEgENbHLIQWYTekYhvPplC
         Xg0TinqMNAsHY/hrAwivvE58ItVIVrNWYbZ2s/iSlOkAUVcci8CX0+ue5xHkxrMixn/h
         ScbQ==
X-Forwarded-Encrypted: i=1; AL+hErGqZK6I7bd2MWzB/7YqI6Pl2+itaZvY/Mqc6fwT1FyxH1dsRhiSc/5iFOFh/8b/7SmgfGSn13wFsvnE@vger.kernel.org
X-Gm-Message-State: AB4q+uEKIb8ga2x85b/uVB4LV/aWNmIopwMB5xtbWP2sdsh7LS2kJ8l2
	zlXsUhp+deftW+3OhACmuXy8Sy9IIvew9UfAhOQpDYGRJyAX+0fJ2HJOQHQUGfDZr56wPAVyC5z
	wOaVwvxlkwHdVA6x55KeEJLlW/y1AQ+z3DUzEkr825MUYdYXF+zFkEpDlX+oxaicE
X-Gm-Gg: AZFdTZcN9Sug2HxrV32/rlAPqoM54JldnzmZjMU470B5r6ihjRZneRohfiJiN0uYfK5
	D/B8GCura++kigydGrVetYfnNCftEWR1lRUnw/6P+NkcqJIbpj3wETCE4xL3Ag3HAVrx3hQoL8Q
	36mBQpURXHhm0ejONrGM1KEhRvJgTOsf4uWiX7c/XEvUUsZPq1tsX82Cyl6TRTD8YMakwj5uRIp
	MRJMyPyvnvgk5BhtJjM6xE+mIhGKJJEi4MPzJNIhNjDnF9fLWRlx0r/bFPsunpZu6OdHNdA3XTZ
	EXb+eG1Ln6lT13K+Y2p3m+pSSzolRz4mOW030tftZ3AfjF60CtBOVsgLbhosw/RUkEuG6hmMk4u
	c3K/k6reBqQA9HRXbVeSSoMGynCAVmMkzQluqHk/vQvUBNdz1c9QkDi5sTrTLrzx+cclao3aoyd
	jdZGdbHsrbAlxbrgZBAS98Gk7y4qe5jeVB0erkuq77+GAb6X+rt3qfkAtFaSLUkUsJqn661Z9V
X-Received: by 2002:ac8:690b:0:b0:560:23dc:6065 with SMTP id d75a77b69052e-5603fdfd6c9mr6348011cf.25.1797380813965;
        Tue, 15 Dec 2026 16:26:53 -0800 (PST)
X-Received: by 2002:ac8:690b:0:b0:560:23dc:6065 with SMTP id d75a77b69052e-5603fdfd6c9mr6347721cf.25.1797380813449;
        Tue, 15 Dec 2026 16:26:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:22 +0200
Subject: [PATCH v3 15/18] phy: qcom-ipq806x-usb: enable the MSM8974 PHY
 supplies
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
Message-Id: <20261216-msm8974-usb3-v3-15-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6917;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ukwdTxBKUC42brVoHMw6gtCbrU148TenrLzOfiKhhmc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqslGiSfvfpTHiCiRJuHkLeG0gtBYDRLEk+O
 WziBWGLn5eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHarAAKCRCLPIo+Aiko
 1UnACACni9d4szdXzGDfvH7Y1etB6rTwvMuj68kh6jESHSANUniev9VZ7BuEvzuHK2BAh6ZbBgw
 X6rrAAVVKTRjlbUh6eaPnewAsB14y7+DFR9/d3WXK0BwbB96FZPkPPNx1wCazXY0HCVLWdoF1cw
 I35TWueiWcT/+ow+mC4QfxL6gn7R4pguAKAXeQyCUaTgjdSRLccFzkE6CFjUdPS4NZrS5VUb6Lo
 t9U7UvKiPcL7jvffuEbdIauAT8FJCj96wDzxSYSVbyoKMEf9ahRaMUxnui9oeKfyhsqC7GFbLcT
 EN4Z+yBCcX8Kt53pDSZ4/glX5Brt4Lxoyt1vD83a5so4NXe5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8xjB9eofoGb0
 Vew2+8NhQrCdEv4TKEV3q+arfznVB/Z32QGvyVoCAj7yijv1fvq48vEUfvuFwdvFfLbjXAb2Omq
 6eW5f1aAvNEv8zkKxZQ20McuuHgzrWE=
X-Proofpoint-GUID: per9guroVzX7NSldVUzvC3awZd7gjQy3
X-Proofpoint-ORIG-GUID: per9guroVzX7NSldVUzvC3awZd7gjQy3
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21dacf cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=wyHhOgjo-a5JaYr159wA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX0iyfG9+OpMq0
 xPp2dxcsLnZccye+61456aeF+TZr6RxEppPuEdxDNP92ALF+hiQ9a0oYNOs5FSapg5F0YStjpqb
 rF7JSuT1DgpaZDanovTvmCGIiE1hxmqSIwxN14c2XcKohuOizAlNNQ70LCiWONfFibCZjQaj3IT
 PB444YhtKX3VoBmTUbQaew88X1/ohqRmKdK1FRYl0hshhMSIZ4R3AcGl2gkCp/NM9xa8ssSz1CQ
 vrKj4OAH+oalZUfGhhOVVgYei+rVX5LyUjX9Qe7OURn5r/ldfN/0xEZWwIbjNvoYPh51gsdKcWh
 P94O++UOl/4qpE65UXVeQjTAbHmLYZwPVuf3PZbCgHB7NdeK5D5zTymTzUGiwht3d7V6ipmi1oE
 Pyds57d7JWx3nvMnGjXO0gHRjd393C8cHbE8AJayFX+N8lTqSaIO2iFENA6tXqnwwJ+E8Y2KI2B
 6Hu2SurrE6xCwh3gIxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 HS and SS PHYs are powered from the PMIC analog rails, the
1.8 V one for both PHYs and the 3.3 V one for the HS PHY. The driver
never enables them, so the PHYs only work while some other user keeps
these rails on, as the ChipIdea HS PHY does on the APQ8074 DragonBoard.

Get the supplies for the MSM8974 PHYs and enable them, with their
loads, together with the PHY clocks. IPQ806x has no software-controlled
PHY rails and is not affected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 93 +++++++++++++++++++++--------
 1 file changed, 68 insertions(+), 25 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 8abe8fef4401..7796cde9dbb7 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -7,6 +7,7 @@
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/regulator/consumer.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -117,6 +118,8 @@ struct phy_drvdata {
 	u32		tx_swing;
 	u32		param_ctrl1_mask;
 	u32		param_ctrl1_val;
+	const struct regulator_bulk_data *supplies;
+	unsigned int	num_supplies;
 };
 
 struct usb_phy {
@@ -124,6 +127,7 @@ struct usb_phy {
 	struct device		*dev;
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
+	struct regulator_bulk_data *supplies;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -249,21 +253,50 @@ static int usb_ss_read_phycreg(struct usb_phy *phy_dwc3,
 	return ret;
 }
 
-static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
+static int qcom_ipq806x_usb_phy_enable(struct usb_phy *phy_dwc3)
 {
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	unsigned int num_supplies = phy_dwc3->drvdata->num_supplies;
 	int ret;
-	u32 val;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = regulator_bulk_enable(num_supplies, phy_dwc3->supplies);
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	if (ret)
+		goto err_disable_supplies;
+
 	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
+	if (ret)
+		goto err_disable_xo;
+
+	return 0;
+
+err_disable_xo:
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+err_disable_supplies:
+	regulator_bulk_disable(num_supplies, phy_dwc3->supplies);
+
+	return ret;
+}
+
+static void qcom_ipq806x_usb_phy_disable(struct usb_phy *phy_dwc3)
+{
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+	regulator_bulk_disable(phy_dwc3->drvdata->num_supplies,
+			       phy_dwc3->supplies);
+}
+
+static int qcom_ipq806x_usb_hs_phy_init(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+	int ret;
+	u32 val;
+
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
+	if (ret)
 		return ret;
-	}
 
 	/*
 	 * HSPHY Initialization: Enable UTMI clock, select 19.2MHz fsel
@@ -292,8 +325,7 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -304,16 +336,10 @@ static int qcom_msm8974_usb_hs_phy_init(struct phy *phy)
 	int ret;
 	u32 val;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
 	if (ret)
 		return ret;
 
-	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
-		return ret;
-	}
-
 	/* Keep the power-on reference frequency selection straps */
 	val = readl(phy_dwc3->base + HSUSB_PHY_CTRL_REG);
 	val |= HSUSB_CTRL_UTMI_CLK_EN | HSUSB_CTRL_CLAMP_MPM_DPSE_DMSE_EN_N |
@@ -345,8 +371,7 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 			       SSUSB_CTRL_TEST_POWERDOWN,
 			       SSUSB_CTRL_TEST_POWERDOWN);
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
 
 	return 0;
 }
@@ -357,16 +382,10 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	int ret;
 	u32 data;
 
-	ret = clk_prepare_enable(phy_dwc3->xo_clk);
+	ret = qcom_ipq806x_usb_phy_enable(phy_dwc3);
 	if (ret)
 		return ret;
 
-	ret = clk_prepare_enable(phy_dwc3->ref_clk);
-	if (ret) {
-		clk_disable_unprepare(phy_dwc3->xo_clk);
-		return ret;
-	}
-
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -484,6 +503,15 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	return ret;
 }
 
+static const struct regulator_bulk_data qcom_msm8974_usb_hs_supplies[] = {
+	{ .supply = "vdda1p8", .init_load_uA = 19000 },
+	{ .supply = "vdda3p3", .init_load_uA = 16000 },
+};
+
+static const struct regulator_bulk_data qcom_msm8974_usb_ss_supplies[] = {
+	{ .supply = "vdda1p8", .init_load_uA = 23000 },
+};
+
 static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {
 	.ops = {
 		.init		= qcom_ipq806x_usb_hs_phy_init,
@@ -501,6 +529,8 @@ static const struct phy_drvdata qcom_msm8974_usb_hs_drvdata = {
 	},
 	.clk_rate = 60000000,
 	.hs_tune_val = 0x00d191a4,
+	.supplies = qcom_msm8974_usb_hs_supplies,
+	.num_supplies = ARRAY_SIZE(qcom_msm8974_usb_hs_supplies),
 };
 
 static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
@@ -527,6 +557,8 @@ static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
 	.tx_swing = 0x7f,
 	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
 	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
+	.supplies = qcom_msm8974_usb_ss_supplies,
+	.num_supplies = ARRAY_SIZE(qcom_msm8974_usb_ss_supplies),
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -550,6 +582,7 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 	struct usb_phy *phy_dwc3;
 	const struct phy_drvdata *data;
 	struct phy_provider *phy_provider;
+	int ret;
 
 	phy_dwc3 = devm_kzalloc_obj(&pdev->dev, *phy_dwc3);
 	if (!phy_dwc3)
@@ -584,6 +617,16 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	if (data->num_supplies) {
+		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
+						    data->num_supplies,
+						    data->supplies,
+						    &phy_dwc3->supplies);
+		if (ret)
+			return dev_err_probe(phy_dwc3->dev, ret,
+					     "cannot get supplies\n");
+	}
+
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",
 				     &phy_dwc3->rx_eq))

-- 
2.47.3

