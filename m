Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380799;
	b=RfecG7grlVq0gutxVc8LOHSYvuezDqvXQwKiWJ3hA4ZVwpY3rm7OoW5iOhzbL9YSTrDD
	 iRLkYuMsjd/P52zAgekE1imm3puylM3jJg7RuMeVX4AkAt+TPiabkjz2O/XIxMOPxhDId
	 uO6LfbZwY1HGzSZxLxCYMLtXvlbuM0yAU0Nvz5HNlq4DRPxXQHhtoAqmWHexZbLsrkJgg
	 7hE5hIaez6Oh1+tEz4UtC41UmlwZiBzA6KdFZCxc+MwAbrHC5Og+7FqGw/4riaHDjJJog
	 /DVSlzhS85PqA15byN8b0s4TGTIXdticIWzlXR3nDEb5quID6NetXY413TiumnaGtmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380799;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
	b=bjfC15U5PMAZ8wAK1RfyHhYeEtGhdNFqAkwpB6Ewwq+MpLEjxoG5ZnCkkDlQ3k6qV0Qa
	 DKHtxFHeA7iu2jzBZQ11WCSt1MAQ3jS1MwnbYS4aF0XO1pUGPZ3p+P2HTaCcvtYGRZ7Pa
	 5LBZ2iG04D/CNBg673+jg8ceqdKBV979I+4Rg5gyonj7F68+2sVo/EdCeWXf6IeJiNGFN
	 L4ZvvmryfmEsaB8e86PYB6MDzGeb9lf7YcUS1n0ERy3wysD5WALggARL0t9AwfAf8jVVe
	 8SlqJZz2azETKZTTJIUxMFzJItZoZaRVLj2tt2fpCRSd3F3QtZuLq66giNYRJRq8evg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nQSDO/Z2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4l0A+a8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C41606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nQSDO/Z2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4l0A+a8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGQc93683821
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=; b=nQSDO/Z2RDHyAMwC
	G/49UBrOzNlBsPzppVRVxITxURALtroXrMQtBi0inKQyqIGKHIdXK58JtVxtVrxK
	IZp2qIheKgLUevd4nJTuhPhWgUh9XRQXXKlneh0p7/J8Wi2HnE/Nd7OYj9jOJvcU
	pdW/EM2ByWdGDG7rjpdpXbJqC/0hFUAQvKLPfFwU5hwRrIgwLkpnese61y9zQpQh
	ld6RzrgjG+gF94aiqzTzpx4nTIrNd+4w3Egrk2PKYGRWjPEsbYUP1g/Ku2lxevq8
	/uio9gVjrNhUuiBcADr34RYoo6X1zUy9sAcxEZeQ37uEBSnK7S2DMF3udAfIP/4r
	T/2nFg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wkn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:26:38 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56025714867so19394291cf.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 16:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380797; x=1797985597; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=J4l0A+a8YX+pHDUKZhv7U33uMmgCSpXABRB97kE0wdptrnuLDZTgu17cBBdZu6/R2U
         3xFIku671nswMGu9IbKyKmdVRdiS1deTbQymtHKt3vczWpHwFRYQf5x58xWs9/PszIcK
         7T/ZadFYUg7+JN9VLWiX6qG6ozb48ZYzUkimqHsqmS+dpqFqlf+EYfBOsK+HS27FDLJH
         m6wVzsBGln6Xd6aV5I56tDNBpQWiF2mq/p6VekJ1jkQlwkX4FXljxP0CVFAdIZpPcyal
         6ejxyNo+KgqWPqR9xHpthJZkHnisk7RiKWLQTnNXl3e3XSSMqorL5T2e1aGXoRuvoAeR
         JRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380797; x=1797985597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=EKVrmZCf+k5+WtPblKkXFLkL4BhgZzttDjugUv9jndvaz5oHQVvFHfEOZRz1Vu/Bje
         ABTAdUlJVC+xIFB7HNw6zr2iORbSzdTqz/qeQFCNiqdxd3RwF91I8kmwejNQHjo2Qv+S
         WkVVwpW0PGyRqqntDcxDvBvDYrv5u+W4WpupoMWN6gAollntbwrM+NBDyHSHguVJBK+S
         hY2gThGR7QRKcKNN+1HcV2EOlS6vl3BsXOspVBo2t3E0Qr9uKjVH50qyosHksWoRSvtD
         HTH6Md1cJ0zlNAwMCEw+T3hoJ/g1k6g3AZmZyLOc6NwToScmHip1c9Y+ZSWJgHDa2Ysx
         TSHA==
