Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877855;
	b=lAchaCtnIBksmGIe4RS4DmcQkGebDOzRYVRYRyiMQ5tpKHNJhV5oiVag/Ul8GRhcTxYE
	 ZW3zVQ9M+ec8OQ5th1dMc3AOTHdtki5EcG27kP5IauvVyvSehklQ5jefBsQMbPw6rU0Jz
	 0ZR6IisaGVgHAbE8YLbjzaYfaSudcp9T69MLjHnP5ivAfLyUNtKrzFNBnCiZQJv19aCy2
	 tP0mqLVijp9CGEEkUHRdv7hkyxIKR7JdzFdHp4G4fxQAOpaXJW8G9kmDepwEHO379Xy/b
	 RNZpPhAjcrtxZ3RXQHlETq40x/jyHjm9riAdi7N4pOx2Z1Wo04yej3RRNBSxRbC4adA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=;
	b=Yf5ekAYzuegTlFjik21SLjUxbOwyod8U5f0ZCWTZNptjwVwiUcEuVFzb1UG6sVkUWrq8
	 4j17cAJHrUo1ZR5WmyO/DcWMPofTeg1rpQ6I7TWJy2DAIP0CvSPwVKzI57nd/SifH5xgp
	 QxXS12ywITD0VJB9VjlkbqLCl0ZRgVtJkUS0Uc6sp5N1UgXHZVvPAEgy9nlgXcX/Rta7A
	 yxaqZMxUml5NkkwjgEIDVWHGC3BiWfDQTrzptNLnmuQBiVmWpHKBlCffVlxTWhPQYxOHZ
	 9Oh36aRlees3QBXtPXTymz8PgWI3r70hkNMuR8wQ+/9yVTusGZIweFAa5vrIiDvn5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBjt8zBg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gRfOaj2Q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67013606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67013606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iBjt8zBg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gRfOaj2Q
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2CGt72019493
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=; b=iBjt8zBg5Bp276Bn
	FMOV/hp1x7YYJVu3dNEsaMzCE5+z6qqjcMC4jY3+Tr1Akn/szKOHpdHOc6Ku7WZy
	c9thOFfSSUSBdo4YjKzYIPPpbRiKMfBldjHnKlCePxBYdADaJ3eKqPte3oDzskEk
	cch2/spfWi7pwztWxh0Ky3cu3cKWBWaUFs75CXbORPC+lVw2MznTXVmNJ3OHJIbh
	1YvEmw2lpClHMxV2SOWaOkPmLvGH5BTUZUq/03MUoX6+0d7D/NOhMnzp9UjL6sir
	6LJYeX6P2C9wMo9LYY7erjlb0LqFgp1E0IdrPhTWZSVFPYLpqYFLhlCa+eTU32uK
	wf6RWg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pnbaag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 04:44:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-30bcb065bfdso2212403eec.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 20:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796877852; x=1797482652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=;
        b=gRfOaj2Qqg3/P5XHGa4YuamLZzhle8pUooSMKsfTDinD9xhxnISol/lXXuxYNvj1fK
         Pb6zschGbxBmBJYaKEuCrmsYppcAIN/k+jucHpqG0wK8VBEuL0PwI1nqIvfb7rTXRIcf
         CO6Dy3rw+wTOwhpcYH/5YKlTGQpyWmQzn9cwjnmlkqEFZlNoQsSZro/1RAxyMV+JVjPf
         WmPQDUweibJmEYfn5QbotDZH0nccfUisRl2X2jHYgIIknHdXhhdnAjDKl66G6uE/zsnl
         ziMneqrHa/MWggFXVm3yrJbsjURMUPrB8ws49hnW7uNBDY75oeoUT+8x9UkNkSbQn3IV
         HDtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877852; x=1797482652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xSLhgP7NhONcKpomRo1sK9nuVPcvmapq5a+6RIYX6xs=;
        b=wfwJnBQPGDYiZLP/maE3ie3nVY11kdcjsxQKm5wAQ5Lh9cFb6T12mis8trBtCJn48h
         do6VoNxESjx1jGKsqIz+hIATjnftRD77xlSZXsYXzljhQO7OjyB1UCLHZZyCLXBMZzwM
         ry7cCFtYTJiHP9gi7bfZKGlPbHrMqw1uYva9t13JGxPIV+sG6VzFaIYd3m5WapuJldir
         0ES8i90LgJHyAjfhKGWuWEAMDrSmhSKtJ9NSZ6B6rPgNDKjUO/0EVkkyT4KW0uubWHQ9
         K3Onoq61yi9dv8F6JWgbVIPsjLPDBULbn7BnUAMMjkYXIPtBa7p+RC3GbGjdaXiYSg+b
         0zzg==
