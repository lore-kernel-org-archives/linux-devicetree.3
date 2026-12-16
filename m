Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380817;
	b=LoKlpdXrrioYeJHLw/iELP0qUNWlJ0u+vmLPRKSgL/p5N+WJMnJwnXATSE1/gENtzSs6
	 nUU+vcMQdfYuznoVwvrBkQzVpb7v046I5xrw+Fed9XZu/FGfjiPWEWXbJ9yQDUVlzdWc1
	 4fLyCXeiZSmEqO0Sa3UomMZUIfKaF03CQXAWxDtc8ndhepuEYzRIlPYfEIXCHUj9qfkMH
	 eZPkSATqblXA+TOLj0z2kMPLZfqN1Co8E4QjBI5YzG3hTlKxjrLF/dAAtX6a0MOu1Fnh1
	 0Sil0/uIiPqogyQNLwC6A6SwGIS5rQHHp9cXa3GQ1388uduXZP5XdY2I+f3q3jzlS/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
	b=Y9kpdf6hGCHmyMnYXy0gLa0Aa6XqMziQEhj/+VOeRatjo7KRrkCIwHOPtKwV3lVbqcvK
	 5ASsi8uwnH2MZLHm5jNAn8rZD8G+Jv+G92JYsULo8Butqqq0DBYUvKtBmhfGJUyWM2kDE
	 hkFJnJAHw6Pw8pZwT0gYaYC6+yKlFV7C7wk/ya4I5bmhECshJNTl2ErOnfIAjw2BU20cE
	 5cSxUCXp64CZS+zcEPBDcBZ2j4RcZlIEpKXclY7tHn4iLRV+g81kdg47J9GTQ/klKpsGB
	 /rN+85LNN9KvS8mQVueTiOYSNvaJUrGg21u0JL0lq+heFI66eCB94yX/RG6TlsBkvpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVEx4SlS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JU5WchmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C553606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C553606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVEx4SlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JU5WchmG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLH931109448
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=; b=ZVEx4SlSlsrkre0s
	5GKnLPyzcOcfpMWjXr91UUzrjFsXTIQebmiY8lgjuZe0xlmPZLue7uoU6JFG7T5a
	uoDziMe5jN+TPkrAUcpGQQ8ur3j9J3yndwcr9YMD8OXPjNs23nN+Nqd4ylc4F62X
	7yvSuHgi0cQO97Ls4WB9lk15nSN8E7CvAeRCwcdPZGmoRvpgankdZrbCxG//vrJp
	sBtWsfTPo5MiOe6YfZR7Ok4C5QYoyCk6wKzs/GvFFtbNw4wcnJV+xavW7MY4/Yji
	ud2WLOVA9ekTqZmXPyBG8mcCZaV93eEURfb8ebUPm6pzda2auN3bX8DOGXnTqtVC
	eb+Tmg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3y35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:56 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92135a58c91so33997976d6.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380816; x=1797985616; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
        b=JU5WchmG7lC4vLyK4KZlmMTXvp7Ko+14VIVtNxYNmPnzqUxoMn1cgmrppUWxZSGz/Q
         Kd6xY2MHXOGLZ08+gLpR4WT7uL+ttGdkqzVov395NnDE8E0k1a9Fy00SBh6J+uqPoSce
         pK7jPlGXfBpw/LUZSBlocX5QoFBSQNhO+SizrR31m9L0XGdARzzIr4GYzjDv2S+0+WPo
         jhSf9xjIfzouQuaS10ugRnPQCzneWOWrO1db2O2A20P3gcUUGpWz+dgUqVl78n5axdSJ
         VQEg9YtKu2QwJKFi+IICil8D2Lxj3UhhUBqsQZL3gchlEaQpX8o/FAzJL6A0a/5UfTjW
         dr0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380816; x=1797985616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq7GtOf4PsW38/agG/g3pNVmIMaYhTeKOV+pYe7vN8=;
        b=K670K+XEtTO+Qjfb3/8/ykL9bmXy5r+0ydY0DElzeSy9q1qqtdc+WnVhyJjTe/rrOZ
         SuERmorpd0oViXNLpHj1B0HlKD80yfz3wrRxhJJlJhomkhLNMCeXCodkKOiuIOAo6eWQ
         JIrWe47bW67UomOAfSa0QEaKf5GDPTOdwdOmkDg1ug7vnkm1rQjiIunmvhQrz+pkFcOO
         jtIfWfceGxNbU38E2KltRpG3WEoA/stKLYPagHGFOUNlpwcNCRISq/8edDrnwclnUuv5
         V7EPksrTOc3esHsXsxxoqMeATHOVzRuAsjOj3u0klXcvymr3mqlhe6fg6Hcpd161p6UG
         LIpA==
