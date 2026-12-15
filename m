Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354918;
	b=of1Sc8PKdLa8VLgFHX1LgzGP+JM2UqpeNMjMMYvpOYOduZIhfdm585LdHvXNQs48ZvkU
	 Ak8uaeyDpIZZagVwQBE/ZSmRyEGgpxh1PTtmlI+boHhHCtiI8F7TuCcLPpytAW7ZHND8t
	 V8K4EXKXkRdW7XiWf2hnzz6ha7fCxcNZfBgS4x4Qx/JSmokUXIaywlXx6l2Ko7kcksKbm
	 xyCQvXu+bJuEwkamU4+pD5ZVI3f9Zt5rMe/DnuqsjHPh2CVhukHZ2XWtjmd3j5FmJraUg
	 LdSVVR6qCU8Xk5UYjFUkaF6o9IuaEk9fBoBX22Pb3traBWXFDSyoZOc9iSdkHIEctFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
	b=svhv8RQhlk8U8pqnw9dMQ1RjUJxoZcjeMH0adWe6loldx+rD1bNefP+etnwN7gsKW2mC
	 NAVyjwaHIVu2r+4wTDtG4q1J4NUrjaMvLMPO6hRt4pO5R0dqx2DtobdTloObiBLkYov5Y
	 hyPuoUNjnAcqcA53B1vEDEnRazQgzaz61g5VPqsnhBfjLP/Q/SnbyDAy2kTlc1vVuJ+oY
	 vR4ePJRGzOe3QlnEJ2eLKp9SjFmHeR/oUy/1zhW32K88Oc5JxXgt0VOJHlvmEJLTC4pXn
	 YF5nR6cMX10ZPnjakjWhqMar0AzMrCGChPwYz5M8iIIhNfMfZuK6Pz0HOa3v5YrLr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvrLNsPU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BndnoxCP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFD0606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvrLNsPU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BndnoxCP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwUUD604332
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=; b=hvrLNsPUPsLqZs63
	/Ubfr/MPpq7xqtVUweQkrABsjMxhsjE2jVlqJNFM5okDO+/v/MNp/lMTj3XzZe5D
	VmESeld5yp/g1bE63fC/zphYB+EwxWehV7dMrGAz1yep3jDbf1rnFhaIkIPKiE0q
	KGunzntbiT2kHGCDcKRmN4Myu1EYpay2YD5AO700KV1wiZoVF/Nuhr0z1pxxuA/b
	+Avyr/AAry9H7FgACSUKDWiIM2SFgiRQRBoZ5a//CbJuWf3whmVzrglGY4feNMFl
	PFdfewzVhpawLuP7/IMQxtxA6Amgq92FKuH5Ue5PN8eZps14olEFQpWEVxYtG9s7
	YTkbOw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd53gr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:15:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602505b32aso9833161cf.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354916; x=1797959716; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
        b=BndnoxCPQVuBcEO8jMi0BMZX5GttPSZq9y0H3iiZbjbmMeRxsNIxhp4keJ0jVKUyIU
         EEpHKfm5LdBAAQCGKUL2Th9RPIjZOLK55Dx7RZuDCJMgw6ces7VK4t2nzgjD79bDkbAS
         AB25zne0X8EHlJc31y0aYCxLDgZQ0zJLTy1kEDcZlIEnhZpMbV9Frk5P+zx0StWlSlme
         NJCbtR1Skh3v492UaCOY/yihd+xOsYwzX5WCwd16lriFKuNg1nJnTV7rpsIp1eQZNg/n
         w8ddlFSdPQRF1ZOfDwcVCsTlyNYDNrz/XpB4Jz1UJl2Dr7/zAZ1vg09qir8HHU7u+SuN
         6Naw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354916; x=1797959716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBnCFQ/6uMaYEn6ucdMtoIcOLiJevkO+tbzM/WQyKxY=;
        b=YuC5j6BF8wcJiUyUBiBOfTyr6mlIVNNDxTUXpJ5qXXsKI/3jisb7OWOEiZswniGMHW
         20Mw5IyzJa4J50f+VF0E6JtANTPMaBgZ6JB/AkJ2pp0octjDlB9ejamytw+Z7BvufcSK
         3rz8RmJ1TpAd7PCALjUMrGKG7iV14S7B7Tc6lzMDhnQ/3ctJdHw0Itp3ElhDtdc147SD
         66GlS+tfHVR8uWoaiUDozylHGHbr4mBZnpqsLhrrpJaIGGwq/B8i2lntTGS580SpPTFL
         gQCGXkMWV9gIfqGE4TfRuqjLkUx47JUzQx/cQxEVs105ufFKefkAffV4OHNGIfswtoXT
         Bndg==