X-Forwarded-Encrypted: i=1; AL+hErGNpk4KUVieN5xE40hbR9TlSjWCPzmxrRvZwyz1TU3LLNFflgPf9xT82wT4Vq1UCQlM7dvB1oRmytDH@vger.kernel.org
X-Gm-Message-State: AB4q+uG2o7DQ1j+X323SKLcR6xyfOUOQ4AMuCTgNnA4hlYkCtZtuRcy1
	m3SN7H/mpo93hsiXNQ/oYghHZ/CnibIFVUcFix3/BSP5Px7NLj4tb7DZMa3R6rgoLYSFRvtJYvM
	k3/VJs0m9h4LLEGz+OCed9uTzRKDA5X+Q6TD2mmcG/u6eYN4VHdBEBZTE8PSCxg9n
X-Gm-Gg: AZFdTZd9tni+B3MQtTUi1Z/ERI1iAllE8d4hT03kPx9Zou+ngqt/V2R7lt8/2+3IyPh
	a/GSGWWbRC2+grIN7My91tliLGuZtly1sl7Myjv0azZKsndxwiy0LMREona+YlVP/4iFoJvBZWh
	XMf7Np+OkvQcIuLt/jBEedtMHcFBqWuGL2ALC4KpBCWcTkPXbAO1lANcc7GilExIFbC9NjisaB4
	53WIV1j71JmotkMCUXwiM+oRkkIDjcdarzrXePaa+ntrN5cMKLoJo3gnGTnSJ6njG98GYKTuae7
	Ut6JKUtYoz1zLYJF4lsp27OYr79yZ2P/MvS1byCmVPiaYU6A7sFedXgRwF0Eb2yVfqHrrcMe7nu
	XKCQGRBY12uJZK/V/uiNlRhoiJzNep0DSXZZ8yiYjKedkEIx5u8GP5M0JKkDTaOUFBPTjF6gsEU
	v24nmcX4cDe3g3eoWNImJuq6QkrCOYUXt+AC6J3N/rZ6gNzG86+m8j/JyrIkm80Adw9pHGyEF4
X-Received: by 2002:a05:622a:44e:b0:560:4203:6a8c with SMTP id d75a77b69052e-56042037365mr719721cf.31.1797380797085;
        Tue, 15 Dec 2026 16:26:37 -0800 (PST)
X-Received: by 2002:a05:622a:44e:b0:560:4203:6a8c with SMTP id d75a77b69052e-56042037365mr719091cf.31.1797380796563;
        Tue, 15 Dec 2026 16:26:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:14 +0200