X-Forwarded-Encrypted: i=1; AL+hErEWvxiIqhtadZDl7JDJteOd/kmMc22N4MpjRKEf3UieqDIa9nGTGQeRiz7fRKnSY0ohqnEzLgsGv6Ms@vger.kernel.org
X-Gm-Message-State: AB4q+uGKgv2GEgFi072OZUphmw8MtIkoh+wezu1OGbNRghtjgwK+gw6D
	8/JiVOfC8MIpkGF+yvAGh9AlCt7GX7+ILxAvFUIR6aK+oFfUSoZBnWaqspc/ZwGdtKS2OX09E9l
	IkeBZMpk9GOKEbp9cP/S3be4NqfRrcP2yjkUTqsST2eD0xlsCQP3JKiKxbV24i5c4
X-Gm-Gg: AZFdTZe2HXy2eJY034E+ETz0zvx7573/ZK4AFk8kOhhiyGRdfPdtkcuyE9UDr4N0NNu
	I9ltrsuxmsrGei61y2c1AuuQC62SPU2RHNdwylSvUoBkPhl0QPlCYhsFk0/+c8Osg3uxwxGb/Mg
	fu31EriiIxiXlUSMUUiggU428zAX31tGsCEygh3o2xSJWeNOiGY/x4/Y7I4tj2Eb8IsDUVGDdYQ
	psZAUOkgSIKTEGehb11CDpAqw6x4HmFMF/g9FcxHwz9SJJn54XiVd85GT3OSHHRa/3T1NC8+ytJ
	YQyFczutxIvcLNsUrHD1yubVKrXcRBSXlDkZVWftPdugAzRUX5Qn7TAf2IAB+VK/sQesu/P6R6K
	VB+aXpiT0Ve0EEAfdyjkRLXtYxyzrAJ8heJQuyM96xMwC1jsrJQHvEIcWFF1wz+Y2E9YTwTNakB
	kAT7/rPGxN1ADL/ErRO7LbEE18aaQqpkfxuCRoxCsH1p2Ltr/NrE/sfeWTY7kyDNH/voJ8adz1
X-Received: by 2002:a05:622a:8d11:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-5603de22dfcmr16008531cf.73.1797380815578;
        Tue, 15 Dec 2026 16:26:55 -0800 (PST)
X-Received: by 2002:a05:622a:8d11:b0:55e:84b6:bb3 with SMTP id d75a77b69052e-5603de22dfcmr16008091cf.73.1797380814974;
        Tue, 15 Dec 2026 16:26:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:23 +0200