X-Forwarded-Encrypted: i=1; AL+hErHal1jzi/W460tgTjEhwqBbecPswgJQMCzlbD3XfGIzoUIWYXUSaCQoXx2qZAP2PlMrj6hmEEGAFj9X@vger.kernel.org
X-Gm-Message-State: AB4q+uGjwWCWwwgg0pN4ic7T348EGGH5OOHzR8vV4wihmNGmZz5jcqSQ
	DJrObF0Zby6QgOBnny5slqRJ9BUiBYX9iXsllYkH3JdX6nbFnZw5jaQI9XNVF9Hy6CkfeWZ2WfK
	7Z5o9c9NLp1/SPNilQRDwQnm5bUkMfiT5VE+Lbg3+D6KqnJh1YgA2C8v4lvnQVXoO
X-Gm-Gg: AZFdTZfu20skj9SKLV/3+D4v77R1c7Uz/01BKY17IhwOpCi8N0Wl7L/P+h4B6Xx4f8a
	Rl1Gn5Jue7anFX3AXBv5DcdcJVBETSoL7V5+DaetHg0Bj0ksRarvoRHFFmTUWlGV3Pva374+5+t
	9j3uzEn8cqZV7SXqCkFX3YE1SagjOeNdMXcgBS3P5NgjFDf5TsLhvrKGwfUprcuIqxsaRVD6XNQ
	uxa0a+aGKXhw9acBs67ZbwflAWqa/XHzllMNRHf4Qqv04A7MYPK9jv/oZRvPsz49vZ7zlC0eJPf
	ew/NPoNiBhZSH3XJt7Z1cK89hthndN7iYXDwDNt8jTSyw4t0q+XoeqKB6uTZLMhAl6Caf/6Zz1f
	LOkhDNkhYuxTqn+WTmQ4QWxyrmBtCbysS+WGSAH7/xmBTtAKEkFbftRuw+Jbhi1frxXLI05hV5H
	KqdHqN6MCtDST5agAGRDco7uL/VTf1Hzyit2VYNXb0Y5jb3/zNI162+elP2s/J0V4FoJxwJCnY
X-Received: by 2002:a05:622a:8d18:b0:560:2aa9:f7dd with SMTP id d75a77b69052e-5603dcca1a6mr382661cf.37.1797354916038;
        Tue, 15 Dec 2026 09:15:16 -0800 (PST)
X-Received: by 2002:a05:622a:8d18:b0:560:2aa9:f7dd with SMTP id d75a77b69052e-5603dcca1a6mr381891cf.37.1797354915418;
        Tue, 15 Dec 2026 09:15:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:50 +0200
Subject: [PATCH v2 12/14] phy: qcom-ipq806x-usb: support the MSM8974 SS PHY
 parameters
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
Message-Id: <20261215-msm8974-usb3-v2-12-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5031;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ckHX/gVvC8DfK2DPI6Hu0QYwZKfIMbPpZxWv7vZCvW8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaQd7YxT3y2sGyzUfp+4/yn9x0e+lYm28lQwHFFMdV
 qZ8c73ayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJbGvhYJhXZ9PCohPyfvPL
 iqcObDNP9Flr/1+ebTyrKiOlptBlakefQFVoSbass6zit74tKWeqhLtUnrTrae6bLvszOGF6//f
 CRefXf+oq3Xjo9fsDDnO+LDi14eIHl6QTyapGlzZNf2txsl4k9PtGr9LaSu+9Yc5L1ObdNJfive
 t5JGm/Q+sEr2VtB48vfCTjqpscZftV+nbyukv15kvkQ2oEFiZP8rRI7uddmC+z2TXR863ihZVf3
 kh/0nuUebY893758pbIZVqKHN6nSzqkpuqslklZ6dfzNiDlTMpO3kMn+c5csb2g7iQYfLHKul4u
 /pxdDrPIxdevV8Vcajxmxlat+M5G1UKg0ntKtnCRvOtVAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2175a5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=tX19C6wS6ul0tIveOTcA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX7eNpzyNsVY+7
 9xQos5ZdTCyYHCJuxzOplFyMHsV87isIhURkNU3TtyAX6MT+yPF1Epilag8eQaa+02av9tLbGfP
 DtY8WBICvTMUjs7QRE+mb90f7tzJuzB5HmtUdqVP7Ca9s+19bafg3F4GfW8SmBAOcEwae3U1Fjy
 Pd0zuNjMQVOOA5CIq3EIHgpS4b/qXUeDzbY1WZ9U8CTT5cLSmhurgaNLrhQvR+LYhyOlg9wnB+4
 0j0F6ApiTXKomEahs7K4zEhls+3c6/qmUlZ84mzEXuyyFlqp4ZrVVTWp5RXfsyF5uieYYlrsghd
 KLMGd9Ql9zop3Fbg7BODsF1EEF6OCagCegDDMi8dtBreTA7sUd6XCGYFi7Q2ICCQM5UWpuV1WNb
 ezDDW4YMwTDzpQF0jCvKcTXe0oGAZnxqga+SkbL3fYCP9nF/PQEeREePAAbBhdRnotGgGmQVLD2
 HL+sSiEpwr1oRGKoxog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXwThSNrfiAz1W
 ILRWJtRlN4q2Xv3CR4soKxKqxvqs0TRJ36pHJHt4f1DaKlHI0FmSf5svbIzI8MsVOHdsRONOyF5
 KJG8q81HdvLuAUuVuQOISwHFFVu7sVU=