Subject: [PATCH v3 07/18] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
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
Message-Id: <20261216-msm8974-usb3-v3-7-22f424155c58@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wAXlpGxTsdLJjafYhYuNbVjlVVvZM5CPDqBbpmjG8RM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqoVnpgW56lhKIZcv3sTqFimpGAYIv7UfzCG
 F9bFgWPIJ+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqAAKCRCLPIo+Aiko
 1R5XB/9RlYXT/is9Lj0/Qd/vEGdpYyX/qKjax+UZ5PXq8RETH7UjvroFoZ6N5QrB2bA2m3zqqCg
 3FjfQ2IfK3HJnZOU7YglMK2Tmi2myEj+3YQjXt8CUNPxkspcA5kudjm5qkeepD2OMfuIEAC1Sly
 BMY65TL8dfTtLEIaos+JOqORRqswy1DbQaZ0gy5eZDft5RvQ81MraC6PPW/r9zfHaMpakzln7YA
 AeSGufnJgbq8A/++juzbOy9sNhqFnSLgFfk9kEuro4EzvC2EO2Jw9MYsVBe1gvAM2yQp6iiUmfM
 4M1kfRWqBkfGfkw94KQqUwFnk8B+VUxmpP8DiPHSMapehBlb
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9XrZn/59FShn
 DBzdnqBW/RWDKq3+pKXGSTb5x2abSyczMk6w+qMnsZbSK0ZCgJrGgEuUzcPvToo4KV04G0OfokM
 xZwtNmHU78Io+xJrDEtOtM4IbjIhnAo=
X-Proofpoint-GUID: KI6J30OTUVYOILzf19uC494rBy20h3yR
X-Proofpoint-ORIG-GUID: KI6J30OTUVYOILzf19uC494rBy20h3yR
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21dabe cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=mTUWZjoPrKRc7TSpsEkA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX9ExYCR5SU/1k
 d/Ndp4SeetYQvfUpbqOpBfb1B8lN8cb2gnZCKnaYGTeYh9dORhHhnX9/Z6cXWGMpV7G++Ong0yZ
 D2YmG0NxS224tIlw/qxigRJeIKtCRk+t41Kb7yrkNWrOWM+CAaKK4EH/y7bxeUKOivqwWRRRy+b
 pB3n2rb1QhlauFq1yXgsbpWVl7JQPxtVSF3XGNCfLW9EADPk/SqLoZ/WtYMwpNwB3x1ESzqgG8t
 Zp2JfeDpLUKx+eK9+wAZ1bruNaDMSW8z0drEpnyyTfiJhnLUeU3Os7yNbaXrKmlSRhsGXc4UP0a
 bokFJgF/+iUedJazd/oFqW+XBIlepnpw1DIZdhPltZnMmIaFFeYFsj5aXh6kI0eKpEdords0CDf
 uke+UObHS9Ls+/wgwKcbAiqm98q4WBFxgv3d0LoL1B+NZV0zRBiyo5r7QyyOSwRS9OlTgh7sW87
 XOWfx85PVjezMuIeQcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
to FIELD_PREP() every value lands one bit below its field and corrupts
its neighbour, so the masked write-readback in the SS PHY init reports
'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
the whole register value instead of the masked fields, so any bit set
outside the mask fails it too.

The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
[2:0]. Align the masks with the documented field positions, rename the
LOS field, and pass only the field values to the write-readback.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index d708f06d3a10..e3b1e7a1666f 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -63,16 +63,16 @@
 #define SSPHY_MPLL_VALUE		0
 
 /* QSCRATCH PHY_PARAM_CTRL1 fields */
-#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 19)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 13)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 7)
-#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(7, 2)
+#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 20)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
+#define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
 
 #define PHY_PARAM_CTRL1_MASK				\
 		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_BIAS_MASK)
+		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
@@ -80,8 +80,8 @@
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_BIAS(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_BIAS_MASK, (x))
+#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
+		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -412,16 +412,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	 * TX_FULL_SWING [26:20] amplitude to 110
 	 * TX_DEEMPH_6DB [19:14] to 32
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_BIAS [7:3] to 9
+	 * LOS_LEVEL [7:3] to 9
 	 */
-	data = readl(phy_dwc3->base + SSUSB_PHY_PARAM_CTRL_1);
-
-	data &= ~PHY_PARAM_CTRL1_MASK;
-
-	data |= PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-		PHY_PARAM_CTRL1_LOS_BIAS(0x9);
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
+	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);

-- 
2.47.3