X-Forwarded-Encrypted: i=1; AL+hErGvfxVAp1wLwJa3gW20kRLlkUi0R6RWEGVjzQMrhStx41cUVMLOSrH6IVjfpUl+LIlMhLZFbDj23Msg@vger.kernel.org
X-Gm-Message-State: AB4q+uG/APRqrlaoF5tfzmuDlGtVjv5yyqhM095iZrWbedSPkP7YCsvh
	JCoz8kucS4XzBr26qYnLWOG7BWUyakw9iY3kLj44day9ybwXfz+8YZONPw38IJR95YR0m+y5nZd
	C22JpjwogTvrrteZwSPIqrbcbBi6lUXnPQalsLk7fKL4zhJ9mbjOwo7dZ/4WNX1RK
X-Gm-Gg: AZFdTZcP17ozxjzQp2gAX8WL07OQYAfFNeINnDi3byCCfzK63ooaYo4COB+gjS1yw+5
	aDeIIhm9DU2M9LbMN6g47/frv7kMEkFhevki72EoUbrzfNksmUUT1RHZ1p+IxRslv6BbnlOMO2u
	E3mnWdfsVCQiDrK/oTg1dzt7elEZRwH0+k+0ll3Ev8uCelrvX/Zdg1L6Aqgaq6pSRThu8xU38p9
	8YGD/ph8UR5gOyMgw1/bbTSYXtcRV/gfkr4mAbkzHbCBGo7syzfgXjCnXlPkSicIQ077J97BUIM
	QacN2yZB6NiGTtKNBnx582GFsG4ufyaau4/HQJC9IMxTgPd+cQLm+IMwk6BiHXmLsKELLNPwrvB
	km6iNOgcslW02JuYLIBfpPlmnGalby5qg8AQW8lh8w1qVYXGZ8qnSFjAQsPCnNTBJbyRMkKNyPM
	Lsm8SpS1KLLeHQzon0M2/bd/hx0yzOUud1WZU+Cy6/Hi/NeIS4GwV2k4fzVTM5fsLFR7ysgWpvC
	Af23NuBEbPF
X-Received: by 2002:a05:7300:8803:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389bc604593mr4915422eec.40.1796877851983;
        Wed, 09 Dec 2026 20:44:11 -0800 (PST)
X-Received: by 2002:a05:7300:8803:b0:386:b801:cd06 with SMTP id 5a478bee46e88-389bc604593mr4915401eec.40.1796877851486;
        Wed, 09 Dec 2026 20:44:11 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc42f3sm13243617eec.24.2026.12.09.20.44.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:44:11 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:13:59 +0530
Subject: [PATCH 2/2] pwm: ipq: Add support for IPQ9650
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
Message-Id: <20261210-ipq9650_pwm-v1-2-0641124dc69b@oss.qualcomm.com>
References: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
In-Reply-To: <20261210-ipq9650_pwm-v1-0-0641124dc69b@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        George Moussalem <george.moussalem@outlook.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: AMBnESl0HN1B9oq8vPMnt2z1UJHiCBV_
X-Proofpoint-ORIG-GUID: AMBnESl0HN1B9oq8vPMnt2z1UJHiCBV_
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b1a2e1d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=JiOxuc53LlPSrTXlHKcA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfX6Otv/QQK1Mm8
 pgKqqAD/T2vTw/v1aEjJuuvYK3bEKygz4fi77VF/lo3gNqVD91itav5Ej1grRbPVycyUm+NRW73
 uGmpJFdio2lMk7H6fapImqyBx/PyP0o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxOCBTYWx0ZWRfXyVFbMBs21nFf
 qlaDa+7sw3zJAI4lyZ9tyLGdduJqjwYUXoKJT8bowNUV6M+lTzm8Q4V939nvHM1BArXXujW6ywk
 Cu+Kz+X46+BT0DWqrNmB+w4bDNwiGl0lfTR0hXMH+owHo8fi+UOzbAqR0b/DfnQgcPRBdzTEZ+b
 Rsexf5H3A5oPs+M2U5ql36b2y02ucYpVaIPvuIR1w84vnNnUQ7Q90yiFfz5dhAmPePxlRu9oiom
 BLU0T30s9DA7z6ZhiPryUjCkNeWMFRZVxQ09feq+/lPmEUmI9zZSPXVSjT9eugNaBCVcDC11FhJ
 H+0SYmhoKfVrT7f/u6XlRMownN9/7oo61z96RAa6uCdWNQo+/K3jbDsC+puEG7XMSbMTWRz5x32
 vOlrTK32BP3iyXvHFn/QYzwRjRwXDq7xyufVikyLYRF6CF8eol3cVQ8bGnvvGJTSHltrveScPwO
 nea9RLvG8WQ1WBWDjaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100018