X-Proofpoint-ORIG-GUID: a8kmZubpBZ7lBNOWk0Nd5yvNjOPmOfR1
X-Proofpoint-GUID: a8kmZubpBZ7lBNOWk0Nd5yvNjOPmOfR1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

For the MSM8974 SS PHY the vendor kernel programs analog parameters
different from those used for IPQ806x: a TX amplitude and full swing of
127 instead of 110, LOS_BIAS set to 5, while TX_DEEMPH_6DB and
LOS_LEVEL are kept at their power-on values.

Move the SoC-specific values to the platform data and add the MSM8974
compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 52 ++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 19 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 5e1a7cae5cb3..91d85c02a79f 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -71,21 +71,12 @@
 #define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
 #define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
-
-#define PHY_PARAM_CTRL1_MASK				\
-		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
-		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
+#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(2, 0)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -123,6 +114,9 @@ struct phy_drvdata {
 	struct phy_ops	ops;
 	u32		clk_rate;
 	u32		hs_tune_val;
+	u32		tx_swing;
+	u32		param_ctrl1_mask;
+	u32		param_ctrl1_val;
 };
 
 struct usb_phy {
@@ -420,7 +414,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	/*
 	 * Set EQ and TX launch amplitudes as follows
 	 * LANE0.TX_OVRD_DRV_LO.PREEMPH set based on SoC version
-	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set to 110
+	 * LANE0.TX_OVRD_DRV_LO.AMPLITUDE set based on SoC version
 	 * LANE0.TX_OVRD_DRV_LO.EN set to 1.
 	 */
 	ret = usb_ss_read_phycreg(phy_dwc3,
@@ -431,7 +425,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	data &= ~TX_OVRD_DRV_LO_PREEMPH_MASK;
 	data |= TX_OVRD_DRV_LO_PREEMPH(phy_dwc3->tx_deamp_3_5db);
 	data &= ~TX_OVRD_DRV_LO_AMPLITUDE_MASK;
-	data |= 0x6E;
+	data |= phy_dwc3->drvdata->tx_swing;
 	data |= TX_OVRD_DRV_LO_EN;
 	ret = usb_ss_write_phycreg(phy_dwc3,
 				   SSPHY_CTRL_TX_OVRD_DRV_LO(0), data);
@@ -445,18 +439,19 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/*
 	 * Set the QSCRATCH PHY_PARAM_CTRL1 parameters as follows
-	 * TX_FULL_SWING [26:20] amplitude to 110
-	 * TX_DEEMPH_6DB [19:14] to 32
+	 * TX_FULL_SWING [26:20] to the TX amplitude
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_LEVEL [7:3] to 9
+	 * other fields set based on SoC version
 	 */
-	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(phy_dwc3->drvdata->tx_swing) |
 	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
+	       phy_dwc3->drvdata->param_ctrl1_val;
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
-			       PHY_PARAM_CTRL1_MASK, data);
+			       PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |
+			       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |
+			       phy_dwc3->drvdata->param_ctrl1_mask,
+			       data);
 
 	return 0;
 
@@ -516,6 +511,23 @@ static const struct phy_drvdata qcom_ipq806x_usb_ss_drvdata = {
 		.owner		= THIS_MODULE,
 	},
 	.clk_rate = 125000000,
+	.tx_swing = 0x6e,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |
+			    PHY_PARAM_CTRL1_LOS_LEVEL_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, 0x20) |
+			   FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, 0x9),
+};
+
+static const struct phy_drvdata qcom_msm8974_usb_ss_drvdata = {
+	.ops = {
+		.init		= qcom_ipq806x_usb_ss_phy_init,
+		.exit		= qcom_ipq806x_usb_ss_phy_exit,
+		.owner		= THIS_MODULE,
+	},
+	.clk_rate = 125000000,
+	.tx_swing = 0x7f,
+	.param_ctrl1_mask = PHY_PARAM_CTRL1_LOS_BIAS_MASK,
+	.param_ctrl1_val = FIELD_PREP_CONST(PHY_PARAM_CTRL1_LOS_BIAS_MASK, 0x5),
 };
 
 static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
@@ -525,6 +537,8 @@ static const struct of_device_id qcom_ipq806x_usb_phy_table[] = {
 	  .data = &qcom_ipq806x_usb_ss_drvdata },
 	{ .compatible = "qcom,msm8974-usb-phy-hs",
 	  .data = &qcom_msm8974_usb_hs_drvdata },
+	{ .compatible = "qcom,msm8974-usb-phy-ss",
+	  .data = &qcom_msm8974_usb_ss_drvdata },
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, qcom_ipq806x_usb_phy_table);

-- 
2.47.3