Subject: [PATCH v3 16/18] phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY
 block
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
Message-Id: <20261216-msm8974-usb3-v3-16-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2508;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+YarUGdKemM27g/JgZxjYEY1u2S+vBAQOyJVes3tbWg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqt2peiETI2TSajBrcdcmQ3tH2SZHXlNGIiK
 ciTo6y5GJuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHarQAKCRCLPIo+Aiko
 1ShBCACy0bv9ew9RVdgk6GPuH2R3peSKVP0NtL83QNxDCrMBnvHuh6DLqSb1Cd52314o8RcjI9r
 5zObyD9/wu9FMBknitY0wcOnGtlNjBQsgSh9mNvelKZLuQxT3VfXH4UyzL8awWd4TrEW94F58e1
 drgKwAlnQkTRoli8UUkj6JP8XmT5XNyNoa840h4SC+Q4XKKXUDNC1nvw82QAeUsgg2DRSGZ9gLP
 vK8ryEXOlQNnNkCPaYzU0MfQkLshftvtyoAzwvKFIEYUU0qyoSF67ANQa68YgG3zGObs2e6HUUr
 52Z8lS3ITx428ixfnpDTlARgNLHklwnpdsK9+D2QuRRTPAVe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8u4TP1+T1IeE
 1ILDy/glfmNgY95sXcuIN1twTV5CHk+GfP7wvk36DkJQ5fF0U06l7q9yEBiHO7ZK5UEJ01pNgWB
 DmNfI9UYlsIy+LNVwiP9W0Tr+BX1JYg=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dad0 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=ey8lXQcqHXO8fs53NDQA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: 6Zcrc2gq2TSSupM0FsoQFJNqbLZj9Hrv
X-Proofpoint-GUID: 6Zcrc2gq2TSSupM0FsoQFJNqbLZj9Hrv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1bzsbOplgHls
 RHhcrNkLxBcPaFOLWV/b4ptPHFK4uJ/q/EnoSLdW58NBoG8dx7bqv7Wb5pzWSpEDCTWm6sprS3x
 t2CipsbnYwmSaqaxYCl19DQ+VjuB/7dlaHu7LgOAADqH6Bqbz6bH9KfT+//TsUvLP4hxcss4EC2
 V8IHV554Lt9hyb9pfln9Z/hCX9D9sIq72xpuRXzWiNl/nNYkf42fWCVJJAIgjVAoUMelNYbLm5G
 tfSxFvlBL6GmGgAU4g03lXnXi9vyt95L1SvL+aJtojaXNoPhxy31vYQpsAL7eIX+Awz+fyyGhw2
 +sWBiF1hahJ6rYe7AQDfDyeYGCfjyfbLAYOyifVg242ac9sHLfnNGseLaF/S9ONHrzfGWCK6fRz
 MFi7ohmxwIxb1bkbQ5eB2wpV45KYlupUO6Ya/D9wTZxhGLIhzmXJ6cT+U3ZVL8aF3LZ++EEIH3F
 XKrIDavxaq9Z/UMFOoQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 SS PHY has a block reset in the GCC (GCC_USB3_PHY_BCR), in
addition to the PHY reset bit in the QSCRATCH control register. The
driver never asserts it, so the PHY starts from whatever state the
bootloader or a previous user left it in.

Pulse the optional PHY reset before initialising the SS PHY, as the
vendor kernel does with this reset on the related APQ8084 platform.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 7796cde9dbb7..4316f270d363 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -8,6 +8,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
+#include <linux/reset.h>
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/mfd/syscon.h>
@@ -128,6 +129,7 @@ struct usb_phy {
 	struct clk		*xo_clk;
 	struct clk		*ref_clk;
 	struct regulator_bulk_data *supplies;
+	struct reset_control	*reset;
 	u32			rx_eq;
 	u32			tx_deamp_3_5db;
 	u32			mpll;
@@ -386,6 +388,16 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	ret = reset_control_assert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
+	usleep_range(1000, 1200);
+
+	ret = reset_control_deassert(phy_dwc3->reset);
+	if (ret)
+		goto err_disable;
+
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
@@ -500,6 +512,11 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 err_phy_trans:
 	qcom_ipq806x_usb_ss_phy_exit(phy);
 
+	return ret;
+
+err_disable:
+	qcom_ipq806x_usb_phy_disable(phy_dwc3);
+
 	return ret;
 }
 
@@ -617,6 +634,12 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
 				     "cannot get TCXO clock\n");
 
+	phy_dwc3->reset = devm_reset_control_get_optional_exclusive(phy_dwc3->dev,
+								    NULL);
+	if (IS_ERR(phy_dwc3->reset))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->reset),
+				     "cannot get reset\n");
+
 	if (data->num_supplies) {
 		ret = devm_regulator_bulk_get_const(phy_dwc3->dev,
 						    data->num_supplies,

-- 
2.47.3