IPQ9650 has six PWM channels instead of four. Introduce the device
data and identify the number of channels based on that.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/pwm/Kconfig   |  2 +-
 drivers/pwm/pwm-ipq.c | 27 +++++++++++++++++++++++----
 2 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/pwm/Kconfig b/drivers/pwm/Kconfig
index 27c8a82b2687..94b98b1126c8 100644
--- a/drivers/pwm/Kconfig
+++ b/drivers/pwm/Kconfig
@@ -343,7 +343,7 @@ config PWM_IPQ
 	depends on HAVE_CLK && HAS_IOMEM
 	help
 	  Generic PWM framework driver for IPQ PWM block which supports
-	  4 pwm channels. Each of the these channels can be configured
+	  up to 6 pwm channels. Each of the these channels can be configured
 	  independent of each other.
 
 	  To compile this driver as a module, choose M here: the module
diff --git a/drivers/pwm/pwm-ipq.c b/drivers/pwm/pwm-ipq.c
index 3e1231b212b1..88bdfa3ca6d0 100644
--- a/drivers/pwm/pwm-ipq.c
+++ b/drivers/pwm/pwm-ipq.c
@@ -4,8 +4,8 @@
  *
  * Limitations:
  * - The PWM controller has no publicly available datasheet.
- * - Each of the four channels is programmed via two 32-bit registers
- *   (REG0 and REG1 at 8-byte stride).
+ * - The controller has up to six channels, each programmed via two
+ *   32-bit registers (REG0 and REG1 at 8-byte stride).
  * - Period and duty-cycle reconfiguration is fully atomic: new divider,
  *   pre-divider, and high-duration values are latched by setting the
  *   UPDATE bit (bit 30 in REG1). The hardware applies the new settings
@@ -27,6 +27,7 @@
 #include <linux/of.h>
 #include <linux/math64.h>
 #include <linux/of_device.h>
+#include <linux/property.h>
 #include <linux/bitfield.h>
 #include <linux/units.h>
 
@@ -58,6 +59,10 @@
  */
 #define IPQ_PWM_MAX_DIV			FIELD_MAX(IPQ_PWM_REG0_PWM_DIV)
 
+struct ipq_pwm_data {
+	unsigned int npwm;
+};
+
 struct ipq_pwm_chip {
 	void __iomem *mem;
 	unsigned long clk_rate;
@@ -207,12 +212,17 @@ static const struct pwm_ops ipq_pwm_ops = {
 static int ipq_pwm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
+	const struct ipq_pwm_data *data;
 	struct ipq_pwm_chip *pwm;
 	struct pwm_chip *chip;
 	struct clk *clk;
 	int ret;
 
-	chip = devm_pwmchip_alloc(dev, 4, sizeof(*pwm));
+	data = device_get_match_data(dev);
+	if (!data)
+		return -ENODEV;
+
+	chip = devm_pwmchip_alloc(dev, data->npwm, sizeof(*pwm));
 	if (IS_ERR(chip))
 		return PTR_ERR(chip);
 	pwm = ipq_pwm_from_chip(chip);
@@ -244,8 +254,17 @@ static int ipq_pwm_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct ipq_pwm_data ipq6018_pwm_data = {
+	.npwm = 4,
+};
+
+static const struct ipq_pwm_data ipq9650_pwm_data = {
+	.npwm = 6,
+};
+
 static const struct of_device_id pwm_ipq_dt_match[] = {
-	{ .compatible = "qcom,ipq6018-pwm" },
+	{ .compatible = "qcom,ipq6018-pwm", .data = &ipq6018_pwm_data },
+	{ .compatible = "qcom,ipq9650-pwm", .data = &ipq9650_pwm_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, pwm_ipq_dt_match);

-- 
2.34.1

